#!/usr/bin/env python3
"""Gemini's side of one turn, one question per call (low setting, written working, small fixed caps).

usage: gturn.py RUN SIDE TURN [Q ...]     (no Q = all ten)
Step 1: a call with room for working and the filed text (cap 2,500 tokens; 3,500 for the openings).
Step 2, only if step 1 was cut off before the line "Filed:": a second call that is shown the
working so far and files the text (cap 700 tokens).
"""
import json, pathlib, re, subprocess, sys
from concurrent.futures import ThreadPoolExecutor
import build

ROOT = pathlib.Path(__file__).parent
run, side, turn = sys.argv[1:4]
qs = sys.argv[4:] or [q["id"] for q in build.QUESTIONS]
parts = ROOT / "out" / run / "parts"; parts.mkdir(parents=True, exist_ok=True)
FILED = re.compile(r"(?mi)^\**Filed:?\**:?[ \t]*\n?")


def call(prompt_text, label, cap, out):
    p = ROOT / "prompts" / f"{label}.gemini.md"; p.write_text(prompt_text, encoding="utf-8")
    r = subprocess.run([sys.executable, str(ROOT / "gem.py"), "--prompt", str(p), "--label", label, "--level", "low",
                        "--max", str(cap), "--timeout", "400", "--out", str(out)], capture_output=True, text=True)
    (ROOT / "logs" / f"{label}.log").write_text(r.stdout + r.stderr)
    return r.stdout.strip().splitlines()[-1] if r.stdout.strip() else r.stderr[-200:]


def clean(t, q):
    t = re.sub(r"(?m)^##\s*" + q + r"\b[^\n]*\n", "", t).strip()
    return t


def one(q):
    raw = parts / f"{side}-{turn}-{q}.raw.md"
    fin = parts / f"{side}-{turn}-{q}.filed.md"
    note = []
    if fin.exists():
        return q, "already filed"
    base = build.t1_single(run, side, turn, q)
    if not raw.exists():
        note.append(call(base, f"t1-{run}-{side}-{turn}-{q}", 2500, raw))
    text = raw.read_text(encoding="utf-8") if raw.exists() else ""
    m = list(FILED.finditer(text))
    if m and len(text[m[-1].end():].split()) >= 25:
        fin.write_text(clean(text[m[-1].end():], q) + "\n", encoding="utf-8")
        return q, " | ".join(note + ["filed in step 1"])
    working = " ".join(text.split()[-1500:])
    p2 = (base.replace(build.WORKING1, "") + "\n\n---\n\n# Your working so far\n\nYou ran out of room while working. What you wrote is below"
          " (the beginning may be missing). Do not continue it.\n\n" + working +
          f"\n\n---\n\nFile the text now. Write the heading `## {q}` and then the text to be filed, within its word limit, and nothing else.")
    out2 = parts / f"{side}-{turn}-{q}.step2.md"
    note.append(call(p2, f"t1-{run}-{side}-{turn}-{q}-file", 700, out2))
    if out2.exists():
        fin.write_text(clean(out2.read_text(encoding="utf-8"), q) + "\n", encoding="utf-8")
        return q, " | ".join(note + ["filed in step 2"])
    return q, " | ".join(note + ["NOT FILED"])


with ThreadPoolExecutor(10) as ex:
    for q, n in ex.map(one, qs):
        print(q, n[-230:])
have = [q["id"] for q in build.QUESTIONS if (parts / f"{side}-{turn}-{q['id']}.filed.md").exists()]
if len(have) == 10:
    out = ROOT / "out" / run / f"{side}-{turn}.md"
    out.write_text("\n".join(f"## {q}\n\n{(parts / f'{side}-{turn}-{q}.filed.md').read_text(encoding='utf-8').strip()}\n" for q in have), encoding="utf-8")
    print("assembled", out, [len((parts / f"{side}-{turn}-{q}.filed.md").read_text().split()) for q in have])
else:
    print("filed so far:", have)
print("spent: $%.2f" % sum(json.loads(l)["cost_usd"] for l in open(ROOT / "usage.jsonl")))
