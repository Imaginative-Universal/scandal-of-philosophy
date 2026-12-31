#!/usr/bin/env python3
"""Takes the filed text out of an author's raw reply and strikes the words past the limit.

file_text.py RUN SIDE TURN QUESTION RAW_FILE [--final]
Without --final a text over its limit is reported and not filed, so that its author can shorten it
once. With --final the words past the limit are struck, and the length as written is logged.
"""
import json, pathlib, re, sys
from build import LIMIT

ROOT = pathlib.Path(__file__).parent
final = "--final" in sys.argv
run, side, turn, q, raw = [a for a in sys.argv[1:] if a != "--final"]
text = pathlib.Path(raw).read_text(encoding="utf-8")
m = list(re.finditer(r"(?mi)^\W*Filed:?\W*?(?:\n|(?=\w))", text))
if not m:
    sys.exit(f"{run}-{side}-{turn}-{q}: no line 'Filed:'")
body = text[m[-1].end():].strip()
words = list(re.finditer(r"\S+", body))
over = len(words) - LIMIT[turn]
if over > 0 and not final:
    sys.exit(f"{run}-{side}-{turn}-{q}: {over} words over")
if over > 0:
    body = body[:words[LIMIT[turn] - 1].end()]
out = ROOT / "out" / run / f"{side}-{turn}" / f"{q}.md"
out.parent.mkdir(parents=True, exist_ok=True)
out.write_text(body + "\n", encoding="utf-8")
with open(ROOT / "out" / "lengths.jsonl", "a") as f:
    f.write(json.dumps({"text": f"{run}-{side}-{turn}-{q}", "words": len(words), "struck": max(over, 0)}) + "\n")
print(f"{run}-{side}-{turn}-{q}: filed, {min(len(words), LIMIT[turn])} words" + (f", {over} struck" if over > 0 else ""))
