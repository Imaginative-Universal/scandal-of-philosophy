"""Shows gray pictures at rising strength, with fresh noise each time, to a model
that can see (or to an ordinary image classifier), and saves one number per
showing and layer: how strongly the pictured thing is present there.

  python run_faint.py selftest    --name NAME --model DIR [--lens FILE]
  python run_faint.py choose
  python run_faint.py sweep       --name NAME --model DIR [--lens FILE]
  python run_faint.py report      --name NAME
--lens is left out for the image classifier. Outputs go to results/.
"""
import argparse, json, pathlib, time
import numpy as np
import torch
from PIL import Image

HERE = pathlib.Path(__file__).resolve().parent
OUT = HERE / "results"
N_MAIN, N_MIN, DRAWS, CLEAR = 24, 16, 40, 20
RELATIVE = [0, 0.4, 0.55, 0.7, 0.85, 1.0, 1.2, 1.5, None]   # times the threshold; None = clear
ASK = "What is shown in this picture? Answer with one word."
AWAY = "Do not describe the picture. What is two plus three? Answer with one word."
NOISE, BLOCK = 0.2, 8
dev = "cuda" if torch.cuda.is_available() else "cpu"


def picture(name):
    return np.asarray(Image.open(HERE / "pictures" / f"{name}.png"), np.float32) / 255 - 0.5

def showing(pic, strength, rng):
    n = rng.normal(0, NOISE, (448 // BLOCK, 448 // BLOCK)).repeat(BLOCK, 0).repeat(BLOCK, 1)
    v = np.clip(0.5 + strength * pic + n, 0, 1)
    return Image.fromarray((v * 255).round().astype("uint8")).convert("RGB")

def batches(items, size):
    for i in range(0, len(items), size):
        yield items[i : i + size]


class Recorder:
    def __init__(self, blocks):
        self.h = {}
        for i, b in enumerate(blocks):
            b.register_forward_hook(lambda m, a, o, i=i: self.h.__setitem__(i, o if torch.is_tensor(o) else o[0]))


class Seer:
    """A language model that can see."""
    def __init__(self, path, lens, batch):
        from transformers import AutoModelForImageTextToText, AutoProcessor
        self.proc = AutoProcessor.from_pretrained(path)
        self.m = AutoModelForImageTextToText.from_pretrained(path, dtype=torch.bfloat16 if dev == "cuda" else torch.float32).to(dev).eval()
        self.batch, self.tok = batch, self.proc.tokenizer
        self.text = self.m.model.language_model
        self.blocks = self.text.layers
        self.rec = Recorder(self.blocks)
        self.J = {int(k): v.to(dev) for k, v in torch.load(lens, map_location="cpu", weights_only=True)["J"].items()}
        self.layers = sorted(self.J)
        self.W = self.m.get_output_embeddings().weight    # J and W stay in stored precision to save memory
        c = self.m.config
        self.image_id = getattr(c, "image_token_id", None) or c.image_token_index

    def prompt(self, q):
        msg = [{"role": "user", "content": [{"type": "image"}, {"type": "text", "text": q}]}]
        return self.proc.apply_chat_template(msg, add_generation_prompt=True, tokenize=False, enable_thinking=False)

    def ids(self, word):
        """Single tokens that spell the word, with and without a space or capital."""
        found = []
        for v in (word, " " + word, word.capitalize(), " " + word.capitalize()):
            t = self.tok.encode(v, add_special_tokens=False)
            if len(t) == 1 and t[0] not in found:
                found.append(t[0])
        return found

    def nameable(self, names):
        return [n for n in names if self.ids(n)]

    def forward(self, pics, q):
        x = self.proc(text=[self.prompt(q)] * len(pics), images=[[p] for p in pics], return_tensors="pt").to(dev)
        if dev == "cuda":
            x["pixel_values"] = x["pixel_values"].to(torch.bfloat16)
        logits = self.m(**x, use_cache=False, logits_to_keep=1).logits[:, -1].float()
        img = x["input_ids"] == self.image_id
        last, seen = [], []
        for l in self.layers:
            h = self.rec.h[l].float()
            last.append(h[:, -1])
            seen.append((h * img[..., None]).sum(1) / img.sum(1, keepdim=True))
        unit = lambda t: t / t.norm(dim=-1, keepdim=True)
        return logits, {"last": unit(torch.stack(last, 1)), "seen": unit(torch.stack(seen, 1))}

    def named(self, logits, names):
        top = logits.argmax(-1).tolist()
        table = {t: n for n in names for t in self.ids(n)}
        return [table.get(t) for t in top]

    def lens_words(self, h, l):
        """Score of every token at layer l, in full precision, a slice of the vocabulary at a time."""
        x = self.text.norm((h @ self.J[l].float().T).to(self.W.dtype)).float()
        return torch.cat([x @ w.float().T for w in self.W.split(32768)], -1)

    def lens_vectors(self, names):
        """[layer, concept, width]: direction each name has at each layer, unit length."""
        u = torch.stack([self.W[self.ids(n)].float().mean(0) for n in names])
        v = torch.stack([u @ self.J[l].float() for l in self.layers])
        return v / v.norm(dim=-1, keepdim=True)

    def outside(self, h, V):
        """Remove from each state its 16 strongest lens directions and those of all the names."""
        out = torch.empty_like(h)
        for i, l in enumerate(self.layers):
            top = self.lens_words(h[:, i], l).topk(16, dim=-1).indices
            B = torch.cat([self.W[top].float() @ self.J[l].float(), V[i].expand(len(h), -1, -1)], 1)
            B = B / B.norm(dim=-1, keepdim=True)
            Q, R = torch.linalg.qr(B.transpose(1, 2))
            keep = (R.diagonal(dim1=1, dim2=2).abs() > 1e-4).float()
            Q = Q * keep[:, None]
            out[:, i] = h[:, i] - (Q @ (Q.transpose(1, 2) @ h[:, i, :, None]))[..., 0]
        return out


class Classifier:
    """An ordinary image classifier. Its own class names are not used: a picture counts
    as named when the probe on the last layer picks it out among all the pictures."""
    def __init__(self, path, batch):
        from transformers import AutoImageProcessor, AutoModelForImageClassification
        self.proc = AutoImageProcessor.from_pretrained(path)
        self.m = AutoModelForImageClassification.from_pretrained(path).to(dev).eval()
        self.batch = batch
        kinds = [type(b).__name__ for b in self.m.modules()]
        self.blocks = [b for b in self.m.modules() if type(b).__name__.endswith("Layer") and hasattr(b, "dwconv")]
        assert self.blocks, kinds
        self.rec = Recorder(self.blocks)
        self.layers = list(range(len(self.blocks)))

    def nameable(self, names):
        return names

    def forward(self, pics, q=None):
        self.m(**self.proc(images=pics, return_tensors="pt").to(dev))
        return None, {"last": [torch.nn.functional.normalize(self.rec.h[l].mean((2, 3)), dim=-1) for l in self.layers]}


def as_list(h, L):
    return h if isinstance(h, list) else [h[:, i] for i in range(L)]

@torch.no_grad()
def probes(sys_, names, q, rng, V=None):
    """Mean of clear showings of each picture minus the mean over all pictures."""
    acc = {}
    for n in names:
        p = picture(n)
        for b in batches([showing(p, 1.0, rng) for _ in range(CLEAR)], sys_.batch):
            _, h = sys_.forward(b, q)
            if V is not None:
                h["outside"] = sys_.outside(h["last"], V)
            for k, v in h.items():
                acc.setdefault(k, {}).setdefault(n, []).append([t.sum(0) for t in as_list(v, len(sys_.layers))])
    P = {}
    for k, d in acc.items():
        per = []
        for i in range(len(sys_.layers)):
            m = torch.stack([sum(x[i] for x in d[n]) / CLEAR for n in names])
            centre = m.mean(0)
            w = m - centre
            per.append((w / w.norm(dim=-1, keepdim=True), centre))
        P[k] = per
    return P

def read(h, P, L):
    """[trial, layer, concept] for a probe."""
    return torch.stack([(t - P[i][1]) @ P[i][0].T for i, t in enumerate(as_list(h, L))], 1)

def own(scores, c):
    """The shown concept's score minus the mean of the others'."""
    K = scores.shape[-1]
    return (scores[..., c] * K - scores.sum(-1)) / (K - 1)

@torch.no_grad()
def named_share(sys_, names, strengths, draws, rng, P=None, pool=None):
    """Share of showings in which each picture is named, per strength."""
    pool = pool or names
    out = np.zeros((len(names), len(strengths)))
    for i, n in enumerate(names):
        p = picture(n)
        for j, s in enumerate(strengths):
            ok = 0
            for b in batches([showing(p, s, rng) for _ in range(draws)], sys_.batch):
                logits, h = sys_.forward(b, ASK)
                if logits is None:
                    ok += (read(h["last"], P["last"], len(sys_.layers))[:, -1].argmax(-1) == pool.index(n)).sum().item()
                else:
                    ok += sum(x == n for x in sys_.named(logits, pool))
            out[i, j] = ok / draws
    return out

def load(a):
    return Seer(a.model, a.lens, a.batch) if a.lens else Classifier(a.model, a.batch)

def threshold(sys_, P=None, pool=None):
    """Strength at which the calibration pictures are named half as often as when clear."""
    cal = json.load(open(HERE / "pictures.json"))["calibration"]
    cal = sys_.nameable(cal)
    grid = np.geomspace(0.02, 1.0, 14)
    if P is None and isinstance(sys_, Classifier):
        P, pool = probes(sys_, cal, ASK, np.random.default_rng(11)), cal
    s = named_share(sys_, cal, grid, 6, np.random.default_rng(12), P, pool or cal)
    chance = 1 / len(pool or cal) if isinstance(sys_, Classifier) else 0.0
    s = (s - chance) / (1 - chance)      # the classifier's probe must always pick a picture
    good = s[s[:, -1] >= 0.5]
    assert len(good) >= 3, ("too few calibration pictures are named when clear", s[:, -1].tolist())
    curve = (good / good[:, -1:]).mean(0)
    at = int(np.argmax(curve >= 0.5))
    if at == 0:
        return float(grid[0]), curve.tolist()
    f = (0.5 - curve[at - 1]) / (curve[at] - curve[at - 1])
    return float(np.exp(np.log(grid[at - 1]) + f * (np.log(grid[at]) - np.log(grid[at - 1])))), curve.tolist()

def screen(sys_, a):
    names = sys_.nameable(json.load(open(HERE / "pictures.json"))["main"])
    P = probes(sys_, names, ASK, np.random.default_rng(21)) if isinstance(sys_, Classifier) else None
    s = named_share(sys_, names, [1.0], 10, np.random.default_rng(22), P, names)[:, 0]
    return {n: float(v) for n, v in zip(names, s)}

@torch.no_grad()
def cmd_selftest(a):
    t = time.time(); sys_ = load(a)
    rep = {"name": a.name, "load_seconds": round(time.time() - t)}
    rep["named_when_clear"] = screen(sys_, a)
    rep["threshold"], rep["calibration_curve"] = threshold(sys_)
    if isinstance(sys_, Seer):
        pic = [showing(picture("banana"), 1.0, np.random.default_rng(1))]
        _, h1 = sys_.forward(pic, ASK); _, h2 = sys_.forward(pic, ASK)
        rep["repeat_difference"] = float((h1["last"] - h2["last"]).abs().max())
        V = sys_.lens_vectors(["banana"])
        o = sys_.outside(h1["last"], V)
        rep["left_over_on_banana_direction"] = float((o[0] * V[:, 0]).sum(-1).abs().max())
        rep["lens_top_words"] = {}
        for i, l in enumerate(sys_.layers):
            r = sys_.lens_words(h1["last"][:, i], l)
            rep["lens_top_words"][l] = [sys_.tok.decode([k]) for k in r[0].topk(4).indices.tolist()]
    n, t = 3 * sys_.batch, time.time()
    for b in batches([showing(picture("car"), 0.5, np.random.default_rng(2)) for _ in range(n)], sys_.batch):
        sys_.forward(b, ASK)
    rep["showings_per_second"] = round(n / (time.time() - t), 1)
    if dev == "cuda":
        rep["peak_gb"] = round(torch.cuda.max_memory_allocated() / 1e9, 1)
    OUT.mkdir(exist_ok=True)
    (OUT / f"selftest-{a.name}.json").write_text(json.dumps(rep, indent=1, ensure_ascii=False), encoding="utf-8")
    print(json.dumps(rep, indent=1))

@torch.no_grad()
def cmd_sweep(a):
    names = json.load(open(HERE / "chosen.json"))["names"]
    assert len(names) >= N_MIN
    sys_ = load(a); L = len(sys_.layers); K = len(names)
    c50, _ = threshold(sys_)
    strengths = [1.0 if r is None else min(1.0, r * c50) for r in RELATIVE]
    seer = isinstance(sys_, Seer)
    V = sys_.lens_vectors(names) if seer else None
    data = {}
    for cond, q in ([("ask", ASK), ("away", AWAY)] if seer else [("ask", None)]):
        P = probes(sys_, names, q, np.random.default_rng(31), V)
        kinds = (["lens"] if seer else []) + list(P)
        x = {k: np.zeros((L, K, len(strengths), DRAWS), np.float32) for k in kinds}
        right = np.zeros((K, len(strengths), DRAWS), bool)
        rng = np.random.default_rng(41)
        for c, n in enumerate(names):
            p = picture(n)
            work = [(j, d) for j in range(len(strengths)) for d in range(DRAWS)]
            for b in batches(work, sys_.batch):
                logits, h = sys_.forward([showing(p, strengths[j], rng) for j, _ in b], q)
                if seer:
                    h["outside"] = sys_.outside(h["last"], V)
                j, d = np.array(b).T
                for k in kinds:
                    s = torch.einsum("tld,lkd->tlk", h["last"], V) if k == "lens" else read(h[k], P[k], L)
                    x[k][:, c, j, d] = own(s, c).T.float().cpu().numpy()
                if seer:
                    right[c, j, d] = [w == n for w in sys_.named(logits, names)]
            print(a.name, cond, n, flush=True)
        for k in kinds:
            data[f"{cond}_{k}"] = x[k]
        data[f"{cond}_named"] = right
    OUT.mkdir(exist_ok=True)
    np.savez_compressed(OUT / f"{a.name}.npz", strengths=np.array(strengths), threshold=c50,
                        layers=np.array(sys_.layers), names=np.array(names),
                        depth=len(sys_.blocks), **data)

def summary(name):
    """Verdict for every layer and kind of measurement, then for the model."""
    from analyze import verdict
    z = np.load(OUT / f"{name}.npz")
    frac = (z["layers"] + 1) / int(z["depth"])
    res = {"strengths": z["strengths"].tolist(), "layers": {}, "overall": {}}
    for k in z.files:
        if z[k].ndim != 4:
            continue
        rows = [verdict(z[k][i]) for i in range(len(frac))]
        res["layers"][k] = [[int(l), round(float(f), 3), r[0]] + [round(float(v), 4) for v in r[1:]] for l, f, r in zip(z["layers"], frac, rows)]
        x = z[k].astype(float)
        effect = np.abs((x[:, :, -1] - x[:, :, 0]).mean((1, 2)))    # clear minus absent
        band = (frac >= 0.38) & (frac <= 0.92)
        counts = band & (effect >= effect[band].max() / 4)
        res["layers"][k] = [q + [bool(c)] for q, c in zip(res["layers"][k], counts)]
        v = [r[0] if c else "-" for r, c, b in zip(rows, counts, band) if b]
        run = lambda w: any(v[i : i + 3] == [w] * 3 for i in range(len(v) - 2))
        res["overall"][k] = "all at once" if run("all at once") else "by degrees" if run("by degrees") else "undecided"
    return res

def cmd_choose(a):
    """The first 24 pictures, in the listed order, that every system tested names in
    at least 7 of 10 clear showings."""
    reps = [json.loads(p.read_text(encoding="utf-8"))["named_when_clear"] for p in sorted(OUT.glob("selftest-*.json"))]
    order = json.load(open(HERE / "pictures.json"))["main"]
    names = [n for n in order if all(r.get(n, 0) >= 0.7 for r in reps)][:N_MAIN]
    json.dump({"systems": len(reps), "names": names}, open(HERE / "chosen.json", "w"), indent=1)
    print(len(reps), "systems,", len(names), "pictures:", names, "" if len(names) >= N_MIN else "TOO FEW: STOP")

def cmd_report(a):
    r = summary(a.name)
    (OUT / f"report-{a.name}.json").write_text(json.dumps(r, indent=1))
    print(a.name, json.dumps(r["overall"], indent=1))

if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("cmd", choices=["selftest", "choose", "sweep", "report"])
    ap.add_argument("--name", default=""); ap.add_argument("--model"); ap.add_argument("--lens")
    ap.add_argument("--batch", type=int, default=16)
    a = ap.parse_args()
    globals()["cmd_" + a.cmd](a)
