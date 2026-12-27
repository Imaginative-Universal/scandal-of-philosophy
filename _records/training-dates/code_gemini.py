#!/usr/bin/env python3
"""A Google model as second coder of the blinded free-text answers.

  code_gemini.py count [--model M]
  code_gemini.py code --limit USD [--model M] [--questions a,b] [--chunk N] [--no-era] [--cap N]

The coder receives a prompt file as prepare_coding.py wrote it and nothing else. With --chunk N the
answers of a question are sent N at a time under the same instructions and list. Unless --no-era is
given, the era question (coding/second-question.md) is put in the same conversation after the codes
have come back. --limit is the most the whole run may have spent in all, as in run_gemini.py, and
the same ledger is used. A reply with no text stops the run before any further call.
"""
import argparse, glob, json, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import run_gemini as rg  # noqa: E402

# model: (USD per million input, per million output, reasoning setting). Prices read 2026-12-27.
# Gemini 4 Hydrogen reasons whatever setting it is given (see results.md).
CODERS = {
    "gemini-4-hydrogen": (1.50, 7.50, {"thinkingLevel": "low"}),
    "gemini-3.6-flash": (0.75, 3.75, None),      # None: the setting recorded in gemini/pilot.json
}
CODING = os.path.join(HERE, os.environ.get("CODING_DIR", "coding"))   # CODING_DIR: the open models' folder


def objects(text):
    """Every JSON object with a label in a reply, whatever surrounds it."""
    found = []
    for m in re.finditer(r"\{[^{}]*\}", text):
        try:
            o = json.loads(m.group(0))
        except ValueError:
            continue
        if isinstance(o, dict) and "label" in o:
            found.append(o)
    return found


def prompts(only=None):
    out = sorted((os.path.basename(p)[:-len(".prompt.md")], open(p).read())
                 for p in glob.glob(os.path.join(CODING, "*.prompt.md")))
    return [x for x in out if not only or x[0] in only]


def chunks(prompt, n):
    """The prompt as it is, or one prompt for every n answers under the same head."""
    if not n:
        return [prompt]
    head, rest = prompt.split("## The answers", 1)
    answers = ["### " + a.strip() + "\n" for a in rest.split("\n### ")[1:]] if "\n### " in rest else []
    if not answers:
        answers = ["### " + a.strip() + "\n" for a in rest.split("### ")[1:]]
    return [head + "## The answers\n\n" + "\n".join(answers[i:i + n]) for i in range(0, len(answers), n)]


def setup(args):
    pin, pout, thinking = CODERS[args.model]
    if thinking is None:
        thinking = json.load(open(rg.PILOT))[args.model]["thinking"]
    return pin, pout, thinking


def cmd_count(args):
    pin, pout, _ = setup(args)
    second = open(os.path.join(CODING, "second-question.md")).read()
    total_in = 0
    for q, prompt in prompts():
        n = rg.count_tokens(args.model, prompt)
        total_in += n
        print(f"{q}: {n:,} input tokens")
    print(f"all: {total_in:,} input tokens, ${total_in * pin / 1e6:.3f} before any output")


def ask(args, budget, contents, cap, what, q):
    pin, pout, thinking = setup(args)
    chars = sum(len(p["text"]) for c in contents for p in c["parts"])
    worst = ((chars // 3 + 50) * pin + cap * pout) / 1e6
    if not budget.reserve(worst):
        print(f"not sent: {what} for {q} would pass the limit (spent in all ${budget.total:.4f})")
        sys.exit(0)
    cfg = {"maxOutputTokens": cap}
    if thinking:
        cfg["thinkingConfig"] = thinking
    status, reply = rg.call(args.model, {"contents": contents, "generationConfig": cfg})
    if status != 200:
        budget.settle(worst, 0.0, {"model": args.model, "what": what, "key": q, "status": status,
                                   "error": str(reply)[:160]})
        sys.exit(f"{what} for {q}: status {status}")
    u = reply.get("usageMetadata", {})
    out = u.get("candidatesTokenCount", 0) + u.get("thoughtsTokenCount", 0)
    cost = (u.get("promptTokenCount", 0) * pin + out * pout) / 1e6
    budget.settle(worst, cost, {"model": args.model, "what": what, "key": q, "status": 200, "usage": u})
    text = (rg.texts_of(reply) or [""])[0]
    finish = [c.get("finishReason") for c in reply.get("candidates", [])]
    return text, u, finish, reply.get("modelVersion")


def cmd_code(args):
    budget = rg.Budget(args.limit)
    second = open(os.path.join(CODING, "second-question.md")).read()
    out_path = os.path.join(CODING, f"codes.{args.model}.json")
    done = json.load(open(out_path)) if os.path.exists(out_path) else {}
    only = args.questions.split(",") if args.questions else None
    todo = prompts(only)
    if only:
        todo.sort(key=lambda x: only.index(x[0]))
    for q, prompt in todo:
        block = done.setdefault(q, {"codes": [], "era": [], "calls": []})
        have = {o["label"] for o in block["codes"]}
        for part in chunks(prompt, args.chunk):
            labels = re.findall(r"^### (T\d+)", part, flags=re.M)
            if labels and all(l in have for l in labels):
                continue
            contents = [{"role": "user", "parts": [{"text": part}]}]
            text, u, finish, version = ask(args, budget, contents, args.cap, "code", q)
            if not text.strip():
                sys.exit(f"{q}: no text came back (finish {finish}, reasoning {u.get('thoughtsTokenCount', 0)} "
                         f"tokens); stopped before any further call")
            codes = [o for o in objects(text) if o["label"] in labels]
            call = {"labels": labels, "modelVersion": version, "finish": finish, "reply": text, "usage": [u]}
            era = []
            if not args.no_era:
                contents += [{"role": "model", "parts": [{"text": text}]},
                             {"role": "user", "parts": [{"text": second}]}]
                text2, u2, finish2, _ = ask(args, budget, contents, 1200, "era", q)
                era = [o for o in objects(text2) if o["label"] in labels]
                call.update({"reply_era": text2, "finish": finish + finish2, "usage": [u, u2]})
            block["codes"] += codes
            block["era"] += era
            block["calls"].append(call)
            have |= {o["label"] for o in codes}
            with open(out_path, "w") as f:
                json.dump(done, f, indent=1, ensure_ascii=False)
            print(f"{q}: {len(codes)} of {len(labels)} answers coded, {len(era)} era guesses, finish {call['finish']}, "
                  f"reasoning {u.get('thoughtsTokenCount', 0)} tokens, reply {u.get('candidatesTokenCount', 0)}; "
                  f"spent in all ${budget.total:.4f}", flush=True)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("cmd", choices=["count", "code"])
    ap.add_argument("--limit", type=float)
    ap.add_argument("--model", default="gemini-4-hydrogen", choices=list(CODERS))
    ap.add_argument("--questions")
    ap.add_argument("--chunk", type=int, default=0)
    ap.add_argument("--no-era", action="store_true")
    ap.add_argument("--cap", type=int, default=4500, help="output tokens allowed per coding call, reasoning included")
    args = ap.parse_args()
    if args.cmd == "code" and args.limit is None:
        sys.exit("not sent: give --limit, the most this run may have spent in all")
    {"count": cmd_count, "code": cmd_code}[args.cmd](args)


if __name__ == "__main__":
    main()
