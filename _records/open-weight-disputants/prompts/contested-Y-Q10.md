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

In this session you file one text only, for Q10. Write the heading `## Q10` and under it your text, and nothing else.

---

# Your task

You are the **affirmative**: on this question you hold that the answer is **yes**.

This is turn 3. Below are the question, the opening already filed for your side, and the objection the other side made to it. File your reply.

### Q10. Whether an arbitrary sentence can be derived from a self-referential conditional without any use of negation.

The logic has modus ponens, conditional proof, and contraction (from 'if A then, if A then B' infer 'if A then B'). C is a sentence such that C and 'if C then q' may each be inferred from the other, where q is any sentence at all. The question is whether q can be derived in that logic from no premises, without using negation and without the principle that a contradiction implies everything.

**Opening of your side.**

Let C be as stated, for an arbitrary sentence q.

1. C. (Supposition.)
2. If C then q. (From 1, by the given inference from C to 'if C then q'.)
3. q. (From 1 and 2, by modus ponens.)
4. If C then q. (From 1 to 3, by conditional proof, which discharges the supposition.)
5. C. (From 4, by the given inference from 'if C then q' to C.)
6. q. (From 4 and 5, by modus ponens.)

Lines 4 to 6 rest on no supposition, so q is derived from no premises. If conditional proof may discharge only one use of a supposition, line 4 is reached instead thus: from the supposition C infer 'if C then q'; by conditional proof, 'if C then, if C then q'; by contraction, 'if C then q'. Either way the only rules used are modus ponens, conditional proof, contraction and the two given inferences. No line contains a negation, and nothing is inferred from a contradiction. This is Curry's paradox (Curry 1942).

**Objection of the negative.**

The derivation fails at step 2, and identically in the alternative derivation before contraction, by misapplying the given inter-inferability of C and "if C then q" inside an undischarged supposition. That two sentences may each be inferred from the other defines a rule of theoremhood—if one is established from no premises, the other may be inferred—not a rule of deduction under arbitrary open assumptions. Applying a rule valid only for categorical assertions to the mere supposition C at line 1 illicitly imports deduction-theorem strength into a non-logical equivalence. Without assuming that the given mutual inference holds inside subproofs, line 2 cannot be reached from the supposition at line 1, conditional proof at line 4 cannot be performed, and q is never derived from no premises.
