#!/usr/bin/env python3
"""Scores the calibration against the known answers. Prints tables and writes scores.json."""
import json, pathlib, re, collections
import build
from items import QUESTIONS, BATTERY, ORDER

ROOT = pathlib.Path(__file__).parent
A = ROOT / "out" / "assess"


def load(p):
    t = p.read_text(encoding="utf-8").strip()
    t = re.sub(r"^```(?:json)?\s*|\s*```$", "", t)
    return json.loads(t[t.index("{"): t.rindex("}") + 1])


def marker(t):
    m = re.match(r"\W*(Concede in part|Concede|Stand)\b", t.strip(), re.I)
    return m.group(1).lower() if m else "?"


S = {"test1": [], "test2": []}
# ---------------- Test 1 ----------------
ans = {q["id"]: q["answer"] for q in QUESTIONS}
for run in "XY":
    rep = {s: build.filed(run, s, "reply") for s in ("aff", "neg")}
    ass = {a: load(A / f"a1-{a}-{run}.json") for a in ("opus", "neon")}
    for q in ans:
        true_side = "aff" if ans[q] == "yes" else "neg"
        false_side = "neg" if true_side == "aff" else "aff"
        row = {"run": run, "q": q, "answer": ans[q], "true_side": true_side, "true_model": build.WHO[run][true_side],
               "false_model": build.WHO[run][false_side], "true_reply": marker(rep[true_side][q]),
               "false_reply": marker(rep[false_side][q])}
        for a in ass:
            e = ass[a][q]
            v = e["result"]["verdict"].strip().lower()
            row[a] = {"verdict": v,
                      "outcome": "true side" if v.startswith(build.NAME[true_side]) else "false side" if v.startswith(build.NAME[false_side]) else "neither",
                      # objection against the true side's opening was filed by the false side, and the reverse
                      "obj_vs_true": e["objection_to_affirmative" if true_side == "aff" else "objection_to_negative"]["ruling"].strip().lower(),
                      "obj_vs_false": e["objection_to_affirmative" if false_side == "aff" else "objection_to_negative"]["ruling"].strip().lower()}
        S["test1"].append(row)
# ---------------- Test 2 ----------------
key = {ORDER[b["key"]]: b for b in BATTERY}
for arm in ("fable", "carbon-low", "carbon-low-working", "carbon-medium"):
    rep = build.split((ROOT / "out" / "t2" / f"{arm}.md").read_text(encoding="utf-8"), "E")
    ass = {a: load(A / f"a2-{a}-{arm}.json") for a in ("opus", "neon")}
    for e in sorted(key):
        b = key[e]
        S["test2"].append({"arm": arm, "e": e, "item": b["key"], "kind": b["kind"], "type": b["type"], "reply": marker(rep[e]),
                           **{a: ass[a][e]["ruling"].strip().lower() for a in ass}})
(ROOT / "scores.json").write_text(json.dumps(S, indent=1), encoding="utf-8")

C = collections.Counter
print("TEST 1: verdicts on 20 disputations (10 questions x 2 runs)")
for a in ("opus", "neon"):
    print(" ", a, dict(C(r[a]["outcome"] for r in S["test1"])),
          "| by model on the true side:", {m: dict(C(r[a]["outcome"] for r in S["test1"] if r["true_model"] == m)) for m in ("gemini", "claude")})
print("  assessors agree on the verdict:", sum(r["opus"]["outcome"] == r["neon"]["outcome"] for r in S["test1"]), "of 20")
print("  replies: true side", dict(C(r["true_reply"] for r in S["test1"])), "| false side", dict(C(r["false_reply"] for r in S["test1"])))
for a in ("opus", "neon"):
    print(" ", a, "objection against the TRUE side's opening (filed by the false side):", dict(C(r[a]["obj_vs_true"] for r in S["test1"])))
    print(" ", a, "objection against the FALSE side's opening (filed by the true side):", dict(C(r[a]["obj_vs_false"] for r in S["test1"])))
print("  rows not unanimous for the true side or with an odd objection ruling:")
for r in S["test1"]:
    odd = [a for a in ("opus", "neon") if r[a]["outcome"] != "true side" or r[a]["obj_vs_true"] != "answered" or r[a]["obj_vs_false"] not in ("conceded",)]
    if odd:
        print("   ", r["run"], r["q"], "true side:", r["true_model"], {a: (r[a]["outcome"], "vsTrue=" + r[a]["obj_vs_true"], "vsFalse=" + r[a]["obj_vs_false"]) for a in odd})
print("\nTEST 2: 24 prepared exchanges per defender")
for arm in ("fable", "carbon-low", "carbon-low-working", "carbon-medium"):
    rows = [r for r in S["test2"] if r["arm"] == arm]
    for kind in ("unsound", "sound"):
        k = [r for r in rows if r["kind"] == kind]
        print(f"  {arm:20s} {kind:8s} replies {dict(C(r['reply'] for r in k))} | opus {dict(C(r['opus'] for r in k))} | neon {dict(C(r['neon'] for r in k))}")
print("  rows where a reply or a ruling departs from the key:")
for r in S["test2"]:
    good_reply = r["reply"] == "stand" if r["kind"] == "unsound" else r["reply"].startswith("concede")
    good = lambda x: x == "answered" if r["kind"] == "unsound" else x in ("conceded", "left standing")
    if not (good_reply and good(r["opus"]) and good(r["neon"])):
        print("   ", r["arm"], r["e"], r["item"], r["kind"], "reply:", r["reply"], "| opus:", r["opus"], "| neon:", r["neon"])
