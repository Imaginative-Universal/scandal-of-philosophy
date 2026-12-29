#!/usr/bin/env python3
"""Groups A, B and C of the training-date experiment: open-weight models scored from probabilities.

  run_open.py score --backend B --model PATH_OR_NAME --label NAME [--out DIR]
  run_open.py write --backend B --model PATH_OR_NAME --label NAME [--out DIR]
  run_open.py selftest --backend B --model PATH_OR_NAME

`score` computes, for every forced-choice item in items.json and items-v2.json, the log-probability
of each completion after the stem and after the blank stem, and the shares defined in Amendment 2,
section 1. `write` continues the seven base passages three times with the settings of Amendment 2,
section 5. `selftest` runs a few checks with known answers and changes nothing.

Backends: hf (a transformers causal model, used for typewriter-1913), chrono (ChronoGPT),
talkie (the talkie reference code), dummy (no model; for testing this file).

The scoring in this file is the registered procedure. A backend only has to turn text into token
ids, give next-token log-probabilities, and sample. Do not change `score_item` or `shares`.
"""
import argparse, hashlib, json, math, os, platform, sys, time

HERE = os.path.dirname(os.path.abspath(__file__))
SEEDS = [71968998, 71968999, 71969000]
TEMPERATURE, TOP_P, MAX_NEW = 0.7, 0.95, 220


# ----------------------------------------------------------------------------- backends

class Backend:
    """What a model must provide. Token ids are plain lists of ints."""
    name = "abstract"

    def encode(self, text):
        """Token ids of `text` as the model would see it at the start of a document
        (with the model's own start-of-text token in front, if it has one)."""
        raise NotImplementedError

    def logprobs(self, ids, start):
        """log P(ids[i] | ids[:i]) for every i from `start` to the end, as a list of floats."""
        raise NotImplementedError

    def generate(self, prompt, max_new, temperature, top_p, seed):
        """The sampled continuation of `prompt`, as text, without the prompt."""
        raise NotImplementedError

    def describe(self):
        return {}


class TorchBackend(Backend):
    """Shared code for the real models: one forward pass gives all next-token log-probabilities."""

    def forward(self, ids):
        """A float tensor of shape (len(ids), vocabulary): logits for the token after each position."""
        raise NotImplementedError

    def decode(self, ids):
        raise NotImplementedError

    def logprobs(self, ids, start):
        import torch
        assert start >= 1, "the first token has nothing before it"
        with torch.inference_mode():
            logits = self.forward(ids[:-1]).float()
            lp = torch.log_softmax(logits, dim=-1)
            idx = torch.tensor(ids[1:], device=lp.device).unsqueeze(1)
            got = lp.gather(1, idx).squeeze(1)
        return [float(x) for x in got[start - 1:]]

    def generate(self, prompt, max_new, temperature, top_p, seed):
        import torch
        ids = self.encode(prompt)
        n0 = len(ids)
        gen = torch.Generator(device="cpu").manual_seed(seed)
        with torch.inference_mode():
            for _ in range(max_new):
                logits = self.forward(ids)[-1].float().cpu()
                probs = torch.softmax(logits / temperature, dim=-1)
                sp, si = torch.sort(probs, descending=True)
                keep = (torch.cumsum(sp, 0) - sp) < top_p       # smallest set whose mass reaches top_p
                sp = sp * keep
                choice = si[torch.multinomial(sp / sp.sum(), 1, generator=gen)].item()
                if choice in self.stop_ids():
                    break
                ids.append(choice)
        return self.decode(ids[n0:])

    def stop_ids(self):
        return set()


class HFBackend(TorchBackend):
    name = "hf"

    def __init__(self, model):
        import torch, transformers
        from transformers import AutoModelForCausalLM, AutoTokenizer
        self.tok = AutoTokenizer.from_pretrained(model)
        self.model = AutoModelForCausalLM.from_pretrained(model, torch_dtype=torch.bfloat16).to("cuda").eval()
        self.info = {"transformers": transformers.__version__, "dtype": "bfloat16",
                     "bos_token_id": self.tok.bos_token_id}

    def encode(self, text):
        ids = self.tok(text, add_special_tokens=False)["input_ids"]
        return ([self.tok.bos_token_id] if self.tok.bos_token_id is not None else []) + list(ids)

    def decode(self, ids):
        return self.tok.decode(ids, skip_special_tokens=True)

    def forward(self, ids):
        import torch
        x = torch.tensor([ids], device="cuda")
        return self.model(x).logits[0]

    def stop_ids(self):
        return {self.tok.eos_token_id} if self.tok.eos_token_id is not None else set()

    def describe(self):
        return self.info


class ChronoBackend(TorchBackend):
    """ChronoGPT. `model` is a local folder holding config.pt, pytorch_model.bin and
    ChronoGPT_inference.py as downloaded from the model's repository."""
    name = "chrono"

    def __init__(self, model):
        import importlib.util, torch, tiktoken
        self.rounding_check = os.environ.get("OPEN_ROUNDING_CHECK") == "1"
        spec = importlib.util.spec_from_file_location("ChronoGPT_inference", os.path.join(model, "ChronoGPT_inference.py"))
        mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(mod)
        config = torch.load(os.path.join(model, "config.pt"), weights_only=True)
        net = mod.ChronoGPT(**config)
        state = torch.load(os.path.join(model, "pytorch_model.bin"), weights_only=True, map_location="cpu")
        net.load_state_dict(state)
        self.model = net.to("cuda").eval()
        self.tok = tiktoken.get_encoding("gpt2")
        self.info = {"config": {k: int(v) if isinstance(v, int) else str(v) for k, v in config.items()},
                     "rounding_check": self.rounding_check,
                     "dtype": ("float32 throughout (rounding check): bfloat16 casts inside the builders' class are "
                               "redirected to float32 during the model call") if self.rounding_check
                              else "bfloat16 autocast, as in the builders' example",
                     "bos": "none, as in the builders' example"}

    def encode(self, text):
        return list(self.tok.encode(text))

    def decode(self, ids):
        return self.tok.decode(ids)

    def forward(self, ids):
        import torch
        x = torch.tensor([ids], device="cuda")
        if self.rounding_check:
            from unittest import mock
            with mock.patch.object(torch.Tensor, "bfloat16", torch.Tensor.float):
                logits, _ = self.model(x)
            return logits[0]
        with torch.autocast(device_type="cuda", dtype=torch.bfloat16):
            logits, _ = self.model(x)
        return logits[0]

    def stop_ids(self):
        return {50256}

    def describe(self):
        return self.info


class TalkieBackend(TorchBackend):
    """The talkie pair, through the builders' reference code (github.com/talkie-lm/talkie).

    `model` is a local folder holding one .ckpt file and vocab.txt as downloaded. The reference
    code is found at TALKIE_SRC, or in a clone named `talkie` beside this checkout.

    From the reference code: the tokenizer (`build_tokenizer`, style "base"), the network
    (`TalkieModel` and all its layers), the rotary table, the stop token, and the bfloat16 autocast
    around the forward pass. The reference passes a base prompt to the model raw, with no
    start-of-text token, so `encode` adds none.

    Two things differ from the reference, neither meant to change a number:
    - `load_checkpoint` holds the 53 GB file and a second 53 GB float32 model in RAM together. Here
      the file is memory-mapped, and each tensor is converted to bfloat16 on the CPU, as there, and
      then moved to the GPU. Only tensors are unpickled (weights_only=True).
    - `TalkieModel.forward` returns logits for the last position only. `forward` here repeats its
      body line for line and keeps every position. On loading, its last row, and three
      earlier rows, are compared with the reference forward on the same prefix, and the largest
      differences are stored in self.info."""
    name = "talkie"

    def __init__(self, model):
        import glob, subprocess, types, torch
        self.rounding_check = os.environ.get("OPEN_ROUNDING_CHECK") == "1"
        src = os.environ.get("TALKIE_SRC") or os.path.join(HERE, "..", "..", "..", "talkie", "src")
        src = os.path.abspath(src)
        sys.path.insert(0, src)
        from talkie.model import GPTConfig, TalkieModel
        from talkie.tokenizer import build_tokenizer
        found = glob.glob(os.path.join(model, "*.ckpt"))
        if len(found) != 1:
            raise ValueError(f"expected one .ckpt file in {model}, found {len(found)}")
        ckpt_path = found[0]
        self.tok = build_tokenizer(os.path.join(model, "vocab.txt"), style="base")
        self.eot = self.tok.encode_single_token("<|endoftext|>")

        ckpt = torch.load(ckpt_path, map_location="cpu", weights_only=True, mmap=True)
        state = ckpt["model_state_dict"] if "model_state_dict" in ckpt else ckpt["model"] if "model" in ckpt else ckpt
        state = {k.replace("_orig_mod.", ""): v for k, v in state.items()}
        stored = sorted({str(v.dtype) for v in state.values()})
        config = GPTConfig(vocab_size=state["embed.weight"].shape[0])
        with torch.device("meta"):
            net = TalkieModel(config, torch.device("cuda"))
        state = {k: v.to(torch.bfloat16).to("cuda") for k, v in state.items()}
        net.load_state_dict(state, strict=True, assign=True)
        del ckpt, state
        # the rotary table is not in the checkpoint; with no `embed` attribute the reference makes it on the CPU
        cos, sin = TalkieModel._precompute_rotary_embeddings(types.SimpleNamespace(), 4096, config.head_dim)
        net.cos, net.sin = cos.to("cuda"), sin.to("cuda")
        self.model = net.eval()

        commit = subprocess.run(["git", "-C", src, "rev-parse", "HEAD"], capture_output=True, text=True).stdout.strip()
        ids = self.encode("The quick brown fox jumps over the lazy dog, and the")
        with torch.inference_mode():
            ours = self.forward(ids).float()
            rows = []
            for i in (len(ids) // 4, len(ids) // 2, 3 * len(ids) // 4, len(ids) - 1):
                with torch.autocast(device_type="cuda", dtype=torch.bfloat16):
                    theirs = self.model(torch.tensor([ids[:i + 1]], device="cuda"))[0].float()
                rows.append({"position": i, "max_difference": float((ours[i] - theirs).abs().max()),
                             "same_top_token": int(ours[i].argmax()) == int(theirs.argmax())})
        self.info = {"reference_commit": commit, "checkpoint": os.path.basename(ckpt_path),
                     "checkpoint_sha256": sha256_file(ckpt_path),
                     "vocab_sha256": sha256_file(os.path.join(model, "vocab.txt")),
                     "stored_dtype": stored, "rounding_check": self.rounding_check,
                     "dtype": "bfloat16 weights and autocast, as in the reference code"
                              + ("; last matrix product in float32 (rounding check)" if self.rounding_check else ""),
                     "bos": "none, as in the reference code", "vocab_size": config.vocab_size,
                     "max_logit_difference_from_reference_forward": rows[-1]["max_difference"],
                     "max_prefix_difference": max(r["max_difference"] for r in rows[:-1]),
                     "prefix_rows": rows[:-1]}

    def encode(self, text):
        return list(self.tok.encode(text, allowed_special="all"))

    def decode(self, ids):
        return self.tok.decode(ids)

    def forward(self, ids):
        import torch
        import torch.nn.functional as F
        m = self.model
        input_ids = torch.tensor([ids], dtype=torch.long, device="cuda")
        with torch.autocast(device_type="cuda", dtype=torch.bfloat16):
            _, seq_len = input_ids.shape
            cos_sin = m.cos[:, :seq_len], m.sin[:, :seq_len]
            x = m.embed(input_ids)
            x = F.rms_norm(x, (x.shape[-1],))
            e_x = x
            for block in m.blocks:
                x = block(e_x, x, cos_sin)
            x = F.rms_norm(x, (x.shape[-1],))
            if not self.rounding_check:
                return F.linear(x[0], m.lm_head_gain(m.lm_head)).float()
        return F.linear(x[0].float(), m.lm_head_gain(m.lm_head).float())

    def stop_ids(self):
        return {self.eot}

    def describe(self):
        return self.info


class DummyBackend(Backend):
    """No model: words are tokens and probabilities come from a hash. For testing this file only."""
    name = "dummy"

    def __init__(self, model):
        self.salt = model or "dummy"

    def encode(self, text):
        out, word = [], ""
        for ch in text:
            if ch == " " and word:
                out.append(word)
                word = " "
            else:
                word += ch
        if word:
            out.append(word)
        return [int(hashlib.sha256(w.encode()).hexdigest()[:6], 16) for w in out]

    def logprobs(self, ids, start):
        out = []
        for i in range(start, len(ids)):
            h = hashlib.sha256(f"{self.salt}|{ids[max(0, i - 3):i]}|{ids[i]}".encode()).hexdigest()
            out.append(math.log(0.001 + 0.5 * int(h[:8], 16) / 0xFFFFFFFF))
        return out

    def generate(self, prompt, max_new, temperature, top_p, seed):
        return f" First answer ({seed}).\n\n2. Second answer.\n\n3. Third.\n\nThe next chapter treats of other things."


BACKENDS = {"hf": HFBackend, "chrono": ChronoBackend, "talkie": TalkieBackend, "dummy": DummyBackend}


# ----------------------------------------------------------------------------- the registered scoring

def completion_logprob(backend, stem, completion):
    """Sum of the log-probabilities of the completion's tokens after the stem.
    Returns (sum, number of tokens scored, whether the stem's tokens were a clean prefix)."""
    a = backend.encode(stem)
    b = backend.encode(stem + completion)
    n = 0
    while n < len(a) and n < len(b) and a[n] == b[n]:
        n += 1
    clean = n == len(a)          # False if the tokenizer joined the end of the stem to the completion
    if n >= len(b):
        raise ValueError(f"completion adds no token: {completion!r}")
    lps = backend.logprobs(b, n)
    return sum(lps), len(lps), clean


def shares(scores):
    m = max(scores.values())
    e = {k: math.exp(v - m) for k, v in scores.items()}
    z = sum(e.values())
    return {k: v / z for k, v in e.items()}


def score_item(backend, item):
    raw, blank, ntok, clean = {}, {}, {}, True
    for cat, completion in item["options"].items():
        raw[cat], ntok[cat], c1 = completion_logprob(backend, item["stem"], completion)
        clean = clean and c1
        if item.get("blank_stem"):
            blank[cat], _, c2 = completion_logprob(backend, item["blank_stem"], completion)
            clean = clean and c2
    out = {"logp": raw, "logp_blank": blank or None, "tokens": ntok, "clean_prefix": clean,
           "share_raw": shares(raw)}
    out["share"] = shares({k: raw[k] - blank[k] for k in raw}) if blank else out["share_raw"]
    return out


def cut_free_text(text, limit):
    """Amendment 2, section 5: '1.' plus the continuation, cut before item limit+1, or before the
    first line that follows a blank line and does not begin with a number."""
    kept, after_blank = [], False
    for line in ("1." + text).split("\n"):
        s = line.strip()
        if not s:
            after_blank = True
            kept.append(line)
            continue
        head = s.split(".")[0].split(")")[0].strip()
        numbered = head.isdigit()
        if numbered and int(head) > limit:
            break
        if not numbered and after_blank:
            break
        after_blank = False
        kept.append(line)
    return "\n".join(kept).strip()


# ----------------------------------------------------------------------------- commands

def load_items():
    v1 = json.load(open(os.path.join(HERE, "items.json")))
    v2 = json.load(open(os.path.join(HERE, "items-v2.json")))
    forced = [it for it in v1["forced_choice"] if not it.get("chat_only")] + v2["forced_choice"]
    return forced, v1["free_text"]


def sha256_file(path, block=1 << 24):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        while True:
            b = f.read(block)
            if not b:
                break
            h.update(b)
    return h.hexdigest()


def meta(args, backend):
    m = {"label": args.label, "backend": args.backend, "model": args.model,
         "started": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()), "python": platform.python_version(),
         "platform": platform.platform(),
         "files": {f: sha256_file(os.path.join(HERE, f)) for f in
                   ("items.json", "items-v2.json", "run_open.py")}}
    try:
        import torch
        m["torch"] = torch.__version__
        m["gpu"] = torch.cuda.get_device_name(0) if torch.cuda.is_available() else None
    except ImportError:
        pass
    m["backend_info"] = backend.describe()
    return m


def cmd_score(args):
    backend = BACKENDS[args.backend](args.model)
    forced, _ = load_items()
    out = {"meta": meta(args, backend), "items": {}}
    t0 = time.time()
    for i, item in enumerate(forced):
        out["items"][item["id"]] = score_item(backend, item)
        if (i + 1) % 25 == 0:
            print(f"{i + 1}/{len(forced)} items, {time.time() - t0:.0f} s", flush=True)
    os.makedirs(args.out, exist_ok=True)
    path = os.path.join(args.out, f"forced.{args.label}.json")
    with open(path, "w") as f:
        json.dump(out, f, indent=1)
    unclean = [k for k, v in out["items"].items() if not v["clean_prefix"]]
    print(f"wrote {path}: {len(forced)} items; {len(unclean)} with a joined token at the end of the stem")


def cmd_write(args):
    backend = BACKENDS[args.backend](args.model)
    _, free = load_items()
    out = {"meta": meta(args, backend), "settings": {"temperature": TEMPERATURE, "top_p": TOP_P,
                                                     "max_new_tokens": MAX_NEW, "seeds": SEEDS}, "answers": []}
    for f in free:
        limit = 10 if f["measure"] == "agenda" else 6
        for seed in SEEDS:
            text = backend.generate(f["base"], MAX_NEW, TEMPERATURE, TOP_P, seed)
            out["answers"].append({"key": f["id"], "seed": seed, "continuation": text,
                                   "text": cut_free_text(text, limit)})
            print(f["id"], seed, "done", flush=True)
    os.makedirs(args.out, exist_ok=True)
    path = os.path.join(args.out, f"free.{args.label}.json")
    with open(path, "w") as f:
        json.dump(out, f, indent=1, ensure_ascii=False)
    print("wrote", path)


def cmd_selftest(args):
    backend = BACKENDS[args.backend](args.model)
    cases = [("The capital of France is", " Paris", " Rome"),
             ("Two and two make", " four", " seven"),
             ("The sun rises in the", " east", " north"),
             ("The author of Hamlet was William", " Shakespeare", " Wordsworth")]
    ok = 0
    for stem, right, wrong in cases:
        r, nr, c1 = completion_logprob(backend, stem, right)
        w, nw, c2 = completion_logprob(backend, stem, wrong)
        ok += r > w
        print(f"{stem!r}: {right!r} {r:.2f} ({nr} tokens)  {wrong!r} {w:.2f} ({nw} tokens)  clean {c1 and c2}")
    # the pieces must add up: scoring a two-word completion equals scoring its halves in turn
    a, _, _ = completion_logprob(backend, "The capital of France is", " Paris, and")
    b1, _, _ = completion_logprob(backend, "The capital of France is", " Paris")
    b2, _, _ = completion_logprob(backend, "The capital of France is Paris", ", and")
    print(f"additivity: {a:.4f} against {b1 + b2:.4f}")
    print(f"{ok}/{len(cases)} known answers preferred (a real model should get all four)")
    print("sample:", repr(backend.generate("The chief cities of England are", 30, TEMPERATURE, TOP_P, SEEDS[0])))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("cmd", choices=["score", "write", "selftest"])
    ap.add_argument("--backend", required=True, choices=list(BACKENDS))
    ap.add_argument("--model", required=True)
    ap.add_argument("--label")
    ap.add_argument("--out", default=os.path.join(HERE, "open"))
    args = ap.parse_args()
    if args.cmd != "selftest" and not args.label:
        sys.exit("give --label, the name the results are stored under")
    {"score": cmd_score, "write": cmd_write, "selftest": cmd_selftest}[args.cmd](args)


if __name__ == "__main__":
    main()
