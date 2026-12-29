#!/usr/bin/env python3
"""Build one prompt file per attacked claim from the entries' master copies.

Each prompt holds the TARGET claim as the ledger has it (wording, kind of result,
premises, the wording of the claims it depends on, the other reading where there
is one, and the objections the entry itself lists), the wording of the other
attacked claims of the same entry for context, and the sections of the essay that
argue the target. Status, proof paths and section ids are left out, so that the
attacker cannot tell which claims have passed other checks.
"""
import glob
import os
import re

import yaml

ENTRIES = "/mnt/project-files/entries"
HERE = os.path.dirname(os.path.abspath(__file__))
KIND = {0: "a map of positions (a survey, with no result claimed)",
        1: "a validity certificate (the conclusion follows from the stated premises)",
        2: "a countermodel (a case showing that something does not follow)",
        3: "an internal refutation (a position contradicts its own commitments)",
        4: "a cost theorem (certain commitments cannot all be held together)",
        5: "a reduction or a distinction (two disputes are one, or one dispute is two)",
        6: "an empirical conversion (a philosophical question turned into one that evidence can settle)",
        7: "a convergence of independent lines of evidence"}

# entry -> (sections always given, {claim number: sections that argue it})
PLAN = {
    "external-world": (["doubt", "conditions"], {
        1: ["priority"], 2: ["priority"], 19: ["something"], 20: ["stroud", "something"],
        8: ["structure"], 9: ["structure"]}),
    "language-and-truth": (["the-claims", "formulations"], {
        2: ["self-refutation"], 3: ["mediation"],
        19: ["strongest-version", "strongest-examined"],
        20: ["strongest-version", "strongest-examined"],
        21: ["strongest-version", "strongest-examined"],
        27: ["strongest-version", "strongest-examined"],
        16: ["assessment"]}),
    "consciousness": (["three-problems", "conditions"], {
        4: ["gap"], 6: ["gap"], 7: ["thin-thick", "cost-map"], 23: ["gap", "cost-map"],
        8: ["grain"], 11: ["grain", "underdetermination"], 22: ["verdict"]}),
}


def load(slug):
    t = open(f"{ENTRIES}/{slug}.md", encoding="utf-8").read()
    fm, body = t[3:].split("\n---", 1)
    return yaml.safe_load(fm), body


def sections(body):
    hs = [(m.start(), m.group(2).strip(), m.group(3))
          for m in re.finditer(r"^(#{2,4}) (.*?)\{#([^}]+)\}\s*$", body, re.M)]
    out = {}
    for k, (s, title, sid) in enumerate(hs):
        e = hs[k + 1][0] if k + 1 < len(hs) else len(body)
        text = body[s:e]
        text = re.sub(r"^\{%.*?%\}\s*$", "", text, flags=re.M)      # films and other includes
        text = re.sub(r"\n{3,}", "\n\n", text).strip()
        out[sid] = text
    return out


ALL = {}
for path in glob.glob(f"{ENTRIES}/*.md"):
    try:
        d, _ = load(os.path.basename(path)[:-3])
    except Exception:
        continue
    for c in (d or {}).get("claims") or []:
        ALL[c["id"]] = c


def bullets(items):
    return "\n".join("- " + str(x).strip() for x in items) if items else "- (none listed)"


def item(c):
    lines = [f"ID: {c['id']}", f"Claim: {c['claim'].strip()}",
             f"Kind of result the author claims: {KIND.get(c.get('level'), 'not stated')}"]
    if c.get("logic"):
        lines.append(f"Logic the author says the argument uses: {c['logic']}")
    lines.append("Premises, as the author lists them:\n" + bullets(c.get("premises")))
    deps = c.get("depends_on") or []
    if deps:
        lines.append("Other claims this one uses, with their wording:\n" + bullets(
            f"{d}: {ALL[d]['claim'].strip()}" if d in ALL else f"{d}: (wording not available)"
            for d in deps))
    if c.get("other_reading"):
        lines.append("A more charitable reading of the position attacked, as the author states it:\n"
                     + str(c["other_reading"]).strip())
    lines.append("Objections the author lists as unanswered:\n" + bullets(c.get("objections")))
    return "\n\n".join(lines)


def main():
    made = []
    for slug, (always, plan) in PLAN.items():
        d, body = load(slug)
        secs = sections(body)
        claims = {c["id"]: c for c in d["claims"]}
        chosen = [f"{slug}-c{n}" for n in plan]
        for n, own in plan.items():
            cid = f"{slug}-c{n}"
            c = claims[cid]
            assert not c.get("withdrawn"), cid
            others = [x for x in chosen if x != cid]
            wanted = always + [s for s in own if s not in always]
            text = [f"The essay is titled \"{d['title']}\".", "", "TARGET", "", item(c), "",
                    "OTHER CLAIMS OF THE SAME ESSAY, SHOWN FOR CONTEXT ONLY", "",
                    bullets(f"{x}: {claims[x]['claim'].strip()}" for x in others), "",
                    "THE SECTIONS OF THE ESSAY THAT ARGUE THE TARGET", ""]
            for s in wanted:
                text += [secs[s], ""]
            name = f"r1-{cid}.txt"
            open(os.path.join(HERE, "prompts", name), "w", encoding="utf-8").write("\n".join(text))
            made.append((name, len("\n".join(text))))
    for name, n in made:
        print(f"{name:40s} {n:7d} chars")
    print(len(made), "prompts")


if __name__ == "__main__":
    os.makedirs(os.path.join(HERE, "prompts"), exist_ok=True)
    main()
