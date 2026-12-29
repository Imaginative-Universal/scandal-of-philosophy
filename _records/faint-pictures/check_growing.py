"""Check made AFTER the results were seen; not part of the registered design.

The registered two-state description fixes the high state to the clear picture.
A system that switches on and then keeps growing with clarity would be missed.
Here the high state may have a different level at every strength (one shared
spread); the low state stays where the invisible picture put it.
"""
import json, sys
from pathlib import Path
import numpy as np
from numpy.random import default_rng
from analyze import logn, spread, verdict, made_up

def gain(x, seed=0, splits=4):
    """Held-out log likelihood per trial, growing two-state minus degrees, per concept."""
    rng, (C, S, D) = default_rng(seed), x.shape
    out = np.zeros(C)
    for c in range(C):
        fl = max(0.02 * np.ptp(x[c]), 1e-6)
        for _ in range(splits):
            i = rng.permutation(D)
            a, b = x[c][:, i[: D // 2]], x[c][:, i[D // 2 :]]
            m0, s0, A, B = a[0].mean(), spread(a[0], fl), a[1:-1], b[1:-1]
            deg = logn(B, A.mean(1)[:, None], spread(A, fl, 1)[:, None]).mean()
            best = (-np.inf, None)
            for q in (50, 75, 90):
                m, s, p = np.percentile(A, q, axis=1)[:, None], spread(A - A.mean(1)[:, None], fl), np.full((S - 2, 1), .5)
                for _ in range(80):
                    h, l = np.log(p) + logn(A, m, s), np.log(1 - p) + logn(A, m0, s0)
                    r = np.exp(h - np.logaddexp(h, l))
                    p = (r.sum(1, keepdims=True) + .5) / (A.shape[1] + 1)
                    m = ((r * A).sum(1, keepdims=True) + .5 * A.mean(1, keepdims=True)) / (r.sum(1, keepdims=True) + .5)
                    s = max(np.sqrt((r * (A - m) ** 2).sum() / r.sum()), fl)
                fit = np.logaddexp(np.log(p) + logn(A, m, s), np.log(1 - p) + logn(A, m0, s0)).mean()
                if fit > best[0]:
                    best = (fit, np.logaddexp(np.log(p) + logn(B, m, s), np.log(1 - p) + logn(B, m0, s0)).mean())
            out[c] += (best[1] - deg) / splits
    return out

def summary(x):
    d = gain(x)
    bo = d[default_rng(1).integers(0, len(d), (4000, len(d)))].mean(1)
    lo, hi = np.percentile(bo, [2.5, 97.5]); share = (d > 0).mean()
    v = "switches on, then grows" if lo > 0 and share >= 2/3 else "by degrees" if hi < 0 and share <= 1/3 else "undecided"
    return v, round(float(d.mean()), 3), round(float(share), 2)

def switch_then_grow(rng, start, C=24, S=9, D=40):
    s = np.linspace(0, 1, S)[None, :, None]
    on = rng.random((C, S, D)) < 1 / (1 + np.exp(-(s - rng.uniform(.35, .65, (C, 1, 1))) / .07))
    return on * (start + (1 - start) * s) + rng.normal(0, .08, (C, S, D))

if __name__ == "__main__":
    print("invented data: registered verdicts, then this check")
    for name, f in [(k, lambda r, k=k: made_up(k, r)) for k in ("line", "gentle", "medium", "two-state")] + [
            (f"switch at {g}, then grow", lambda r, g=g: switch_then_grow(r, g)) for g in (.2, .5)]:
        xs = [f(default_rng(k)) for k in range(3)]
        print(f"{name:27s}", [verdict(x)[0] for x in xs], [summary(x) for x in xs])
    for n in sys.argv[1:]:
        z, r = np.load(f"results/{n}.npz"), json.load(open(f"results/report-{n}.json"))
        for k, rows in r["layers"].items():
            if k.startswith("ask"):
                res = [(int(z["layers"][i]), *summary(z[k][i].astype(float))) for i, q in enumerate(rows) if q[8]]
                print(n, k, *res[:: max(1, len(res) // 5)], sep="\n   ")
