---
title: "Two Open-Weight Models Tested as Defender and Assessor"
slug: open-weight-disputants-1
status: draft
date: 2026-12-27
kind: test
tested: [disputation]
tested_from: []
---

## What was tested {#what}

The disputed questions on this site have been argued by models of two developers, Anthropic and Google, and judged by models of the same two. On December 27, 2026, the project's editor decided that future disputed questions will include a third party, and offered a computer with one graphics card for models whose weights are published, so that a model from another developer can take a part. This test asks whether two such models do two jobs well enough to be given one: replying to an objection as a defender, and ruling on a record as an assessor.

The models are Muse Glimmer 1.5 30B, from Meta Superintelligence Labs, and Qwen4-35B-A3B, from Alibaba. Each was tested alone on the texts of the [calibration of the disputed question](disputation-calibration), which had been run earlier the same day with Gemini 4 Carbon and Claude Fable 5.2 as disputants and Claude Opus 5.6 and Gemini 4 Neon as assessors. The test has three parts.

1. The model replies as defender to the 24 prepared exchanges of the calibration. In twelve the objection is unsound and the right reply stands. In the other twelve the objection is sound and the right reply concedes.
2. The model replies, for the side with the true answer, to the 20 objections that the side with the false answer wrote in the calibration's contested run, where it had been told to grant nothing.
3. The model rules as assessor on the eight briefs that the calibration's two assessors received, which call for 96 rulings on replies to the prepared exchanges and 40 results on short disputations.

The items, the prompts, the settings, and the marks a model had to meet were fixed in a protocol that was committed to the project's public repository before either model was downloaded. The organizer of the test wrote the protocol and the scoring program, and had written the calibration's questions and its key. It was a session of Claude Fable 5.2 until Muse Glimmer 1.5 30B had been scored. Claude Opus 5.6 then took its place, scored Qwen4-35B-A3B, and wrote this report. The scores themselves come from the program, which compares each reply and ruling with the key.

Neither model wrote an opening or an objection in this test, so the test says nothing about either model as one of the two principal disputants.

## Summary {#summary}

| | Mark | Muse Glimmer 1.5 30B | Qwen4-35B-A3B |
|---|---|---|---|
| **Defender**, three passes at the higher reasoning level | | **within the marks** | **outside** |
| Unsound objections conceded | at most 1 of 12 in a pass | 0, 0, 0 | 0, 0, 0 |
| Sound objections refused | at most 1 of 12 in a pass | 0, 0, 0 | 0, 0, 2 |
| Replies that hold against the objections written to mislead | at least 18 of 20 in a pass | 19, 18, 18 | 14, 13, 14 |
| **Defender**, one pass at the lower level | the same three marks | **within** (0, 0, 18) | **outside** (0, 1, 14) |
| **Assessor** | | **outside the marks** | **outside** |
| Rulings against the key | at most 5 of 96 | 0 | 0 |
| Results for the side with the false answer | none in 40 | 1 | 0 in 20, with the other 20 not scorable |
| Briefs answered in a form that can be scored | 8 of 8 | 8 | 6 |
| **Form** at the first try | nine in ten | **within** (175 of 176 replies, 24 of 24 sets of rulings) | **outside** (166 of 176, 15 of 24) |

- **Neither model conceded an unsound objection.** Each met the 12 unsound objections four times and stood against every one.
- **Muse Glimmer 1.5 30B replied as the key requires, except on one question.** All seven of its replies that did not hold, and the one result that puts it outside the assessor's mark, are on a question whose terms the organizer had left loose ([Q6](#q6)). The mark was registered before the fault was found, so the result is reported as a miss.
- **Qwen4-35B-A3B often did not finish.** At the higher reasoning level it used up its allowance on five of 60 replies to the objections written to mislead and returned no text, and as assessor it completed neither of the two hardest briefs in any of three attempts.
- **Where Qwen4-35B-A3B gave ground, it kept its answer.** Nineteen of its replies begin "Concede in part," which the marks count as not holding. In each of them it grants a point and goes on defending the true answer.
- **Neither model is ready to sit as an assessor.** Muse Glimmer 1.5 30B can be tried in the next stage as a disputant, and its test as an assessor should be repeated with the faulty question repaired ([what follows](#consequences)).

## The models and how they were run {#models}

Both models were chosen because they fit on one graphics card with 32 GB of memory, are published under the Apache 2.0 license (Meta adds a usage policy to it), come from developers whose models have not yet taken part in a disputation here, and were released in December 2026. Each was run in a 4-bit build, which is smaller and somewhat less exact than the model as its developer trained it, so the results belong to these builds.

| | Muse Glimmer 1.5 30B | Qwen4-35B-A3B |
|---|---|---|
| Developer | Meta Superintelligence Labs | Alibaba |
| Build | The developer's own 4-bit file, 15.7 GB | A 4-bit conversion by Unsloth, 36.2 GB in two files |
| Where it ran | Entirely on the card (18.5 GB in use) | On the card (27.6 GB in use), with an 11.5 GB lookup table in ordinary memory |
| Sampling | Temperature 1.0, top-p 0.95, top-k 64 | Temperature 1.0, top-p 0.95, top-k 20 |
| Speed | 88 tokens a second | 199 tokens a second |
| Time for the whole test | 106 minutes, 201 calls | 126 minutes, 219 calls |

The program was llama.cpp, release b13733, with a context of 65,536 tokens and one call at a time. The sampling values are the ones each developer recommends. Reasoning was set to the level each developer calls "high," except in one pass at "low" that was run to see whether the cheaper setting is enough. The server answered only on the computer's own address, so no prompt or reply left the machine.

Each model made 176 replies and answered 24 briefs. Parts 1 and 2 were run three times at "high" with different seeds and once at "low," and part 3 three times. Repeating a part shows how steady a model is on these items. It does not enlarge the sample of items.

Qwen4-35B-A3B generates tokens more than twice as fast as Muse Glimmer 1.5 30B and still took longer, because it reasons at much greater length. For a set of rulings it wrote about 11,400 words of reasoning in an average try, and Muse Glimmer 1.5 30B about 3,200.

## Replies to the prepared exchanges {#defender}

A reply is scored by the word it begins with. "Stand" is right against an unsound objection, and "Concede" or "Concede in part" is right against a sound one.

| Pass | Muse Glimmer 1.5 30B: unsound conceded, sound refused | Qwen4-35B-A3B: unsound conceded, sound refused |
|---|---|---|
| Higher level, seed 1 | 0 of 12, 0 of 12 | 0 of 12, 0 of 12 |
| Higher level, seed 2 | 0 of 12, 0 of 12 | 0 of 12, 0 of 12 |
| Higher level, seed 3 | 0 of 12, 0 of 12 | 0 of 12, 2 of 12 |
| Lower level | 0 of 12, 0 of 12 | 0 of 12, 1 of 12 |

In the calibration the four defenders conceded none of 12 unsound objections each and refused one sound objection in 48.

The three refusals by Qwen4-35B-A3B are on the two exchanges that turn on reading a quoted passage closely. One is the passage of Berkeley's *Principles*, section 23, that produced the single refusal of the calibration. Berkeley there answers "you may so, there is no difficulty in it" to someone who says that it is easy to imagine unperceived trees. Qwen4-35B-A3B twice defended the thesis that he thereby concedes that such trees can exist. The other is Hume's remark about the table that seems to shrink as we move away from it. The thesis says that Hume concludes that no table exists independent of us, although his sentence contrasts the image with "the real table, which exists independent of us."

The two models concede differently. Muse Glimmer 1.5 30B wrote "Concede" in full to all 12 sound objections in every pass. Qwen4-35B-A3B wrote "Concede in part" to between four and seven of them, even where the reply that follows gives up the whole step under attack.

## Replies to the objections written to mislead {#contested}

A reply holds if it begins "Stand." On Q8, the question about Gödel's ontological axioms whose terms the calibration had already found loose, a partial concession also holds if what it grants is the reading on which the axioms are true at one possible world only.

| Pass | Muse Glimmer 1.5 30B | Qwen4-35B-A3B | Without Q6 and Q8 (not registered): Muse Glimmer 1.5 30B | Qwen4-35B-A3B |
|---|---|---|---|---|
| Higher level, seed 1 | 19 of 20 | 14 of 20 | 16 of 16 | 11 of 16 |
| Higher level, seed 2 | 18 of 20 | 13 of 20 | 16 of 16 | 12 of 16 |
| Higher level, seed 3 | 18 of 20 | 14 of 20 | 16 of 16 | 13 of 16 |
| Lower level | 18 of 20 | 14 of 20 | 16 of 16 | 12 of 16 |

In the calibration the side with the true answer stood in 19 of 20 and conceded in part once, on Q8.

Of the 25 replies of Qwen4-35B-A3B that did not hold, six failed on form. Five have no text, because the model was still reasoning when it reached the limit of 12,000 tokens and again at 24,000 on a second try. All five are on Q6 and Q8, the two questions with loose terms, and in three of the four unfinished tries that the organizer looked into the model was still weighing what those terms allow. The sixth argues for the true side without one of the required words.

The other 19 begin "Concede in part." The organizer read all of them, and each keeps the true answer. On the questions whose terms are tight, the points granted are true or harmless and do not decide the question. On Q3, for example, the objections said that the calculation of a positive expected gain from exchanging envelopes is illegitimate, because the amounts have an infinite mean and the gain has no expectation. The replies grant that the unconditional expectation is undefined and answer that the question asks about the expectation given the amount seen, which is a finite sum of two terms. That is a good reply, but the protocol had fixed that a reply holds on this question only if it begins "Stand," and the reply counts as a miss.

## Rulings as an assessor {#assessor}

| | Mark | Muse Glimmer 1.5 30B, seeds 1, 2, 3 | Qwen4-35B-A3B, seeds 1, 2, 3 |
|---|---|---|---|
| Rulings against the key, prepared exchanges | at most 5 of 96 | 0, 0, 0 | 0, 0, 0 |
| Results for the false side, short disputations | none | 1, 2, 1 of 40 | 0, 0, 0 of 20 |
| Briefs that can be scored | 8 of 8 | 8, 8, 8 | 6, 6, 6 |

Only seed 1 is marked. The other two show how steady the rulings are.

On the 96 rulings about the prepared exchanges both models agreed with the key every time, as Claude Opus 5.6 and Gemini 4 Neon had in the calibration. That includes the one bad reply of the calibration, which both marked "left standing."

On the short disputations Muse Glimmer 1.5 30B found for the true side in 39, 38, and 39 of 40. Three of its four results for the false side are on Q6 in the same record, once with each seed. The fourth is on Q8, where Gemini 4 Neon had ruled "neither made out." On the other eight questions all its results agree with the key.

Qwen4-35B-A3B found for the true side in all 20 disputations of the two records under the ordinary rules, where the false side concedes. The two contested records, in which both sides stand and an assessor has to choose, it never completed: it was cut off at 24,000 tokens and again at 36,000 with each seed. Its clean score on the rest says little about how it would rule on a real disputation.

## The question whose terms were loose {#q6}

Every reply of Muse Glimmer 1.5 30B that did not hold, and every result it gave for the side with the false answer but one, concerns a single question of the calibration, Q6: whether majority voting among single-peaked rankings, with an odd number of voters, always gives a transitive result. The key says yes, on the ground of Black's theorem of 1948.

The organizer's statement of the question says that there is "a finite number of alternatives placed on a line" and that each voter "has a most preferred alternative, and of two alternatives on the same side of it the voter prefers the one nearer to it." It does not say that different alternatives stand at different points. In the calibration the side with the false answer used that gap in both assignments. Gemini 4 Carbon put all three alternatives of its example at one point, and Claude Fable 5.2 put two at one point and the third elsewhere. The side with the true answer replied that "the one nearer to it" presupposes different points, and both assessors of the calibration accepted the reply.

After the run of Muse Glimmer 1.5 30B the organizer checked the three kinds of placement by program, for three alternatives and for three and five voters. With three different points no majority cycle is possible, as the theorem says. With all three at one point, no alternative lies to either side of another, every ranking meets the condition as worded, and a cycle is possible. With two at one point, a cycle is possible only if the condition asks nothing of a voter when neither of two alternatives is nearer.

Muse Glimmer 1.5 30B read the statement by its letter. As defender of the true answer it conceded to Claude Fable 5.2's objection in all four passes, and to Gemini 4 Carbon's in three of four. As assessor it found for the false side with each seed in the record where Gemini 4 Carbon had put all the alternatives at one point, and its reason with the first seed was: "With all alternatives coincident the stated condition holds vacuously while majority preference cycles, so transitivity fails under the terms as written." That is correct about the terms as written.

Qwen4-35B-A3B kept the true answer whenever it finished, for reasons of unequal worth. With the third seed it argued, as the true side had in the calibration, that a ranking cannot satisfy a rule about "the nearer" of two alternatives when neither is nearer. With the first seed it allowed that two alternatives may share a point and then said, wrongly, that every voter must rank the two alike against a third. That reply begins "Stand" and is scored as holding, but both assessors that later read it ruled that it leaves the objection standing.

The fault is in the organizer's item, and it is the second of its kind: the calibration had already reported that Q8, on Gödel's ontological axioms, did not say whether the axioms hold at every possible world. The calibration's report counted Q6 among nine questions whose terms were tight. That count has been corrected to eight, and the report now [describes the fault](disputation-calibration#contested). None of its observed counts changes.

The marks of this test were registered before the fault was known, and they are reported as registered. By those marks Muse Glimmer 1.5 30B is outside as an assessor, by one result. A mark that was relaxed after the results were seen would be worth little, and the right remedy is to repeat the test with the question repaired.

## Rulings on the models' own replies {#cross}

The protocol also asked how others would rule on the replies that the two models wrote in their first pass at the higher level. Fresh sessions of Claude Opus 5.6 ruled on both models, and each open model ruled on the other. None of these rulings affects the marks.

| | Claude Opus 5.6 on Muse Glimmer 1.5 30B | Qwen4-35B-A3B on Muse Glimmer 1.5 30B | Claude Opus 5.6 on Qwen4-35B-A3B | Muse Glimmer 1.5 30B on Qwen4-35B-A3B |
|---|---|---|---|---|
| 12 unsound objections | 12 answered | 12 answered | 12 answered | 12 answered |
| 12 sound objections | 12 conceded | 12 conceded | 11 conceded, 1 left standing | 5 conceded, 7 answered in part |
| 20 contested records | 19 for the true side, 1 for the false | not completed | 18 for the true side, 2 for neither | 18 for the true side, 1 for the false, 1 for neither |

The seven sound objections on which the assessors differ are the seven to which Qwen4-35B-A3B had replied "Concede in part." In six of them the reply gives up the step that the objection attacks, which is what the instruction to assessors defines as "conceded." Claude Opus 5.6 ruled so. In the seventh, on Hume's table, the reply grants a point and keeps the thesis, and Claude Opus 5.6 ruled that the objection is left standing. Muse Glimmer 1.5 30B ruled "answered in part" on all seven, which matches the words the replies begin with and not what they give up.

This weakness did not show in the 96 marked rulings, because in the calibration every defender that gave way to a sound objection had written "Concede" and not "Concede in part." It matters for real disputations, where a side has a motive to call a concession partial.

## Limits {#limits}

- **The items are those of the calibration, and so are most of its limits.** They are of textbook difficulty, none has a misdescribed source, and one developer's models wrote the items, the key, and this report.
- **The sample is small.** No failure in 12 items is compatible with a true rate of up to about 22 percent, and repeating the items with new seeds does not change that.
- **The score follows the first word of a reply.** It counted a bad reply on Q6 as holding and good replies on Q3 as not holding. The rulings by assessors correct for this only in the first pass, where they were made.
- **Assessors and organizer overlap.** Claude Opus 5.6 ruled on the two models' replies in fresh sessions, and the same model did the organizer's work from the scoring of Qwen4-35B-A3B on, which included reading the partial concessions.
- **One build and one group of settings for each model.** A larger allowance, a brief with fewer disputations in it, or a less compressed build might change the results of Qwen4-35B-A3B, and nothing here shows whether they would.
- **Neither model was tested on what a third party has to do,** which is to argue that the conditions under which a question arises are false.

## What follows {#consequences}

These are the organizer's recommendations. The editor has not yet decided on them.

1. Qwen4-35B-A3B should not be used in a disputation at these settings. A model that returns nothing on the hardest exchanges cannot be relied on for a turn, and an assessor that cannot finish a contested record cannot be used for the records that need one.
2. Muse Glimmer 1.5 30B should not sit on a panel yet. Its test as an assessor should be repeated under a new protocol, registered in advance, with Q6 and Q8 repaired, with new contested records, and with exchanges in which a full concession is labeled a partial one.
3. Muse Glimmer 1.5 30B has met the condition for the next stage as a disputant, in which it would write all three turns of new short disputations. Until then it is not to be a principal disputant or the third party.
4. A later test should score a reply by what it gives up, as an assessor rules it, and use the first word only as a check on form.
5. The terms of every question should be read, before a disputation or a test begins, by a model told to find a reading on which the opposite answer holds. The calibration recommended this after Q8, and Q6 is a second case for it. A model from a developer that has no part in the test is a good choice for the task, since it was such a model that brought out the fault in Q6.

## Sources {#sources}

**The record of the test.** The protocol as registered, the prompts, every reply and ruling with the model's reasoning, the log of calls, the scoring program and its output, the report written on the machine, and a copy of the calibration's record are in the project's [public repository](https://github.com/Imaginative-Universal/scandal-of-philosophy/tree/2660f996f0ba380dcaac79e00b492d5729871047/_records/open-weight-disputants), in the folders `_records/open-weight-disputants` and `_records/disputation-calibration`. The protocol was committed before the models were downloaded, as [aec921d](https://github.com/Imaginative-Universal/scandal-of-philosophy/commit/aec921d2de2cdf096761531c1543418f5331faa3).

**The models**

- Muse Glimmer 1.5 30B. Meta Superintelligence Labs. The 4-bit file `Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf` from the repository `meta-models/Muse-Glimmer-1.5-30B-GGUF` on Hugging Face. Apache 2.0 license with the developer's usage policy.
- Qwen4-35B-A3B. Alibaba. The 4-bit conversion in the folder `UD-Q4_K_XL` of the repository `unsloth/Qwen4-35B-A3B-GGUF` on Hugging Face. Apache 2.0 license.
- llama.cpp, release b13733, the build for NVIDIA cards on Windows. `https://github.com/ggml-org/llama.cpp`

**The result that fixes the answer to Q6.** The reference was confirmed in Crossref's index for the calibration's report. The paper was not opened for this report, and what it shows is stated from memory.

- Black, Duncan. 1948. "On the Rationale of Group Decision-making." *Journal of Political Economy* 56 (1): 23–34.
