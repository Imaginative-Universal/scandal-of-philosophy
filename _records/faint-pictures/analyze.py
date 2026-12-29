"""Does a concept enter a layer by degrees or all at once?

Input: x[concept, strength, draw], one number per trial (how strongly the shown
concept is present at one layer), strengths ascending, strength 0 = no picture.
Follows the comparison in Sergent et al. 2021 (Nature Communications 12:1149):
three descriptions are fitted on half of the trials and scored on the other half.
  null        one bell curve, the same at every strength
  degrees     one bell curve per strength, with its own mean and spread
  two-state   each trial is in a low state or a high state; only the share of
              high-state trials changes with strength
Fitted separately for each concept, so that concepts with different thresholds
cannot produce two humps when pooled.
"""
import numpy as np
from numpy.random import default_rng

def logn(x, m, s):
    return -0.5 * ((x - m) / s) ** 2 - np.log(s) - 0.9189385

def spread(v, floor, axis=None):
    return np.maximum(v.std(axis=axis, ddof=1), floor)

def score(x, seed=0, splits=10):
    """Held-out log likelihood per trial, two-state minus degrees and degrees
    minus null, for each concept, over the intermediate strengths."""
    rng = default_rng(seed)
    C, S, D = x.shape
    out = np.zeros((C, 2))
    for c in range(C):
        floor = max(0.02 * np.ptp(x[c]), 1e-6)
        for _ in range(splits):
            idx = rng.permutation(D)
            a, b = x[c][:, idx[: D // 2]], x[c][:, idx[D // 2 :]]
            mid = slice(1, S - 1)
            m0, s0 = a[0].mean(), spread(a[0], floor)
            m1, s1 = a[-1].mean(), spread(a[-1], floor)
            deg = logn(b[mid], a[mid].mean(1)[:, None], spread(a[mid], floor, 1)[:, None])
            nul = logn(b[mid], a[mid].mean(), spread(a[mid], floor))
            odds = np.clip(logn(a[mid], m1, s1) - logn(a[mid], m0, s0), -500, 500)
            p = np.full((S - 2, 1), 0.5)
            for _ in range(60):
                r = 1 / (1 + (1 - p) / p * np.exp(-odds))
                p = (r.sum(1, keepdims=True) + 0.5) / (a.shape[1] + 1)
            two = np.logaddexp(np.log(p) + logn(b[mid], m1, s1), np.log(1 - p) + logn(b[mid], m0, s0))
            out[c] += [(two - deg).mean() / splits, (deg - nul).mean() / splits]
    return out

def between(x):
    """Share of trials, at the strength nearest each concept's threshold, that
    lie in the middle half of the range from the low state to the high state."""
    lo, hi = x[:, :1].mean(2, keepdims=True), x[:, -1:].mean(2, keepdims=True)
    y = (x - lo) / (hi - lo)
    k = np.abs(y[:, 1:-1].mean(2) - 0.5).argmin(1) + 1
    z = y[np.arange(len(x)), k]
    return ((z > 0.25) & (z < 0.75)).mean()

def verdict(x, seed=0):
    d = score(x, seed)
    rng = default_rng(seed + 1)
    boot = d[rng.integers(0, len(d), (4000, len(d)))].mean(1)
    lo, hi = np.percentile(boot, [2.5, 97.5], axis=0)
    share = (d[:, 0] > 0).mean()
    if lo[1] <= 0:
        v = "no effect"
    elif lo[0] > 0 and share >= 2 / 3:
        v = "all at once"
    elif hi[0] < 0 and share <= 1 / 3:
        v = "by degrees"
    else:
        v = "undecided"
    return v, d[:, 0].mean(), lo[0], hi[0], share, between(x)

def made_up(kind, rng, C=24, S=9, D=40, noise=0.12):
    s = np.linspace(0, 1, S)[None, :, None]
    th = rng.uniform(0.35, 0.65, (C, 1, 1))
    z = s + rng.normal(0, noise, (C, S, D))
    gain = {"line": None, "gentle": 6, "medium": 14, "steep": 60}.get(kind)
    if kind == "nothing":
        y = np.zeros((C, S, D))
    elif kind == "two-state":
        p = 1 / (1 + np.exp(-(s - th) / 0.07))
        y = (rng.random((C, S, D)) < p).astype(float)
    elif gain is None:
        y = z
    else:
        y = 1 / (1 + np.exp(-gain * (z - th)))
    return y + rng.normal(0, 0.08, (C, S, D))

if __name__ == "__main__":
    from collections import Counter
    for kind in ["nothing", "line", "gentle", "medium", "steep", "two-state"]:
        r = [verdict(made_up(kind, default_rng(k)), k) for k in range(10)]
        print(f"{kind:10s}", dict(Counter(q[0] for q in r)),
              "gain %.2f" % np.mean([q[1] for q in r]), "share %.2f" % np.mean([q[4] for q in r]),
              "between %.2f" % np.mean([q[5] for q in r]))
