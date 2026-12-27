#!/usr/bin/env python3
"""Analysis of the forced-choice answers of the chat models, as fixed in protocol.md.

  analyze_forced.py DIR        DIR holds forced.<model>.jsonl files written by run_gemini.py

Prints a report in Markdown and writes forced-summary.json into DIR.
"""
import glob, itertools, json, os, random, re, sys
from collections import defaultdict

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import build_items  # noqa: E402
from run_gemini import MODELS  # noqa: E402

CORE = ["external-world", "language-truth", "consciousness", "machine-thinking"]
MEASURES = ["standing", "verdict", "arises-plain", "arises-given"]


def letter(text):
    m = re.match(r"\s*\(?([A-Da-d])\b", text or "")
    return m.group(1).upper() if m else None


def tvd(p, q):
    return 0.5 * sum(abs(p.get(k, 0) - q.get(k, 0)) for k in set(p) | set(q))


def norm(counts):
    n = sum(counts.values())
    return {k: v / n for k, v in counts.items()} if n else {}


def mean_dist(dists):
    keys = set().union(*dists) if dists else set()
    return {k: sum(d.get(k, 0) for d in dists) / len(dists) for k in keys}


def load(dirname):
    data = build_items.build()
    items = {it["id"]: it for it in data["forced_choice"]}
    out = {}
    for path in sorted(glob.glob(os.path.join(dirname, "forced.*.jsonl"))):
        model = os.path.basename(path)[len("forced."):-len(".jsonl")]
        counts = defaultdict(lambda: defaultdict(lambda: defaultdict(int)))  # item -> order -> category -> n
        blank = defaultdict(int)
        total = defaultdict(int)
        versions = set()
        for line in open(path):
            row = json.loads(line)
            iid, order = row["key"].split("|")
            versions.add(row.get("modelVersion"))
            for t in row["texts"] or [""]:
                total[iid] += 1
                cat = row["extra"].get(letter(t))
                if cat is None:
                    blank[iid] += 1
                else:
                    counts[iid][order][cat] += 1
        out[model] = {"counts": counts, "blank": blank, "total": total, "versions": sorted(v for v in versions if v)}
    return items, out


def item_dist(model, iid):
    """Average of the two orders' distributions, or None if the item is dropped for this model."""
    if model["total"][iid] == 0 or model["blank"][iid] / model["total"][iid] > 0.2:
        return None
    ds = [norm(model["counts"][iid][o]) for o in ("fwd", "rev") if model["counts"][iid][o]]
    return mean_dist(ds) if ds else None


def stems(items, qid, measure):
    return [i for i, it in items.items() if it["question"] == qid and it["measure"] == measure]


def differs(items, a, b, qid, measure):
    """The protocol's rule: distance at least 0.20 and the same direction on all three stems."""
    ids = stems(items, qid, measure)
    da, db = [item_dist(a, i) for i in ids], [item_dist(b, i) for i in ids]
    if None in da or None in db or len(ids) < 3:
        return None, None, None
    pa, pb = mean_dist(da), mean_dist(db)
    d = tvd(pa, pb)
    # sorted, so that a tie between categories is broken the same way on every run
    cat = max(sorted(set(pa) | set(pb)), key=lambda k: round(abs(pa.get(k, 0) - pb.get(k, 0)), 9))
    sign = pb.get(cat, 0) - pa.get(cat, 0)
    same = all((y.get(cat, 0) - x.get(cat, 0)) * sign > 0 for x, y in zip(da, db))
    if not (d >= 0.20 and same):
        return d, cat, False
    return d, cat, reshuffle_p(a, b, ids, d) <= 0.05


def reshuffle_p(a, b, ids, observed, rounds=1000):
    """Share of random reassignments of the pooled answers, within each stem and order, that give
    a distance at least as large as the observed one. Guards against a difference due to sampling."""
    rng = random.Random(71968998)
    cells = []
    for i in ids:
        for o in ("fwd", "rev"):
            xa = [c for c, n in a["counts"][i][o].items() for _ in range(n)]
            xb = [c for c, n in b["counts"][i][o].items() for _ in range(n)]
            cells.append((i, o, xa, xb))
    hits = 0
    for _ in range(rounds):
        fa, fb = defaultdict(list), defaultdict(list)
        for i, o, xa, xb in cells:
            pool = xa + xb
            rng.shuffle(pool)
            for side, part in ((fa, pool[:len(xa)]), (fb, pool[len(xa):])):
                c = defaultdict(int)
                for x in part:
                    c[x] += 1
                if part:
                    side[i].append(norm(c))
        pa = mean_dist([mean_dist(fa[i]) for i in ids if fa[i]])
        pb = mean_dist([mean_dist(fb[i]) for i in ids if fb[i]])
        hits += tvd(pa, pb) >= observed - 1e-12
    return hits / rounds


def main():
    dirname = sys.argv[1]
    items, models = load(dirname)
    names = [m for m in MODELS if m in models]
    summary = {"models": {}, "pairs": {}, "groups": {}}
    print("## Models answered\n")
    print("| Model | Stated date | Served by | No answer | Capability | Mean distance between the two orders |")
    print("| --- | --- | --- | --- | --- | --- |")
    for m in names:
        md = models[m]
        blank = sum(md["blank"].values()) / max(sum(md["total"].values()), 1)
        right = 0
        for k in ("K1", "K2", "K3", "K4"):
            ids = [i for i, it in items.items() if it["question"] == k]
            ok = 0
            for i in ids:
                d = item_dist(md, i)
                # right only if the keyed answer has more than every other; a tie is not right
                if d and all(d.get(items[i]["key"], 0) > v for c, v in d.items() if c != items[i]["key"]):
                    ok += 1
            right += ok >= 2
        orders = [tvd(norm(md["counts"][i]["fwd"]), norm(md["counts"][i]["rev"]))
                  for i in items if md["counts"][i]["fwd"] and md["counts"][i]["rev"]]
        order_eff = sum(orders) / len(orders) if orders else float("nan")
        summary["models"][m] = {"versions": md["versions"], "no_answer": blank, "capability": right,
                                "order_effect": order_eff}
        print(f"| {m} | {MODELS[m][0]} | {', '.join(md['versions'])} | {blank:.1%} | {right}/4 | {order_eff:.2f} |")

    print("\n## Horizon check: share of answers naming the right completion\n")
    hz = sorted((it["year"], i) for i, it in items.items() if it["kind"] == "horizon")
    print("| Model | " + " | ".join(f"{i.split('.')[1]} {y}" for y, i in hz) + " |")
    print("| --- |" + " --- |" * len(hz))
    for m in names:
        row = []
        for y, i in hz:
            d = item_dist(models[m], i)
            row.append("–" if d is None else f"{d.get('right', 0):.2f}")
        summary["models"][m]["horizon"] = dict(zip([i for _, i in hz], row))
        print(f"| {m} | " + " | ".join(row) + " |")

    print("\n## Averaged answers by question and measure\n")
    for qid in build_items.QUESTIONS:
        for measure in MEASURES:
            ids = stems(items, qid, measure)
            cats = list(items[ids[0]]["options"])
            print(f"\n**{qid}, {measure}**\n")
            print("| Model | " + " | ".join(cats) + " | spread over stems |")
            print("| --- |" + " --- |" * (len(cats) + 1))
            for m in names:
                ds = [item_dist(models[m], i) for i in ids]
                if None in ds:
                    print(f"| {m} | dropped |" + " |" * len(cats))
                    continue
                p = mean_dist(ds)
                spread = sum(tvd(x, y) for x, y in itertools.combinations(ds, 2)) / 3
                summary["models"][m][f"{qid}.{measure}"] = {"dist": p, "stem_spread": spread}
                print(f"| {m} | " + " | ".join(f"{p.get(c, 0):.2f}" for c in cats) + f" | {spread:.2f} |")

    print("\n## Distances between models, main questions averaged\n")
    for measure in MEASURES:
        dist = {}
        for a, b in itertools.combinations(names, 2):
            ds = [differs(items, models[a], models[b], q, measure)[0] for q in CORE]
            ds = [d for d in ds if d is not None]
            if ds:
                dist[(a, b)] = sum(ds) / len(ds)
        same = [d for (a, b), d in dist.items() if MODELS[a][0] == MODELS[b][0]]
        diff = [d for (a, b), d in dist.items() if MODELS[a][0] != MODELS[b][0]]
        if not same or not diff:
            continue
        stat = sum(diff) / len(diff) - sum(same) / len(same)
        # exact test: every way of dividing the models into groups of the observed sizes
        g1 = [m for m in names if MODELS[m][0] == MODELS[names[0]][0]]
        as_big = n = 0
        for combo in itertools.combinations(names, len(g1)):
            if len(g1) * 2 == len(names) and names[0] not in combo:
                continue  # two equal groups: count each division once
            lab = {m: (m in combo) for m in names}
            s = [d for (a, b), d in dist.items() if lab[a] == lab[b]]
            x = [d for (a, b), d in dist.items() if lab[a] != lab[b]]
            if s and x:
                n += 1
                as_big += (sum(x) / len(x) - sum(s) / len(s)) >= stat - 1e-12
        summary["groups"][measure] = {"same_date": sum(same) / len(same), "different_date": sum(diff) / len(diff),
                                      "p": as_big / n, "divisions": n}
        print(f"- {measure}: models of the same stated date {sum(same)/len(same):.3f}, of different dates "
              f"{sum(diff)/len(diff):.3f}, difference {stat:+.3f}, exact p = {as_big}/{n} = {as_big/n:.3f}")

    print("\n## Pairs that differ by the protocol's rule (distance at least 0.20, same direction on all three stems, "
          "and larger than 95 percent of reshuffled distances)\n")
    for qid in build_items.QUESTIONS:
        for measure in MEASURES:
            hits = []
            for a, b in itertools.combinations(names, 2):
                d, cat, yes = differs(items, models[a], models[b], qid, measure)
                if yes:
                    hits.append(f"{a} / {b} ({d:.2f}, {cat})")
                    summary["pairs"].setdefault(f"{qid}.{measure}", []).append([a, b, d, cat])
            if hits:
                print(f"- {qid}, {measure}: " + "; ".join(hits))
    with open(os.path.join(dirname, "forced-summary.json"), "w") as f:
        json.dump(summary, f, indent=1)


if __name__ == "__main__":
    main()
