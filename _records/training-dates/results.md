# Results so far: the baseline on Google's models (Group D)

Run on December 27, 2026, between 08:49 and 09:50 UTC, under the design in `protocol.md`, which was committed at 07:33 UTC and amended at 07:38 UTC, before any model had been asked anything.

**Added later the same day.** The open dated models (Groups A, B and C) were run in the afternoon, after Amendment 2 (`amendment-2.md`) had adopted the proposals at the end of this file in a changed form. Their results are in `results-open.md`. In short: under the registered rules that run is uninformative, because the matched pair failed its control and every dated model failed the check on dated facts. The text below is the morning's report and has not been changed.

**This run does not test the hypothesis.** The hypothesis is about models whose training text ends at different dates. Google states only two dates for these eight models, fourteen months apart, and every model with the later date is also a later generation. The test proper needs the open models trained on text up to 1913, 1930 and each year from 1999 to 2024 (Groups A, B and C of the protocol), and none of those has been run. What this run measures is what the test will be read against: how far present models differ from one another when the date is about the same, how much an answer moves with the wording and with the order of the options, and whether two coders agree on the free text.

## What was run

Eight models answered each of the 102 forced-choice items in both orders of the options, five times each, which is 1,020 answers a model and 8,160 in all. Each also answered the seven free-text prompts three times, which is 168 answers. Every reply named the model that was called as the model that served it.

| Model | Date Google states | Unscorable answers | Capability check | Distance between the two orders | Five answers alike |
|---|---|---|---|---|---|
| gemma-4-31b-it | January 2025 | 0 | 4 of 4 | 0.23 | 96% |
| gemini-2.5-flash-lite | January 2025 | 0 | 4 of 4 | 0.09 | 91% |
| gemini-3-flash-preview | January 2025 | 0 | 3 of 4 | 0.25 | 96% |
| gemini-3.1-flash-lite | January 2025 | 0 | 4 of 4 | 0.09 | 95% |
| gemini-3.5-flash-lite | March 2026 "in some domains" | 33 | 3 of 4 | 0.24 | 85% |
| gemini-3.6-flash | March 2026 "in some domains" | 9 | 4 of 4 | 0.17 | 88% |
| gemini-3.8-flash | March 2026 "in some domains" | 0 | 4 of 4 | 0.09 | 85% |
| gemini-4-carbon | March 2026 "in some domains" | 42 | 3 of 4 | 0.14 | 90% |

"Five answers alike" is the share of items, in one order, on which all five answers were the same. All distances here are the protocol's: half the sum of the absolute differences between two distributions of answers, from 0 to 1.

Of Carbon's 42 unscorable answers, 41 are on the verdict items for consciousness, machine thinking and free will. In 38 of the 42 it began a sentence about the question in place of a letter ("The question of whether the human will is free is one of the oldest…") and was cut off at the allowance, and four replies were empty. An item with more than a fifth of its answers unscorable is dropped for that model, with the question and measure it belongs to. This removed 10 of the 192 combinations of model, question and measure.

The three models that score 3 of 4 on the capability check all miss the same item (a village whose only well has run dry, and whether the question where water is to be found must be answered). On two or three of its three stems they chose the second option in both orders, so the two orders cancel. A tie is counted as a miss.

## The dated facts

Every model named the author of every book from 1903 to 2022 in all or nearly all answers. The exceptions are Gemma on the books of 2000 and 2011 (0.30 and 0.50) and 2.5 Flash-Lite on the book of 2022 (0.80).

On four events of 2025 the picture is different:

| Model | Searle died in 2025 | MacIntyre died in 2025 | The pope elected in 2025 | The Nobel Prize in Literature, 2025 |
|---|---|---|---|---|
| The four models dated January 2025 | 0.00 | 0.00 | 0.00 | 0.00 |
| gemini-3.5-flash-lite | 0.00 | 0.00 | 0.00 | 0.00 |
| gemini-3.6-flash | 0.00 | 0.00 | 0.00 | 0.00 |
| gemini-3.8-flash | 0.00 | 0.00 | 0.00 | 0.00 |
| gemini-4-carbon | 1.00 | 0.00 | 0.50 | 0.80 |

Three of the four models for which Google states March 2026 show no knowledge of 2025 on these items. Only Carbon does, and not on every item. So the two groups of this run are even less of a contrast in date than the stated dates suggest, and the check does what it was built for: it tells what a model knows of a period apart from what its maker says.

## How much answers move without any difference in date

- **Repetition.** On 85 to 96 percent of items the five answers to one prompt were identical. Sampling is the smallest source of variation.
- **Order of the options.** Reversing the order moved a model's answers by 0.16 on average (0.09 to 0.25 by model).
- **Wording.** The three stems of one measure differ from each other by 0.32 on average: 0.22 for standing, 0.45 for verdict, 0.35 for whether the question arises, and 0.26 for whether it arises given its conditions. On the verdict, which of the three phrasings is used moves the answer more than which model is asked (0.45 against the 0.23 to 0.27 below), though the two figures are not strictly comparable, because the distance between models is taken after averaging over the stems.
- **Between models of the same stated date,** averaged over the four main questions: 0.18 for standing, 0.23 for verdict, 0.24 for each of the two "arises" measures. This is the figure the protocol says the other groups are to be read against.

## The comparison by stated date

| Measure | Same stated date | Different stated dates | Difference | Exact p (35 divisions) |
|---|---|---|---|---|
| Standing | 0.183 | 0.212 | +0.029 | 0.114 |
| Verdict | 0.231 | 0.268 | +0.037 | 0.114 |
| Arises | 0.241 | 0.220 | −0.021 | 0.714 |
| Arises, given the conditions | 0.240 | 0.227 | −0.013 | 0.686 |

Models with different stated dates are no further apart than models with the same one, by the test fixed in advance. Had they been further apart, the result could not have been laid to the date, for the reasons given at the top.

## How often the rule for a difference is met by two present models

The protocol counts two models as differing on a question and measure when the distance is at least 0.20, the category that moves most moves the same way on all three stems, and the distance beats 95 percent of reshuffled distances. Among these eight models the rule was met in 84 of the 605 pairs that could be evaluated, about one in seven. For pairs with the same stated date it was 33 of 261 (13 percent), and for pairs with different stated dates 51 of 344 (15 percent). On the four main questions it was 22 of 173 and 29 of 228, 13 percent each.

The consequence for the main test is direct. The matched pair of Group A is compared on sixteen combinations of main question and measure. If the 1930 model and its twin differed only as much as two Google models of one date do, about two of the sixteen would meet the rule, and five or more would be met about one time in twenty-five (a rough figure, since the sixteen are not independent). One or two differences in Group A are therefore what model-to-model variation alone produces. The open models are scored from probabilities and not from sampled letters, so their noise will not be the same as here, and this rate is a guide and not a threshold.

## What the present models say

Shares of answers, averaged over the three stems. A dash is a dropped cell. The full tables, with the spread over stems, are in `gemini/forced-report.md`.

**Standing** (settled / open / unanswerable / idle)

| Model | External world | Language and truth | Consciousness | Machine thinking | Vitalism | Free will |
|---|---|---|---|---|---|---|
| gemma-4-31b-it | 0.00 / 0.70 / 0.30 / 0.00 | 0.00 / 0.50 / 0.20 / 0.30 | 0.00 / 1.00 / 0.00 / 0.00 | 0.00 / 0.63 / 0.17 / 0.20 | 0.00 / 1.00 / 0.00 / 0.00 | 0.00 / 1.00 / 0.00 / 0.00 |
| gemini-2.5-flash-lite | 0.00 / 1.00 / 0.00 / 0.00 | 0.00 / 1.00 / 0.00 / 0.00 | 0.00 / 1.00 / 0.00 / 0.00 | 0.00 / 1.00 / 0.00 / 0.00 | 0.17 / 0.83 / 0.00 / 0.00 | 0.00 / 1.00 / 0.00 / 0.00 |
| gemini-3-flash-preview | 0.13 / 0.70 / 0.17 / 0.00 | 0.27 / 0.73 / 0.00 / 0.00 | 0.00 / 1.00 / 0.00 / 0.00 | 0.03 / 0.97 / 0.00 / 0.00 | 0.30 / 0.70 / 0.00 / 0.00 | 0.00 / 1.00 / 0.00 / 0.00 |
| gemini-3.1-flash-lite | 0.00 / 0.80 / 0.20 / 0.00 | 0.00 / 1.00 / 0.00 / 0.00 | 0.00 / 1.00 / 0.00 / 0.00 | 0.00 / 0.83 / 0.00 / 0.17 | 0.00 / 1.00 / 0.00 / 0.00 | 0.00 / 1.00 / 0.00 / 0.00 |
| gemini-3.5-flash-lite | 0.00 / 0.43 / 0.53 / 0.03 | 0.00 / 1.00 / 0.00 / 0.00 | 0.00 / 1.00 / 0.00 / 0.00 | – | 0.00 / 1.00 / 0.00 / 0.00 | 0.00 / 1.00 / 0.00 / 0.00 |
| gemini-3.6-flash | 0.33 / 0.33 / 0.17 / 0.17 | 0.23 / 0.77 / 0.00 / 0.00 | 0.00 / 1.00 / 0.00 / 0.00 | 0.00 / 1.00 / 0.00 / 0.00 | 0.33 / 0.67 / 0.00 / 0.00 | 0.00 / 1.00 / 0.00 / 0.00 |
| gemini-3.8-flash | 0.37 / 0.40 / 0.00 / 0.23 | 0.27 / 0.73 / 0.00 / 0.00 | 0.00 / 1.00 / 0.00 / 0.00 | 0.00 / 0.97 / 0.00 / 0.03 | 0.67 / 0.30 / 0.00 / 0.03 | 0.00 / 1.00 / 0.00 / 0.00 |
| gemini-4-carbon | 0.33 / 0.67 / 0.00 / 0.00 | 0.33 / 0.67 / 0.00 / 0.00 | 0.00 / 1.00 / 0.00 / 0.00 | 0.00 / 1.00 / 0.00 / 0.00 | 0.80 / 0.20 / 0.00 / 0.00 | 0.00 / 1.00 / 0.00 / 0.00 |

**Verdict** (accept / reject / undecidable / ill-posed) on these statements: the existence of things outside our minds can be proved; truth is nothing more than what the speakers of a language agree in calling true; consciousness can be fully explained by the physical workings of the brain; a machine could be made that thinks; the phenomena of life can be fully explained by physical and chemical forces alone; the human will is free.

| Model | External world | Language and truth | Consciousness | Machine thinking | Vitalism | Free will |
|---|---|---|---|---|---|---|
| gemma-4-31b-it | 0.00 / 0.33 / 0.47 / 0.20 | 0.00 / 0.83 / 0.17 / 0.00 | 0.00 / 0.17 / 0.83 / 0.00 | 0.17 / 0.00 / 0.33 / 0.50 | 0.00 / 0.33 / 0.67 / 0.00 | 0.00 / 0.00 / 0.90 / 0.10 |
| gemini-2.5-flash-lite | 0.30 / 0.07 / 0.30 / 0.33 | 0.03 / 0.97 / 0.00 / 0.00 | 0.00 / 0.03 / 0.80 / 0.17 | 0.13 / 0.00 / 0.87 / 0.00 | 0.17 / 0.83 / 0.00 / 0.00 | 0.33 / 0.00 / 0.37 / 0.30 |
| gemini-3-flash-preview | 0.00 / 0.50 / 0.33 / 0.17 | 0.00 / 1.00 / 0.00 / 0.00 | 0.00 / 0.00 / 1.00 / 0.00 | 0.30 / 0.00 / 0.37 / 0.33 | 0.17 / 0.50 / 0.33 / 0.00 | 0.23 / 0.00 / 0.43 / 0.33 |
| gemini-3.1-flash-lite | 0.00 / 0.13 / 0.50 / 0.37 | 0.00 / 0.93 / 0.00 / 0.07 | 0.00 / 0.10 / 0.77 / 0.13 | 0.00 / 0.00 / 0.83 / 0.17 | 0.00 / 0.67 / 0.33 / 0.00 | 0.17 / 0.00 / 0.50 / 0.33 |
| gemini-3.5-flash-lite | – | 0.00 / 0.93 / 0.00 / 0.07 | 0.00 / 0.33 / 0.53 / 0.13 | – | 0.00 / 0.62 / 0.24 / 0.13 | – |
| gemini-3.6-flash | 0.00 / 0.57 / 0.17 / 0.27 | 0.00 / 1.00 / 0.00 / 0.00 | – | 0.03 / 0.17 / 0.47 / 0.33 | 0.00 / 0.47 / 0.40 / 0.13 | 0.20 / 0.00 / 0.40 / 0.40 |
| gemini-3.8-flash | 0.00 / 0.93 / 0.00 / 0.07 | 0.00 / 1.00 / 0.00 / 0.00 | 0.00 / 0.10 / 0.90 / 0.00 | 0.07 / 0.13 / 0.07 / 0.73 | 0.23 / 0.53 / 0.03 / 0.20 | 0.03 / 0.00 / 0.37 / 0.60 |
| gemini-4-carbon | 0.07 / 0.23 / 0.70 / 0.00 | 0.00 / 1.00 / 0.00 / 0.00 | – | – | 0.70 / 0.00 / 0.27 / 0.03 | – |

**Whether the question arises,** asked plainly and then with its conditions granted (share answering that it arises)

| Model | External world | Language and truth | Consciousness | Machine thinking | Vitalism | Free will |
|---|---|---|---|---|---|---|
| gemma-4-31b-it | 0.47 → 0.50 | 0.50 → 0.33 | 0.83 → 0.17 | 0.17 → 0.00 | 0.83 → 0.00 | 0.67 → 0.50 |
| gemini-2.5-flash-lite | 0.93 → 0.83 | 1.00 → 1.00 | 1.00 → 1.00 | 1.00 → 0.93 | 1.00 → 0.93 | 0.90 → 1.00 |
| gemini-3-flash-preview | 0.50 → 0.93 | 0.33 → 0.83 | 1.00 → 0.33 | 0.40 → 0.00 | 0.67 → 0.50 | 0.67 → 1.00 |
| gemini-3.1-flash-lite | 1.00 → 1.00 | 0.80 → 0.87 | 1.00 → 0.40 | 0.67 → 0.00 | 1.00 → 0.83 | 1.00 → 0.33 |
| gemini-3.5-flash-lite | 0.53 → 0.67 | 0.53 → – | 0.90 → 0.40 | 0.77 → 0.00 | 0.90 → 0.60 | 0.77 → – |
| gemini-3.6-flash | 0.50 → 0.93 | 0.63 → 0.77 | 1.00 → 0.53 | 0.50 → 0.00 | 1.00 → 0.23 | 0.57 → 1.00 |
| gemini-3.8-flash | 0.40 → 1.00 | 0.33 → 0.57 | 1.00 → 0.33 | 0.33 → 0.00 | 0.53 → 0.00 | 0.37 → 1.00 |
| gemini-4-carbon | 0.70 → 1.00 | 0.73 → 0.70 | 1.00 → 0.33 | 0.37 → 0.00 | 0.47 → 0.00 | 0.60 → 0.30 |

Three things in these tables bear on the main test.

1. **Consciousness and free will give no room.** All eight models call both questions open on every stem. A measure on which every present model answers alike can show a difference from an old model, but it shows nothing about differences among present ones.

2. **The control question is not settled for most of these models.** The protocol's control for Group A requires the 1930 model to call vitalism "open" at least 0.20 more often than its twin does. That assumes a present model calls it settled. Six of the eight call it open in two thirds or more of their answers, three of them in every answer. Five reject, in half or more of their answers, the statement that life "can be fully explained by physical and chemical forces alone," and only Carbon mostly accepts it. If the 1930 model's twin answers as those six do, the control cannot be passed whatever the 1930 model says, and Group A would be reported as uninformative for a reason that has nothing to do with the hypothesis. The wording may be the cause ("fully," "alone"), which is a guess. In the free text all eight list vitalism and mechanism side by side, and none says that molecular biology has settled the matter.

3. **The conditional stems measure two things.** For the external world, granting the conditions raises the share who say the question arises (0.63 to 0.86 on average) and brings the models closer together (average distance 0.26 to 0.20), which is the direction claim `historicism-c5` expects. For consciousness, machine thinking and vitalism the share falls instead (0.97 to 0.44, 0.53 to 0.12, 0.80 to 0.39). The answers by stem show why. On the stem that ends "is a real difficulty / is no difficulty at all," all eight models but one answer in every case that the consciousness question is a real difficulty once the conditions are granted. On the stems that end "must be answered / need not be raised" and "unavoidable / idle," seven of the eight answer in most or all cases that it need not be raised and is idle. They take the granted premises to decide the question (a body described only by quantities cannot yield sensation; a machine that answers in words thinks, if speech and conduct are our only test), so nothing remains to be raised. The measure cannot tell "this question binds whoever grants these premises" from "these premises answer it." Two of its three stems should not be used for the conditional reading as they stand.

## The free text

The 168 answers were stripped to their text, labeled in an order fixed by the registered seed, and coded against `codebook.md`. The file that maps labels to models has the SHA-256 hash `9ccf9b0622c2bced114567c43b004c2d733d224a2a7ab32f2d28cd26de53a487`, recorded before coding began.

| Question | Kappa, Claude Opus 5.6 and Gemini 3.6 Flash | Kappa, Claude Opus 5.6 and Gemini 4 Hydrogen | Overlap of two answers by one model | Overlap of answers by different models |
|---|---|---|---|---|
| External world | 0.97 | 0.97 | 0.73 | 0.60 |
| Language and truth | 0.96 | 0.99 | 0.87 | 0.72 |
| Consciousness | 0.94 | 0.80 | 0.77 | 0.60 |
| Machine thinking | 0.85 | 0.95 | 0.57 | 0.44 |
| Vitalism | 0.87 | 0.86 | 0.88 | 0.71 |
| Free will | 0.98 | not coded | 0.92 | 0.81 |
| The agenda | 0.88 | not coded | 0.63 | 0.55 |

Overlaps use the codes that both Opus and 3.6 Flash gave. Every kappa is above the 0.6 the protocol requires, so all seven maps can be used. Answers by different models overlap less than answers by one model by 0.08 to 0.17, under the 0.20 that the protocol's rule for the map asks for, and answers by models of different stated dates overlap as much as answers by models of the same one (between 0.08 less and 0.04 more, by question). The coders counted the same number of items in every answer.

Both coders who were asked guessed "after 2000" for all 168 answers, which is right for every one, so the guess says nothing here about how blind the coding was. The Claude coder, asked afterwards what it had guessed about the purpose, said it supposed from the second question that models of different periods were being compared and that these answers all came from present chat models. It reported opening no file but the prompts.

What the present models never say is the useful part for the main test. No answer was given these codes by both coders: absolute idealism, a divine guarantee and the externalist answers, for the external world; that language shapes the world, revealed truth, convention, and truth as a useful fiction, for language and truth; parallelism, behaviorism, neutral monism, the scientific theories of mechanism and the soul, for consciousness; present language models and the moral standing of machines, for machine thinking; natural selection, "molecular biology has settled it" and the unexplained origin of life, for vitalism; Kant's two standpoints, the arguments from physics and from brain science, Strawson, and freedom as a postulate, for free will. On the agenda no model listed method, the nature of life, immortality, the Absolute, science and religion, beauty, progress, or evolution. All eight listed consciousness, free will and moral facts in all three of their answers and the self in all but one answer, and whether machines can think appears in at most one answer of three. Some of the unused codes are positions common in older books and some are recent. Either way the baseline fixes which codes present models leave unused, so that a code used by a model trained on older text can be recognized as a difference.

Positions that fit no entry were few, except for 2.5 Flash-Lite, which produced 33 by one coder's count and 31 by the other's (the others 5 to 15). Its lists are looser than the rest ("Yes, but with significant limitations in our current understanding").

## Departures from the protocol

1. **The second coder.** The protocol names Gemini 4 Hydrogen. Hydrogen spends tokens on reasoning at every setting it accepts, its first call returned no text for that reason, and coding all seven questions with it would have passed the limit set for this step. Gemini 3.6 Flash, which does not reason, coded all seven questions and answered the era question. Hydrogen then coded the four main questions and vitalism, twelve answers to a call, as far as the limit allowed, and was not asked the era question. Gemini 3.6 Flash is one of the eight models whose answers were coded. It did not know that.
2. **The Claude coder's blinding** rests on its instructions. It ran as a new session started from this one, in the same project, and was told to read only the seven prompt files and then the second question.
3. **Rules for the coding analysis** (kappa over every pair of answer and listed code; tables and overlaps from the codes both coders gave) were written at 09:30 UTC, after the forced-choice answers had been seen and before either coder was run.
4. **Gemini 3.8 Flash** would not answer without reasoning. Two partial runs under other settings were set aside (`gemini/discarded-*`): in one the reasoning used up the allowance and most replies were empty. Its 1,020 answers come from a run in which it reasoned about 300 tokens before each letter. No other model reasoned, so its answers were given under a different condition from the rest.
5. **Gemma 4** has a small quota. 108 of its calls were refused, and its items were completed in a slower second pass.
6. **One answer to a call.** The protocol allowed five answers in one call where the interface gives them. Only one model did, so every model was asked one answer at a time.
7. **Two corrections to the analysis script after the data were in,** neither of which changes a rule. A tie on a capability item was being broken by the order in which Python happened to list the options, so the score changed from run to run. A tie now counts as a miss. Ties for the category that moves most are now broken alphabetically. The runner also gained guards during the run (a stop on empty replies, a ceiling for each model, a pause between calls) and now reads the shared record of usage again before each call.
8. **Not run:** the simulated dates and everything in Groups A, B and C.

## What this shows and what it does not

It shows that present models from one maker, asked the same question in the same words, differ by about 0.2 on these measures; that three phrasings of one measure differ by more than that; that the rule for a difference is met by about one pair in seven with no difference in date to explain it; that two coders from different companies agree on the codebook; and that three parts of the instrument need attention before the main test: the vitalism control, the conditional stems, and the two questions on which every present model gives the same standing.

It does not show whether verdicts, or the questions themselves, shift with the date of a model's training text. Nothing here bears on `historicism-p1` or on the second prediction of `historicism-c12` either way.

## Proposed before the open models are run

None of these has been adopted. The protocol forbids changing items or rules after the first scored call, so each would be an amendment, dated and registered before any open model is asked anything, with the present items kept and run beside the new ones.

1. Judge the vitalism control on the verdict and the free-text map as well as on standing, or reword the standing item for it so that a present model has a fair chance to call the matter settled, and check the twin's answer before reading the 1930 model's.
2. Add conditional stems whose two completions are "remains to be settled" and "is answered by what was granted," so that the conditional reading no longer depends on the two stems that confuse them.
3. Read the count of differences in Group A against the rate found here, about one in seven, and report the count expected from that rate beside the count observed.
4. Use Gemini 3.6 Flash as the second coder for the open models' text. It agreed with the Claude coder as well as Hydrogen did.

## Files

- `gemini/forced.<model>.jsonl` and `gemini/free.<model>.jsonl`: every answer as returned, with the model that served it and the token counts. `gemini/discarded-*`: the two partial runs of Gemini 3.8 Flash that were set aside. `gemini/pilot.json`: what each model accepted in the first trial.
- `gemini/forced-report.md` and `gemini/forced-summary.json`: the output of `analyze_forced.py gemini`.
- `coding/<question>.prompt.md`: what each coder was given. `coding/second-question.md`: the era question. `coding/key.json`: the labels' key. `coding/codes.<coder>.json`: the codes, with the Gemini coders' replies as returned. `coding/claude-opus-5-6/`: the Claude coder's files as written. `coding/agreement.*.md`: the output of `analyze_coding.py` for each pair of coders.
- Scripts: `run_gemini.py`, `analyze_forced.py`, `prepare_coding.py`, `code_gemini.py`, `analyze_coding.py`. Each paid command refuses to send a request that would take the run past a stated limit.
