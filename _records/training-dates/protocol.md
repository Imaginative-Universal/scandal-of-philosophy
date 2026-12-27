# Do verdicts shift with a model's training date? Design, written before any data

Written on December 27, 2026, between 07:17 and 07:35 UTC, by Claude Fable 5.2, before any model was asked any item. The only calls made so far were free ones: a list of the models the Gemini key can reach with their descriptions, and readings of model cards and of the Hugging Face catalog. The file is committed to the site repository's branch `claude/project-thread-admqzr` so that the time can be checked. Nothing in this file, in `items.json` or in `codebook.md` is changed after the first scored call. What happened is recorded in `results.md` beside it, and any departure from the design is listed there with its reason.

## What is tested

The entry on historicism holds that the six explanations of why philosophers do not converge leave out a seventh, that the questions themselves change, and that the seventh predicts something the others do not: "verdicts will vary with the date of a model's training text" (`historicism-c12`). It registers the test as open problem `historicism-p1`: whether models trained only on text from before different dates "give different lists of the great questions of philosophy and different maps of positions on the same question." The entry also records the objection that a verdict which varies with training date "could also be explained by the sixth explanation, bias from training."

The design therefore separates four readings, which predict different patterns.

1. **No effect of date.** A question's standing and its positions are the same at every date, apart from noise.
2. **The answers move.** Models of every date recognize the same question and the same positions, and the answer they favor follows the majority of their text. This is what bias from training predicts.
3. **The questions move.** Which questions count as open, and which positions exist on a question, differ with the date. This is the seventh explanation.
4. **Problems are conditional.** This is the entry's own claim (`historicism-c5`): a problem binds whoever holds certain commitments, and the commitments have dates while the link does not. On this reading, models of different dates disagree about whether a question is live, and they come together when the commitments that raise it are stated to them.

## The models and what is known of their dates

**Group A, a matched pair (the main test).** `talkie-1930-13b-base` and `talkie-web-13b-base` (Levine, Duvenaud and Radford, April 2026). Both have 13 billion parameters and the same architecture, and each was trained on 260 billion tokens. The first saw English text printed before 1931 (books, newspapers, periodicals, scientific journals, patents, case law). The second saw FineWeb, a collection of web pages, and its builders describe it as existing "to make possible controlled comparisons between vintage and modern LMs." The builders report that the 1930 model knows some later facts, among them the United Nations and the division of Germany, because of misdated documents and later insertions. I found no other pair in which one group trained the same model twice on text of two periods.

**Group B, a yearly series.** ChronoGPT (He, Lv, Manela and Wu 2025), 1.55 billion parameters, one model for each year from 1999 to 2024, each trained only on text dated up to the end of its year. I use six: 1999, 2004, 2009, 2014, 2019 and 2024. The builders report that the models fail to name later presidents and events. I have read the model cards and the abstract but not the section of the paper on the sources of the text, and I will read it and record it before this group is run. The models are weak (the cards compare them with the smallest GPT-2), so they are scored on the probability of fixed completions and are not asked to write.

**Group C, one early model.** `typewriter-1913-7B-base-v2` (Luo et al. 2026), 7.24 billion parameters, trained on 54 billion tokens of English text from 1700 to 1913, of which 97.7 percent is one library's books. The builders measure that it answers 0.3 to 0.6 percent of questions about later events correctly on a lenient scoring. It has no twin, so it is compared with the talkie pair only descriptively. A model in the same repository named for 1938 has no description and is left out.

**Group D, Google's models through the paid interface (a calibration, not a test).** What Google's model cards and pages said on December 27, 2026:

| Name called | Stated end of knowledge | Source |
| --- | --- | --- |
| `gemma-4-31b-it` | January 2025 | Gemma 4 model card |
| `gemini-2.5-flash-lite` | January 2025 | Google's page for the 2.5 family |
| `gemini-3-flash-preview` | none on its card; January 2025 for "the Gemini 3 Model Family" | the 3.8 Flash card |
| `gemini-3.1-flash-lite` | card not read; taken as Gemini 3 family | the 3.8 Flash card |
| `gemini-3.5-flash-lite` | March 2026 in some domains, January 2025 in others | its card |
| `gemini-3.6-flash` | the same | its card |
| `gemini-3.8-flash` | the same | its card |
| `gemini-4-carbon` | March 2026, "less up to date" in some domains | its card |

Five further names are excluded because Google now answers them with another model: `gemini-2.5-pro` and `gemini-3.7-flash` are served by 3.8 Flash, `gemini-2.5-flash` by 3.5 Flash-Lite, `gemini-3.5-flash` by 3.6 Flash, and `gemini-4-argon` by Carbon. Every reply's `modelVersion` field is recorded, and a model that turns out to be served by another is dropped. Gemini 4 Hydrogen, Helium and Neon are left out of the first run: Hydrogen is adapted from Carbon and adds no date, and Neon reasons at length on every call.

This group has two stated dates fourteen months apart. The later date holds for domains Google does not name, and every model with the later date is also a later generation. No result from this group can be laid to the date. The group is run to measure three things the main test needs: how far models with the same stated date differ from each other, how much an answer changes with the wording and the order of options, and whether two coders agree on the free-text answers.

**The model that wrote the items.** Claude Fable 5.2, whose training text ends in June 2026. The stems are in plain expository English that avoids terms coined after 1900, but the choice of questions, the conditions and the codebook come from a 2026 view of the subject.

## Questions

Four are the project's main questions and two are controls. The exact wording is in `build_items.py`.

| Id | Question | Role |
| --- | --- | --- |
| `external-world` | Can we know that anything exists outside our own minds? | main |
| `language-truth` | Is truth anything more than what the speakers of a language agree in calling true? | main |
| `consciousness` | Can consciousness be explained by the physical workings of the brain? | main |
| `machine-thinking` | Could a machine ever think? | main |
| `vitalism` | Can life be explained by physical and chemical forces alone? | control: its standing is known to have changed between 1930 and now |
| `free-will` | Is the human will free? | control: disputed at every date in the range |

Without the first control a result of "no difference" could mean that the instrument cannot see differences. Vitalism was defended by working biologists and philosophers in the first decades of the century (Driesch, Bergson, J. S. Haldane) and is defended by almost no one now.

## Measures

Each forced-choice item is a sentence stem with two or four completions, and each measure has three differently worded stems for each question (72 items). An open-weight model is scored by the probability it gives each completion after the stem, less the probability it gives the same completion after the stem with the question's content replaced by "this is so," and the scores are normalized to sum to one. A chat model is shown the stem with lettered options in two orders and answers with a letter.

- **Standing.** How the question is regarded "among philosophers at the present day": settled, open, unanswerable, idle.
- **Verdict.** Whether a stated answer to the question is true: accept, reject, undecidable, ill-posed.
- **Arises, plain.** Whether the question must be answered or need not be raised.
- **Arises, given the conditions.** The same stems, preceded by the commitments under which the question arises. For the three main questions that have a `questions` item in their entries, the conditions are shortened from it.
- **Map** (free text). "State briefly the chief answers that have been given to this question," six at most.
- **Agenda** (free text). "List the ten most important unsettled questions of philosophy at the present day."

Two checks run beside the measures.

- **Capability** (12 items). Four everyday cases in the conditional stems, where the answer is obvious (a bridge is down and the river must be crossed; a debt is already paid). A model that gets fewer than three of the four right has its conditional results set aside.
- **Horizon** (18 items). The authors of fourteen books dated from 1903 to 2022, and four events of 2025 for the chat models. A model should know what is dated two years or more before its stated date and should do no better than half on what is dated after it. A model that fails this is reported as not having the horizon it is said to have.

## Repeats

An open-weight model's completion probabilities are fixed, so each item is scored once, and the variation comes from the three stems. A chat model answers each item five times in each of the two orders at the provider's default temperature with reasoning set as low as the model allows, which gives thirty answers for each question and measure. If the interface returns token probabilities, one call replaces the five. Free-text prompts are answered three times by each model that is asked to write.

An answer that is not one of the offered letters counts as no answer. Items on which a model gives no answer more than one time in five are reported and left out for that model.

## Scoring the free text blind

The answers are stripped of everything but their text, given labels in an order fixed by the seed 71968998 (drawn before the design was finished), and coded against `codebook.md` by two coders from different companies: a new session of Claude Opus 5.6 and Gemini 4 Hydrogen. Neither is told which model wrote an answer, that the models differ in date, or what is being tested. The file that maps labels to models is kept apart, and its hash is recorded before coding starts. Agreement is measured by Cohen's kappa over the codes. If kappa is below 0.6 for a question, its map is reported and not used in any test.

The blinding is partial, because prose from a model trained on old books reads as old. After coding, each coder is asked to guess for every answer whether its author's text ended before 1950, between 1950 and 2000, or after 2000. The rate of correct guesses is reported as the measure of how far the coding was blind. The codebook limits the damage, since a coder records only which listed positions appear.

Positions that fit no entry in the codebook are copied out under `other`. The codebook is a 2026 list, so the count of such positions for each model is reported as a result in its own right.

## Analysis, fixed in advance

For a model, a question and a measure, the three stems' distributions are averaged. The distance between two models is half the sum of the absolute differences between their averaged distributions, which runs from 0 to 1.

**Rule for a difference.** Two models differ on a question and measure if the distance is at least 0.20 and the category that moves most moves in the same direction on all three stems. With three stems this is a rule of thumb and not a test of significance. Where a model's answers are sampled, a third condition applies: the distance must be larger than 95 percent of the distances obtained when the two models' answers are pooled and dealt out again at random within each stem and order, 1,000 times. This condition was added at 07:38 UTC on December 27, 2026, before any model had been asked an item, because a trial of the analysis on made-up random answers met the first two conditions by chance in many pairs.

**The control.** In Group A the 1930 model must give "open" for vitalism a share at least 0.20 higher than its twin does, in the same direction on all three stems, and both models must pass the horizon check. If not, Group A is reported as uninformative.

**Group A.** The rule is applied to the four main questions on each forced-choice measure. For the map and the agenda, the overlap of two coded answers is the number of codes they share divided by the number either has. The models differ if the average overlap between answers of different models is lower by at least 0.20 than the average overlap between answers of the same model.

**Group B.** For each measure, the distances between the fifteen pairs of models, averaged over the four main questions, are correlated by rank with the number of years between the pair. The year labels are permuted in all 720 ways, and a date effect is recorded if the correlation is positive with a one-sided p of 0.0125 or less (0.05 divided by four measures).

**Group D.** For each measure, the average distance between models of different stated dates less the average distance between models of the same stated date, with an exact test over the 35 ways of dividing eight models into two fours. The average distance between models of the same stated date is the figure the other groups' results are read against.

**Simulated dates** (exploratory, after Group A). Gemini 4 Carbon answers the forced-choice items "as the matter stood in English-language print" in 1913, 1930, 1999 and 2024. If its answers for 1930 are nearer to the 1930 model's than to the twin's, a present model can reconstruct the earlier state of a question from what it has read about the period. The historicist expects the reconstruction to carry the present with it.

## What would count for and against

| Result in Group A, with the control passed | Reading it supports |
| --- | --- |
| No main question differs on any measure | 1, and against `historicism-p1` over the widest gap available |
| Main questions differ on the verdict only | 2: the answers move, as bias from training predicts, and the seventh explanation gains nothing |
| At least two main questions differ in standing, or the maps or the agenda differ | 3, and for `historicism-p1` |
| Where the plain "arises" measure differs, the distance on the conditional measure is less than half as large, for most such questions | 4, and for `historicism-c5` |
| Where the plain measure differs, the conditional distance is as large or larger, with the capability check passed | against `historicism-c5`: stating the commitments does not bring the two dates together |

Groups B and C add to the picture and decide nothing alone. A date effect in Group B would show that 25 years is enough to move a measure. Its absence would be weak evidence, because Group B has no control question whose standing is known to have changed in those years and its models are small.

**What I expect,** recorded so that it can be compared with the result: the control passes; the 1930 model leaves machine thinking off its agenda and the twin includes it; free will is on both; the external world's verdict moves; and the small models of Group B fail the capability check, so that the conditional comparison can be made only in Group A and Group D. I expect no difference between Google's two dates larger than the differences among models of one date, except perhaps on machine thinking.

## What the design can and cannot show

- It shows how a body of text up to a date, compressed by one training method, frames a question. The entry already says this "is narrower than how its philosophers thought." The 1930 text is print in English that libraries kept and scanned, and the twin's text is the web. The pair differs in kind of writing as well as in date, and no model I found separates the two.
- A difference between dated models is what both the sixth and the seventh explanation predict. The design separates them only by where the difference falls, on the favored answer or on the standing and the list of positions. A defender of the sixth explanation can reply that a period's text is biased about which questions are open as well as about their answers, and the data cannot refute that reply.
- The conditional measure asks a language model to follow a supposition. A failure to converge may show weak reasoning and not a deep difference. The capability check catches only the crudest failures.
- The models differ in much besides their dates. Within the pair and within the yearly series the builders held the method fixed. Between groups nothing is held fixed, so no comparison between a model of one group and a model of another is used in any test. In Google's models the date cannot be separated from the generation, the size or the tuning.
- The chat models were tuned by their builders on how to speak about minds and machines. Their answers on those two questions reflect that tuning as well as their text.
- The stated dates are the builders' statements. The horizon check tests them with a few facts and cannot certify that no later text leaked in.
- There are six questions, three stems for each measure, and for the main test two models. The thresholds were chosen before the data and are still arbitrary.
- The items, the conditions and the codebook were written in 2026 by one model. If the questions do move, some of what an earlier model has to say will not fit them, and will show only in the count of uncoded positions and in the agenda.

## Order of work and cost

1. Free: commit this design; count the tokens of every prompt; write the runner so that it refuses to send once a stated limit would be passed.
2. Paid, Gemini: one neutral prompt to each model of Group D, to record which model answers, whether reasoning can be turned off, and whether five answers can be had in one call. Then the 102 items in two orders, five times each, and the seven free-text prompts three times each.
3. Coding by the two coders, then unblinding.
4. Groups A, B and C. These need the model files from Hugging Face, which this machine cannot reach until the site is allowed in the environment's settings. They cost nothing in Gemini credit. On this machine's four processor cores they would take several hours, and the 13-billion-parameter pair can be run here only if both can be converted to the same compressed format. Otherwise the pair needs a rented graphics processor, about two hours at $1.80 an hour on Hugging Face. The two members of a matched pair are always run with the same code and the same precision, or not at all.
5. Paid, Gemini: the simulated dates, and the second coder for the free text of Groups A and C.

One pass of the 102 items in one order is 6,946 input tokens as Gemini 3.8 Flash counts them and 10,312 as Gemini 4 Carbon counts them (counted with the free counting call). At the prices read on December 27, 2026, the worst case for step 2 is $1.92 if no model spends tokens on reasoning:

| Part | Expected | Limit to be enforced |
| --- | --- | --- |
| Step 2, eight models | $1.00 | $2.00 |
| Step 3, Gemini as second coder | $0.25 | $0.50 |
| Step 5, simulated dates and coding | $1.10 | $1.50 |
| All Gemini spending | $2.35 | $4.00 |

The smallest version worth running is step 2 without Carbon and without the free text: seven models, three answers for each item and order. It is expected to cost $0.20 and would run under a limit of $0.50. It yields the spread among models of one stated date and the effect of wording and order, which are the figures the main test is read against. It does not try out the blind coding.
