#!/usr/bin/env python3
"""Sends one prompt to a model served on this machine and saves the reply.

The server must speak the OpenAI chat-completions protocol (llama.cpp's llama-server does). Any
address other than this machine itself is refused, so that no prompt or reply leaves it.

usage: local.py MODEL --prompt FILE --out FILE [--effort high] [--seed 1] [--max-tokens 12000] [--label x]
       local.py MODEL probe          a short check that the server answers and that the reasoning
                                     setting changes how much the model reasons

MODEL is a key of models.json. Every call adds one line to calls.jsonl.
Standard library only.
"""
import argparse, copy, json, pathlib, re, sys, time, urllib.error, urllib.parse, urllib.request

ROOT = pathlib.Path(__file__).parent
MODELS = json.loads((ROOT / "models.json").read_text(encoding="utf-8"))
LOG = ROOT / "calls.jsonl"
THINK = re.compile(r"^\s*<think(?:ing)?>(.*?)</think(?:ing)?>\s*", re.S)


def _fill(x, effort):
    if isinstance(x, dict):
        return {k: _fill(v, effort) for k, v in x.items()}
    return x.replace("{effort}", effort) if isinstance(x, str) else x


def call(tag, prompt, effort="high", seed=1, max_tokens=12000, label="", timeout=5400):
    """Returns a dict with text, reasoning, finish, usage, seconds, error. Never raises on a failed call."""
    m = MODELS[tag]
    host = urllib.parse.urlparse(m["base_url"]).hostname
    if host not in ("127.0.0.1", "localhost", "::1"):
        raise SystemExit(f"refused: {m['base_url']} is not this machine")
    body = {"model": m.get("served_name", tag), "messages": [{"role": "user", "content": prompt}],
            "max_tokens": max_tokens, "seed": seed, "stream": False}
    body.update(copy.deepcopy(m["sampling"]))
    body.update(_fill(m.get("effort_fields", {}), effort))
    req = urllib.request.Request(m["base_url"].rstrip("/") + "/v1/chat/completions", data=json.dumps(body).encode("utf-8"),
                                 headers={"Content-Type": "application/json"})
    t0 = time.time(); r = {"text": "", "reasoning": "", "finish": None, "usage": None, "error": None}
    try:
        with urllib.request.urlopen(req, timeout=timeout) as resp:
            d = json.loads(resp.read().decode("utf-8"))
        ch = d["choices"][0]; msg = ch.get("message", {})
        text = msg.get("content") or ""
        reasoning = msg.get("reasoning_content") or msg.get("reasoning") or ""
        mt = THINK.match(text)
        if mt:                                   # a server that leaves the reasoning inside the reply
            reasoning = (reasoning + "\n" + mt.group(1)).strip(); text = text[mt.end():]
        r.update(text=text.strip(), reasoning=reasoning.strip(), finish=ch.get("finish_reason"), usage=d.get("usage"),
                 timings=d.get("timings"))
    except urllib.error.HTTPError as e:
        r["error"] = f"HTTP {e.code}: {e.read().decode('utf-8', 'replace')[:400]}"
    except Exception as e:                       # connection refused, timeout, malformed reply
        r["error"] = f"{type(e).__name__}: {e}"[:400]
    r["seconds"] = round(time.time() - t0, 1)
    with LOG.open("a", encoding="utf-8") as f:
        f.write(json.dumps({"label": label, "model": tag, "effort": effort, "seed": seed, "max_tokens": max_tokens,
                            "prompt_chars": len(prompt), "seconds": r["seconds"], "finish": r["finish"], "usage": r["usage"],
                            "timings": r.get("timings"), "reply_words": len(r["text"].split()),
                            "reasoning_words": len(r["reasoning"].split()), "error": r["error"]}) + "\n")
    return r


def save(r, out):
    out = pathlib.Path(out); out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(r["text"] + "\n", encoding="utf-8")
    if r["reasoning"]:
        out.with_name(out.name + ".reasoning.txt").write_text(r["reasoning"] + "\n", encoding="utf-8")


PROBE = ("A shop sells pencils at 3 for 40 cents and pens at 2 for 90 cents. Dana buys 9 pencils and 4 pens and pays with a "
         "five-dollar bill. How much change does Dana get? Give the amount on the last line in the form `Change: $x.xx`.")

if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("model"); ap.add_argument("probe", nargs="?")
    ap.add_argument("--prompt"); ap.add_argument("--out"); ap.add_argument("--effort", default="high")
    ap.add_argument("--seed", type=int, default=1); ap.add_argument("--max-tokens", type=int, default=12000)
    ap.add_argument("--label", default="")
    a = ap.parse_args()
    if a.probe:
        ok = True
        for effort in MODELS[a.model]["efforts"]:
            r = call(a.model, PROBE, effort=effort, seed=1, max_tokens=8000, label=f"probe-{effort}")
            right = "$2.00" in r["text"]            # 9 pencils = $1.20, 4 pens = $1.80, change = $2.00
            ok = ok and right and not r["error"]
            print(f"{effort:6s} {r['seconds']:7.1f}s finish={r['finish']} reasoning_words={len(r['reasoning'].split()):5d} "
                  f"reply_words={len(r['text'].split()):4d} right={right} error={r['error']}")
        print("probe passed" if ok else "PROBE FAILED: read calls.jsonl and the server log before going on")
        sys.exit(0 if ok else 1)
    r = call(a.model, pathlib.Path(a.prompt).read_text(encoding="utf-8"), a.effort, a.seed, a.max_tokens, a.label)
    save(r, a.out)
    print(f"{a.label or a.out}: {r['seconds']}s finish={r['finish']} words={len(r['text'].split())} error={r['error']}")
