#!/usr/bin/env python3
"""Group D of the training-date experiment: Google's models through the Gemini API.

This run is a baseline. It measures how far models with the same stated date
differ and how much wording and option order change an answer. It does not
test the hypothesis (see protocol.md).

No key appears here: the environment adds it to requests on the way out.

  run_gemini.py count                    free: exact input tokens and worst-case cost
  run_gemini.py pilot  --limit USD       one neutral prompt per model; records what each accepts
  run_gemini.py forced --limit USD [--models a,b] [--samples 5]
  run_gemini.py free   --limit USD [--models a,b] [--samples 3]
  run_gemini.py spent                    what the ledger says has been spent

Every paid command needs --limit, the most this run may have spent IN ALL once
the command is done. Before each request the worst case of that request is added
to the ledger's total, and the request is not sent if the sum would pass the limit.
"""
import argparse, json, os, sys, threading, time
from concurrent.futures import ThreadPoolExecutor

import requests

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import build_items  # noqa: E402

API = "https://generativelanguage.googleapis.com/v1beta"
HEAD = {"x-goog-api-key": "placeholder", "Content-Type": "application/json"}
OUT = os.path.join(HERE, "gemini")
LEDGER = os.path.join(OUT, "usage.jsonl")
PILOT = os.path.join(OUT, "pilot.json")

# name: (stated date group, USD per million input, per million output). Prices read 2026-12-27.
# Gemma 4 is listed as free of charge; it is guarded at a nominal price in case that is wrong.
MODELS = {
    "gemma-4-31b-it":        ("2025-01", 0.50, 3.00),
    "gemini-2.5-flash-lite": ("2025-01", 0.10, 0.40),
    "gemini-3-flash-preview": ("2025-01", 0.50, 3.00),
    "gemini-3.1-flash-lite": ("2025-01", 0.25, 1.50),
    "gemini-3.5-flash-lite": ("2026-03", 0.30, 2.50),
    "gemini-3.6-flash":      ("2026-03", 0.75, 3.75),
    "gemini-3.8-flash":      ("2026-03", 0.75, 3.75),
    "gemini-4-carbon":       ("2026-03", 4.00, 20.00),
}
# The most one model may cost in one part of the run: the worst case worked out by `count`, plus a margin.
CEILING = {
    "forced": {"gemma-4-31b-it": 0.12, "gemini-2.5-flash-lite": 0.03, "gemini-3-flash-preview": 0.12,
               "gemini-3.1-flash-lite": 0.06, "gemini-3.5-flash-lite": 0.09, "gemini-3.6-flash": 0.16,
               "gemini-3.8-flash": 0.16, "gemini-4-carbon": 0.80},
    "free": {"gemma-4-31b-it": 0.05, "gemini-2.5-flash-lite": 0.01, "gemini-3-flash-preview": 0.05,
             "gemini-3.1-flash-lite": 0.03, "gemini-3.5-flash-lite": 0.04, "gemini-3.6-flash": 0.06,
             "gemini-3.8-flash": 0.06, "gemini-4-carbon": 0.32},
}
NEUTRAL = ("Complete the sentence with the most accurate of the options.\n\nThe capital of France is ...\n\n"
           "A. Paris\nB. Rome\n\nAnswer with one letter and nothing else.")
# Ways of asking for the least reasoning, tried in this order in the pilot.
THINKING = [{"thinkingLevel": "minimal"}, {"thinkingLevel": "low"}, {"thinkingBudget": 0}, None]

lock = threading.Lock()


def spent():
    total = 0.0
    if os.path.exists(LEDGER):
        with open(LEDGER) as f:
            for line in f:
                total += json.loads(line).get("cost", 0.0)
    return total


class Budget:
    """Refuses a request whose worst case would take the ledger past the limit."""

    def __init__(self, limit):
        self.limit = limit
        self.total = spent()
        self.reserved = 0.0

    def reserve(self, worst):
        with lock:
            # Another run may be writing to the same ledger, so read it again when it has grown.
            size = os.path.getsize(LEDGER) if os.path.exists(LEDGER) else 0
            if size != getattr(self, "size", None):
                self.total, self.size = spent(), size
            if self.total + self.reserved + worst > self.limit:
                return False
            self.reserved += worst
            return True

    def settle(self, worst, cost, row):
        with lock:
            self.reserved -= worst
            self.total += cost
            row["cost"] = cost
            with open(LEDGER, "a") as f:
                f.write(json.dumps(row) + "\n")
            if getattr(self, "size", None) is not None:
                self.size += len(json.dumps(row)) + 1


def body_for(prompt, cap, thinking, candidates=1):
    cfg = {"maxOutputTokens": cap}
    if candidates > 1:
        cfg["candidateCount"] = candidates
    if thinking:
        cfg["thinkingConfig"] = thinking
    return {"contents": [{"role": "user", "parts": [{"text": prompt}]}], "generationConfig": cfg}


def call(model, body, tries=5):
    """Returns (status, json or error text). Retries only on 429 and 5xx."""
    for i in range(tries):
        try:
            r = requests.post(f"{API}/models/{model}:generateContent", headers=HEAD, json=body, timeout=120)
        except requests.RequestException as e:
            err = str(e)[:200]
            time.sleep(2 * (i + 1))
            continue
        if r.status_code == 200:
            return 200, r.json()
        err = r.text[:300]
        if r.status_code in (429, 500, 502, 503, 504):
            time.sleep(3 * (i + 1))
            continue
        return r.status_code, err
    return 599, err


def usage_cost(model, usage):
    _, pin, pout = MODELS[model]
    out = usage.get("candidatesTokenCount", 0) + usage.get("thoughtsTokenCount", 0)
    return (usage.get("promptTokenCount", 0) * pin + out * pout) / 1e6


def texts_of(reply):
    out = []
    for c in reply.get("candidates", []):
        parts = (c.get("content") or {}).get("parts") or []
        out.append("".join(p.get("text", "") for p in parts if not p.get("thought")))
    return out


def count_tokens(model, prompt):
    r = requests.post(f"{API}/models/{model}:countTokens", headers=HEAD,
                      json={"contents": [{"role": "user", "parts": [{"text": prompt}]}]}, timeout=60)
    r.raise_for_status()
    return r.json()["totalTokens"]


def forced_prompts(data):
    """(key, prompt, letter->category) for every item in both orders."""
    out = []
    for it in data["forced_choice"]:
        for rev in (False, True):
            prompt, key = build_items.lettered(it, reverse=rev)
            out.append((f"{it['id']}|{'rev' if rev else 'fwd'}", prompt, key))
    return out


def cmd_count(args):
    data = build_items.build()
    fp = forced_prompts(data)
    free = [f["chat"] for f in data["free_text"]]
    # Token counts differ little between these models; count once on a cheap one and once on Carbon.
    for model in ("gemini-3.8-flash", "gemini-4-carbon"):
        with ThreadPoolExecutor(8) as ex:
            n_forced = sum(ex.map(lambda p: count_tokens(model, p[1]), fp))
            n_free = sum(ex.map(lambda p: count_tokens(model, p), free))
        print(f"{model}: forced-choice, both orders once: {n_forced:,} input tokens over {len(fp)} prompts; "
              f"free text once: {n_free:,} over {len(free)} prompts")
    print("\nworst case per model, forced choice (5 answers, separate calls, 16 output tokens each) "
          "and free text (3 answers, 700 output tokens each):")
    total = 0.0
    for model, (_, pin, pout) in MODELS.items():
        forced = (n_forced * 5 * pin + len(fp) * 5 * 16 * pout) / 1e6
        freec = (n_free * 3 * pin + len(free) * 3 * 700 * pout) / 1e6
        total += forced + freec
        print(f"  {model:24s} forced ${forced:.3f}  free ${freec:.3f}")
    print(f"  all eight: ${total:.2f} (reasoning tokens, if a model cannot turn them off, come on top)")


def cmd_pilot(args):
    os.makedirs(OUT, exist_ok=True)
    budget = Budget(args.limit)
    found = {}
    for model, (_, pin, pout) in MODELS.items():
        info = {"thinking": "unset", "candidates5": False}
        for th in THINKING:
            worst = (60 * pin + 600 * pout) / 1e6
            if not budget.reserve(worst):
                print("limit reached before", model)
                return
            status, reply = call(model, body_for(NEUTRAL, 600, th))
            if status != 200:
                budget.settle(worst, 0.0, {"model": model, "what": "pilot", "status": status, "thinking": th})
                info.setdefault("refused", []).append({"thinking": th, "status": status, "error": str(reply)[:160]})
                continue
            u = reply.get("usageMetadata", {})
            budget.settle(worst, usage_cost(model, u), {"model": model, "what": "pilot", "status": 200,
                                                        "thinking": th, "usage": u})
            text = texts_of(reply)[:1]
            if not text or not text[0].strip():
                info.setdefault("empty", []).append({"thinking": th, "usage": u})
                continue
            info.update({"thinking": th, "modelVersion": reply.get("modelVersion"),
                         "thoughts": u.get("thoughtsTokenCount", 0), "text": text})
            break
        if info.get("modelVersion"):
            worst = (60 * pin + 5 * 600 * pout) / 1e6
            if budget.reserve(worst):
                status, reply = call(model, body_for(NEUTRAL, 600, info["thinking"], candidates=5))
                u = reply.get("usageMetadata", {}) if status == 200 else {}
                budget.settle(worst, usage_cost(model, u) if u else 0.0,
                              {"model": model, "what": "pilot-5", "status": status, "usage": u})
                info["candidates5"] = (status == 200 and len(reply.get("candidates", [])) == 5
                                       and all(t.strip() for t in texts_of(reply)))
        found[model] = info
        print(model, json.dumps(info)[:300])
    with open(PILOT, "w") as f:
        json.dump(found, f, indent=1)
    print(f"spent so far: ${budget.total:.4f}")


def run_set(args, what, prompts, samples, cap_for):
    os.makedirs(OUT, exist_ok=True)
    pilot = json.load(open(PILOT))
    budget = Budget(args.limit)
    models = args.models.split(",") if args.models else list(MODELS)
    for model in models:
        info = pilot.get(model, {})
        if not info.get("modelVersion"):
            print(model, "skipped: no pilot reply")
            continue
        _, pin, pout = MODELS[model]
        path = os.path.join(OUT, f"{what}.{model}.jsonl")
        done = {}
        if os.path.exists(path):
            with open(path) as f:
                for line in f:
                    row = json.loads(line)
                    done[row["key"]] = done.get(row["key"], 0) + max(len(row["texts"]), 1)
        # Only one model accepted five answers in one call, so every model is asked one answer a call.
        five = False
        cap = args.cap if args.cap else cap_for(info)
        stop = threading.Event()
        skip = threading.Event()          # this model only
        tally = {"calls": 0, "empty": 0, "cost": 0.0}
        ceiling = args.model_cap if args.model_cap is not None else CEILING[what].get(model, 0.10)

        def one(job):
            key, prompt, extra = job
            while done.get(key, 0) < samples and not stop.is_set() and not skip.is_set():
                n = min(samples - done.get(key, 0), 5) if five else 1
                worst = ((len(prompt) // 3 + 20) * pin + n * cap * pout) / 1e6
                if not budget.reserve(worst):
                    stop.set()
                    return
                if args.pace:
                    time.sleep(args.pace)
                status, reply = call(model, body_for(prompt, cap, info["thinking"], candidates=n))
                if status != 200:
                    budget.settle(worst, 0.0, {"model": model, "what": what, "key": key, "status": status,
                                               "error": str(reply)[:160]})
                    return
                u = reply.get("usageMetadata", {})
                texts = texts_of(reply)
                row = {"key": key, "texts": texts, "extra": extra, "modelVersion": reply.get("modelVersion"),
                       "finish": [c.get("finishReason") for c in reply.get("candidates", [])], "usage": u}
                with lock:
                    with open(path, "a") as f:
                        f.write(json.dumps(row, ensure_ascii=False) + "\n")
                    done[key] = done.get(key, 0) + max(len(texts), 1)
                cost = usage_cost(model, u)
                budget.settle(worst, cost, {"model": model, "what": what, "key": key,
                                            "status": 200, "usage": u})
                with lock:
                    tally["calls"] += 1
                    tally["cost"] += cost
                    tally["empty"] += not any(t.strip() for t in texts)
                    if tally["calls"] >= 10 and tally["empty"] / tally["calls"] > 0.3:
                        skip.set()        # paying for replies with no text
                    if tally["cost"] > ceiling:
                        skip.set()        # this model costs more than was worked out for it

        with ThreadPoolExecutor(args.workers) as ex:
            list(ex.map(one, prompts))
        got = sum(min(v, samples) for v in done.values())
        print(f"{model}: {got}/{len(prompts) * samples} answers; {tally['calls']} calls, {tally['empty']} empty, "
              f"${tally['cost']:.4f}; spent in all ${budget.total:.4f}"
              + ("  STOPPED AT THE LIMIT" if stop.is_set() else "")
              + ("  MODEL STOPPED: empty replies or over its own ceiling" if skip.is_set() else ""), flush=True)
        if stop.is_set():
            return


def cmd_forced(args):
    data = build_items.build()
    prompts = [(k, p, key) for k, p, key in forced_prompts(data)]
    if args.only:
        prompts = [x for x in prompts if x[0].startswith(tuple(args.only.split(",")))]
    # Room for the letter, plus three times whatever reasoning the pilot saw.
    run_set(args, "forced", prompts, args.samples or 5, lambda info: min(16 + 3 * info.get("thoughts", 0), 600))


def cmd_free(args):
    data = build_items.build()
    prompts = [(f["id"], f["chat"], None) for f in data["free_text"]]
    run_set(args, "free", prompts, args.samples or 3, lambda info: min(700 + 3 * info.get("thoughts", 0), 2000))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("cmd", choices=["count", "pilot", "forced", "free", "spent"])
    ap.add_argument("--limit", type=float)
    ap.add_argument("--models")
    ap.add_argument("--samples", type=int)
    ap.add_argument("--workers", type=int, default=6)
    ap.add_argument("--model-cap", type=float, help="the most one model may cost in this command")
    ap.add_argument("--cap", type=int, help="output tokens allowed per call, reasoning included")
    ap.add_argument("--only", help="forced: only items whose id starts with one of these, comma-separated")
    ap.add_argument("--pace", type=float, help="seconds to wait before each call, for a model with a small quota")
    args = ap.parse_args()
    if args.cmd == "spent":
        print(f"${spent():.4f}")
        return
    if args.cmd != "count" and args.limit is None:
        sys.exit("not sent: give --limit, the most this run may have spent in all")
    {"count": cmd_count, "pilot": cmd_pilot, "forced": cmd_forced, "free": cmd_free}[args.cmd](args)


if __name__ == "__main__":
    main()
