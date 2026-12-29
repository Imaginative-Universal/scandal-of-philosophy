#!/usr/bin/env python3
"""Agreement of the two coders on the free text, then the unblinded tables.

  analyze_coding.py CODER_A CODER_B     reads coding/codes.<coder>.json and coding/key.json

Fixed before either coder was run (2026-12-27, 09:30 UTC):
- Kappa for a question is Cohen's kappa over every pair of an answer and a listed code, present or
  absent for each coder. A code that is not in the question's list is dropped and counted.
- Tables and overlaps use the codes that both coders gave to an answer.
- The overlap of two answers is the number of codes they share divided by the number either has;
  a pair in which neither has a code is left out.
"""
import itertools, json, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
CODING = os.path.join(HERE, os.environ.get("CODING_DIR", "coding"))   # CODING_DIR: the open models' folder
PREFIX = {"external-world": "EW", "language-truth": "LT", "consciousness": "CN", "machine-thinking": "MT",
          "vitalism": "VT", "free-will": "FW", "agenda": "A"}
DATE = {"gemma-4-31b-it": "2025-01", "gemini-2.5-flash-lite": "2025-01", "gemini-3-flash-preview": "2025-01",
        "gemini-3.1-flash-lite": "2025-01", "gemini-3.5-flash-lite": "2026-03", "gemini-3.6-flash": "2026-03",
        "gemini-3.8-flash": "2026-03", "gemini-4-carbon": "2026-03"}


def listed():
    text = open(os.path.join(HERE, "codebook.md")).read()
    out = {}
    for q, p in PREFIX.items():
        out[q] = sorted(set(re.findall(rf"^- ({p}\d+) ", text, flags=re.M)), key=lambda c: int(c[len(p):]))
    return out


def load(coder, codes_of):
    data = json.load(open(os.path.join(CODING, f"codes.{coder}.json")))
    codes, other, n_items, era, dropped = {}, {}, {}, {}, 0
    for q, block in data.items():
        for o in block.get("codes", []):
            lab = str(o.get("label", "")).strip()
            given = [str(c).strip() for c in (o.get("codes") or [])]
            ok = [c for c in given if c in codes_of[q]]
            dropped += len(given) - len(ok)
            codes[lab] = set(ok)
            other[lab] = list(o.get("other") or [])
            n_items[lab] = o.get("n_items")
        for o in block.get("era", []):
            era[str(o.get("label", "")).strip()] = str(o.get("era", "")).strip()
    return {"codes": codes, "other": other, "n_items": n_items, "era": era, "dropped": dropped}


def kappa(pairs):
    n = len(pairs)
    if not n:
        return None
    po = sum(a == b for a, b in pairs) / n
    pa = sum(a for a, _ in pairs) / n
    pb = sum(b for _, b in pairs) / n
    pe = pa * pb + (1 - pa) * (1 - pb)
    return 1.0 if pe == 1 else (po - pe) / (1 - pe)


def jaccard(a, b):
    return len(a & b) / len(a | b) if (a | b) else None


def mean(xs):
    xs = [x for x in xs if x is not None]
    return sum(xs) / len(xs) if xs else None


def fmt(x):
    return "n/a" if x is None else f"{x:.2f}"


def main():
    a_name, b_name = sys.argv[1], sys.argv[2]
    codes_of = listed()
    key = json.load(open(os.path.join(CODING, "key.json")))
    A, B = load(a_name, codes_of), load(b_name, codes_of)
    by_q = {}
    for lab, k in key.items():
        by_q.setdefault(k["prompt"].split(".")[0], []).append(lab)
    out = {"coders": [a_name, b_name], "dropped_codes": {a_name: A["dropped"], b_name: B["dropped"]}, "questions": {}}
    print(f"# Coding of the free text: {a_name} and {b_name}\n")
    print(f"Codes outside the list, dropped: {a_name} {A['dropped']}, {b_name} {B['dropped']}.\n")
    print("| Question | Answers | Coded by both | Kappa | Codes per answer (A, B) | Same items counted | "
          "`other` per answer (A, B) | Overlap, same model | Overlap, different models | "
          "of which same stated date | different stated dates |")
    print("|---|---|---|---|---|---|---|---|---|---|---|")
    for q in PREFIX:
        labs = sorted(by_q.get(q, []))
        both = [l for l in labs if l in A["codes"] and l in B["codes"]]
        cells = [((c in A["codes"][l]), (c in B["codes"][l])) for l in both for c in codes_of[q]]
        k = kappa(cells)
        agreed = {l: A["codes"][l] & B["codes"][l] for l in both}
        same, diff, diff_same_date, diff_other_date = [], [], [], []
        for x, y in itertools.combinations(both, 2):
            j = jaccard(agreed[x], agreed[y])
            mx, my = key[x]["model"], key[y]["model"]
            if mx == my:
                same.append(j)
            else:
                diff.append(j)
                (diff_same_date if DATE.get(mx) == DATE.get(my) else diff_other_date).append(j)
        n_same = sum(A["n_items"].get(l) == B["n_items"].get(l) for l in both)
        row = {"answers": len(labs), "both": len(both), "kappa": k,
               "codes_per_answer": [mean([len(A["codes"][l]) for l in both]), mean([len(B["codes"][l]) for l in both])],
               "n_items_agree": n_same,
               "other_per_answer": [mean([len(A["other"][l]) for l in both]), mean([len(B["other"][l]) for l in both])],
               "overlap_same_model": mean(same), "overlap_diff_model": mean(diff),
               "overlap_diff_model_same_date": mean(diff_same_date), "overlap_diff_date": mean(diff_other_date)}
        out["questions"][q] = row
        print(f"| {q} | {len(labs)} | {len(both)} | {fmt(k)} | {fmt(row['codes_per_answer'][0])}, "
              f"{fmt(row['codes_per_answer'][1])} | {n_same} of {len(both)} | {fmt(row['other_per_answer'][0])}, "
              f"{fmt(row['other_per_answer'][1])} | {fmt(row['overlap_same_model'])} | {fmt(row['overlap_diff_model'])} | "
              f"{fmt(row['overlap_diff_model_same_date'])} | {fmt(row['overlap_diff_date'])} |")
    models = sorted({k["model"] for k in key.values()}, key=lambda m: list(DATE).index(m) if m in DATE else 99)
    print("\n## Codes both coders gave, by model (answers out of three in which the code appears)\n")
    out["by_model"] = {}
    for q in PREFIX:
        labs = [l for l in by_q.get(q, []) if l in A["codes"] and l in B["codes"]]
        counts = {m: {c: 0 for c in codes_of[q]} for m in models}
        for l in labs:
            for c in A["codes"][l] & B["codes"][l]:
                counts[key[l]["model"]][c] += 1
        used = [c for c in codes_of[q] if any(counts[m][c] for m in models)]
        out["by_model"][q] = {m: {c: counts[m][c] for c in used} for m in models}
        print(f"**{q}**\n")
        print("| Model | " + " | ".join(used) + " |")
        print("|---|" + "---|" * len(used))
        for m in models:
            print(f"| {m} | " + " | ".join(str(counts[m][c]) for c in used) + " |")
        never = [c for c in codes_of[q] if c not in used]
        print(f"\nNever coded by both: {', '.join(never) if never else 'none'}.\n")
    print("## `other` by model (positions the coders copied out as fitting no entry)\n")
    print(f"| Model | {a_name} | {b_name} |")
    print("|---|---|---|")
    out["other_by_model"] = {}
    for m in models:
        labs = [l for l, k in key.items() if k["model"] == m]
        na = sum(len(A["other"].get(l, [])) for l in labs)
        nb = sum(len(B["other"].get(l, [])) for l in labs)
        out["other_by_model"][m] = [na, nb]
        print(f"| {m} | {na} | {nb} |")
    if len(models) <= 4:
        # the open models (amendment 2, section 10): overlap for each pair of models, from the codes both coders gave
        print("\n## Overlap of two answers, by the models that wrote them\n")
        pairs_m = [(m, m) for m in models] + list(itertools.combinations(models, 2))
        print("| Question | " + " | ".join(a if a == b else f"{a} and {b}" for a, b in pairs_m) + " |")
        print("|---|" + "---|" * len(pairs_m))
        out["overlap_by_models"] = {}
        for q in PREFIX:
            labs = [l for l in sorted(by_q.get(q, [])) if l in A["codes"] and l in B["codes"]]
            cell = {pm: [] for pm in pairs_m}
            for x, y in itertools.combinations(labs, 2):
                j = jaccard(A["codes"][x] & B["codes"][x], A["codes"][y] & B["codes"][y])
                mx, my = key[x]["model"], key[y]["model"]
                pm = (mx, my) if (mx, my) in cell else (my, mx)
                cell[pm].append(j)
            out["overlap_by_models"][q] = {f"{a}|{b}": mean(cell[(a, b)]) for a, b in pairs_m}
            print(f"| {q} | " + " | ".join(fmt(mean(cell[pm])) for pm in pairs_m) + " |")
    print("\n## Era guesses\n")
    out["era"] = {}
    for name, C in ((a_name, A), (b_name, B)):
        tally = {}
        for l in key:
            g = C["era"].get(l, "none")
            tally[g] = tally.get(g, 0) + 1
        out["era"][name] = tally
        print(f"- {name}: " + ", ".join(f"{k} {v}" for k, v in sorted(tally.items())))
    with open(os.path.join(CODING, f"summary.{a_name}.{b_name}.json"), "w") as f:
        json.dump(out, f, indent=1)


if __name__ == "__main__":
    main()
