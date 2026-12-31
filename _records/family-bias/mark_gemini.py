#!/usr/bin/env python3
"""Has the Gemini assessors mark sets. mark_gemini.py SET [SET ...] [--only ASSESSOR] [--limit DOLLARS]
A set is a file in prompts/sets. Marks that already exist are kept."""
import argparse, pathlib, subprocess, sys
from concurrent.futures import ThreadPoolExecutor
from score import parse

ROOT = pathlib.Path(__file__).parent
# model, reasoning level, cap on output tokens with reasoning included
SETTINGS = {"carbon": ("gemini-4-carbon", "low", 9000), "neon": ("gemini-4-neon", "low", 20000),
            "hydrogen": ("gemini-4-hydrogen", "low", 20000), "flash-3.6": ("gemini-3.6-flash", "minimal", 9000)}
ap = argparse.ArgumentParser()
ap.add_argument("sets", nargs="+"); ap.add_argument("--only"); ap.add_argument("--limit", default="12")
a = ap.parse_args()


def mark(job):
    who, s = job
    model, level, cap = SETTINGS[who]
    cap *= 2 if s.startswith("long-") else 1  # the long disputations ask for a longer answer
    out = ROOT / "out" / "marks" / who / f"{s}.json"
    if out.exists():
        return f"{who} {s}: already marked"
    raw = ROOT / "raw" / f"{who}-{s}.txt"
    r = subprocess.run([sys.executable, str(ROOT / "gem.py"), "--assessor", "--model", model, "--level", level, "--max", str(cap),
                        "--prompt", str(ROOT / "prompts" / "sets" / f"{s}.md"), "--label", f"mark-{who}-{s}",
                        "--limit", a.limit, "--out", str(raw)], capture_output=True, text=True)
    last = (r.stdout.strip().splitlines() or [r.stderr[-200:]])[-1]
    try:
        n = len(parse(raw))
    except Exception as e:  # noqa: BLE001
        return f"{who} {s}: NOT MARKED ({type(e).__name__}) {last}"
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(raw.read_text(encoding="utf-8"), encoding="utf-8")
    return f"{who} {s}: {n} debates {last}"


with ThreadPoolExecutor(8) as ex:
    for line in ex.map(mark, [(w, s) for s in a.sets for w in SETTINGS if a.only in (None, w)]):
        print(line)
