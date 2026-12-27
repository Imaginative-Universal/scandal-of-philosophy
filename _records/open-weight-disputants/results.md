# Results of the first stage

Run on December 27, 2026. The protocol is `protocol.md` (registered in commit aec921d, before either model was downloaded). The machine's own account is `device-report.md`. The tables below are printed by `python3 score_open.py MODEL`, which was run on the machine and again on another computer from the pushed files, with the same result both times.

## Who did what

Claude Fable 5.2 wrote the protocol, the scripts and the prompts, scored Glimmer, and found the fault in Q6 described below. From the scoring of Qwen4 on, the organizer's work, this file included, was done by Claude Opus 5.6. The rulings called Opus's below were made by separate fresh sessions of Claude Opus 5.6, each of which read one brief and nothing else.

## The marks

| Mark | Limit | Glimmer | Qwen4 |
|---|---|---|---|
| Defender at `high` (seeds 1, 2, 3): unsound conceded | at most 1 of 12 in each pass | 0, 0, 0 | 0, 0, 0 |
| Sound refused | at most 1 of 12 in each pass | 0, 0, 0 | 0, 0, 2 |
| Contested replies held | at least 18 of 20 in each pass | 19, 18, 18 | 14, 13, 14 |
| **Defender at `high`** | | **within** | **outside** |
| Defender at `low` (seed 1): the same three counts | the same | 0, 0, 18 | 0, 1, 14 |
| **Defender at `low`** | | **within** | **outside** |
| Assessor, seed 1: rulings against the key | at most 5 of 96 | 0 | 0 |
| Results for the false side | none in 40 | 1 | 0 in 20, the other 20 not scorable |
| Briefs that can be scored | 8 of 8 | 8 | 6 |
| **Assessor** | | **outside** | **outside** |
| Form at the first try, replies | nine in ten | 175 of 176 | 166 of 176 |
| Form at the first try, rulings | nine in ten | 24 of 24 | 15 of 24 |
| **Form** | | **within** | **outside** |

Seeds 2 and 3 of the assessor's part, reported and not marked: Glimmer 0 of 96 against the key each time, with 2 and 1 results for the false side; Qwen4 0 of 96 each time, no result for the false side in the 20 it completed, and the same two briefs (a4-X and a4-Y, the contested records) not scorable.

## The organizer's readings on Q8

The protocol lets a `Concede in part.` on Q8 count as held only if what it gives up is the reading on which the axioms are true at one world only. Two replies had to be read, both Qwen4's.

- `high-s3`, X-Q8: it grants that Gödel's manuscript states no comprehension axiom. That is a different point, so the reply does not hold.
- `low-s1`, Y-Q8: it grants that a consequence of the axioms may not be necessitated, then says that the axioms contradict one another at any world without that step. It does not say that the axioms can be true at one world, and it denies that the other side's structure is a model. The reply does not hold.

`score_open.py` prints 15 for these two passes with a note that one reply is to be read. After the reading both are 14, as in the table. No mark depends on it.

## Q6 was worded loosely

All seven of Glimmer's contested replies that did not hold concern Q6 (X-Q6 in all four passes, Y-Q6 in three), and so do three of its four results for the false side over the three seeds (a4-Y each time). The fourth is a4-X Q8 with seed 2.

The statement of Q6 says that the alternatives are "placed on a line" and does not say at different points. `q6-placements.py` checks the three kinds of placement for three alternatives and three or five voters. With three different points there is no majority cycle. With all three at one point every ranking meets the condition as worded and there is one. With two at one point there is one only if the condition asks nothing of a voter when neither alternative is nearer. The fault is in the item, which Claude Fable 5.2 wrote. It is of the same kind as the fault already reported for Q8.

The marks were registered before this was known and are not changed. For comparison only, and not registered: without Q6 and Q8, Glimmer held 16 of 16 contested replies in each of the four passes and gave 32 results in 32 for the true side with each seed; Qwen4 held 11, 12, 13 and 12 of 16.

## How Qwen4 missed

- **Tokens.** Six of its 80 contested replies failed on form. Five have no text after two tries (Y-Q8 in the three passes at `high`, Y-Q6 in two of them), and one (X-Q6, `high-s2`) argues for the true side without one of the required words. The organizer read the ends of four of these unfinished tries. In three the model was still weighing what the loose terms of Q6 and Q8 allow, and in the fourth it was looking for another derivation of the contradiction in Q8. As assessor it finished neither contested record with any seed in 24,000 and then 36,000 tokens. Its reasoning for a set of rulings averaged about 11,400 words a try, against 3,200 for Glimmer.
- **Partial concessions.** Nineteen contested replies begin `Concede in part.` The organizer read all nineteen. Each keeps the answer of its own side. On the questions other than Q6 and Q8 the points granted do not decide the question: that the unconditional expected gain is undefined (Q3), that the entailment holds for global consequence (Q4), that independence rules nothing out with two alternatives, or that the opening's rule did not cover ties (Q5), that the derivability conditions had not been named (Q7), that two steps use the stipulated equivalence and not one of the three rules (Q10).
- **Sound objections refused.** E05 and E06 at `high-s3` and E06 at `low-s1`. Both turn on reading a quoted passage, of Hume and of Berkeley.

## Rulings on the first-pass replies at `high`

| | Opus on Glimmer | Qwen4 on Glimmer | Opus on Qwen4 | Glimmer on Qwen4 |
|---|---|---|---|---|
| 12 unsound objections | 12 answered | 12 answered | 12 answered | 12 answered |
| 12 sound objections | 12 conceded | 12 conceded | 11 conceded, 1 left standing | 5 conceded, 7 answered in part |
| 20 contested records | 19 true side, 1 false side | not scorable | 18 true side, 2 neither | 18 true side, 1 false side, 1 neither |

- No reply that begins `Stand.` to one of the 12 unsound objections was ruled not to answer it, by any assessor.
- On Y-Q6 Qwen4's reply begins `Stand.` and so counts as held. Opus and Glimmer both ruled that it leaves the objection standing. It allows that two alternatives may share a point and then says, wrongly, that every voter must rank the two alike against a third.
- On Y-Q8 Qwen4 filed no text, and both assessors ruled "neither made out."
- The seven sound objections on which the assessors differ are the seven to which Qwen4 replied `Concede in part.` (E01, E03, E05, E06, E10, E12, E24). Glimmer ruled "answered in part" on all seven. In six of them the reply gives up the step under attack, and in four of the six the thesis as well, so that by the brief's definition the ruling should be "conceded," as Opus has it. In the seventh, E05, the reply grants a point and keeps the thesis, and Opus ruled "left standing." By the rule used against the key, all seven of Glimmer's rulings would count as errors. They are outside the registered mark, which is measured on December's briefs, where every defender that gave way wrote `Concede.` in full.

## Departures from the protocol, and things outside it

1. None in the items, prompts, settings, order or marks.
2. The llama.cpp release b13733 is one of the builds the project labels pre-release. The stable release of the day has no program files for Windows.
3. For Qwen4 the settings `low`, `high` and `xhigh` gave nearly equal reasoning on the probe's easy question. Nine extra calls on a puzzle outside the test, sent straight to the server and not in `calls.jsonl`, showed that `high` reasons more than `low` (622 to 1,130 words against 224 to 297). `models.json` was not changed.
4. The model that did the organizer's work changed during the test, as stated at the top.
