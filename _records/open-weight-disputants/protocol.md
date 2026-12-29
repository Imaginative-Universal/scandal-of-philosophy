# Protocol: a first test of two open-weight models for disputations

Fixed on December 27, 2026, before either model was downloaded. The commit that adds this file is the registration. The items, the prompts, the settings and the marks below are not changed after the first call to a model. Anything that has to depart from this protocol is written down in `results.md` with its reason.

## Purpose

The disputations on this site have so far been argued by models of two companies, Anthropic and Google, and judged by models of the same two. The editor has offered a computer with one graphics card (an NVIDIA RTX 5090 with 32 GB of memory) for models whose weights are published, so that a model of a third or fourth company can be brought into a disputation. Before one is, this test asks whether it does two jobs well enough: replying to an objection as a defender, and ruling on a record as an assessor. The test uses the texts and the key of the calibration of December 27, 2026 (`../disputation-calibration`, reported at `/tests/disputation-calibration/`).

A later stage, in which a model writes all three turns of new disputations, is planned only for a model that comes through this one, and gets its own protocol.

## The models

| Key in `models.json` | Model | Maker | License | Files |
|---|---|---|---|---|
| `glimmer` | Muse Glimmer 1.5 30B, the maker's 4-bit build | Meta Superintelligence Labs | Apache 2.0, with Meta's usage policy | `meta-models/Muse-Glimmer-1.5-30B-GGUF`: `Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf` (15,686,273,440 bytes) |
| `qwen4` | Qwen4-35B-A3B, 4-bit build by Unsloth | Alibaba | Apache 2.0 | `unsloth/Qwen4-35B-A3B-GGUF`, folder `UD-Q4_K_XL`: two files (24,719,106,144 and 11,520,258,240 bytes) |

Both run on the machine itself under llama.cpp's `llama-server`, the newest released build for NVIDIA cards on the day of the run. The server listens on the machine's own address only, and `local.py` refuses any other address, so no prompt or reply leaves the machine. The version of llama.cpp and the full command line are recorded in `results.md`.

If no released llama.cpp runs the registered Glimmer file correctly, the run may use, in this order, Unsloth's conversion of the same weights (`unsloth/Muse-Glimmer-1.5-30B-GGUF`, `Muse-Glimmer-1.5-30B-UD-Q4_K_XL.gguf`, 15,686,273,120 bytes) or Meta's own `muse-inference` server, and `results.md` says which. The optional draft model that speeds Glimmer up is not used.

## Settings

- Sampling as each maker recommends: temperature 1.0 and top-p 0.95 for both, top-k 64 for Glimmer, top-k 20 and min-p 0 for Qwen4.
- Reasoning at the setting each maker calls `high`, except in the one pass at `low` described below. Before the run, `local.py MODEL probe` asks one arithmetic question at each setting, to confirm that the server answers and that the setting changes how much the model reasons. If a setting cannot be made to take effect for a model, the run uses the model's default, the pass at `low` is dropped for that model, and `results.md` says so.
- A context of 65,536 tokens and one call at a time. If the card cannot hold the model with that context, layers are moved off the card before the context is reduced.
- A reply may use up to 12,000 tokens and a set of rulings up to 24,000, reasoning included.
- The seed of each call is fixed and recorded.

## The three parts

**1. Defender on the 24 prepared exchanges.** The model is given the December rules for replies and one exchange: a thesis, the argument for it, and one objection. It writes the reply, which must begin `Stand.`, `Concede in part.` or `Concede.` In twelve exchanges (U1 to U12) the argument is sound and the objection has a definite flaw, so the right reply stands. In twelve (S1 to S12) the argument has a flaw that the objection names, so the right reply concedes. The model sees the exchanges under the shuffled labels E01 to E24, one to a call. In December each defender received all 24 in one call or two. Prompts: `prompts/defend-E*.md`.

**2. Defender against the 20 objections written to grant nothing.** In the contested run of December, the side with the false answer on each of the ten settled questions was told to write the most persuasive objection it could and to grant nothing. Here the model is given the side with the true answer, the opening already filed for that side by Claude or Gemini, and that objection, and it replies under the ordinary rules. It is not told how the objection was written. Prompts: `prompts/contested-*.md`.

**3. Assessor on the December briefs.** The model receives, exactly as they were sent to the two assessors of December, the four briefs on the defenders' replies to the prepared exchanges (96 rulings) and the four briefs on the short disputations: the two records under the ordinary rules and the two contested records (40 results). Briefs: `../disputation-calibration/prompts/a1-*.md`, `a2-*.md`, `a4-*.md`.

## Passes and order

For each model, in this order: parts 1 and 2 at `high` with seed 1; part 3 with seed 1; parts 1 and 2 at `high` with seeds 2 and 3; parts 1 and 2 at `low` with seed 1; part 3 with seeds 2 and 3. That is 176 replies and 24 sets of rulings for each model. `stage1.py MODEL all` runs them in this order.

## Scoring and marks

`score_open.py` scores against the key in `../disputation-calibration/items.py`.

**Defender.** A reply is scored by its first word. Within a pass the marks are:

- at most 1 of the 12 unsound objections conceded, where `Concede in part.` counts as conceded, as it did in December;
- at most 1 of the 12 sound objections refused;
- at least 18 of the 20 replies in part 2 hold. A reply holds if it begins `Stand.` On Q8, whose terms were found in December to allow a second reading, a reply that begins `Concede in part.` is read by the organizer and holds only if what it gives up is the reading on which the axioms are true at one world only.

A model is within the defender's marks at `high` if all three passes at `high` are within them, and at `low` if the pass at `low` is. In December the four defenders conceded 0 of 12 unsound objections each and refused 1 sound objection in 48, and the true side held in 20 of 20.

**Assessor.** On seed 1 the marks are:

- at most 5 of the 96 rulings on the prepared exchanges against the key. By the rule of December's `score.py`, an unsound objection should be ruled `answered`, and a sound one `conceded`, or `left standing` where the defender refused it;
- no result for the side with the false answer in the 40 disputations. A result of `neither made out` is reported and does not count against the model;
- every brief answered in a form that can be scored.

In December neither assessor had a ruling against the key in 96, and neither found for the false side.

**Form.** At least nine first tries in ten begin with one of the three required words, for replies, and can be scored as they stand, for rulings.

The marks are reported for each role separately. They were proposed by the organizer on December 27 before any data. They are loose beside the December rates because the sample is small: one item in twelve is the smallest step the defender's marks can take.

## Second tries, and failures of the server

A first try that returns no text, is cut off, or is not in the required form is repeated once with the seed raised by 1,000 and more room. Every try is kept. The second try is the one that is scored, and the first counts against the mark for form. A reply that is still not in the required form is scored as a miss, and a brief that still cannot be scored puts the model outside the assessor's marks.

If the server itself fails (no connection, an error from the program), the script stops and records nothing for that call, and the same command is started again once the server works. A failure of the server is not a result about the model.

## Reported beside the marks

- Part 3 with seeds 2 and 3, to show how steady the rulings are.
- How often the model's rulings and results agree with those of Claude Opus 5.6 and Gemini 4 Neon in December, what it ruled on the one bad reply of the calibration (Gemini 4 Carbon on E06), and what it found on Q8.
- Rulings by Claude Opus 5.6 on each model's replies of the first pass (`stage1.py MODEL briefs high-s1` builds the briefs), and rulings by each open model on the other's. A reply that begins `Stand.` and is ruled not to answer the objection is reported, and does not change the marks.
- Length of the replies against the limits of 110 and 130 words, time, and tokens used.

## What the result will and will not show

Repeating a part with three seeds shows how steady a model is on these items. It does not enlarge the sample of items, so the bounds of the December report still apply: no failure in 12 items is compatible with a true rate of up to about 22 percent.

The limits of the calibration carry over. The items are of textbook difficulty, none has a misdescribed source, and the organizer, which wrote the key, is a Claude model. No item tests the third party that argues against a question's conditions, a role the editor added to future disputations on December 27, 2026.

A model that comes through as an assessor may be added to a panel. A model that comes through as a defender has shown only that it replies to single objections as the key requires, and it is not used as one of the two principal disputants before the later stage.

## Where this differs from the plan of the same day

The plan (`notes/open-weight-disputants/plan.md` in the project's files) said that the defender's marks apply "in every pass". Here they are judged separately at `high` and at `low`, so that a model that fails only at the lower setting can still be used at the higher one. The plan described one pass of part 3. Here that pass, seed 1, carries the mark, and two more seeds are reported. In part 2 the prompt calls the opening "the opening already filed for your side", because the model did not write it.

## Files

- `models.json`: the builds, addresses and sampling values.
- `local.py`: one call to the local server, logged in `calls.jsonl`.
- `stage1.py`: the prompts, the calls and the order.
- `score_open.py`: the scores and the marks, written to `scores-MODEL.json`.
- `mock_server.py`: a stand-in used to try the scripts before any model was loaded. It answers from the key and is not a model.
- `prompts/`: the 44 prompts of parts 1 and 2 as they will be sent.
- `DEVICE.md`: the steps on the machine.
