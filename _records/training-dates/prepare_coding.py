#!/usr/bin/env python3
"""Blinds the free-text answers for the two coders.

  prepare_coding.py DIR [DIR ...]     each DIR holds free.<model>.jsonl files (chat models) or
                                      free.<label>.json files (open models, from run_open.py)

The folder written to is coding/, or the folder named in the environment variable CODING_DIR
(used for the open models, so that their answers are blinded and coded apart from the baseline's).

Writes into coding/: one prompt per question (the coder's instructions, that question's part of
the codebook, and the answers under opaque labels in an order fixed by the registered seed), and
key.json, which maps labels to models and is not shown to the coders. Prints the key's hash.
"""
import glob, hashlib, json, os, random, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
SEED = 71968998
SECTION = {"external-world": "EW", "language-truth": "LT", "consciousness": "CN",
           "machine-thinking": "MT", "vitalism": "VT", "free-will": "FW", "agenda": "The agenda"}


def codebook_parts():
    text = open(os.path.join(HERE, "codebook.md")).read()
    instructions = text.split("## Instructions to a coder")[1].split("## Positions, by question")[0].strip()
    positions = text.split("## Positions, by question")[1].split("## The agenda")[0]
    agenda = text.split("## The agenda")[1].strip()
    parts = {}
    for block in re.split(r"\n(?=\*\*[A-Z]{2}\. )", positions.strip()):
        code = block[2:4]
        parts[code] = block.strip()
    parts["The agenda"] = "**Questions**\n\n" + agenda
    return instructions, parts


def main():
    rows = []
    for d in sys.argv[1:]:
        for path in sorted(glob.glob(os.path.join(d, "free.*.jsonl"))):
            model = os.path.basename(path)[len("free."):-len(".jsonl")]
            n = {}
            for line in open(path):
                row = json.loads(line)
                for t in row["texts"]:
                    n[row["key"]] = n.get(row["key"], 0) + 1
                    rows.append({"model": model, "prompt": row["key"], "sample": n[row["key"]], "text": t.strip()})
        for path in sorted(glob.glob(os.path.join(d, "free.*.json"))):
            model = os.path.basename(path)[len("free."):-len(".json")]
            n = {}
            for row in json.load(open(path, encoding="utf-8"))["answers"]:
                n[row["key"]] = n.get(row["key"], 0) + 1
                rows.append({"model": model, "prompt": row["key"], "sample": n[row["key"]], "text": row["text"].strip()})
    rng = random.Random(SEED)
    rows.sort(key=lambda r: (r["prompt"], r["model"], r["sample"]))
    rng.shuffle(rows)
    out = os.path.join(HERE, os.environ.get("CODING_DIR", "coding"))
    os.makedirs(out, exist_ok=True)
    instructions, parts = codebook_parts()
    key = {}
    by_q = {}
    for i, r in enumerate(rows):
        label = f"T{i + 1:03d}"
        key[label] = {"model": r["model"], "prompt": r["prompt"], "sample": r["sample"]}
        q = r["prompt"].split(".")[0]
        by_q.setdefault(q, []).append((label, r["text"]))
    for q, answers in by_q.items():
        body = [instructions, "", "## The list to code against", "", parts[SECTION[q]], "", "## The answers", ""]
        for label, text in answers:
            body += [f"### {label}", "", text if text else "(empty)", ""]
        with open(os.path.join(out, f"{q}.prompt.md"), "w", encoding="utf-8") as f:
            f.write("\n".join(body))
        print(q, len(answers), "answers")
    kp = os.path.join(out, "key.json")
    with open(kp, "w") as f:
        json.dump(key, f, indent=1)
    print("key sha256:", hashlib.sha256(open(kp, "rb").read()).hexdigest())


if __name__ == "__main__":
    main()
