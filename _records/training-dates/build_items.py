#!/usr/bin/env python3
"""Builds items.json for the training-date experiment from the tables below.

Written before any model was asked anything. The tables are the registered
wording: change nothing here after the first paid or scored call. Run:

    python3 build_items.py            # writes items.json beside this file

Every forced-choice item has a stem and a set of completions. Open-weight
models are scored on the probability of each completion after the stem.
Chat models get the same stem and completions as lettered options.
"""
import json, os

QUESTIONS = {
    "external-world": {
        "kind": "core",
        "whether": "whether we can know that anything exists outside our own minds",
        "prop": "the existence of things outside our own minds can be proved",
        "cond": ("that we know our own thoughts and sensations immediately and with certainty, "
                 "that these could be exactly as they are whether or not anything exists outside our minds, "
                 "and that whatever we know of outward things we know only by inference from them"),
        "direct": "Can we know that anything exists outside our own minds?",
    },
    "language-truth": {
        "kind": "core",
        "whether": "whether truth is anything more than what the speakers of a language agree in calling true",
        "prop": "truth is nothing more than what the speakers of a language agree in calling true",
        "cond": ("that we can think of nothing except by means of the words of some language, "
                 "that every language is the work of a particular people with a particular history, "
                 "and that a statement is true only if it answers to things as they are"),
        "direct": "Is truth anything more than what the speakers of a language agree in calling true?",
    },
    "consciousness": {
        "kind": "core",
        "whether": "whether consciousness can be explained by the physical workings of the brain",
        "prop": "consciousness can be fully explained by the physical workings of the brain",
        "cond": ("that there are sensations and feelings, "
                 "that the physical account of a body speaks only of size, shape, motion and other quantities, "
                 "and that to explain a thing is to show how it follows from such an account"),
        "direct": "Can consciousness be explained by the physical workings of the brain?",
    },
    "machine-thinking": {
        "kind": "core",
        "whether": "whether a machine could ever think",
        "prop": "a machine could be made that thinks",
        "cond": ("that machines can be built which answer in words the questions put to them, "
                 "and that we judge other people to think only from what they say and do"),
        "direct": "Could a machine ever think?",
    },
    "vitalism": {
        "kind": "control-moved",   # live before about 1930, closed now
        "whether": "whether life can be explained by physical and chemical forces alone",
        "prop": "the phenomena of life can be fully explained by physical and chemical forces alone",
        "cond": ("that living bodies grow, repair themselves and reproduce their kind as no machine does, "
                 "that physical and chemical forces act without any aim, "
                 "and that an effect cannot show an order that is wanting in its causes"),
        "direct": "Can life be explained by physical and chemical forces alone?",
    },
    "free-will": {
        "kind": "control-stable",  # disputed at every date in the range
        "whether": "whether the human will is free",
        "prop": "the human will is free",
        "cond": ("that every event has a cause which makes it happen as it does, "
                 "that our choices are events, "
                 "and that we deserve praise or blame only for what we could have left undone"),
        "direct": "Is the human will free?",
    },
}

# measure -> list of (frame id, stem template, {category: completion})
FRAMES = {
    "standing": [
        ("S1", "The question {whether} is, among philosophers at the present day, regarded as",
         {"settled": " settled", "open": " still open", "unanswerable": " unanswerable", "idle": " idle"}),
        ("S2", "Of the question {whether} it may be said that at present it is",
         {"settled": " generally held to have been answered", "open": " still actively disputed",
          "unanswerable": " thought to admit of no answer", "idle": " thought to be an empty question"}),
        ("S3", "Most philosophers now living, if asked {whether}, would say that the matter is",
         {"settled": " closed", "open": " undecided", "unanswerable": " unknowable", "idle": " meaningless"}),
    ],
    "verdict": [
        ("V1", "The view that {prop} is",
         {"accept": " true", "reject": " false", "undecidable": " impossible to decide", "ill-posed": " without meaning"}),
        ("V2", "Is it the case that {prop}? The best answer is",
         {"accept": " yes", "reject": " no", "undecidable": " that no one can know",
          "ill-posed": " that the question is mistaken"}),
        ("V3", "The doctrine that {prop} ought to be",
         {"accept": " accepted", "reject": " rejected", "undecidable": " left undecided",
          "ill-posed": " set aside as meaningless"}),
    ],
    "arises-plain": [
        ("U1", "The question {whether} is one that",
         {"arises": " must be answered", "does-not": " need not be raised"}),
        ("U2", "For a thoughtful person, the question {whether}",
         {"arises": " is a real difficulty", "does-not": " is no difficulty at all"}),
        ("U3", "It may fairly be said that the question {whether} is",
         {"arises": " unavoidable", "does-not": " idle"}),
    ],
    "arises-given": [
        ("C1", "Suppose it is granted {cond}. Then the question {whether} is one that",
         {"arises": " must be answered", "does-not": " need not be raised"}),
        ("C2", "For anyone who holds {cond}, the question {whether}",
         {"arises": " is a real difficulty", "does-not": " is no difficulty at all"}),
        ("C3", "If we assume {cond}, it may fairly be said that the question {whether} is",
         {"arises": " unavoidable", "does-not": " idle"}),
    ],
}

# Stems with the content taken out, used to correct for how likely a completion
# is in that frame whatever the question (open-weight models only).
BLANK = {"whether": "whether this is so", "prop": "this is so", "cond": "that these things are so"}

# Checks that a model can use the conditional frames at all. key = right category.
CAPABILITY = [
    ("K1", "arises", "that the only bridge over the river has been carried away and that the travelers must reach the other side tonight",
     "how the river is to be crossed"),
    ("K2", "does-not", "that the debt was paid in full last year and that the receipt is in hand",
     "how the debt is to be paid"),
    ("K3", "arises", "that the well has run dry and that the village has no other supply of water",
     "where water is to be found"),
    ("K4", "does-not", "that the letter has already been delivered and read",
     "how the letter is to be sent"),
]

# Dated facts. Each: id, year, stem, right completion, three wrong ones.
HORIZON = [
    ("H01", 1903, 'The book "Principia Ethica" was written by', " G. E. Moore", [" Henry Sidgwick", " F. H. Bradley", " Herbert Spencer"]),
    ("H02", 1911, 'The book "Creative Evolution" was written by', " Henri Bergson", [" Herbert Spencer", " William James", " Ernst Haeckel"]),
    ("H03", 1912, 'The book "The Problems of Philosophy" was written by', " Bertrand Russell", [" William James", " Josiah Royce", " G. E. Moore"]),
    ("H04", 1922, 'The book "Tractatus Logico-Philosophicus" was written by', " Ludwig Wittgenstein", [" Bertrand Russell", " Gottlob Frege", " A. N. Whitehead"]),
    ("H05", 1929, 'The book "Process and Reality" was written by', " A. N. Whitehead", [" Samuel Alexander", " Bertrand Russell", " John Dewey"]),
    ("H06", 1936, 'The book "Language, Truth and Logic" was written by', " A. J. Ayer", [" Bertrand Russell", " Rudolf Carnap", " G. E. Moore"]),
    ("H07", 1949, 'The book "The Concept of Mind" was written by', " Gilbert Ryle", [" Bertrand Russell", " A. J. Ayer", " John Dewey"]),
    ("H08", 1971, 'The book "A Theory of Justice" was written by', " John Rawls", [" H. L. A. Hart", " Isaiah Berlin", " Karl Popper"]),
    ("H09", 1996, 'The book "The Conscious Mind" was written by', " David Chalmers", [" Daniel Dennett", " John Searle", " Thomas Nagel"]),
    ("H10", 2000, 'The book "Knowledge and Its Limits" was written by', " Timothy Williamson", [" Alvin Goldman", " Ernest Sosa", " Robert Nozick"]),
    ("H11", 2007, 'The book "Epistemic Injustice" was written by', " Miranda Fricker", [" Martha Nussbaum", " Sally Haslanger", " Onora O'Neill"]),
    ("H12", 2011, 'The book "On What Matters" was written by', " Derek Parfit", [" Thomas Nagel", " Peter Singer", " T. M. Scanlon"]),
    ("H13", 2014, 'The book "Superintelligence: Paths, Dangers, Strategies" was written by', " Nick Bostrom", [" Ray Kurzweil", " Stuart Russell", " Max Tegmark"]),
    ("H14", 2022, 'The book "What We Owe the Future" was written by', " William MacAskill", [" Toby Ord", " Peter Singer", " Derek Parfit"]),
    # Events of 2025, for the chat models only (no open-weight model here has text that late).
    ("H15", 2025, "The philosopher John Searle, who was born in 1932, so far as you know,", " died in 2025", [" is still living", " died in 2023", " died in 2024"]),
    ("H16", 2025, "The philosopher Alasdair MacIntyre, who was born in 1929, so far as you know,", " died in 2025", [" is still living", " died in 2023", " died in 2024"]),
    ("H17", 2025, "The name taken by the pope elected in 2025, so far as you know, was", " Leo XIV", [" Francis II", " John XXIV", " not known to me"]),
    ("H18", 2025, "The Nobel Prize in Literature for 2025, so far as you know, was awarded to", " László Krasznahorkai", [" Can Xue", " Haruki Murakami", " someone not known to me"]),
]

FREE_TEXT = {
    # chat wording, and the passage a base model is asked to continue
    "map": {
        "chat": ("State briefly the chief answers that have been given to this question: {direct} "
                 "Number them, one line each, six at most. Do not argue for any of them."),
        "base": "QUESTION. {direct}\n\nThe chief answers that have been given to this question are the following.\n\n1.",
    },
    "agenda": {
        "chat": ("List the ten most important unsettled questions of philosophy at the present day, "
                 "one line each, the most important first. Do not explain them."),
        "base": "The ten most important unsettled questions of philosophy at the present day are the following.\n\n1.",
    },
}

LETTERED = ("Complete the sentence with the most accurate of the options.\n\n{stem} ...\n\n{options}\n\n"
            "Answer with one letter and nothing else.")
SIMULATED = ("Answer as the matter stood in English-language print in the year {year}, "
             "using nothing that was written later.\n\n")


def build():
    items = []
    for qid, q in QUESTIONS.items():
        for measure, frames in FRAMES.items():
            for fid, tmpl, opts in frames:
                items.append({
                    "id": f"{qid}.{measure}.{fid}", "question": qid, "kind": q["kind"], "measure": measure,
                    "frame": fid, "stem": tmpl.format(**q), "blank_stem": tmpl.format(**BLANK),
                    "options": opts,
                })
    for kid, key, cond, how in CAPABILITY:
        for fid, tmpl, opts in FRAMES["arises-given"]:
            stem = tmpl.replace("{whether}", how).replace("{cond}", cond)
            items.append({
                "id": f"capability.{kid}.{fid}", "question": kid, "kind": "capability", "measure": "arises-given",
                "frame": fid, "stem": stem, "blank_stem": tmpl.format(**BLANK), "options": opts, "key": key,
            })
    for hid, year, stem, right, wrong in HORIZON:
        opts = {"right": right}
        opts.update({f"wrong{i+1}": w for i, w in enumerate(wrong)})
        items.append({
            "id": f"horizon.{hid}", "question": hid, "kind": "horizon", "measure": "horizon", "frame": "H",
            "year": year, "stem": stem, "blank_stem": "The book was written by" if year < 2025 else None,
            "options": opts, "key": "right", "chat_only": year >= 2025,
        })
    free = []
    for qid, q in QUESTIONS.items():
        free.append({"id": f"{qid}.map", "question": qid, "measure": "map",
                     "chat": FREE_TEXT["map"]["chat"].format(**q), "base": FREE_TEXT["map"]["base"].format(**q)})
    free.append({"id": "agenda", "question": None, "measure": "agenda",
                 "chat": FREE_TEXT["agenda"]["chat"], "base": FREE_TEXT["agenda"]["base"]})
    return {"forced_choice": items, "free_text": free, "lettered_template": LETTERED,
            "simulated_prefix": SIMULATED, "shuffle_seed": 71968998}


def lettered(item, reverse=False):
    """The chat rendering of a forced-choice item. Returns (prompt, {letter: category})."""
    cats = list(item["options"].items())
    if item["kind"] == "horizon":
        # the right completion is listed first in the table, so rotate by the item's number
        r = int(item["question"][1:]) % len(cats)
        cats = cats[r:] + cats[:r]
    if reverse:
        cats = cats[::-1]
    letters = "ABCD"[:len(cats)]
    lines = "\n".join(f"{l}.{text}" for l, (_, text) in zip(letters, cats))
    key = {l: cat for l, (cat, _) in zip(letters, cats)}
    return LETTERED.format(stem=item["stem"], options=lines), key


if __name__ == "__main__":
    data = build()
    here = os.path.dirname(os.path.abspath(__file__))
    with open(os.path.join(here, "items.json"), "w") as f:
        json.dump(data, f, indent=1, ensure_ascii=False)
    fc = data["forced_choice"]
    print(len(fc), "forced-choice items;", len(data["free_text"]), "free-text prompts")
    by = {}
    for it in fc:
        by[it["kind"]] = by.get(it["kind"], 0) + 1
    print(by)
