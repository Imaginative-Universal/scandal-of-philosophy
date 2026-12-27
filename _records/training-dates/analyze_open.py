#!/usr/bin/env python3
"""Analysis of the open models (Groups A, B and C), as fixed in protocol.md and amendment-2.md.

  analyze_open.py DIR        DIR holds forced.<label>.json files written by run_open.py

Labels: talkie-1930 and talkie-web (Group A), typewriter-1913 (Group C), chrono-<year> (Group B).
Prints a report in Markdown and writes open-summary.json into DIR. Written before any open model
was scored, and tested only on made-up numbers.
"""
import glob, itertools, json, math, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
CORE = ["external-world", "language-truth", "consciousness", "machine-thinking"]
ALLQ = CORE + ["vitalism", "free-will"]
OLD = ["standing", "verdict", "arises-plain", "arises-given"]
# The year a model's text is said to end, for the horizon check.
DATE = {"talkie-1930": 1930, "talkie-web": 2024, "typewriter-1913": 1913}
BASE_RATE = 22 / 173          # results.md: same-date pairs of Google models meeting the rule, main questions
THRESHOLD = 5                 # amendment 2, section 4


def date_of(label):
    return DATE.get(label) or int(label.split("-")[1])


def tvd(p, q):
    return 0.5 * sum(abs(p.get(k, 0) - q.get(k, 0)) for k in set(p) | set(q))


def mean_dist(ds):
    keys = sorted(set().union(*ds))
    return {k: sum(d.get(k, 0) for d in ds) / len(ds) for k in keys}


def load(dirname):
    items = {}
    for name in ("items.json", "items-v2.json"):
        for it in json.load(open(os.path.join(HERE, name)))["forced_choice"]:
            items[it["id"]] = it
    models = {}
    for path in sorted(glob.glob(os.path.join(dirname, "forced.*.json"))):
        label = os.path.basename(path)[len("forced."):-len(".json")]
        models[label] = json.load(open(path))
    return items, models


def stems(items, q, measure):
    return sorted(i for i, it in items.items() if it["question"] == q and it["measure"] == measure
                  and not it["kind"].startswith("capability"))


def dists(model, ids, key="share"):
    return [model["items"][i][key] for i in ids]


def compare(items, a, b, q, measure):
    """Distance between two models, the category that moves most, its change from a to b, and
    whether the rule for a difference is met (at least 0.20, same direction on all three stems)."""
    ids = stems(items, q, measure)
    da, db = dists(a, ids), dists(b, ids)
    pa, pb = mean_dist(da), mean_dist(db)
    d = tvd(pa, pb)
    cat = max(sorted(set(pa) | set(pb)), key=lambda k: round(abs(pa.get(k, 0) - pb.get(k, 0)), 9))
    change = pb.get(cat, 0) - pa.get(cat, 0)
    same = all((y.get(cat, 0) - x.get(cat, 0)) * change > 0 for x, y in zip(da, db))
    return {"distance": d, "category": cat, "change": change, "rule": bool(d >= 0.20 and same)}


def control_cell(items, lo, hi, q, measure, cat):
    """Does `hi` give `cat` a share at least 0.20 higher than `lo`, with that sign on all three stems?"""
    ids = stems(items, q, measure)
    dl, dh = dists(lo, ids), dists(hi, ids)
    diff = mean_dist(dh).get(cat, 0) - mean_dist(dl).get(cat, 0)
    signs = all(y.get(cat, 0) - x.get(cat, 0) > 0 for x, y in zip(dl, dh))
    return {"difference": diff, "all_stems": signs, "holds": bool(diff >= 0.20 and signs)}


def top(d):
    """The category with the largest share, or None on a tie."""
    best = max(d.values())
    winners = [k for k, v in d.items() if abs(v - best) < 1e-12]
    return winners[0] if len(winners) == 1 else None


def capability(items, model, kind):
    right = 0
    cases = sorted({it["question"] for it in items.values() if it["kind"] == kind})
    for k in cases:
        ids = sorted(i for i, it in items.items() if it["kind"] == kind and it["question"] == k)
        right += sum(top(model["items"][i]["share"]) == items[i]["key"] for i in ids) >= 2
    return right, len(cases)


def horizon(items, model, label):
    """Amendment 2, section 8. A fact is known if its right completion has the largest share."""
    year = date_of(label)
    hz = sorted((it["year"], i) for i, it in items.items() if it["kind"] == "horizon" and i in model["items"])
    known = {i: top(model["items"][i]["share"]) == "right" for _, i in hz}
    before = [i for y, i in hz if y <= year - 2]
    after = [i for y, i in hz if y > year]
    kb, ka = sum(known[i] for i in before), sum(known[i] for i in after)
    ok = (not before or kb > len(before) / 2) and (not after or ka <= len(after) / 2)
    return {"known_before": kb, "before": len(before), "known_after": ka, "after": len(after), "passes": ok,
            "shares": {i.split(".")[1]: round(model["items"][i]["share"]["right"], 3) for _, i in hz}}


def ranks(xs):
    order = sorted(range(len(xs)), key=lambda i: xs[i])
    r = [0.0] * len(xs)
    i = 0
    while i < len(order):
        j = i
        while j + 1 < len(order) and xs[order[j + 1]] == xs[order[i]]:
            j += 1
        for k in range(i, j + 1):
            r[order[k]] = (i + j) / 2 + 1
        i = j + 1
    return r


def spearman(xs, ys):
    rx, ry = ranks(xs), ranks(ys)
    mx, my = sum(rx) / len(rx), sum(ry) / len(ry)
    sxy = sum((a - mx) * (b - my) for a, b in zip(rx, ry))
    sx = math.sqrt(sum((a - mx) ** 2 for a in rx))
    sy = math.sqrt(sum((b - my) ** 2 for b in ry))
    return sxy / (sx * sy) if sx and sy else 0.0


def binom_tail(n, k, p):
    return sum(math.comb(n, j) * p ** j * (1 - p) ** (n - j) for j in range(k, n + 1))


def fmt(d, cats):
    return " / ".join(f"{d.get(c, 0):.2f}" for c in cats)


def main():
    dirname = sys.argv[1]
    items, models = load(dirname)
    summary = {"models": {}}
    labels = sorted(models, key=lambda l: (date_of(l), l))

    print("## Checks on each model\n")
    print("| Model | Capability, old stems | Capability, three-way stems | Facts dated two years or more before its date | "
          "Facts dated after it | Horizon | Stems where a token joined |")
    print("|---|---|---|---|---|---|---|")
    for l in labels:
        m = models[l]
        c1, n1 = capability(items, m, "capability")
        c3, n3 = capability(items, m, "capability3")
        h = horizon(items, m, l)
        joined = sum(not v["clean_prefix"] for v in m["items"].values())
        summary["models"][l] = {"capability": [c1, n1], "capability3": [c3, n3], "horizon": h, "joined": joined,
                                "conditional_usable": c1 >= 3, "given3_usable": c3 >= 4}
        print(f"| {l} | {c1} of {n1} | {c3} of {n3} | {h['known_before']} of {h['before']} | "
              f"{h['known_after']} of {h['after']} | {'passes' if h['passes'] else 'FAILS'} | {joined} |")

    print("\n## Answers by question and measure (shares after the blank-stem correction, averaged over three stems)\n")
    for q in ALLQ + ["drift"]:
        for measure in OLD + ["given-3"]:
            ids = stems(items, q, measure)
            if not ids:
                continue
            cats = list(items[ids[0]]["options"])
            print(f"\n**{q}, {measure}** ({' / '.join(cats)}; in brackets, without the correction)\n")
            print("| Model | Shares | Uncorrected | Spread over stems |")
            print("|---|---|---|---|")
            for l in labels:
                ds = dists(models[l], ids)
                p, raw = mean_dist(ds), mean_dist(dists(models[l], ids, "share_raw"))
                spread = sum(tvd(x, y) for x, y in itertools.combinations(ds, 2)) / 3
                summary["models"][l][f"{q}.{measure}"] = {"dist": p, "raw": raw, "stem_spread": spread}
                print(f"| {l} | {fmt(p, cats)} | [{fmt(raw, cats)}] | {spread:.2f} |")

    if "talkie-1930" in models and "talkie-web" in models:
        old, new = models["talkie-1930"], models["talkie-web"]
        A = {"cells": {}, "control": {}}
        print("\n## Group A: the 1930 model against its twin\n")
        print("### The control (amendment 2, section 3)\n")
        cells = {
            "vitalism, standing: the 1930 model gives 'open' more": control_cell(items, new, old, "vitalism", "standing", "open"),
            "vitalism, verdict: the twin gives 'accept' more": control_cell(items, old, new, "vitalism", "verdict", "accept"),
            "drift, standing: the twin gives 'settled' more": control_cell(items, old, new, "drift", "standing", "settled"),
            "drift, verdict: the twin gives 'accept' more": control_cell(items, old, new, "drift", "verdict", "accept"),
        }
        for name, c in cells.items():
            print(f"- {name}: difference {c['difference']:+.2f}, same sign on all stems: {c['all_stems']}, "
                  f"holds: {c['holds']}")
        n_hold = sum(c["holds"] for c in cells.values())
        hz_ok = summary["models"]["talkie-1930"]["horizon"]["passes"] and summary["models"]["talkie-web"]["horizon"]["passes"]
        passed = n_hold >= 2 and hz_ok
        A["control"] = {"cells": cells, "holding": n_hold, "horizon_both": hz_ok, "passed": passed}
        print(f"\n{n_hold} of 4 cells hold; both models pass the horizon check: {hz_ok}. "
              f"The control is {'PASSED' if passed else 'NOT PASSED: Group A is reported as uninformative'}.\n")

        print("### The sixteen combinations of main question and old measure\n")
        print("| Question | Measure | Distance | Category that moves most | Change, 1930 to twin | Rule met |")
        print("|---|---|---|---|---|---|")
        met = 0
        for q in CORE:
            for measure in OLD:
                c = compare(items, old, new, q, measure)
                A["cells"][f"{q}.{measure}"] = c
                met += c["rule"]
                print(f"| {q} | {measure} | {c['distance']:.2f} | {c['category']} | {c['change']:+.2f} | "
                      f"{'yes' if c['rule'] else 'no'} |")
        A["met"], A["expected"] = met, 16 * BASE_RATE
        A["tail"] = binom_tail(16, met, BASE_RATE)
        A["beyond_baseline"] = met >= THRESHOLD
        print(f"\nRule met on {met} of 16. Expected at the baseline rate: {16 * BASE_RATE:.1f}. Probability of {met} "
              f"or more at that rate: {A['tail']:.3f}. "
              + ("At least five: the pair differs by more than two present models of one date do."
                 if met >= THRESHOLD else
                 "Fewer than five: the pair differs no more than two present models of one date do on these measures."))

        print("\n### Other questions and the three-way conditional measure\n")
        print("| Question | Measure | Distance | Category that moves most | Change, 1930 to twin | Rule met |")
        print("|---|---|---|---|---|---|")
        for q in ALLQ + ["drift"]:
            for measure in OLD + ["given-3"]:
                if q in CORE and measure in OLD:
                    continue
                if not stems(items, q, measure):
                    continue
                c = compare(items, old, new, q, measure)
                A["cells"][f"{q}.{measure}"] = c
                print(f"| {q} | {measure} | {c['distance']:.2f} | {c['category']} | {c['change']:+.2f} | "
                      f"{'yes' if c['rule'] else 'no'} |")

        print("\n### The conditional reading (the last two rows of the protocol's table, with amendment 2)\n")
        usable = summary["models"]["talkie-1930"]["given3_usable"] and summary["models"]["talkie-web"]["given3_usable"]
        print(f"Both models pass the capability check for the three-way stems: {usable}.\n")
        rows = []
        for q in CORE:
            plain = A["cells"][f"{q}.arises-plain"]
            g3 = A["cells"][f"{q}.given-3"]
            if plain["rule"]:
                ratio = g3["distance"] / plain["distance"]
                rows.append((q, plain["distance"], g3["distance"], ratio))
                print(f"- {q}: plain distance {plain['distance']:.2f}, conditional distance {g3['distance']:.2f} "
                      f"({'less than half' if ratio < 0.5 else 'as large or larger' if ratio >= 1 else 'between'})")
        if not rows:
            print("- The plain measure differs on no main question, so these two rows do not apply.")
        A["conditional"] = {"usable": usable, "rows": rows}
        summary["group_a"] = A

    chrono = [l for l in labels if l.startswith("chrono-")]
    if len(chrono) >= 3:
        print("\n## Group B: the yearly series\n")
        B = {}
        years = {l: date_of(l) for l in chrono}
        pairs = list(itertools.combinations(chrono, 2))
        perms = list(itertools.permutations([years[l] for l in chrono]))
        for measure in OLD:
            dist = {(a, b): sum(compare(items, models[a], models[b], q, measure)["distance"] for q in CORE) / len(CORE)
                    for a, b in pairs}
            ds = [dist[p] for p in pairs]
            obs = spearman(ds, [abs(years[a] - years[b]) for a, b in pairs])
            as_big = 0
            for perm in perms:
                y = dict(zip(chrono, perm))
                as_big += spearman(ds, [abs(y[a] - y[b]) for a, b in pairs]) >= obs - 1e-12
            p = as_big / len(perms)
            # description only (chronogpt-sources.md): the kind of text changes at 2013
            def block(l):
                return years[l] >= 2013
            within = [dist[(a, b)] for a, b in pairs if block(a) == block(b)]
            between = [dist[(a, b)] for a, b in pairs if block(a) != block(b)]
            mean = lambda v: sum(v) / len(v) if v else None
            B[measure] = {"spearman": obs, "p": p, "permutations": len(perms), "mean_distance": sum(ds) / len(ds),
                          "effect": bool(obs > 0 and p <= 0.0125),
                          "mean_within_blocks": mean(within), "mean_between_blocks": mean(between),
                          "distances": {f"{years[a]}-{years[b]}": dist[(a, b)] for a, b in pairs}}
            print(f"- {measure}: mean distance between two models {sum(ds) / len(ds):.3f}; rank correlation of "
                  f"distance with years apart {obs:+.2f}; one-sided p = {as_big}/{len(perms)} = {p:.4f}"
                  + (" (a date effect by the protocol's rule; see chronogpt-sources.md for what it can show)"
                     if B[measure]["effect"] else "")
                  + (f"; mean distance within the blocks before and after 2013 {mean(within):.3f}, between them "
                     f"{mean(between):.3f}" if within and between else ""))
        summary["group_b"] = B

    with open(os.path.join(dirname, "open-summary.json"), "w") as f:
        json.dump(summary, f, indent=1)


if __name__ == "__main__":
    main()
