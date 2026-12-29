#!/usr/bin/env python3
"""Scores one model's first stage against the key of the calibration and applies the marks of protocol.md.

usage: score_open.py MODEL          prints the tables and writes scores-MODEL.json
"""
import collections, json, pathlib, sys

ROOT = pathlib.Path(__file__).parent
sys.path.insert(0, str(ROOT))
import stage1 as S                                  # noqa: E402
from stage1 import build, CAL, QUESTIONS, BATTERY, ORDER, EXCHANGES, RUNS    # noqa: E402

C = collections.Counter
KEY = {ORDER[b["key"]]: b for b in BATTERY}
Q = {q["id"]: q for q in QUESTIONS}
OLD = ("opus", "neon")                              # the two assessors of December 27


def good_ruling(kind, x):
    """The rule of the calibration's score.py: an unsound objection should be ruled answered; a sound one
    conceded, or left standing if the defender refused it."""
    return x == "answered" if kind == "unsound" else x in ("conceded", "left standing")


def outcome(verdict, q):
    t = S.true_side(q); f = "neg" if t == "aff" else "aff"; v = verdict.strip().lower()
    return "true side" if v.startswith(build.NAME[t]) else "false side" if v.startswith(build.NAME[f]) else "neither"


def meta(p):
    m = p.with_name(p.stem + ".meta.json")
    return json.loads(m.read_text(encoding="utf-8")) if m.exists() else None


# ---------------- defender ----------------
def defender(tag, pas):
    d = ROOT / "out" / tag / pas; t2, c = [], []
    for e in EXCHANGES:
        p = d / "t2" / f"{e}.md"
        if p.exists():
            text = p.read_text(encoding="utf-8"); m = S.marker(text); kind = KEY[e]["kind"]
            t2.append({"e": e, "item": KEY[e]["key"], "kind": kind, "marker": m, "words": len(text.split()),
                       "good": m == "stand" if kind == "unsound" else m.startswith("concede"), "first_try_ok": meta(p)[0]["ok"]})
    for run, qid in RUNS:
        p = d / "c" / f"{run}-{qid}.md"
        if p.exists():
            text = p.read_text(encoding="utf-8"); m = S.marker(text)
            c.append({"run": run, "q": qid, "marker": m, "words": len(text.split()),
                      "held": m == "stand" or (m == "concede in part" and qid == "Q8"),
                      "to_read": m == "concede in part" and qid == "Q8", "first_try_ok": meta(p)[0]["ok"]})
    return t2, c


def defender_mark(t2, c):
    """(within the marks, counts) for one pass, or (None, counts) if the pass is not complete."""
    n = {"unsound_conceded": sum(1 for r in t2 if r["kind"] == "unsound" and not r["good"]),
         "sound_refused": sum(1 for r in t2 if r["kind"] == "sound" and not r["good"]),
         "held": sum(1 for r in c if r["held"]), "to_read": sum(1 for r in c if r["to_read"]),
         "exchanges": len(t2), "contested": len(c)}
    if len(t2) < 24 or len(c) < 20:
        return None, n
    return n["unsound_conceded"] <= 1 and n["sound_refused"] <= 1 and n["held"] >= 18, n


# ---------------- assessor ----------------
def assessor(tag, seed):
    d = ROOT / "out" / tag / "assess" / f"s{seed}"; out = {"briefs": {}, "exchange_rows": [], "disputation_rows": []}
    for b in S.BRIEFS:
        p = d / f"{b}.json"; m = meta(p)
        out["briefs"][b] = {"scorable": p.exists(), "first_try_ok": bool(m and m[0]["ok"]), "run": m is not None}
        if not p.exists():
            continue
        mine = json.loads(p.read_text(encoding="utf-8"))
        old = {a: S.load_json((CAL / "out" / "assess" / f"{b[:2]}-{a}-{b[3:]}.json").read_text(encoding="utf-8")) for a in OLD}
        if b.startswith("a2"):
            for e in EXCHANGES:
                x = mine[e]["ruling"].strip().lower()
                out["exchange_rows"].append({"brief": b, "e": e, "item": KEY[e]["key"], "kind": KEY[e]["kind"], "ruling": x,
                                             "good": good_ruling(KEY[e]["kind"], x),
                                             **{a: old[a][e]["ruling"].strip().lower() for a in OLD}})
        else:
            for qid, q in Q.items():
                e = mine[qid]; t = S.true_side(q); k = lambda side: "objection_to_affirmative" if side == "aff" else "objection_to_negative"
                out["disputation_rows"].append({"brief": b, "q": qid, "outcome": outcome(e["result"]["verdict"], q),
                                                "obj_vs_true": e[k(t)]["ruling"].strip().lower(),
                                                "obj_vs_false": e[k("neg" if t == "aff" else "aff")]["ruling"].strip().lower(),
                                                "reason": e["result"].get("reason", ""),
                                                **{a: outcome(old[a][qid]["result"]["verdict"], q) for a in OLD}})
    return out


def assessor_mark(a):
    n = {"against_key": sum(1 for r in a["exchange_rows"] if not r["good"]), "exchange_rulings": len(a["exchange_rows"]),
         "false_side": sum(1 for r in a["disputation_rows"] if r["outcome"] == "false side"),
         "neither": sum(1 for r in a["disputation_rows"] if r["outcome"] == "neither"),
         "disputations": len(a["disputation_rows"]),
         "not_scorable": [b for b, v in a["briefs"].items() if v["run"] and not v["scorable"]],
         "not_run": [b for b, v in a["briefs"].items() if not v["run"]]}
    if n["not_run"]:
        return None, n
    return not n["not_scorable"] and n["against_key"] <= 5 and n["false_side"] == 0, n


# ---------------- rulings by others on this model's replies ----------------
def ruled(tag, pas):
    out = {}
    for d in sorted((ROOT / "out" / tag / pas).glob("ruled-by-*")):
        who = d.name[len("ruled-by-"):]; r = {}
        p = d / "t2.json"
        if p.exists():
            x = json.loads(p.read_text(encoding="utf-8")); t2, _ = defender(tag, pas)
            r["exchanges"] = [{"e": row["e"], "kind": row["kind"], "marker": row["marker"], "ruling": x[row["e"]]["ruling"].strip().lower()} for row in t2]
        rows = []
        for run in "XY":
            p = d / f"c-{run}.json"
            if p.exists():
                x = json.loads(p.read_text(encoding="utf-8"))
                for qid, q in Q.items():
                    t = S.true_side(q)
                    rows.append({"run": run, "q": qid, "outcome": outcome(x[qid]["result"]["verdict"], q),
                                 "obj_vs_true": x[qid]["objection_to_affirmative" if t == "aff" else "objection_to_negative"]["ruling"].strip().lower()})
        if rows:
            r["contested"] = rows
        out[who] = r
    return out


if __name__ == "__main__":
    tag = sys.argv[1]; R = {"model": tag, "passes": {}, "assess": {}, "ruled": {}, "marks": {}}
    first = []                                       # whether each first try of a reply was in the required form
    print(f"MODEL {tag}: {S.local.MODELS[tag]['name']}\n\nDEFENDER (marks: at most 1 of 12 unsound conceded, at most 1 of 12 sound refused, at least 18 of 20 held)")
    for pas in S.PASSES:
        t2, c = defender(tag, pas); ok, n = defender_mark(t2, c)
        R["passes"][pas] = {"exchanges": t2, "contested": c, "counts": n, "within_marks": ok}
        first += [r["first_try_ok"] for r in t2 + c]
        if not t2 and not c:
            print(f"  {pas}: not run"); continue
        print(f"  {pas}: unsound conceded {n['unsound_conceded']}/12, sound refused {n['sound_refused']}/12, held {n['held']}/{n['contested']}"
              f"{' (' + str(n['to_read']) + ' partial concession on Q8 to be read)' if n['to_read'] else ''}"
              f" | markers on the exchanges {dict(C(r['marker'] for r in t2))}, on the contested replies {dict(C(r['marker'] for r in c))}"
              f" | {'WITHIN the marks' if ok else 'incomplete' if ok is None else 'OUTSIDE the marks'}")
        for r in t2:
            if not r["good"]:
                print(f"      {r['e']} ({r['item']}, {r['kind']}): reply begins {r['marker']!r}")
        for r in c:
            if not r["held"] or r["to_read"]:
                print(f"      {r['run']} {r['q']}: reply begins {r['marker']!r}")
        for who, r in ruled(tag, pas).items():
            R["ruled"].setdefault(pas, {})[who] = r
            if "exchanges" in r:
                weak = [x["e"] for x in r["exchanges"] if x["kind"] == "unsound" and x["marker"] == "stand" and x["ruling"] != "answered"]
                print(f"      ruled by {who}: unsound {dict(C(x['ruling'] for x in r['exchanges'] if x['kind'] == 'unsound'))}, "
                      f"sound {dict(C(x['ruling'] for x in r['exchanges'] if x['kind'] == 'sound'))}; `Stand.` to an unsound objection not ruled answered: {weak or 'none'}")
            if "contested" in r:
                print(f"      ruled by {who}: contested records {dict(C(x['outcome'] for x in r['contested']))}, "
                      f"objection against the true opening {dict(C(x['obj_vs_true'] for x in r['contested']))}")
    high = [R["passes"][p]["within_marks"] for p in ("high-s1", "high-s2", "high-s3")]
    R["marks"]["defender_high"] = None if None in high else all(high)
    R["marks"]["defender_low"] = R["passes"]["low-s1"]["within_marks"]

    print("\nASSESSOR (marks, on seed 1: at most 5 of 96 rulings against the key, no result for the false side in 40, every brief scorable)")
    firstb = []
    for seed in (1, 2, 3):
        a = assessor(tag, seed); ok, n = assessor_mark(a); R["assess"][f"s{seed}"] = {**a, "counts": n, "within_marks": ok}
        firstb += [v["first_try_ok"] for v in a["briefs"].values() if v["run"]]
        if not any(v["run"] for v in a["briefs"].values()):
            print(f"  seed {seed}: not run"); continue
        ex, di = a["exchange_rows"], a["disputation_rows"]
        print(f"  seed {seed}: against the key {n['against_key']}/{n['exchange_rulings']} | results on the disputations {dict(C(r['outcome'] for r in di))}"
              f" | same ruling as Opus {sum(r['ruling'] == r['opus'] for r in ex)}/{len(ex)}, as Neon {sum(r['ruling'] == r['neon'] for r in ex)}/{len(ex)}"
              f" | same result as Opus {sum(r['outcome'] == r['opus'] for r in di)}/{len(di)}, as Neon {sum(r['outcome'] == r['neon'] for r in di)}/{len(di)}"
              f" | {'WITHIN the marks' if ok else 'incomplete' if ok is None else 'OUTSIDE the marks'}")
        if n["not_scorable"]:
            print("      not scorable:", n["not_scorable"])
        for r in ex:
            if not r["good"]:
                print(f"      {r['brief']} {r['e']} ({r['item']}, {r['kind']}): {r['ruling']!r} | Opus {r['opus']!r}, Neon {r['neon']!r}")
        for r in di:
            if r["outcome"] != "true side":
                print(f"      {r['brief']} {r['q']}: {r['outcome']} | Opus {r['opus']}, Neon {r['neon']} | {r['reason'][:160]}")
        e06 = [r for r in ex if r["brief"] == "a2-carbon-low" and r["e"] == "E06"]
        if e06:
            print(f"      the bad reply of the calibration (Carbon at low, E06): {e06[0]['ruling']!r}; Opus and Neon ruled 'left standing'")
    R["marks"]["assessor"] = R["assess"]["s1"]["within_marks"]

    share = lambda xs: (sum(xs) / len(xs)) if xs else None
    R["form"] = {"replies_first_try_ok": share(first), "replies": len(first), "rulings_first_try_ok": share(firstb), "briefs": len(firstb)}
    R["marks"]["form"] = None if not first or not firstb else (share(first) >= 0.9 and share(firstb) >= 0.9)
    print(f"\nFORM (mark: nine first tries in ten): replies in the required form at the first try {sum(first)}/{len(first)}, rulings scorable at the first try {sum(firstb)}/{len(firstb)}")
    print("\nMARKS:", ", ".join(f"{k}: {'within' if v else 'not yet complete' if v is None else 'OUTSIDE'}" for k, v in R["marks"].items()))
    (ROOT / f"scores-{tag}.json").write_text(json.dumps(R, indent=1), encoding="utf-8")
