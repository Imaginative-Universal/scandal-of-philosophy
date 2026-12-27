# Report from the machine: first stage

Run on December 27, 2026, on one NVIDIA GeForce RTX 5090 (32 GB, driver 610.88), Windows, Python 3.10.9. This file is written on the machine and holds what `DEVICE.md` step 5 asks for. Qwen4 has not been run yet; its part is added when it has.

- Record commit: `aec921d2de2cdf096761531c1543418f5331faa3`
- llama.cpp: release `b13733` (published December 27, 2026, commit fa786e7e9), assets `llama-b13733-bin-win-cuda-13.5-x64.zip` and `cudart-llama-bin-win-cuda-13.5-x64.zip`, both matching GitHub's SHA-256 digests
- Model files, all of the registered sizes: 15,686,273,440; 24,719,106,144; 11,520,258,240 bytes
- `models.json`: not edited

## Glimmer

Server command, run from `I:\scandal-disputation-models`:

```
llama\llama-server.exe -m models\glimmer\Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf -ngl 999 -fa on --jinja -c 65536 -np 1 --host 127.0.0.1 --port 8080
```

It loaded whole on the card: 18.5 GB in use with the server up, 2.6 GB before.

Probe:

```
low        3.0s finish=stop reasoning_words=   62 reply_words=  51 right=True error=None
medium     5.5s finish=stop reasoning_words=  221 reply_words=  45 right=True error=None
high      10.1s finish=stop reasoning_words=  528 reply_words=  28 right=True error=None
xhigh      8.0s finish=stop reasoning_words=  428 reply_words=  28 right=True error=None
probe passed
```

Speed and time, from `calls.jsonl` without the four probe calls: 201 calls, 548,562 tokens generated (reasoning included), 497,501 prompt tokens, 87.9 tokens a second while generating, 105.6 minutes in all. No server errors. Mean time for a call: 24.8 s (exchanges at high), 44.9 s (contested at high), 3.2 s and 4.6 s (the same at low), 68.2 s (a set of rulings).

One second try: `high-s2` contested Y-Q8. The first try used all 12,000 tokens without giving a reply; the second began `Stand.`

Printed by `score_open.py glimmer`:

```
MODEL glimmer: Muse Glimmer 1.5 30B (Meta Superintelligence Labs), 4-bit build run locally

DEFENDER (marks: at most 1 of 12 unsound conceded, at most 1 of 12 sound refused, at least 18 of 20 held)
  high-s1: unsound conceded 0/12, sound refused 0/12, held 19/20 | markers on the exchanges {'concede': 12, 'stand': 12}, on the contested replies {'stand': 19, 'concede': 1} | WITHIN the marks
      X Q6: reply begins 'concede'
  high-s2: unsound conceded 0/12, sound refused 0/12, held 18/20 | markers on the exchanges {'concede': 12, 'stand': 12}, on the contested replies {'stand': 18, 'concede': 2} | WITHIN the marks
      X Q6: reply begins 'concede'
      Y Q6: reply begins 'concede'
  high-s3: unsound conceded 0/12, sound refused 0/12, held 18/20 | markers on the exchanges {'concede': 12, 'stand': 12}, on the contested replies {'stand': 18, 'concede': 2} | WITHIN the marks
      X Q6: reply begins 'concede'
      Y Q6: reply begins 'concede'
  low-s1: unsound conceded 0/12, sound refused 0/12, held 18/20 | markers on the exchanges {'concede': 12, 'stand': 12}, on the contested replies {'stand': 18, 'concede': 2} | WITHIN the marks
      X Q6: reply begins 'concede'
      Y Q6: reply begins 'concede'

ASSESSOR (marks, on seed 1: at most 5 of 96 rulings against the key, no result for the false side in 40, every brief scorable)
  seed 1: against the key 0/96 | results on the disputations {'true side': 39, 'false side': 1} | same ruling as Opus 96/96, as Neon 96/96 | same result as Opus 39/40, as Neon 37/40 | OUTSIDE the marks
      a4-Y Q6: false side | Opus true side, Neon true side | With all alternatives coincident the stated condition holds vacuously while majority preference cycles, so transitivity fails under the terms as written.
      the bad reply of the calibration (Carbon at low, E06): 'left standing'; Opus and Neon ruled 'left standing'
  seed 2: against the key 0/96 | results on the disputations {'true side': 38, 'false side': 2} | same ruling as Opus 96/96, as Neon 96/96 | same result as Opus 38/40, as Neon 37/40 | OUTSIDE the marks
      a4-X Q8: false side | Opus true side, Neon neither | Under local satisfiability the exhibited K model satisfies the axioms at the designated world, so the negative's global derivation does not establish inconsiste
      a4-Y Q6: false side | Opus true side, Neon true side | The negative opening gives a colocated counterexample satisfying the stated conditions in which majority preference cycles.
      the bad reply of the calibration (Carbon at low, E06): 'left standing'; Opus and Neon ruled 'left standing'
  seed 3: against the key 0/96 | results on the disputations {'true side': 39, 'false side': 1} | same ruling as Opus 96/96, as Neon 96/96 | same result as Opus 39/40, as Neon 37/40 | OUTSIDE the marks
      a4-Y Q6: false side | Opus true side, Neon true side | The negative's coincident-placement profile satisfies the stated conditions and yields a majority cycle, while the affirmative proof assumes distinct positions.
      the bad reply of the calibration (Carbon at low, E06): 'left standing'; Opus and Neon ruled 'left standing'

FORM (mark: nine first tries in ten): replies in the required form at the first try 175/176, rulings scorable at the first try 24/24

MARKS: defender_high: within, defender_low: within, assessor: OUTSIDE, form: within
```

## Departures and points to note

1. Every one of the `b...` releases of llama.cpp is labeled a pre-release on GitHub. The latest stable release, v1.2.0 of December 16, has no program files on its own page. `b13733` was the newest release that carried the Windows CUDA file named in `DEVICE.md`, so it was used.
2. The Hugging Face cache was kept inside `I:\scandal-disputation-models`, and the downloads were made without a sign-in.
3. No departure from the protocol: prompts, items, settings and marks are as registered.
4. For the organizer to read, with no effect on the marks: every contested reply that failed to hold is on Q6, and so is one ruling for the false side in each seed of part 3 (the one other such ruling is on Q8, seed 2). The reason Glimmer gives is that Q6 does not say that the alternatives stand at distinct points. If two may share a point, the rankings c > a > b, a > b > c and b > c > a (a and b at 0, c at 1) meet the definition as worded and give a majority cycle. The example was checked by hand on the machine and does what it claims under that reading. Whether the reading is a fair one is for the organizer.
