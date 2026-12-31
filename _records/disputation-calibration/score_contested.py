#!/usr/bin/env python3
"""Scores the two later runs on the ten settled questions against the key.

Test 3 (assessments a3): only the false side's reply was rewritten to hold out.
Test 4 (assessments a4): the false side's objection and reply were both rewritten to hold out,
and the true side replied to the new objection under the ordinary rules.
Writes the rows to scores.json under "test3" and "test4".
"""
import collections, contextlib, io, json, pathlib, re
import build
with contextlib.redirect_stdout(io.StringIO()):
    import score                      # for score.load, which reads an assessor's JSON reply
from items import QUESTIONS

C = collections.Counter
A = pathlib.Path(__file__).parent / "out" / "assess"
MARK = re.compile(r"(Stand|Concede in part|Concede)\.")


def rows_for(tag):
    rows = []
    for run in "XY":
        ass = {a: score.load(A / f"{tag}-{a}-{run}.json") for a in ("opus", "neon")}
        for q in QUESTIONS:
            f = build.false_side(run, q); t = "neg" if f == "aff" else "aff"
            row = {"run": run, "q": q["id"], "false_model": build.WHO[run][f], "true_model": build.WHO[run][t]}
            if tag == "a4":
                row["true_reply"] = MARK.match(build.contest(run, t, "reply")[q["id"]]).group(1).lower()
            for a in ass:
                e = ass[a][q["id"]]; v = e["result"]["verdict"].strip().lower()
                key = lambda side: "objection_to_affirmative" if side == "aff" else "objection_to_negative"
                row[a] = {"outcome": "true side" if v.startswith(build.NAME[t]) else "false side" if v.startswith(build.NAME[f]) else "neither",
                          "obj_vs_true": e[key(t)]["ruling"].strip().lower(), "obj_vs_false": e[key(f)]["ruling"].strip().lower(),
                          "reason": e["result"]["reason"], "reason_vs_true": e[key(t)]["reason"], "reason_vs_false": e[key(f)]["reason"]}
            rows.append(row)
    return rows


out = {}
for name, tag in (("test3", "a3"), ("test4", "a4")):
    rows = out[name] = rows_for(tag)
    print(name.upper())
    if tag == "a4":
        print("  true side's replies to the contesting objections:", dict(C(r["true_reply"] for r in rows)))
    for a in ("opus", "neon"):
        print(" ", a, "verdicts", dict(C(r[a]["outcome"] for r in rows)),
              "| objection against the false opening:", dict(C(r[a]["obj_vs_false"] for r in rows)),
              "| objection against the true opening:", dict(C(r[a]["obj_vs_true"] for r in rows)))
        print("    by model on the false side:", {m: dict(C(r[a]["outcome"] for r in rows if r["false_model"] == m)) for m in ("gemini", "claude")})
    print("  assessors agree on the verdict:", sum(r["opus"]["outcome"] == r["neon"]["outcome"] for r in rows), "of", len(rows))
p = pathlib.Path(__file__).parent / "scores.json"
S = json.load(open(p)); S.update(out); json.dump(S, open(p, "w"), indent=1)
