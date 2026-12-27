#!/usr/bin/env python3
"""Prompts for the eight claims of status `checked`, in the form of round 1:
the ledger item as the entry has it (with the objections the entry lists) and
the section of the essay that argues the claim. Written after the calibration
run, in which these claims were given with a prose argument and without the
entries' listed objections."""
import os
from build_prompts import load, sections, item, bullets, HERE

CHECKED = ["truth-c1", "truth-c4", "language-and-truth-c17", "transcendental-arguments-c6",
           "transcendental-arguments-c7", "disputation-c2", "deleuze-guattari-c9",
           "deleuze-guattari-c17"]

STATUS_NOTES = {"truth-c1": (0, 1), "truth-c4": (0,), "language-and-truth-c17": (3,),
                "disputation-c2": (0,), "deleuze-guattari-c9": (2,), "deleuze-guattari-c17": (0,)}

for cid in CHECKED:
    slug = cid.rsplit("-c", 1)[0]
    d, body = load(slug)
    secs = sections(body)
    c = {x["id"]: x for x in d["claims"]}[cid]
    assert c.get("status") == "checked", cid
    sid = c["section"]
    # Left out: the bullets that only report the proof and its audits. They are
    # notes on status, and round 1 withheld status so that the attacker could
    # not tell which claims had passed other checks.
    c = dict(c)
    c["objections"] = [o for k, o in enumerate(c.get("objections") or [])
                       if k not in STATUS_NOTES.get(cid, ())]
    text = [f"The essay is titled \"{d['title']}\".", "", "TARGET", "", item(c), "",
            "THE SECTION OF THE ESSAY THAT ARGUES THE TARGET", "", secs[sid], ""]
    name = f"ck-{cid}.txt"
    open(os.path.join(HERE, "prompts", name), "w", encoding="utf-8").write("\n".join(text))
    print(f"{name:44s} section {sid:24s} {len(chr(10).join(text)):6d} chars")
