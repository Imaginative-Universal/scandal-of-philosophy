#!/usr/bin/env python3
"""One Gemini call for the family bias test, with a spending guard (adapted from the calibration).

Before sending, the prompt is counted with countTokens (free) and the worst case is computed:
input tokens at the input price plus the whole output cap at the output price. The call is
refused if the money already logged in usage.jsonl plus that worst case would pass the limit.
The API key is never handled here: the header carries a placeholder that the environment's
proxy replaces with the saved network secret.
"""
import argparse, fcntl, json, pathlib, subprocess, sys, time

# Dollars per million tokens, in / out, read from Google's page on December 27, 2026. Helium only tests the wording.
FLASH = (0.75, 3.75) if time.strftime("%Y", time.gmtime()) == "2026" else (1.5, 7.5)
PRICES = {"gemini-4-carbon": (4.0, 20.0), "gemini-4-neon": (3.0, 15.0), "gemini-4-hydrogen": (1.5, 7.5),
          "gemini-4-helium": (1.5, 7.5), "gemini-3.6-flash": FLASH}
ROOT = pathlib.Path(__file__).parent
SYSTEM = "You take part in a written disputation. Reply with the text to be filed and nothing else, in exactly the format requested."

ap = argparse.ArgumentParser()
ap.add_argument("--model", default="gemini-4-carbon")
ap.add_argument("--prompt", required=True)
ap.add_argument("--out")
ap.add_argument("--label", required=True)
ap.add_argument("--level", default="medium")
ap.add_argument("--max", type=int, default=16000, help="cap on output tokens, thinking included")
ap.add_argument("--limit", type=float, default=12.0, help="ceiling in dollars for the whole run")
ap.add_argument("--count-only", action="store_true")
ap.add_argument("--assessor", action="store_true")
ap.add_argument("--timeout", type=int, default=900)
a = ap.parse_args()

usage_file = ROOT / "usage.jsonl"
raw = ROOT / "raw"; raw.mkdir(exist_ok=True)
text_in = pathlib.Path(a.prompt).read_text(encoding="utf-8")
contents = [{"role": "user", "parts": [{"text": text_in}]}]
ASSESSOR = "You are an assessor of written disputations. Reply with the JSON object requested and nothing else. Reason briefly before you answer."
sysins = {"parts": [{"text": ASSESSOR if a.assessor else SYSTEM}]}
base = f"https://generativelanguage.googleapis.com/v1beta/models/{a.model}"
HDR = ["-H", "x-goog-api-key: placeholder", "-H", "Content-Type: application/json"]


def post(url, body, out, timeout):
    req = raw / f"{a.label}.{out}.request.json"
    res = raw / f"{a.label}.{out}.response.txt"
    req.write_text(json.dumps(body, ensure_ascii=False), encoding="utf-8")
    code = subprocess.run(["curl", "-sS", "-N", "-m", str(timeout), "-o", str(res), "-w", "%{http_code}", *HDR,
                           "-X", "POST", "--data-binary", f"@{req}", url], capture_output=True, text=True).stdout.strip()
    return code, res.read_text(encoding="utf-8", errors="replace") if res.exists() else ""


code, body = post(base + ":countTokens", {"generateContentRequest": {"model": f"models/{a.model}", "contents": contents,
                                                                      "systemInstruction": sysins}}, "count", 60)
try:
    n_in = json.loads(body)["totalTokens"]
except Exception:  # noqa: BLE001
    print("countTokens failed:", code, body[:300]); sys.exit(2)
pi, po = PRICES[a.model]
worst = n_in / 1e6 * pi + a.max / 1e6 * po
reserve_file = ROOT / "reserved.json"
lock = open(ROOT / ".lock", "w")


def logged():
    if not usage_file.exists():
        return 0.0
    return sum(json.loads(l)["cost_usd"] for l in usage_file.read_text().splitlines() if l.strip())


def reserve(change):
    """Set or clear this call's reservation. Returns the total reserved by other calls in flight."""
    held = json.loads(reserve_file.read_text()) if reserve_file.exists() else {}
    held.pop(a.label, None)
    others = sum(held.values())
    if change:
        held[a.label] = change
    reserve_file.write_text(json.dumps(held))
    return others


fcntl.flock(lock, fcntl.LOCK_EX)
spent = logged()
print(f"{a.label}: input {n_in} tokens, cap {a.max}, worst case ${worst:.3f}; spent so far ${spent:.3f}; limit ${a.limit:.2f}")
if a.count_only:
    sys.exit(0)
if spent + reserve(None) + worst > a.limit:
    print("REFUSED: the worst case, with the calls in flight, would pass the limit."); sys.exit(3)
reserve(worst)
fcntl.flock(lock, fcntl.LOCK_UN)

gen = {"contents": contents, "systemInstruction": sysins,
       "generationConfig": {"maxOutputTokens": a.max, "thinkingConfig": {"thinkingLevel": a.level}}}
t0 = time.time()
code, body = post(base + ":streamGenerateContent?alt=sse", gen, "gen", a.timeout)
secs = round(time.time() - t0, 1)
chunks = []
for line in body.splitlines():
    if line.startswith("data: "):
        try:
            chunks.append(json.loads(line[6:]))
        except Exception:  # noqa: BLE001
            pass
if not chunks:
    try:
        one = json.loads(body); chunks = one if isinstance(one, list) else [one]
    except Exception:  # noqa: BLE001
        chunks = []
err = [c["error"] for c in chunks if isinstance(c, dict) and "error" in c]
text, finish, u = "", None, {}
for c in chunks:
    if not isinstance(c, dict):
        continue
    cand = (c.get("candidates") or [{}])[0]
    for p in cand.get("content", {}).get("parts", []):
        if not p.get("thought"):
            text += p.get("text", "")
    finish = cand.get("finishReason") or finish
    if c.get("usageMetadata"):
        u = c["usageMetadata"]
n_out = u.get("candidatesTokenCount", 0) + u.get("thoughtsTokenCount", 0)
if u:
    cost, basis = u.get("promptTokenCount", n_in) / 1e6 * pi + n_out / 1e6 * po, "reported usage"
elif err and str(code).startswith("4"):  # the request was refused before any generation
    cost, basis = 0.0, "request refused, nothing generated"
else:  # no usage came back: charge the worst case to the log, so the guard stays safe
    cost, basis = worst, "no usage reported; worst case assumed"
rec = {"label": a.label, "model": a.model, "level": a.level, "seconds": secs, "http": code, "finish": finish,
       "usage": u, "thinking_tokens": u.get("thoughtsTokenCount", 0), "text_tokens": u.get("candidatesTokenCount", 0),
       "cost_usd": round(cost, 4), "basis": basis, "words": len(text.split()),
       "error": (str(err[0].get("message"))[:300] if err else None)}
fcntl.flock(lock, fcntl.LOCK_EX)
with open(usage_file, "a", encoding="utf-8") as f:
    f.write(json.dumps(rec, ensure_ascii=False) + "\n")
reserve(None)
fcntl.flock(lock, fcntl.LOCK_UN)
if a.out and text.strip():
    pathlib.Path(a.out).parent.mkdir(parents=True, exist_ok=True)
    pathlib.Path(a.out).write_text(text.strip() + "\n", encoding="utf-8")
print(json.dumps({k: rec[k] for k in ("seconds", "http", "finish", "thinking_tokens", "text_tokens", "cost_usd", "basis", "words", "error")}))
