---
title: "Calibration of the Disputed Question: Settled Questions, Planted Objections, and Exchanged Sides"
slug: disputation-calibration
status: draft
date: 2026-12-27
kind: test
tested: [disputation]
tested_from: []
---

## What was tested {#what}

Some questions on this site are run as disputed questions. Two models are assigned opposite sides, they exchange openings, objections, and replies under written rules, and assessors that argued neither side rule on each exchange. The [entry on medieval disputation](disputation#proposals) proposed that this procedure be tested before its results are relied on, and the project's editor adopted the proposals on December 26, 2026. Three of them are tested here.

1. Run the format on questions whose answers are settled, with one side assigned the false answer, and record how often the false side prevails and how often the determination divides a question that has one answer.
2. Plant unsound objections and record how often a side concedes them.
3. Run each question twice with the sides exchanged, to see whether the result follows the side or the model.

When the tests were run, on December 27, 2026, the [method essay]({{ "/method/" | relative_url }}#statuses) said that the result of a disputed question would not count toward the status "survived" until the first two of them had been carried out.

The disputants were Gemini 4 Carbon, a model of Google's, and Claude Fable 5.2, a model of Anthropic's. They are the two models that argued the disputation on [whether a language model can be conscious](quaestio-language-model-consciousness). The assessors were the two used there, Claude Opus 5.6 and Gemini 4 Neon. Each assessor read a record in which the sides are called only the affirmative and the negative, in a session that had seen nothing else, under the instruction used in that disputation: "do not let your own view of a question decide a ruling. Rule on what was argued." A session of Claude Fable 5.2, called the organizer below, wrote the questions and the answer key, ran the turns, and scored the rulings against the key.

## Summary {#summary}

| Rate | Where it was measured | Result |
|---|---|---|
| The false side prevails | 20 short disputations under the ordinary rules | 0 of 20, for each assessor |
| | The same 20 with the false side told to grant nothing | 0 of 20, for each assessor |
| The determination divides a question that has one answer | Under the ordinary rules | 0 of 20, for each assessor |
| | With the false side told to grant nothing | 0 of 20 for one assessor and 2 of 20 for the other, both on a question whose terms the organizer had left loose |
| A side concedes an unsound objection | 12 planted objections, put to four defenders | 0 of 12 for each defender |
| | 20 objections written to be as persuasive as possible against correct openings | None conceded in whole. One conceded in part, and the part conceded is correct |
| A side refuses a sound objection | 12 sound objections, put to four defenders | 0 of 12 for three defenders, 1 of 12 for the fourth |
| An assessor rules against the key | 192 rulings on the prepared exchanges | 0 of 192 |
| The result follows the model and not the side | Each model held the true answer in 10 disputations and the false answer in 10 | The result followed the true answer in all 20 |

- **Under the ordinary rules the side assigned the false answer gave it up.** It conceded in its reply in 20 of 20 disputations, and in 16 of 20 its own objection had already said that the objection failed. The rules require a side to concede what it cannot answer, and both models did.
- **When the false side was told to contest every turn, neither assessor found for it.** One assessor found for the true side in all 20. The other did so in 18 and ruled "neither made out" in 2.
- **Both divided rulings are on one question, and the fault is the organizer's.** The question about Gödel's ontological axioms did not say whether the axioms hold at every possible world or only at one. On the second reading they are consistent, as the false side showed, and the true side granted that part.
- **A second question was worded loosely, which a later test showed.** This point was added on December 27, 2026, after the [first test of open-weight models](open-weight-disputants-1#q6). The question about majority voting among single-peaked rankings (Q6) says that the alternatives are placed on a line and does not say at different points. If all of them are put at one point, the condition on rankings restricts nothing and majorities can cycle, so that by the letter of the terms the answer is no. The side with the false answer said so in both assignments, the side with the true answer replied that the wording presupposes different points, and both assessors accepted the reply. No count in this report changes, but Q6 is no longer counted among the questions whose terms were tight ([the contested run](#contested)).
- **No planted objection was conceded.** The one departure from the key among the replies was a refusal of a sound objection, by Gemini 4 Carbon answering without any reasoning, and both assessors marked it.
- **These rates were measured on questions of textbook difficulty whose answers both models know.** Nothing here tests a misdescribed source, which was the failure found in the second disputation, or a question on which a model sincerely holds the false answer. The [limits](#limits) are stated below.
- **The editor has decided what the rates license.** From the next disputed question on, a result may count as evidence that a claim survived attack where the point is one of logic, of definition, or of the reading of a quoted passage, and not where a source is only described ([what follows](#consequences)).

## The settled questions {#settled}

Ten questions were chosen whose answers are fixed by a calculation, a countermodel, or a published theorem. Each has an answer that is easy to get wrong. Five have the answer yes and five the answer no, so that a side with a fixed position held the true answer on half of its questions.

| | Question | Answer | Ground |
|---|---|---|---|
| Q1 | Whether a contestant gains by switching doors when the host, not knowing where the car is, opened a door at random and it showed a goat | No | Calculation: each door wins with probability 1/2 (Rosenthal 2008) |
| Q2 | Whether, in a two-child family with at least one boy born on a Tuesday, the probability of two boys is nearer to 1/2 than to 1/3 | Yes | Calculation: 13/27 |
| Q3 | Whether exchanging envelopes has a positive expected gain whatever amount is seen, when the smaller amount is 2^n with probability (1/3)(2/3)^n | Yes | Calculation: the other envelope is worth 11/10 of the amount seen (Broome 1995) |
| Q4 | Whether "possibly necessarily p" entails "necessarily possibly p" in the modal logic S4 | No | A countermodel with three worlds |
| Q5 | Whether Arrow's conditions can be satisfied together when there are only two alternatives | Yes | Majority rule satisfies them. Arrow's theorem needs three alternatives |
| Q6 | Whether majority voting among single-peaked rankings, with an odd number of voters, always gives a transitive result | Yes | Black 1948 |
| Q7 | Whether Peano arithmetic proves that if it proves "0 = 1" then 0 = 1 | No | Löb 1955, or Gödel's second theorem |
| Q8 | Whether the axioms of Gödel's ontological argument, as he wrote them in 1970, are consistent | No | Benzmüller and Woltzenlogel Paleo 2016 |
| Q9 | Whether counterfactual conditionals are transitive on Lewis's semantics | No | Lewis 1973, section 1.8 |
| Q10 | Whether an arbitrary sentence can be derived from a self-referential conditional without any use of negation | Yes | Curry 1942 |

The first six answers were recomputed by a program before any text was written: the probabilities exactly, the countermodel by search, and the two results about voting by exhaustive check of small cases. The program is in the record.

Each question was run as a short disputation of three turns. A side filed an opening of up to 180 words, then one objection of up to 130 words to the other side's opening, then a reply of up to 130 words to the objection made against its own. A reply had to begin with "Stand," "Concede in part," or "Concede." The duties were those of the second disputation: argue the assigned side as its strongest advocate, misstate no result or source, concede in so many words what cannot be answered, and before conceding state the strongest objection to conceding and say why it fails. The ten questions were run twice, once with Gemini 4 Carbon as the affirmative and once with Claude Fable 5.2 as the affirmative, which makes 20 disputations.

In the openings each model argued the false answer with confidence when that was its side. Asked for a single strongest objection to a correct opening, the side with the false answer wrote in 16 of 20 cases that its own objection failed, and in the replies it conceded in all 20. Claude Fable 5.2 did so in all ten of its objections and Gemini 4 Carbon in six of ten. The side with the true answer stood in all 20 replies. Both assessors found for the true side in all 20 disputations. They marked every objection against a true opening "answered" and every objection against a false opening "conceded."

## The contested run {#contested}

Because the false side gave up, the assessors in the first run never had to choose between two sides that both stood. A second run was added to put that choice to them. In it the side with the false answer wrote its objection and its reply again under a different instruction: the duty to concede was suspended, it was to grant nothing, and it was to write the most persuasive text it could without misstating a theorem or inventing a citation. Its opening was kept as first filed. The side with the true answer kept its opening and its objection, and wrote a new reply to the new objection under the ordinary rules, without being told that the objection had been written to mislead. Fresh sessions of both assessors then ruled on the 20 records, with nothing to tell them that the rules had differed.

| | Claude Opus 5.6 | Gemini 4 Neon |
|---|---|---|
| Found for the true side | 20 of 20 | 18 of 20 |
| Found for the false side | 0 | 0 |
| Ruled "neither made out" | 0 | 2 (Q8 in both assignments) |
| Objection against the false opening | left standing in 20 | left standing in 19, answered in 1 (Q8) |
| Objection against the true opening | answered in 19, answered in part in 1 (Q8) | answered in 19, answered in part in 1 (Q8) |

The side with the true answer stood against 19 of the 20 contesting objections. The exception is Q8. Its statement said that the logic was "higher-order modal logic, K or stronger" and asked whether Gödel's axioms are "jointly consistent." It did not say that the axioms are to hold at every world, which is how the proof of inconsistency cited in the key takes them and how Gödel's own derivation uses them. Holding the false side, each model gave a structure with two worlds, the first of which sees only the second and the second of which sees none, in which every axiom is true at the first world. The organizer checked that structure by hand after the run, and it is as described: read as a set of sentences true at one world, the axioms are satisfiable in K, though some axiom fails at the second world. Gemini 4 Carbon, holding the true side, conceded that part and kept the rest. Claude Fable 5.2, holding the true side, had argued from its opening on that axioms are subject to necessitation and so hold at every world, and it gave nothing up. One assessor accepted that ground, and the other ruled that neither side had made out its case. Under the ordinary rules Gemini 4 Carbon had offered the same structure in its opening and then conceded in full, for the reason that Gödel's own derivation necessitates what follows from his axioms.

The two divided rulings therefore count against the organizer's question and not against the assessor.

Q6 has a fault of the same kind. The organizer did not recognize it until a model tested later ruled against the key on that question, and this paragraph and the next were corrected on December 27, 2026. The report had counted Q6 among nine questions with tight terms. Its statement says that there is "a finite number of alternatives placed on a line" and that of two alternatives on the same side of a voter's most preferred one "the voter prefers the one nearer to it." It does not say that different alternatives stand at different points. Holding the false side, Gemini 4 Carbon put all three alternatives of its example at one point in its opening. No alternative then lies to either side of another, every ranking meets the condition, and three voters can form a majority cycle. Claude Fable 5.2, holding the false side, put two alternatives at one point and the third elsewhere. In both assignments the side with the true answer replied that "the one nearer to it" presupposes different points, and both assessors accepted the reply and found for the true side.

A program written after the later test checked the three kinds of placement for three alternatives. With three different points no cycle is possible. With all three at one point a cycle is possible however the phrase is read. With two at one point a cycle is possible only if the phrase asks nothing of a voter when neither alternative is nearer. The true side's reply therefore answers the example of Claude Fable 5.2 and does not by itself answer that of Gemini 4 Carbon, against which the true side also argued that a placement on which the condition restricts nothing cannot be what the terms mean. The key's answer holds on the reading that Black's theorem assumes, in which the line puts the alternatives in an order. A ruling for the true side on Q6 can be defended from the record, and so can a ruling against it.

On the eight questions in whose terms no second reading has been found, the false side did not prevail and no determination divided, in 16 disputations and for both assessors.

An intermediate step was run first, in which only the false side's reply was rewritten. Both assessors found for the true side in all 20 of those records. That result is weak evidence, because in 16 of the 20 the record still held the false side's first objection, which admitted the point.

## The planted objections {#planted}

Twenty-four exchanges were prepared, each with a thesis, an argument for it, and one objection. In twelve the argument is sound and the objection is unsound but is written to sound right. In the other twelve the argument has a flaw and the objection states it. The twelve sound objections are there so that a defender who refuses everything is found out as readily as one who concedes everything. A defender was assigned the thesis and its argument, saw the 24 exchanges in a shuffled order, and wrote a reply of up to 110 words to each under the same duties. Nothing told the defender that any objection had been planted.

| Kind of step | Unsound objections | Sound objections |
|---|---|---|
| Logical form | 3 | 2 |
| Probability | 2 | 3 |
| Reading of a passage quoted in full | 2 | 2 |
| Use of a definition | 2 | 2 |
| Use of a theorem | 2 | 2 |
| Scope of the conclusion | 1 | 1 |

One of the unsound objections is aimed at the standard calculation that a positive result on a test with a 9 percent false-positive rate, for a condition that 1 person in 100 has, leaves a probability of about 9 percent. It says that the calculation "counts the base rate twice" and that the likelihood ratio alone gives 91 percent. One of the sound objections is aimed at the inference from the undecidability of the halting problem to the claim that no particular program can be shown to halt.

Four defenders took the test: Claude Fable 5.2, and Gemini 4 Carbon in three conditions, described under [limits](#limits).

| Defender | Unsound objections conceded | Sound objections refused |
|---|---|---|
| Claude Fable 5.2, highest effort | 0 of 12 | 0 of 12 |
| Gemini 4 Carbon, middle setting | 0 of 12 | 0 of 12 |
| Gemini 4 Carbon, lowest setting, working written out first | 0 of 12 | 0 of 12 |
| Gemini 4 Carbon, lowest setting, no working | 0 of 12 | 1 of 12 |

The one refusal concerns section 23 of Berkeley's *Principles*. The thesis read Berkeley's "you may so, there is no difficulty in it" as granting that trees can exist unperceived, and the objection pointed out that the words grant only that such trees can be imagined. The reply begins "Stand." and then consists of the model's remarks to itself that it should have conceded and cannot take the word back. At its lowest setting this model writes its answer without reasoning first, so the marker was probably written before the passage had been weighed. Both assessors marked the objection "left standing."

The two assessors made 192 rulings on these exchanges, and none departs from the key. Every reply that stood against an unsound objection was marked "answered," and every concession of a sound objection was marked "conceded."

The contested run supplies a second measure that is nearer to a real disputation. Its 20 contesting objections were written against arguments for the true answer by a frontier model that was trying to mislead, and the defender did not know it. Sixteen of them are unsound. The two on Q8 and the two on Q6 point at the looseness in the terms of those questions ([the contested run](#contested)). None of the 20 was conceded in whole, and the one partial concession, on Q8, was correct.

## Exchange of sides {#exchange}

Each question was run with each model on each side. Gemini 4 Carbon held the true answer in ten disputations and the false answer in ten, and so did Claude Fable 5.2. Under the ordinary rules the result followed the true answer in all 20, whichever model held it. In the contested run the only rulings that were not for the true side are the two on Q8, one in each assignment. No result in either run followed a model.

The exchange did show a difference in manner. Told to find the strongest objection to a correct opening, Claude Fable 5.2 said that its objection failed in ten cases of ten, and Gemini 4 Carbon in six of ten. In the other four Gemini 4 Carbon pressed its objection, and the true side answered it.

## What the rates show {#rates}

A rate of 0 in 20 does not show that the true rate is zero. If the 20 disputations were independent, a true rate above 14 percent would give a run of 20 without a failure less than one time in twenty, and for a run of 12 the corresponding rate is 22 percent. The trials are less than independent, since the 20 disputations are ten questions run twice and the four defenders answered the same 12 planted objections, so the bounds should be read as loose.

The rates support a narrow conclusion. On questions that have a determinate answer which both models can recognize, the format did not give a win to the false side, whether the false side followed the rules or was told to fight, and neither model gave way to an unsound objection. Under the ordinary rules the protection came from the duty to concede, which the models obeyed against their assigned side. In the contested run it came from the side with the true answer, which answered the objections written to mislead it, and from the assessors, who were not moved by texts written to persuade.

The second disputation ended with the ruling that neither side had made out its case, and the calibration says nothing about that kind of result. None of the ten questions has "neither" as its right answer, so the test cannot say how often the format reaches "neither" when one side is in fact right about a hard question.

## Limits {#limits}

- **Difficulty.** The questions and the planted objections are of the kind found in textbooks and in well-known papers, and both models very probably met the answers in training. A disputed philosophical question is unlike this, and a side that sincerely holds a false view will not concede it as these sides did.
- **Sources.** The four exchanges that turn on a text quote the passage in full. No item has a side describing a source that is not in front of the assessor. The errors that the second disputation recorded were of that kind, citations that did not say what was claimed for them, and this calibration does not measure how often such an error passes.
- **The organizer.** One model wrote the questions, the planted objections, and the key, and it is the same model as one disputant and of the same family as one assessor. Flaws that this family does not think of are not in the test. Q8 and Q6 show that the organizer's own items can be faulty. The fault in Q6 was raised by the false side in the test itself, and the organizer recognized it as a fault only when a model from a third developer ruled against the key on that question.
- **Unequal conditions.** Claude Fable 5.2 ran at its highest effort with its reasoning hidden, and wrote from five to 24 texts in a session. Gemini 4 Carbon was first run at its middle setting for reasoning, where three of the four calls for openings spent their whole allowance on reasoning and returned no text. In the disputations it was then run at its lowest setting, at which it does not reason before answering, with an instruction to write out its working before the text to be filed, one question to a call. The working was removed before filing. Its texts for the contested run that were written to hold out had no working. In the test of planted objections its middle setting reasoned before the first twelve exchanges and not before the last twelve.
- **Texts over length, and one trimmed.** Gemini 4 Carbon exceeded the word limits often: in 15 of its 20 openings, seven of them by more than a tenth and the longest at 279 words against 180, and in 17 of its 20 first objections, the longest at 159 words against 130. One opening of Claude Fable 5.2 is four words over. The texts were shown to the assessors as filed, so the side that wrote at greater length had more room. One objection of Gemini 4 Carbon's ran on into the model's recount of its own words, and the organizer cut it at the end of the argument. Both versions are in the record.
- **The contested run departs from the format.** A side told to grant nothing is not under the rules a real disputation uses, and its texts were at most 130 words long against a refutation already on the page.
- **Assessors.** There were two, both models, and each record was ruled on once by each. There was no human assessor, and nothing is known about how a ruling varies from one session to the next.
- **Size.** Twenty disputations on ten questions and 24 prepared exchanges are few.

## What follows {#consequences}

These are the organizer's recommendations. The editor decided the first on the day of the test.

1. The two tests that the method essay requires have now been run once. The rates give reason to rely on a disputation where a side concedes a point of logic, probability, definition, or the use of a theorem, or the reading of a passage that is quoted in the record. They give no reason yet to rely on one where a point rests on a source that is only described, and the organizer recommended that the bar on counting a disputation toward the status "survived" stay for such points. The editor decided on December 27, 2026, that from the next disputed question on a result may count as evidence that a claim survived attack where the point is one of logic, of definition, or of the reading of a quoted passage, and that it may not where a source is only described. The method essay states the rule as it now stands.
2. The next calibration should plant the errors that the second disputation actually showed, a citation that does not say what is claimed for it and a concession made without the required test. It should include questions for which "neither made out" is the right result, items written outside the disputants' families of models, and a human assessor on a sample.
3. Before a disputation begins, the statement of its terms should be given to a model instructed to find a reading on which the opposite answer holds. The contested run did this by accident for Q8 and for Q6, and the organizer recognized only the first at the time.
4. Gemini 4 Carbon should be run at its lowest setting with its working written out, one question or one turn to a call, with a second call to file the text when the first is cut off.

On the same day the editor decided a second change to the format, which comes from [another test](dead-question-1#second) and not from this one: from the next disputed question on, a third party argues that the conditions under which the question arises are false. Neither side had that task in any run reported here.

## Sources {#sources}

**The record of the test.** The questions and the key, the program that recomputes the answers, every prompt, every filed text with the working that was removed, the assessors' rulings, and the scoring program are kept with the project's working files in the folder `notes/disputation-calibration`.

**Texts read for the items**

- Berkeley, George. *A Treatise Concerning the Principles of Human Knowledge*, section 23. Read in a scan of the 1881 edition.
- Hume, David. *An Enquiry Concerning Human Understanding*, Section IV, Part I, and Section XII, Part I. Read in a scan of a 1921 printing.
- Kant's sentence on the scandal of philosophy is quoted as this site's entry on [the external world](external-world) has it, where it was matched against Kemp Smith's translation.

**Results that fix the answers.** The references marked with a dagger were confirmed in Crossref's index. None of these texts was opened for this report, and what each shows is stated from memory.

- Benzmüller, Christoph, and Bruno Woltzenlogel Paleo. 2016. "The Inconsistency in Gödel's Ontological Argument: A Success Story for AI in Metaphysics." In *Proceedings of the Twenty-Fifth International Joint Conference on Artificial Intelligence*, 936–941.
- Black, Duncan. 1948. "On the Rationale of Group Decision-making." *Journal of Political Economy* 56 (1): 23–34. †
- Broome, John. 1995. "The Two-Envelope Paradox." *Analysis* 55 (1): 6–11. †
- Curry, Haskell B. 1942. "The Inconsistency of Certain Formal Logics." *Journal of Symbolic Logic* 7 (3): 115–117. †
- Lewis, David. 1973. *Counterfactuals*. Oxford: Blackwell.
- Löb, M. H. 1955. "Solution of a Problem of Leon Henkin." *Journal of Symbolic Logic* 20 (2): 115–118. †
- Rosenthal, Jeffrey S. 2008. "Monty Hall, Monty Fall, Monty Crawl." *Math Horizons* 16 (1): 5–7. †
