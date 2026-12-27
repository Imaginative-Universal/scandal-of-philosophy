#!/usr/bin/env python3
"""Prompts for the second round. For each claim attacked in round 1: the claim
as the entry has it now (often under a new ID), the objections of round 1, the
entry's answer to each, and the revised sections that argue the claim."""
import os
import re
import sys

from build_prompts import load, sections, item, bullets, HERE, PLAN

# entry -> {claim number now: claim number attacked in round 1}
MAP = {
    "external-world": {21: 1, 22: 2, 23: 19, 24: 20, 25: 8, 26: 9},
    "consciousness": {24: 4, 25: 6, 26: 7, 27: 8, 28: 11, 29: 22, 23: 23},
    "language-and-truth": {29: 2, 30: 3, 31: 16, 32: 20, 33: 21, 34: 27, 19: 19},
}

PREFACE = """This is the second round on this claim. In the first round the same model that you are, in another session, attacked an earlier wording of it. The author has answered each objection and has revised the claim, the premises or the essay. You are given, in this order: the TARGET as it now stands; the objections and the verdict of the first round; the author's answer to each objection; and the sections of the essay as they now read.

Attack the TARGET as it now stands. An objection of the first round may be raised again only if you show, step by step, that the author's answer fails or that the revision does not meet it; mark such an objection "Already listed by the author: YES AND STRONGER". Where the author cites a text against you, or reports that a citation of yours did not match, check it if you can. New objections are as welcome as in the first round. If nothing above MINOR is left, say UNBROKEN."""


def part(text, start, stop=None):
    i = text.find(start)
    if i < 0:
        raise SystemExit(f"missing heading {start!r}")
    j = text.find(stop, i) if stop else -1
    return text[i:j if j > 0 else len(text)].strip()


def main(only=None):
    made = []
    for slug, m in MAP.items():
        if not m or (only and slug not in only):
            continue
        d, body = load(slug)
        secs = sections(body)
        claims = {c["id"]: c for c in d["claims"]}
        always, plan = PLAN[slug]
        now_ids = [f"{slug}-c{n}" for n in m]
        for new, old in m.items():
            cid, oid = f"{slug}-c{new}", f"{slug}-c{old}"
            c = claims[cid]
            assert not c.get("withdrawn"), cid
            if new != old:
                assert claims[oid].get("withdrawn"), oid
            r1 = open(os.path.join(HERE, "replies", f"r1-{oid}.md"), encoding="utf-8").read()
            r1 = part(r1, "## Objections")
            ans = open(os.path.join(HERE, "answers", f"{oid}.md"), encoding="utf-8").read()
            k = ans.find("## The claim as it now stands")
            ans = (ans[:k] if k > 0 else ans).strip()
            ans = re.sub(r"^# .*\n", "", ans).strip()
            wanted = []
            for s in always + plan.get(old, []) + [c.get("section")]:
                if s and s in secs and s not in wanted:
                    wanted.append(s)
            head = (f"The essay is titled \"{d['title']}\". The TARGET replaces the claim {oid} of the "
                    f"first round." if new != old else
                    f"The essay is titled \"{d['title']}\". The TARGET keeps its ID from the first round.")
            text = [PREFACE, "", head, "", "TARGET", "", item(c), "",
                    "OTHER CLAIMS OF THE SAME ESSAY AS THEY NOW STAND, SHOWN FOR CONTEXT ONLY", "",
                    bullets(f"{x}: {claims[x]['claim'].strip()}" for x in now_ids if x != cid), "",
                    f"THE FIRST ROUND: OBJECTIONS AND VERDICT AGAINST {oid}", "", r1, "",
                    "THE AUTHOR'S ANSWERS", "", ans, "",
                    "THE SECTIONS OF THE ESSAY THAT ARGUE THE TARGET, AS REVISED", ""]
            for s in wanted:
                text += [secs[s], ""]
            name = f"r2-{cid}.txt"
            open(os.path.join(HERE, "prompts", name), "w", encoding="utf-8").write("\n".join(text))
            made.append((name, len("\n".join(text)), wanted))
    for name, n, w in made:
        print(f"{name:36s} {n:7d} chars  {' '.join(w)}")


if __name__ == "__main__":
    main(sys.argv[1:] or None)
