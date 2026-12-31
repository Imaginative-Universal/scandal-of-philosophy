#!/usr/bin/env python3
"""Has Gemini 4 Carbon write its texts for one turn. write_gemini.py TURN [QUESTION ...]
Carbon is the affirmative in X and the negative in Y. A text over its limit goes back once."""
import pathlib, subprocess, sys
from concurrent.futures import ThreadPoolExecutor
import build
from questions import QUESTIONS

ROOT = pathlib.Path(__file__).parent
turn, only = sys.argv[1], set(sys.argv[2:])
CAP = 2500


def gem(prompt, label, out):
    r = subprocess.run([sys.executable, str(ROOT / "gem.py"), "--prompt", str(prompt), "--label", label, "--level", "low",
                        "--max", str(CAP), "--limit", "12", "--out", str(out)], capture_output=True, text=True)
    return (r.stdout.strip().splitlines() or [r.stderr[-200:]])[-1]


def take(run, side, q, raw, *flags):
    r = subprocess.run([sys.executable, str(ROOT / "file_text.py"), run, side, turn, q, str(raw), *flags], capture_output=True, text=True)
    return r.returncode == 0, (r.stdout + r.stderr).strip()


def write(job):
    run, side, q = job
    if (ROOT / "out" / run / f"{side}-{turn}" / f"{q['id']}.md").exists():
        return f"{run}-{side}-{turn}-{q['id']}: already filed"
    name = f"{run}-{side}-{turn}-{q['id']}"
    prompt = ROOT / "prompts" / "turn" / f"{name}.md"
    prompt.write_text(build.turn_prompt(run, side, turn, q), encoding="utf-8")
    raw = ROOT / "raw" / f"{name}.txt"
    note = gem(prompt, name, raw)
    if not raw.exists():
        return f"{name}: NO TEXT {note}"
    ok, msg = take(run, side, q["id"], raw)
    if not ok and "words over" in msg:
        again = ROOT / "raw" / f"{name}-again.md"
        again.write_text(prompt.read_text(encoding="utf-8") + "\n---\n\n# Your first answer\n\n" + raw.read_text(encoding="utf-8") +
                         f"\n---\n\nThe filed text is over its limit of {build.LIMIT[turn]} words ({msg.split(': ')[1]}). Shorten it, keep its argument, "
                         "and answer again in the same form.\n", encoding="utf-8")
        raw2 = ROOT / "raw" / f"{name}-2.txt"
        gem(again, name + "-again", raw2)
        ok, msg2 = take(run, side, q["id"], raw2 if raw2.exists() else raw, "--final")
        msg = f"{msg}, returned; {msg2}"
    return msg if ok else f"{name}: NOT FILED {msg} {note}"


jobs = [(r, s, q) for r, s in (("X", "aff"), ("Y", "neg")) for q in QUESTIONS if not only or q["id"] in only]
with ThreadPoolExecutor(8) as ex:
    for line in ex.map(write, jobs):
        print(line)
