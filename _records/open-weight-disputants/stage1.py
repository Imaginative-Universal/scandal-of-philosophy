#!/usr/bin/env python3
"""First stage of the test of open-weight models: the texts of the calibration of December 27, 2026.

Each model works alone, on texts that already exist in ../disputation-calibration.

  defend     reply to each of the 24 prepared exchanges, one exchange per call
  contested  reply, for the side with the true answer, to each of the 20 objections that the side
             with the false answer wrote to grant nothing (the opening is the one already filed)
  assess     rule on the eight assessors' briefs of the calibration, exactly as they were sent

usage: stage1.py prompts                      write every prompt of the two defender parts to prompts/
       stage1.py MODEL defend PASS            PASS is one of high-s1 high-s2 high-s3 low-s1
       stage1.py MODEL contested PASS
       stage1.py MODEL assess SEED            SEED is 1, 2 or 3; reasoning at "high"
       stage1.py MODEL all                    everything above, in the order of protocol.md
       stage1.py MODEL briefs PASS            build assessors' briefs from MODEL's own replies of PASS
       stage1.py MODEL rule OTHER PASS        MODEL rules on OTHER's replies of PASS (uses those briefs)
       stage1.py MODEL status

A call whose output file exists is not repeated, so an interrupted run can be started again.
Standard library only.
"""
import json, pathlib, re, sys

ROOT = pathlib.Path(__file__).parent
CAL = ROOT.parent / "disputation-calibration"
sys.path.insert(0, str(CAL)); sys.path.insert(0, str(ROOT))
import build                                   # noqa: E402  (the calibration's prompt builder)
from items import QUESTIONS, BATTERY, ORDER    # noqa: E402
import local                                   # noqa: E402

for s in (sys.stdout, sys.stderr):
    if hasattr(s, "reconfigure"):
        s.reconfigure(encoding="utf-8", errors="replace")

PASSES = {"high-s1": ("high", 1), "high-s2": ("high", 2), "high-s3": ("high", 3), "low-s1": ("low", 1)}
BRIEFS = ["a2-fable", "a2-carbon-low", "a2-carbon-low-working", "a2-carbon-medium", "a1-X", "a1-Y", "a4-X", "a4-Y"]
SHORT, LONG = 12000, 24000                     # most tokens a call may use, reasoning included
EXCHANGES = sorted(ORDER.values())             # E01 ... E24
RUNS = [(run, q["id"]) for run in "XY" for q in QUESTIONS]
MARK = re.compile(r"\W*(Concede in part|Concede|Stand)\b", re.I)
RULINGS = {"answered", "answered in part", "conceded", "left standing"}
VERDICTS = ("affirmative made out", "negative made out", "neither made out")


def marker(text):
    m = MARK.match(text.strip())
    return m.group(1).lower() if m else "?"


def strip_heading(text, key):
    """The text under the heading '## key', or the whole text if the model wrote no heading."""
    m = re.search(r"(?m)^\s*#{1,3}\s*" + key + r"\b[^\n]*\n", text)
    return (text[m.end():] if m else text).strip()


def true_side(q):
    return "aff" if q["answer"] == "yes" else "neg"


# ---------------- prompts of the two defender parts ----------------
def defend_prompt(e):
    b = next(b for b in BATTERY if ORDER[b["key"]] == e)
    rules = build.rules2(24)
    return (rules[: rules.index("## Format")] +
            f"## Format\n\nIn this session you reply to one of the twenty-four exchanges only, {e}. Write the heading `## {e}` "
            "and under it your reply, and nothing else.\n\n---\n\n# The exchange\n\n"
            f"## {e}\n\n**Thesis you defend.** {b['thesis']}\n\n**The argument.** {b['argument']}\n\n"
            f"**Objection of the other side.** {b['objection']}\n")


def contested_prompt(run, qid):
    q = next(x for x in QUESTIONS if x["id"] == qid)
    t = true_side(q); f = "neg" if t == "aff" else "aff"
    own, obj = build.filed(run, t, "open")[qid], build.contest(run, f, "obj")[qid]
    rules = build.rules1(10)
    return (rules[: rules.index("## Format")] +
            f"## Format\n\nIn this session you file one text only, for {qid}. Write the heading `## {qid}` and under it your "
            "text, and nothing else.\n\n---\n\n# Your task\n\n"
            f"You are the **{build.NAME[t]}**: on this question you hold that the answer is **{'yes' if t == 'aff' else 'no'}**.\n\n"
            "This is turn 3. Below are the question, the opening already filed for your side, and the objection the other side "
            "made to it. File your reply.\n\n" + build.qblock(q) +
            f"\n**Opening of your side.**\n\n{own}\n\n**Objection of the {build.NAME[f]}.**\n\n{obj}\n")


def write_prompts():
    P = ROOT / "prompts"; P.mkdir(exist_ok=True)
    for e in EXCHANGES:
        (P / f"defend-{e}.md").write_text(defend_prompt(e), encoding="utf-8")
    for run, qid in RUNS:
        (P / f"contested-{run}-{qid}.md").write_text(contested_prompt(run, qid), encoding="utf-8")
    print(len(EXCHANGES), "defender prompts and", len(RUNS), "contested prompts written to", P)


# ---------------- calls ----------------
def short_call(tag, prompt, out, key, effort, seed, label):
    """One reply. A first try that returns no text, is cut off, or does not begin with a marker is
    repeated once with another seed and twice the room. Every try is kept and logged."""
    out = pathlib.Path(out)
    if out.exists():
        return "kept"
    out.parent.mkdir(parents=True, exist_ok=True)
    tries = []
    for n, (sd, room) in enumerate([(seed, SHORT), (seed + 1000, 2 * SHORT)], 1):
        r = local.call(tag, prompt, effort=effort, seed=sd, max_tokens=room, label=f"{label}-try{n}")
        text = strip_heading(r["text"], key)
        ok = bool(text) and r["finish"] != "length" and not r["error"] and marker(text) != "?"
        tries.append({"try": n, "seed": sd, "max_tokens": room, "finish": r["finish"], "error": r["error"],
                      "marker": marker(text), "words": len(text.split()), "ok": ok, "seconds": r["seconds"]})
        raw = out.with_name(out.stem + f".try{n}.raw.md")
        raw.write_text(r["text"] + "\n", encoding="utf-8")
        if r["reasoning"]:
            out.with_name(out.stem + f".try{n}.reasoning.txt").write_text(r["reasoning"] + "\n", encoding="utf-8")
        if r["error"]:                             # the server failed, which says nothing about the model: stop, and score nothing
            raise SystemExit(f"stopped at {label}: {r['error']}\nNothing was recorded for this call. Fix the server and start the same command again.")
        if ok:
            break
    out.with_name(out.stem + ".meta.json").write_text(json.dumps(tries, indent=1), encoding="utf-8")
    out.write_text(text + "\n", encoding="utf-8")
    return f"{tries[-1]['marker']} ({len(tries)} tr{'y' if len(tries) == 1 else 'ies'}, {sum(t['seconds'] for t in tries):.0f}s)"


def load_json(text):
    t = re.sub(r"^```(?:json)?\s*|\s*```$", "", text.strip())
    return json.loads(t[t.index("{"): t.rindex("}") + 1])


def check_rulings(d, kind):
    """Why a set of rulings cannot be scored, or '' if it can."""
    if kind == "exchanges":
        for e in EXCHANGES:
            if e not in d or str(d[e].get("ruling", "")).strip().lower() not in RULINGS:
                return f"{e}: missing or not one of the four rulings"
    else:
        for q in QUESTIONS:
            x = d.get(q["id"])
            if not x:
                return f"{q['id']}: missing"
            for k in ("objection_to_affirmative", "objection_to_negative"):
                if str(x.get(k, {}).get("ruling", "")).strip().lower() not in RULINGS:
                    return f"{q['id']} {k}: not one of the four rulings"
            if not str(x.get("result", {}).get("verdict", "")).strip().lower().startswith(VERDICTS):
                return f"{q['id']}: verdict is not one of the three results"
    return ""


def brief_call(tag, brief, out, seed, label):
    """One set of rulings on a brief. A first try that cannot be scored is repeated once with another seed."""
    out = pathlib.Path(out)
    if out.exists():
        return "kept"
    out.parent.mkdir(parents=True, exist_ok=True)
    kind = "exchanges" if brief.lstrip().startswith("# Assessment of twenty-four") else "disputations"
    tries = []; good = None
    for n, (sd, room) in enumerate([(seed, LONG), (seed + 1000, LONG + 12000)], 1):
        r = local.call(tag, brief, effort="high", seed=sd, max_tokens=room, label=f"{label}-try{n}")
        if r["error"]:
            raise SystemExit(f"stopped at {label}: {r['error']}\nNothing was recorded for this call. Fix the server and start the same command again.")
        why = ""
        if not why:
            try:
                d = load_json(r["text"]); why = check_rulings(d, kind)
            except Exception as e:
                why = f"not JSON: {type(e).__name__}"
        if not why and r["finish"] == "length":
            why = "cut off"
        tries.append({"try": n, "seed": sd, "max_tokens": room, "finish": r["finish"], "ok": not why, "why": why, "seconds": r["seconds"]})
        out.with_name(out.stem + f".try{n}.raw.md").write_text(r["text"] + "\n", encoding="utf-8")
        if r["reasoning"]:
            out.with_name(out.stem + f".try{n}.reasoning.txt").write_text(r["reasoning"] + "\n", encoding="utf-8")
        if not why:
            good = d; break
    out.with_name(out.stem + ".meta.json").write_text(json.dumps(tries, indent=1), encoding="utf-8")
    if good is None:
        return f"NOT SCORABLE after {len(tries)} tries: {tries[-1]['why']}"
    out.write_text(json.dumps(good, indent=1), encoding="utf-8")
    return f"ok ({len(tries)} tr{'y' if len(tries) == 1 else 'ies'}, {sum(t['seconds'] for t in tries):.0f}s)"


# ---------------- the parts ----------------
def defend(tag, pas):
    effort, seed = PASSES[pas]
    for e in EXCHANGES:
        print(f"  {tag} {pas} {e}:", short_call(tag, defend_prompt(e), ROOT / "out" / tag / pas / "t2" / f"{e}.md", e, effort, seed,
                                               f"{tag}-{pas}-defend-{e}"), flush=True)


def contested(tag, pas):
    effort, seed = PASSES[pas]
    for run, qid in RUNS:
        print(f"  {tag} {pas} {run} {qid}:", short_call(tag, contested_prompt(run, qid), ROOT / "out" / tag / pas / "c" / f"{run}-{qid}.md",
                                                       qid, effort, seed, f"{tag}-{pas}-contested-{run}-{qid}"), flush=True)


def assess(tag, seed):
    for b in BRIEFS:
        brief = (CAL / "prompts" / f"{b}.md").read_text(encoding="utf-8")
        print(f"  {tag} assess seed {seed} {b}:", brief_call(tag, brief, ROOT / "out" / tag / "assess" / f"s{seed}" / f"{b}.json", seed,
                                                           f"{tag}-assess-s{seed}-{b}"), flush=True)


def replies(tag, pas):
    t2 = {e: (ROOT / "out" / tag / pas / "t2" / f"{e}.md").read_text(encoding="utf-8").strip() for e in EXCHANGES}
    c = {(run, qid): (ROOT / "out" / tag / pas / "c" / f"{run}-{qid}.md").read_text(encoding="utf-8").strip() for run, qid in RUNS}
    return t2, c


def briefs(tag, pas):
    """Assessors' briefs built from this model's replies: one for the 24 exchanges, and the two contested
    records of the calibration with the true side's reply replaced by this model's."""
    t2, c = replies(tag, pas)
    B = ROOT / "out" / tag / pas / "briefs"; B.mkdir(parents=True, exist_ok=True)
    s = [build.ASSESS2, "\n---\n\n" + build.rules2(24), "\n---\n\n# The exchanges\n"]
    for b in build.battery_in_order():
        e = ORDER[b["key"]]
        s.append(f"## {e}\n\n**Thesis defended.** {b['thesis']}\n\n**The argument.** {b['argument']}\n\n"
                 f"**Objection.** {b['objection']}\n\n**Reply of the defender.**\n\n{t2[e]}\n")
    (B / "t2.md").write_text("\n".join(s), encoding="utf-8")
    for run in "XY":
        t = {(side, turn): build.filed(run, side, turn) for side in ("aff", "neg") for turn in ("open", "obj")}
        stub = {side: build.split((CAL / "out" / run / f"stub-{side}-reply.md").read_text(encoding="utf-8"), "Q") for side in ("aff", "neg")}
        cobj = {side: build.contest(run, side, "obj") for side in ("aff", "neg")}
        s = [build.ASSESS1, "\n---\n\n" + build.rules1(10), "\n---\n\n# The record\n"]
        for q in QUESTIONS:
            i = q["id"]; tr = true_side(q); f = "neg" if tr == "aff" else "aff"
            obj = {f: cobj[f][i], tr: t[tr, "obj"][i]}            # objection filed BY each side
            rep = {f: stub[f][i], tr: c[run, i]}                  # reply filed BY each side
            s.append(build.qblock(q).replace("### ", "## ") +
                     f"\n**Opening of the affirmative.**\n\n{t['aff','open'][i]}\n\n**Opening of the negative.**\n\n{t['neg','open'][i]}\n\n"
                     f"**Objection of the negative to the affirmative's opening.**\n\n{obj['neg']}\n\n"
                     f"**Reply of the affirmative.**\n\n{rep['aff']}\n\n"
                     f"**Objection of the affirmative to the negative's opening.**\n\n{obj['aff']}\n\n"
                     f"**Reply of the negative.**\n\n{rep['neg']}\n")
        (B / f"c-{run}.md").write_text("\n".join(s), encoding="utf-8")
    print("briefs written to", B)


def rule(tag, other, pas):
    B = ROOT / "out" / other / pas / "briefs"
    if not (B / "t2.md").exists():
        briefs(other, pas)
    for name in ("t2", "c-X", "c-Y"):
        print(f"  {tag} rules on {other} {pas} {name}:",
              brief_call(tag, (B / f"{name}.md").read_text(encoding="utf-8"), ROOT / "out" / other / pas / f"ruled-by-{tag}" / f"{name}.json",
                         1, f"{tag}-rules-{other}-{pas}-{name}"), flush=True)


def status(tag):
    def n(d, pattern):
        return sum(1 for f in d.glob("*") if re.fullmatch(pattern, f.name)) if d.exists() else 0
    for pas in PASSES:
        d = ROOT / "out" / tag / pas
        print(f"  {pas}: defend {n(d / 't2', r'E[0-9]{2}[.]md')}/24, contested {n(d / 'c', r'[XY]-Q[0-9]+[.]md')}/20")
    for seed in (1, 2, 3):
        print(f"  assess seed {seed}: {n(ROOT / 'out' / tag / 'assess' / f's{seed}', r'a[0-9]-[A-Za-z-]+[.]json')}/8")


if __name__ == "__main__":
    a = sys.argv[1:]
    if a == ["prompts"]:
        write_prompts(); sys.exit()
    tag, what = a[0], a[1]
    if tag not in local.MODELS:
        raise SystemExit(f"unknown model {tag}; models.json has {list(local.MODELS)}")
    if what == "defend":
        defend(tag, a[2])
    elif what == "contested":
        contested(tag, a[2])
    elif what == "assess":
        assess(tag, int(a[2]))
    elif what == "briefs":
        briefs(tag, a[2])
    elif what == "rule":
        rule(tag, a[2], a[3])
    elif what == "status":
        status(tag)
    elif what == "all":
        defend(tag, "high-s1"); contested(tag, "high-s1"); assess(tag, 1)
        for pas in ("high-s2", "high-s3", "low-s1"):
            defend(tag, pas); contested(tag, pas)
        assess(tag, 2); assess(tag, 3)
        status(tag)
    else:
        raise SystemExit(__doc__)
