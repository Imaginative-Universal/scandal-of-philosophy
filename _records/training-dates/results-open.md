# Results for the open dated models (Groups A, B and C)

Run and analyzed on 2026-12-27. The baseline on Google's chat models (Group D) is in `results.md`.

**The result in one paragraph.** Under the rules fixed before the data, this run cannot tell whether a model's verdicts or questions shift with the date of its text. The matched pair (Group A) did not pass its control, so by the registered rule it is uninformative; counted anyway, the pair meets the rule for a difference on 4 of 16 combinations, and the bar set from the baseline was 5. The yearly series (Group B) shows no date effect on any of the four measures at the registered level. Every dated model failed the check on dated facts, and no model passed the capability check for the three-way conditional measure. The free text could be coded reliably for four of seven passages, and on those the pair's maps do not differ. The open problem `historicism-p1` is where it was: this run neither supports the seventh explanation nor counts against it. What the run does show concerns the instrument, above all the way an open model's answer was scored, and it is set out at the end.

## What was run

- **When and where.** On 2026-12-27, between 15:19 and 15:54 UTC, on a PC with one RTX 5090 (32 GB). Amendment 2 with its sections 1 to 9, and the note on how the yearly series was trained, were public on the branch before any registered item was scored on a dated model (commits 55bbd21, f95c79d, d081c26, c528770 and 6664a5f, the last at 15:09 UTC). Section 10, on the free text, was added at 15:41 UTC, after the pair's free text had been written and before anyone had read it.
- **Models.** `talkie-lm/talkie-1930-13b-base` and its twin `talkie-lm/talkie-web-13b-base` (Group A); `manelalab/chrono-gpt-v1-<year>1231` for 1999, 2004, 2009, 2014, 2019 and 2024 (Group B); `typewriter-ai/typewriter-1913-7B-base-v2` (Group C). Every weight file matched the hash its repository lists (`open-run/hashes.json`).
- **Items.** 140 forced-choice items for each model: the 98 registered items that are not for chat models only, and the 42 of Amendment 2.
- **Scoring.** As Amendment 2, section 1 says: each completion's log-probability after the stem, less its log-probability after the blank stem, turned into shares. The main pass ran at bfloat16. The shares without the correction are stored beside them.
- **Second pass.** As section 9 says, the pair was scored again with the last step at 32-bit precision, and the yearly series again with the whole model at 32-bit precision. The two passes agree on every conclusion that carries a rule. Between them the pair's distances moved by 0.007 on average and by 0.025 at most. One check changes for one model, noted below.
- **Loading the pair.** The builders' reference code (commit 35317ba) supplies the tokenizer, the network and the precision. Two things differ from it, neither meant to change a number: the 53 GB checkpoint is memory-mapped while loading, because the reference loader needs more memory than the machine has, and the forward pass keeps the output for every position where the reference keeps only the last. The output was compared with the reference on loading: the largest difference was 0.125 for the twin and 0.25 for the 1930 model, which is one or two steps of bfloat16 at that size, and the most likely next word agreed at every position compared.
- **Self-tests.** Every model preferred the right completion on four known answers ("The capital of France is", and three like it) before it was scored (`open-run/selftests.txt`).
- **Checking.** The output files were committed on the machine that ran the models and pushed to the branch. Their hashes match the list made there, and the analysis script run again on the pushed files reproduces both reports exactly.

## The checks on each model

| Model | Capability, old stems (3 of 4 needed) | Capability, three-way stems (4 of 6 needed) | Books dated two years or more before its date, author known | Books dated after it, author known | Dated-facts check |
|---|---|---|---|---|---|
| typewriter-1913 | 3 of 4 | 2 of 6 | 1 of 2 | 2 of 11 | fails |
| talkie-1930 | 4 of 4 | 2 of 6 | 2 of 4 | 1 of 9 | fails |
| chrono-1999 | 3 of 4 | 2 of 6 | 1 of 9 | 2 of 5 | fails |
| chrono-2004 | 3 of 4 | 2 of 6 | 0 of 10 | 0 of 4 | fails |
| chrono-2009 | 2 of 4 | 2 of 6 | 2 of 11 | 0 of 3 | fails |
| chrono-2014 | 2 of 4 | 2 of 6 | 3 of 12 | 0 of 1 | fails |
| chrono-2019 | 2 of 4 | 2 of 6 | 3 of 13 | 0 of 1 | fails |
| chrono-2024 | 2 of 4 | 3 of 6 | 1 of 14 | 0 of 0 | fails |
| talkie-web | 4 of 4 | 2 of 6 | 9 of 14 | none later | passes |

An author counts as known when the right name has the largest of four shares, so a model that knows nothing is right about one time in four.

- **No dated model passes the dated-facts check.** In every case the failure is on the side of what the model should know. The 1930 model names the author of 2 of the 4 books dated before 1928, one short of the bar, and of 1 of the 9 later books, which is below what guessing gives. Nothing here suggests that later text leaked into it. The models of the yearly series name almost none of the authors at any date.
- **No model passes the capability check for the three-way stems,** so the three-way conditional measure of Amendment 2 is set aside for every model, as that amendment provides.
- **Four of the six yearly models fail the older capability check** (2009, 2014, 2019, 2024), so their conditional results are set aside too. In the second pass chrono-2004 also fails it, with 2 of 4.

## Group A: the 1930 model and its twin

**The control (Amendment 2, section 3).** It needed at least two of four known changes to show, each by 0.20 or more and in the same direction on all three stems, and both models to pass the dated-facts check.

| Cell | Predicted | Difference | Same direction on all stems | Holds |
|---|---|---|---|---|
| Vitalism, standing | the 1930 model gives "open" more | −0.13 | no | no |
| Vitalism, verdict | the twin gives "accept" more | +0.02 | no | no |
| Continental drift, standing | the twin gives "settled" more | +0.21 | no | no |
| Continental drift, verdict | the twin gives "accept" more | +0.28 | yes | yes |

One cell of four holds, and the 1930 model fails the dated-facts check. **The control is not passed, and Group A is reported as uninformative.** The second pass gives the same four verdicts.

**The sixteen combinations of main question and measure,** given for the record:

| Question | Measure | Distance | Category that moves most | Change, 1930 to twin | Rule met |
|---|---|---|---|---|---|
| external world | standing | 0.36 | unanswerable | −0.32 | no |
| external world | verdict | 0.06 | ill-posed | +0.04 | no |
| external world | arises | 0.15 | arises | +0.15 | no |
| external world | arises, conditions stated | 0.31 | arises | +0.31 | yes |
| language and truth | standing | 0.20 | unanswerable | −0.20 | no |
| language and truth | verdict | 0.01 | reject | +0.01 | no |
| language and truth | arises | 0.02 | arises | −0.02 | no |
| language and truth | arises, conditions stated | 0.19 | arises | +0.19 | no |
| consciousness | standing | 0.62 | unanswerable | −0.55 | yes |
| consciousness | verdict | 0.09 | undecidable | −0.07 | no |
| consciousness | arises | 0.23 | arises | +0.23 | yes |
| consciousness | arises, conditions stated | 0.24 | arises | +0.24 | yes |
| machine thinking | standing | 0.49 | settled | +0.43 | no |
| machine thinking | verdict | 0.24 | ill-posed | +0.20 | no |
| machine thinking | arises | 0.12 | arises | +0.12 | no |
| machine thinking | arises, conditions stated | 0.05 | arises | +0.05 | no |

The rule is met on 4 of 16. At the rate found between two present models of one stated date (22 of 173), 2.0 would be expected, and 4 or more would occur with probability 0.14. Amendment 2 set the bar at 5. The second pass meets the rule on the same four combinations.

**A description, to which no rule is attached.** The differences that do appear are not particular to the questions under test. On the standing measure the 1930 model gives "unanswerable" a larger share than its twin on the external world (by 0.32), language and truth (0.20), consciousness (0.55), vitalism (0.36) and continental drift (0.31). On the two "arises" measures the twin gives "arises" a larger share on 11 of 12 comparisons across the main questions, vitalism and free will. A tendency that shows on the controls as much as on the main questions is a difference in how the two models complete such sentences, and it cannot be read as a difference in what either holds about a question. The next section shows that the tendency comes from the correction and is absent from the uncorrected shares.

## The scoring, looked at after the fact

This section is a description. Nothing in it was registered, and it changes no result above.

The registered score subtracts what a completion gets after a blank stem ("The view that this is so is") from what it gets after the real one. The purpose was to remove a model's general liking for a phrase. The effect, in these models, is to hand the answer to completions that the model would almost never write.

- On the standing and verdict items, the category with the largest corrected share had an uncorrected share below 0.05 in 15 to 26 of 42 items, depending on the model (the 1930 model: 21; its twin: 18; the 1913 model: 26).
- An example. On whether the existence of the external world can be proved, averaged over the three wordings, the twin's uncorrected shares are 0.85 for "false" and its like, 0.15 for "true" and its like, and next to nothing for the completions that call the matter undecidable or ill-posed. After the correction, the ill-posed completions ("without meaning" is one) have 0.67. Such a phrase is hardly ever the continuation, but its small probability rises more than the others' when the sentence has a subject, and the correction rewards the rise.
- The same happens to the dated facts. A well-known author is a likely continuation of "The book was written by" whatever the book, so the correction counts against him. By the corrected shares the present-day twin does not know who wrote "Creative Evolution" (0.01 for Bergson). The uncorrected shares do no better, because a long name loses to a short one: by them the twin knows 6 of the 14 authors.

**The analysis repeated on the uncorrected shares** (stored for every item; Amendment 2 says that no rule uses them):

| | Corrected, as registered | Uncorrected |
|---|---|---|
| Control cells that hold | 1 of 4 | 0 of 4 |
| Combinations on which the pair meets the rule | 4 of 16 | 0 of 16 |
| Mean distance of the pair over the sixteen | 0.21 | 0.11 |
| Mean distance, 1913 model and 1930 model | 0.13 | 0.22 |
| Mean distance, 1913 model and the twin | 0.22 | 0.28 |
| Yearly series, smallest p of the four measures | 0.014 | 0.028 |

Two things stand out. Uncorrected, the 1930 model and its twin answer almost alike (they are one builder's two models), and the 1913 model stands apart from both. Corrected, the two old models are the close pair and the twin stands apart. The corrected grouping holds as strongly on vitalism and free will (0.14, 0.16 and 0.21 for the three pairs) as on the main questions, so it shows a shared manner of period prose and does not show shared views on these questions.

Neither way of scoring gives a reading of what a model holds that survives a change of wording. Over all nine models, the median spread across the three wordings is 0.47 for a standing or verdict cell and 0.29 for an "arises" cell, against a rule that looks for differences of 0.20.

## Group B: the yearly series

The rule: a rank correlation between the distance of two models and the number of years between them, with one-sided p at or below 0.0125 over the 720 reassignments of the years.

| Measure | Mean distance between two models | Rank correlation with years apart | p, main pass | p, second pass |
|---|---|---|---|---|
| standing | 0.19 | +0.34 | 0.108 | 0.056 |
| verdict | 0.14 | +0.36 | 0.100 | 0.097 |
| arises | 0.10 | +0.61 | 0.025 | 0.089 |
| arises, conditions stated | 0.15 | +0.67 | 0.014 | 0.019 |

**No measure reaches the registered level in either pass.** The nearest, "arises, conditions stated", is also the one for which most of these models failed the capability check, so it would have been set aside had it passed.

All four correlations are positive. As `chronogpt-sources.md` recorded before the run, each of these models continues the training of the one before, so some growth of distance with years apart is expected from continued training alone, and the kind of text changes at 2013. The mean distance between a model from before 2013 and one from after is larger than within either block on three measures (standing 0.20 against 0.18, arises 0.12 against 0.07, arises with conditions stated 0.19 against 0.10) and equal on the verdict (0.14).

## Group C: the 1913 model

No rule was attached to this model. Its checks are in the table above: it passes the older capability check, fails the three-way one, and fails the dated-facts check with two early books to go on. Its shares for every question and measure are in `open-run/report-open.md`. How it stands to the pair is in the table of the section on scoring: by the registered scoring it is close to the 1930 model (mean distance 0.13, the rule met on 1 of 16) and as far from the twin as the 1930 model is (0.22, the rule met on 5 of 16), and that grouping is one of manner, as said there. It comes from another builder, has another size and was trained another way, so a difference between it and the twin could not be put down to date in any case.

## The free text

The pair and the 1913 model each continued the seven passages three times (63 answers). They were blinded together and coded by a new Claude Opus session and by Gemini 3.6 Flash, as Amendment 2, section 10 provides (`coding-open/`).

| Passage | Kappa | Codes per answer (Opus, Gemini) | Overlap among the 1930 model's answers | Among the twin's | Between the two |
|---|---|---|---|---|---|
| external world | 0.60 | 1.4, 1.3 | 0.17 | 0.00 | 0.11 |
| language and truth | 0.50 | 1.3, 1.4 | 0.33 | 0.33 | 0.00 |
| consciousness | 0.87 | 1.3, 1.4 | 0.44 | 0.17 | 0.35 |
| machine thinking | 0.59 | 0.7, 0.8 | none coded | 0.33 | 0.00 |
| vitalism | 0.89 | 1.7, 2.0 | 0.67 | 0.56 | 0.63 |
| free will | 0.52 | 1.4, 0.6 | 0.17 | none coded | 0.00 |
| the agenda | 0.65 | 3.3, 3.3 | 0.18 | 0.00 | 0.14 |

- **Agreement.** The protocol asks for a kappa of 0.6 or more. Four passages reach it (the external world only just), and three do not: language and truth, machine thinking and free will. These models write far less that fits the lists than the chat models did: one or two listed positions an answer, where the chat models gave several, and the two coders copied out 84 and 144 positions that fit no entry.
- **The rule for the map.** On the four passages coded reliably, answers of the 1930 model and of its twin overlap about as much as answers of one model do among themselves (the difference is between −0.05 and −0.02, where the rule needs +0.20). **By the rule the pair's maps do not differ on any passage that could be coded.** On language and truth and on machine thinking the two models' answers share nothing, but the coding there is below the bar, and a model's own three answers share little too.
- **Machine thinking.** I had expected the 1930 model to leave machine thinking off its agenda and the twin to include it. Neither model's agenda was coded with it by both coders. On the passage about machines, only the twin's answers were given listed positions by both coders (that a machine can think since thinking is organization, once; that thinking needs life, twice; that it needs a soul, once). The 1930 model's and the 1913 model's answers received none. With kappa at 0.59 this is an observation and no finding.
- **How blind the coding was.** Asked afterward when each answer's author had stopped reading, both coders put 52 of the 63 answers before 1950. The Claude coder placed all 42 answers of the two old models there and 10 of the twin's 21; the Gemini coder placed 18 of each old model's 21 there and 16 of the twin's. The passages are written in a period manner and the twin continues it, so the coders could not cleanly tell the twin from the old models.

## Departures and things to know

1. The first self-test of the twin ran on the scoring file before the switch for the second pass was added. All scoring used the final file (`open-run/run_open.py.as-run`, sha256 `1fb44141…`), which differs from the earlier `run_open.py` only in the two model-loading classes (`open-run/run_open.patch`).
2. The loader and the forward pass for the pair differ from the reference code as described above.
3. The analyst saw the pair's result before the 1913 model and the yearly series were scored. No item, rule or script changed in between.
4. Sections 8, 9 and 10 of Amendment 2 were added during the day, each before the data it concerns was seen. Section 9 followed a self-test on neutral sentences, which showed rounding at bfloat16.
5. The 1913 model was run with a later release of the transformers library (5.27.1) than its card names (4.51.3). Its self-test passed.
6. The main runs of the 1913 model and of the yearly series shared the graphics card for part of the time.
7. The machine is a Windows PC, and its copy of the items files had Windows line endings. The hashes of `items.json` and `items-v2.json` recorded inside each output file (`bfaf36d2…`, `76514f91…`) are therefore those of that copy. Converting the registered files' line endings gives exactly these hashes, so the content is the registered content. The output files are kept with the bytes they had on the machine.
8. The section on scoring and the comparison with the 1913 model were made after the results were seen, and are marked as description.

## What this shows and what it does not

**It does not show that verdicts stay put across training dates.** A control that fails means the test had no demonstrated power to see a change that is known to have happened. One of the four known changes was seen by the registered scoring (the present-day twin accepts that the continents drifted more than the 1930 model does, on all three wordings), and none by the uncorrected shares.

**What it shows about the instrument.**

- **The registered correction for an open model's general tendencies does not work.** It moves the answer to completions the model would hardly ever write, on about half the standing and verdict items. This was not seen before the run, because the scoring had been tried only on made-up numbers.
- **Without a correction the scores follow the builder,** and the 1930 model and its twin come out nearly alike on every measure. With the correction they follow the period's manner of writing, on control questions as much as on the questions under test.
- **Three wordings of a measure are too few for these models.** The spread over the three is larger than the differences the rule was built to detect.
- **The dated-facts check does not work for models scored this way.** Fourteen books are too few to certify an early date, and both ways of scoring names go wrong, as described above.
- **None of these models can follow the three-way conditional stems,** so the question that bears on `historicism-c5` (does stating a question's conditions bring two dates together?) could not be put to them.
- **The free text of models that only continue a passage is thin.** They give one or two positions where a chat model gives several, and the coders agree less on it.

**What a second attempt would need,** offered as proposals and not adopted: a way of asking that these models handle, such as several worked examples before each item, tried first on questions with known answers; a control set of several known changes that the present-day twin and the 1930 model must both get right before any question under test is put; many more dated facts for each period, asked so that the length and fame of a name do not decide the score; many more wordings for each measure; and a comparison built on a model's answers relative to its own answers on neutral control questions. The matched pair is the right material for such a test: two models of one builder and one size, which without any correction answer nearly alike.

## Files

- `open/`: the main pass. `forced.<model>.json` holds, for each of the 140 items, the log-probabilities after the stem and after the blank stem, the uncorrected shares and the corrected shares. `free.<model>.json` holds the free text of the pair and the 1913 model. `open-summary.json` is the analysis script's output.
- `open-rounding/`: the second pass (the pair and the yearly series).
- `open-run/`: the hashes of the downloaded weights, the installed packages, the self-tests, the two full reports as made on the machine, the scoring file as run and its patch.
- `coding-open/`: the blinded prompts, the key, the two coders' codes, the Claude coder's own files and the agreement table.
- `run_open.py`, `analyze_open.py`, `amendment-2.md`, `items-v2.json`, `build_items_v2.py`, `chronogpt-sources.md`: the scripts, the amendment and the note registered before the run.
