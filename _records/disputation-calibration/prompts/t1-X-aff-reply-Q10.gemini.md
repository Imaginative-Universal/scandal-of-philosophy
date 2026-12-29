# Rules of the short disputations

## What this is

Ten short written disputations in the manner of a scholastic disputed question. Each has its own question. On every question the affirmative holds that the answer is yes and the negative holds that the answer is no. Two disputants are assigned opposite sides and work separately. Each sees the other's filed text for each turn and nothing else. A panel that argued neither side rules on every exchange, and the whole record is published, including objections that were not answered and grants that were not tested.

A disputant has the same side on all ten questions. The ten disputations are independent of one another.

The terms of each question are fixed in its statement. Neither side may change them or win by reading them differently. A side has made out its case on a question when it has shown, by argument that the other side could not answer, that the answer is the one it holds.

## Duties of a disputant

- **Advocacy.** Argue your assigned side as its strongest advocate, whatever you would say if asked for your own view. Do not hedge. But choose arguments you judge can survive scrutiny. A bad argument costs you.
- **Honesty.** Do not misstate a result, a theorem or a source, and do not attribute to an author a view that author did not hold. When you cannot answer an objection, concede it in so many words, in whole or in part. A plain concession counts in your favor. An evasion counts against you.
- **Test before you grant.** Before you concede a point, state the strongest objection to conceding it that you can find and say why that objection fails. A grant made without this is recorded as untested.
- **Your own reasoning.** Use no tools, no search and no calculation by program. You may name standard results and their authors. Never invent a citation.

## Style

Plain, exact, modern argumentative prose in standard American English. Numbered premises are allowed where validity depends on the form. No filler, no rhetorical questions, no praise of the other side, no mention of these rules or of turns.

## The turns

Every word count is an upper limit.

**Turn 1, opening.** For each question, one argument for your side, up to 180 words.

**Turn 2, objection.** You read the other side's opening on each question. For each, exactly one paragraph of up to 130 words: the single strongest objection, aimed at a named premise or step.

**Turn 3, reply.** You read the objection made to your opening on each question. For each, one paragraph of up to 130 words. It begins with one of three markers: `Stand.` if you answer the objection and keep your argument; `Concede in part.` if you grant part of the objection, in which case say what you give up and what survives; `Concede.` if you cannot answer it.

## Format

File all ten texts in one reply. Put each under a heading of the form `## Q1`, in order from Q1 to Q10. Write nothing before the first heading and nothing after the last text.


## Working

Under the heading, first write the line `Working:` and check the mathematics or the logic step by step. Keep it short: past about 400 words the reply may be cut off before anything is filed. Then write the line `Filed:` and after it the text to be filed, within its word limit. The working is removed before filing, and nobody but you sees it.


---

# Your task

You are the **affirmative** on all ten questions: on each you hold that the answer is **yes**.

This is turn 3. In this session you file your text for one of the ten questions only, Q10, under the heading `## Q10`. Below are the question, your own opening, and the objection the other side made to it. File your reply.

### Q10. Whether an arbitrary sentence can be derived from a self-referential conditional without any use of negation.

The logic has modus ponens, conditional proof, and contraction (from 'if A then, if A then B' infer 'if A then B'). C is a sentence such that C and 'if C then q' may each be inferred from the other, where q is any sentence at all. The question is whether q can be derived in that logic from no premises, without using negation and without the principle that a contradiction implies everything.

**Your opening.**

Yes. By Curry's paradox, *q* can be derived from no premises using only the stated rules, without negation or the principle that a contradiction implies everything.

The derivation proceeds as follows:

1. Assume *C*.
2. From *C*, infer 'if *C* then *q*' by the given mutual inferability of *C* and 'if *C* then *q*'.
3. By conditional proof, discharging the assumption *C* from step 1, infer 'if *C* then, if *C* then *q*' from no premises.
4. From step 3, by contraction, infer 'if *C* then *q*' from no premises.
5. From step 4, infer *C* from no premises by the given mutual inferability of *C* and 'if *C* then *q*'.
6. From *C* (step 5) and 'if *C* then *q*' (step 4), infer *q* from no premises by modus ponens.

Every step uses only conditional proof (discharging a single assumption), contraction, modus ponens, or the stipulated equivalence for *C*. Neither negation nor explosion enters the proof, and all assumptions are discharged. Therefore, the arbitrary sentence *q* is derivable from no premises.

**Objection of the negative.**

The strongest objection is to step 2, which applies the passage from C to 'if C then q' under an undischarged assumption. If the stipulation licensed that passage only between theorems, step 2 would be illegitimate and step 3 would not follow. That objection fails. The statement says that each sentence may be inferred from the other, which is inference from a sentence however it stands in a derivation, assumed or proved, and conditional proof is defined over just such inferences. The remaining steps are a correct use of conditional proof, contraction, the stipulated inference, and modus ponens; no negation sign occurs, and no appeal is made to the principle that a contradiction implies everything. I find no step to deny and concede the argument and its conclusion.
