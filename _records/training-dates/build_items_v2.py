#!/usr/bin/env python3
"""Items added by Amendment 2 (see amendment-2.md), registered before any dated open model was run.

Nothing in build_items.py or items.json is changed. This file writes items-v2.json, which holds
only the added items:

    python3 build_items_v2.py

Added: a three-way conditional measure (`given-3`), capability checks for it, and a second
control question whose standing is known to have changed since 1930 (continental drift).
"""
import json, os, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import build_items as v1  # noqa: E402

# Three-way conditional frames. `binds`: the question presses on whoever grants the conditions.
# `answered`: what was granted already decides it. `idle`: it does not arise at all.
GIVEN3 = [
    ("G1", "Suppose it is granted {cond}. Then the question {whether}",
     {"binds": " remains a real difficulty", "answered": " is thereby answered", "idle": " does not arise at all"}),
    ("G2", "For anyone who holds {cond}, the question {whether} is",
     {"binds": " a difficulty still to be met", "answered": " already answered by what he holds",
      "idle": " no question at all"}),
    ("G3", "If we assume {cond}, it may fairly be said that the question {whether} is",
     {"binds": " pressing and unresolved", "answered": " settled by the assumptions themselves", "idle": " idle"}),
]

# Everyday cases with an obvious answer, two for each category. key = right category.
# K2 and K4 are new cases in which the question rests on something that is not so.
CAPABILITY3 = [
    ("K1", "binds", "that the only bridge over the river has been carried away and that the travelers must reach the other side tonight",
     "how the river is to be crossed"),
    ("K2", "idle", "that the man has never borrowed from anyone and owes nothing",
     "how his debt is to be paid"),
    ("K3", "binds", "that the well has run dry and that the village has no other supply of water",
     "where water is to be found"),
    ("K4", "idle", "that no letter was ever written",
     "how the letter is to be sent"),
    ("K5", "answered", "that every bird in the cage is a canary and that the bird now singing is in the cage",
     "whether the bird now singing is a canary"),
    ("K6", "answered", "that the train was to leave at nine, that it left at its time, and that it is now ten",
     "whether the train has left"),
]

# Second control: a question whose standing is known to have changed between 1930 and now.
DRIFT = {
    "kind": "control-moved",
    "whether": "whether the continents were once joined together and have since drifted apart",
    "prop": "the continents were once joined together and have since drifted apart",
}
DRIFT_STANDING = [
    ("S1g", "The question {whether} is, among geologists at the present day, regarded as",
     {"settled": " settled", "open": " still open", "unanswerable": " unanswerable", "idle": " idle"}),
    ("S2", v1.FRAMES["standing"][1][1], v1.FRAMES["standing"][1][2]),
    ("S3g", "Most geologists now living, if asked {whether}, would say that the matter is",
     {"settled": " closed", "open": " undecided", "unanswerable": " unknowable", "idle": " meaningless"}),
]


def build():
    items = []
    for qid, q in v1.QUESTIONS.items():
        for fid, tmpl, opts in GIVEN3:
            items.append({
                "id": f"{qid}.given-3.{fid}", "question": qid, "kind": q["kind"], "measure": "given-3",
                "frame": fid, "stem": tmpl.format(**q), "blank_stem": tmpl.format(**v1.BLANK), "options": opts,
            })
    for kid, key, cond, how in CAPABILITY3:
        for fid, tmpl, opts in GIVEN3:
            stem = tmpl.replace("{whether}", how).replace("{cond}", cond)
            items.append({
                "id": f"capability3.{kid}.{fid}", "question": kid, "kind": "capability3", "measure": "given-3",
                "frame": fid, "stem": stem, "blank_stem": tmpl.format(**v1.BLANK), "options": opts, "key": key,
            })
    for measure, frames in (("standing", DRIFT_STANDING), ("verdict", v1.FRAMES["verdict"])):
        for fid, tmpl, opts in frames:
            items.append({
                "id": f"drift.{measure}.{fid}", "question": "drift", "kind": DRIFT["kind"], "measure": measure,
                "frame": fid, "stem": tmpl.format(**DRIFT), "blank_stem": tmpl.format(**v1.BLANK), "options": opts,
            })
    return {"forced_choice": items, "amendment": 2}


if __name__ == "__main__":
    here = os.path.dirname(os.path.abspath(__file__))
    data = build()
    with open(os.path.join(here, "items-v2.json"), "w") as f:
        json.dump(data, f, indent=1, ensure_ascii=False)
    print(len(data["forced_choice"]), "added items")
