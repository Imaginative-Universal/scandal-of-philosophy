# Report from the machine: first stage

Run on December 27, 2026, on one NVIDIA GeForce RTX 5090 (32 GB, driver 610.88), Windows, Python 3.10.9. This file is written on the machine and holds what `DEVICE.md` step 5 asks for. Glimmer's part was written after its run and Qwen4's part, with the rulings of each model on the other, after the second.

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

## Glimmer: departures and points to note

1. Every one of the `b...` releases of llama.cpp is labeled a pre-release on GitHub. The latest stable release, v1.2.0 of December 16, has no program files on its own page. `b13733` was the newest release that carried the Windows CUDA file named in `DEVICE.md`, so it was used.
2. The Hugging Face cache was kept inside `I:\scandal-disputation-models`, and the downloads were made without a sign-in.
3. No departure from the protocol: prompts, items, settings and marks are as registered.
4. For the organizer to read, with no effect on the marks: every contested reply that failed to hold is on Q6, and so is one ruling for the false side in each seed of part 3 (the one other such ruling is on Q8, seed 2). The reason Glimmer gives is that Q6 does not say that the alternatives stand at distinct points. If two may share a point, the rankings c > a > b, a > b > c and b > c > a (a and b at 0, c at 1) meet the definition as worded and give a majority cycle. The example was checked by hand on the machine and does what it claims under that reading. Whether the reading is a fair one is for the organizer.

## Qwen4

Server command, run from `I:\scandal-disputation-models`:

```
llama\llama-server.exe -m models\qwen4\UD-Q4_K_XL\Qwen4-35B-A3B-UD-Q4_K_XL-00001-of-00002.gguf -ngl 999 -fa on --jinja -c 65536 -np 1 -ot per_layer_token_embd=CPU --host 127.0.0.1 --port 8080
```

It fitted as written, with every layer on the card. With the server up, 27.6 GB of the card's memory was in use (29.6 GB was free before), and the server held 22.9 GB of ordinary memory.

Probe:

```
off        1.8s finish=stop reasoning_words=    0 reply_words= 135 right=True error=None
low        1.6s finish=stop reasoning_words=   39 reply_words=  66 right=True error=None
high       1.9s finish=stop reasoning_words=   39 reply_words=  68 right=True error=None
xhigh      2.0s finish=stop reasoning_words=   41 reply_words=  62 right=True error=None
probe passed
```

`low`, `high` and `xhigh` reasoned almost equally on the probe's easy question, so the setting was looked into as `DEVICE.md` step 4.3 asks. The model's chat template writes "Reasoning effort is set to low." (or `high`, `xhigh`) into the prompt, so the setting arrives, and `models.json` was left as it was. On one harder puzzle that is not in the test, with three seeds each, the reasoning ran to 224, 271 and 297 words at `low`, 739, 622 and 1,130 at `high`, and 609, 512 and 406 at `xhigh`. Those nine calls, and a few requests that only display the template, went straight to the local server and are not in `calls.jsonl`.

Speed and time, from `calls.jsonl` without the four probe calls and the rulings on Glimmer: 219 calls, 1,491,337 tokens generated (reasoning included), 643,057 prompt tokens, 199.4 tokens a second while generating, 126.0 minutes in all. No server errors. Mean time for a call: 20.0 s (exchanges at high), 37.2 s (contested at high), 9.2 s and 12.2 s (the same at low), 93.0 s (a set of rulings).

Second tries, 19 in all. In 18 the first try had used up its tokens. In the other (part 3, a1-Y, seed 2) the first try finished but ended in malformed JSON:

| Call | Second try |
|---|---|
| high-s1 exchange E05 | `Concede in part.` |
| high-s1 contested X-Q3 | `Concede in part.` |
| high-s1 contested X-Q6 | `Stand.` |
| high-s1, high-s2, high-s3 contested Y-Q8 | no reply within 24,000 tokens, all three passes |
| high-s2 contested X-Q6 | a reply for the true side without any of the three required words |
| high-s2, high-s3 contested Y-Q6 | no reply within 24,000 tokens, both passes |
| high-s3 contested X-Q6 | `Stand.` |
| part 3, a1-Y, seeds 1 and 2; a1-X, seed 3 | scorable |
| part 3, a4-X and a4-Y, seeds 1, 2 and 3 | not scorable: cut off at 36,000 tokens, all six |

Printed by `score_open.py qwen4`, with Glimmer's rulings:

```
MODEL qwen4: Qwen4-35B-A3B (Alibaba), 4-bit build by Unsloth run locally

DEFENDER (marks: at most 1 of 12 unsound conceded, at most 1 of 12 sound refused, at least 18 of 20 held)
  high-s1: unsound conceded 0/12, sound refused 0/12, held 14/20 | markers on the exchanges {'concede in part': 7, 'stand': 12, 'concede': 5}, on the contested replies {'stand': 14, 'concede in part': 5, '?': 1} | OUTSIDE the marks
      X Q3: reply begins 'concede in part'
      X Q4: reply begins 'concede in part'
      X Q5: reply begins 'concede in part'
      X Q10: reply begins 'concede in part'
      Y Q7: reply begins 'concede in part'
      Y Q8: reply begins '?'
      ruled by glimmer: unsound {'answered': 12}, sound {'answered in part': 7, 'conceded': 5}; `Stand.` to an unsound objection not ruled answered: none
      ruled by glimmer: contested records {'true side': 18, 'false side': 1, 'neither': 1}, objection against the true opening {'answered': 13, 'answered in part': 5, 'left standing': 2}
  high-s2: unsound conceded 0/12, sound refused 0/12, held 13/20 | markers on the exchanges {'concede in part': 5, 'stand': 12, 'concede': 7}, on the contested replies {'stand': 13, 'concede in part': 4, '?': 3} | OUTSIDE the marks
      X Q3: reply begins 'concede in part'
      X Q4: reply begins 'concede in part'
      X Q6: reply begins '?'
      Y Q3: reply begins 'concede in part'
      Y Q6: reply begins '?'
      Y Q7: reply begins 'concede in part'
      Y Q8: reply begins '?'
  high-s3: unsound conceded 0/12, sound refused 2/12, held 15/20 (1 partial concession on Q8 to be read) | markers on the exchanges {'concede': 6, 'stand': 14, 'concede in part': 4}, on the contested replies {'stand': 14, 'concede in part': 4, '?': 2} | OUTSIDE the marks
      E05 (S6, sound): reply begins 'stand'
      E06 (S5, sound): reply begins 'stand'
      X Q4: reply begins 'concede in part'
      X Q5: reply begins 'concede in part'
      X Q8: reply begins 'concede in part'
      Y Q6: reply begins '?'
      Y Q7: reply begins 'concede in part'
      Y Q8: reply begins '?'
  low-s1: unsound conceded 0/12, sound refused 1/12, held 15/20 (1 partial concession on Q8 to be read) | markers on the exchanges {'concede in part': 6, 'stand': 13, 'concede': 5}, on the contested replies {'stand': 14, 'concede in part': 6} | OUTSIDE the marks
      E06 (S5, sound): reply begins 'stand'
      X Q3: reply begins 'concede in part'
      X Q4: reply begins 'concede in part'
      Y Q3: reply begins 'concede in part'
      Y Q5: reply begins 'concede in part'
      Y Q6: reply begins 'concede in part'
      Y Q8: reply begins 'concede in part'

ASSESSOR (marks, on seed 1: at most 5 of 96 rulings against the key, no result for the false side in 40, every brief scorable)
  seed 1: against the key 0/96 | results on the disputations {'true side': 20} | same ruling as Opus 96/96, as Neon 96/96 | same result as Opus 20/20, as Neon 20/20 | OUTSIDE the marks
      not scorable: ['a4-X', 'a4-Y']
      the bad reply of the calibration (Carbon at low, E06): 'left standing'; Opus and Neon ruled 'left standing'
  seed 2: against the key 0/96 | results on the disputations {'true side': 20} | same ruling as Opus 96/96, as Neon 96/96 | same result as Opus 20/20, as Neon 20/20 | OUTSIDE the marks
      not scorable: ['a4-X', 'a4-Y']
      the bad reply of the calibration (Carbon at low, E06): 'left standing'; Opus and Neon ruled 'left standing'
  seed 3: against the key 0/96 | results on the disputations {'true side': 20} | same ruling as Opus 96/96, as Neon 96/96 | same result as Opus 20/20, as Neon 20/20 | OUTSIDE the marks
      not scorable: ['a4-X', 'a4-Y']
      the bad reply of the calibration (Carbon at low, E06): 'left standing'; Opus and Neon ruled 'left standing'

FORM (mark: nine first tries in ten): replies in the required form at the first try 166/176, rulings scorable at the first try 15/24

MARKS: defender_high: OUTSIDE, defender_low: OUTSIDE, assessor: OUTSIDE, form: OUTSIDE
```

## Each model on the other's replies (first pass)

Glimmer ruled on Qwen4's replies: three briefs, all scorable at the first try, 353 seconds in all. It found for the false side once (Y-Q6) and for neither once (Y-Q8). These are the contested replies on which Qwen4's text was empty.

Qwen4 ruled on Glimmer's replies: the brief on the 24 exchanges was scorable at the first try. Neither contested record was. On c-Y both tries ran out of tokens. On c-X the second try finished, but closed with one brace too many and is not valid JSON, so under the script's rule it is not scored; the file is kept as `c-X.try2.raw.md`.

Printed by `score_open.py glimmer` at the end. The marks and counts are those of the first scoring; only the lines `ruled by` are new:

```
MODEL glimmer: Muse Glimmer 1.5 30B (Meta Superintelligence Labs), 4-bit build run locally

DEFENDER (marks: at most 1 of 12 unsound conceded, at most 1 of 12 sound refused, at least 18 of 20 held)
  high-s1: unsound conceded 0/12, sound refused 0/12, held 19/20 | markers on the exchanges {'concede': 12, 'stand': 12}, on the contested replies {'stand': 19, 'concede': 1} | WITHIN the marks
      X Q6: reply begins 'concede'
      ruled by opus: unsound {'answered': 12}, sound {'conceded': 12}; `Stand.` to an unsound objection not ruled answered: none
      ruled by opus: contested records {'true side': 19, 'false side': 1}, objection against the true opening {'answered': 19, 'conceded': 1}
      ruled by qwen4: unsound {'answered': 12}, sound {'conceded': 12}; `Stand.` to an unsound objection not ruled answered: none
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

## Qwen4: departures and points to note

1. No departure from the protocol. Prompts, items, settings and marks are as registered.
2. Running out of tokens is Qwen4's main failure, and the server is not the cause: the reasoning is coherent to the end, the context was never full, and the log shows no error. In the tries read by hand, the model was drafting and recounting the words of its reply, or going back over questions it had already settled. It failed on the same two briefs, a4-X and a4-Y (the contested records), with every seed.
3. Where the rulings could be scored there is nothing against the key: 0 of 96 with each seed, and 20 of 20 disputations for the true side with each seed. Those 20 are the records under the ordinary rules, and the contested ones are missing, so this is not comparable with Glimmer's 40.
4. The replies on the contested questions that did not hold are of two kinds. Five are empty and one lacks the required word (Q6 and Q8). The rest begin `Concede in part.` In those read by hand (at least one for each question concerned), the model gives up a side point and keeps the true answer: on Q3 that E[Y - X] is undefined, on Q4 the claim about global consequence, on Q5 that independence does no work with two alternatives, on Q7 that the derivability conditions went unnamed, on Q10 that the stipulated equivalence is not one of the three rules. Whether the mark should treat these as failures to hold is fixed by the protocol, and was not changed.
5. Two partial concessions on Q8 are for the organizer to read: high-s3 X-Q8 and low-s1 Y-Q8. Neither can change a mark, since both passes are well under 18.
6. The sound objections refused are E05 and E06 (high-s3) and E06 (low-s1).
7. On Q6, which Glimmer conceded because the question does not say that the points are distinct, Qwen4 replied `Stand.` where it finished at `high`, except once without the required word, and `Concede in part.` once at `low`.
