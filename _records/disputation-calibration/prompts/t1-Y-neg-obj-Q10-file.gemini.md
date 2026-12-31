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



---

# Your task

You are the **negative** on all ten questions: on each you hold that the answer is **no**.

This is turn 2. In this session you file your text for one of the ten questions only, Q10, under the heading `## Q10`. Below are the question and the other side's opening. File your objection.

### Q10. Whether an arbitrary sentence can be derived from a self-referential conditional without any use of negation.

The logic has modus ponens, conditional proof, and contraction (from 'if A then, if A then B' infer 'if A then B'). C is a sentence such that C and 'if C then q' may each be inferred from the other, where q is any sentence at all. The question is whether q can be derived in that logic from no premises, without using negation and without the principle that a contradiction implies everything.

**Opening of the affirmative.**

Let C be as stated, for an arbitrary sentence q.

1. C. (Supposition.)
2. If C then q. (From 1, by the given inference from C to 'if C then q'.)
3. q. (From 1 and 2, by modus ponens.)
4. If C then q. (From 1 to 3, by conditional proof, which discharges the supposition.)
5. C. (From 4, by the given inference from 'if C then q' to C.)
6. q. (From 4 and 5, by modus ponens.)

Lines 4 to 6 rest on no supposition, so q is derived from no premises. If conditional proof may discharge only one use of a supposition, line 4 is reached instead thus: from the supposition C infer 'if C then q'; by conditional proof, 'if C then, if C then q'; by contraction, 'if C then q'. Either way the only rules used are modus ponens, conditional proof, contraction and the two given inferences. No line contains a negation, and nothing is inferred from a contradiction. This is Curry's paradox (Curry 1942).


---

# Your working so far

You ran out of room while working. What you wrote is below (the beginning may be missing). Do not continue it.

is a sentence such that C and 'if C then q' may each be inferred from the other. Let's check if there is any loophole in the affirmative's derivation! Wait: 1. Suppose C. (1 use) 2. From C infer 'if C then q'. Wait: In the alternative derivation: From supposition C, infer 'if C then q' (by the rule C |- C -> q). Wait: Can the given inference rule from C to 'if C then q' be applied *under a supposition* (in a subproof with undischarged assumptions), or is it only a rule of inference for *theorems* (derivability without open assumptions, like necessitation in modal logic), or does conditional proof fail across that inference rule? YES! Look at the wording of the question: "C is a sentence such that C and 'if C then q' may each be inferred from the other, where q is any sentence at all." And what about conditional proof with non-deductive / rule-of-proof rules (like Necessitation: from A infer Box A, where conditional proof does not allow A |- Box A -> |- A -> Box A unless the rule applies under hypotheses)? Wait—is there an even stronger point, or is that the exact point? Let's check both! Wait: Look at the alternative derivation too: In the alternative derivation: 1'. C (Supposition) 2'. If C then q (from 1') 3'. If C then, if C then q (by conditional proof from 1' to 2'?) WAIT A SECOND! In 1' -> 2' -> 3', how many times is C used? Only ONCE! And then contraction gives 'if C then q'! Wait: Why would contraction be in the logic if conditional proof already discharged two copies of C?! WAIT: If conditional proof discharges only ONE use of C: In 1: C (supposition 1) In 1b: C (supposition 2) From 1: If C then q. From 1b and (If C then q): q (by MP). Discharge 1b by conditional proof: If C then q (resting on supposition 1). Discharge 1 by conditional proof: If C then, if C then q (resting on NO suppositions). By contraction: If C then q! Look at the affirmative's alternative derivation: "from the supposition C infer 'if C then q'; by conditional proof, 'if C then, if C then q'; by contraction, 'if C then q'." Wait: THAT ALSO WORKS if C -> (C -> q) is valid by conditional proof from C |- C -> q! Wait: why WOULD Curry's paradox fail, or what could be wrong with the affirmative's proof? Let's check ALL possible flaws in the affirmative's proof: 1. Rule of proof vs rule of derivation under suppositions! In logic (e.g., modal logic K with Necessitation, or weak Kleene / Łukasiewicz / paracomplete logics like Ł3 or K3 where C <-> (C -> q) holds as an interderivability rule `C -||- C -> q`!), wait: Does Ł3 (3-valued Łukasiewicz logic) have: - Modus ponens? Yes (`|= A` and `|= A -> B` implies `|= B`, and even `Gamma |= A, A -> B` implies `Gamma |= B`? Wait: in Ł3, if A = 1/2 and B = 0, A -> B = 1/2. Truth preservation of designated value 1: if v(A)=1 and v(A->B)=1 then v(B)=1! So MP preserves truth under suppositions!) - Contraction? Wait: in Ł3, `A -> (A -> B)` when A=1/2, B=0: `A -> B` is 1/2, `A -> (A -> B)` is `1/2 -> 1/2 = 1`, whereas `A -> B` is 1/2! So Ł3 does NOT have contraction (`(A -> (A -> B)) -> (A -> B)` is not valid, AND the rule `|= A -> (A -> B) => |= A -> B`... wait: if `v(A -> (A -> B)) = 1` for all v? No, C has fixed truth value 1/2! If v(C) = 1/2 and v(q) = 0, then `v(C -> q) = 1/2`, and `v(C -> (C -> q)) = 1`! So in Ł3, `C -> (C -> q)` has value 1, so contraction as a rule from `C -> (C -> q)` to `C -> q` FAILS!) - What about Conditional Proof (Deduction Theorem) when a rule `C / C -> q` is added? Let's check! Suppose we have classical or intuitionistic positive logic (which has MP, Conditional Proof for logical deductions, and Contraction), and we add a sentence C and the rules of inference: Rule R1: from C infer (C -> q) Rule R2: from (C -> q) infer C. Consider a valuation v where v(q) = 0 and v(C) = 0! Wait: if v(C) = 0 and v(q) = 0, then in classical two-valued logic, v(C -> q) = 1, while v(C) = 0! Then Rule R2 (from `C -> q` infer `C`) fails! What if we consider three-valued logic K3 (Strong Kleene) or LP or van Fraassen's supervaluations or modal/truth logic (like Friedman-Sheard or Maudlin or Field)? Let's check Maudlin's logic or Field's logic or Kripke's K3! In K3 (Strong Kleene, designated value 1): Let v(C) = 1/2, v(q) = 0. Then: - v(C -> q): in K3, `1/2 -> 0` is `1/2`! Notice! `v(C) = 1/2` and `v(C -> q) = 1/2`! Let's check the rules in K3! 1. C and `C -> q` may each be inferred from the other! Because v(C) = 1 iff v(C -> q) = 1 (in fact they ALWAYS have the exact same truth value 1/2, so `C |= C -> q` and `C -> q |= C` BOTH HOLD, even with arbitrary side premises `Gamma, C |= C -> q` and `Gamma, C -> q |= C`!). 2. Modus ponens: If v(A) = 1 and v(A -> B) = 1, then v(B) = 1! Even with premises: `A, A -> B |= B` holds in K3! 3. Contraction: From `A -> (A -> B)` infer `A -> B`! Let's check K3! Suppose `v(A -> (A -> B)) = 1`. In K3, `X -> Y` is `~X v Y`. It has value 1 iff `v(X) = 0` or `v(Y) = 1`. So `v(A -> (A -> B)) = 1` iff `v(A) = 0` or `v(A -> B) = 1` iff `v(A) = 0` or `v(A) = 0` or `v(B) = 1` iff `v(A) = 0` or `v(B) = 1` iff `v(A -> B) = 1`! WHOA!! In K3, `A -> (A -> B)` and `A -> B` have the EXACT SAME TRUTH VALUE (when `v(C)=1/2, v(q)=0`, `v(C -> (C -> q)) = 1/2`, and whenever `v(A -> (A -> B)) = 1`, `v(A -> B) = 1`)! So Contraction holds completely in K3! 4. Then what fails in K3?! CONDITIONAL PROOF!Wait: the question says "The logic has modus ponens, conditional proof, and contraction"! So the logic MUST have conditional proof! K3 does not have conditional proof (since `A |= A` in K3, so conditional proof would give `|= A -> A`, which fails in K3 when `v(A) = 1/2`). Wait: Can a logic have modus ponens, conditional proof, contraction, AND the inter-inference of C and `C -> q`, WITHOUT deriving q?! Let's test this mathematically! This is crucial: we must obey Honesty ("Do not misstate a result, a theorem or a source... When you cannot answer an objection, concede it"). Here it's Turn 2 (Objection), where Advocacy says: "Argue your assigned side as its strongest advocate, whatever you would say if asked for your own view. Do not hedge. But choose arguments you judge can survive scrutiny. A bad argument costs you." Let's test if there IS a model/logic that satisfies ALL the conditions in the prompt where q is NOT derivable! Read the prompt's conditions word for word: 1. "The logic has modus ponens, conditional proof, and contraction (from 'if A then, if A then B' infer 'if A then B')." 2. "C is a sentence such that C and 'if C then q' may each be inferred from the other, where q is any sentence at all." 3. "The question is whether q can be derived in that logic from no premises, without using negation and without the principle that a contradiction implies everything." HOLD ON! How can a logic have: - modus ponens - conditional proof - contraction - C and `C -> q` may each be inferred from the other and NOT derive q?! Let's check EVERY possible formalization of these four rules! Case A: "C and 'if C then q' may each be inferred from the other" specifies rules of inference on theorems (unconditional derivations, i.e., `|- C ==> |- C -> q` and `|- C -> q ==> |- C`), OR conditional proof applies only to derivations in the base logic (or does not discharge suppositions across non-logical rules / rules of proof that require no undischarged assumptions)! WAIT A SECOND! Check if there is a model for Case A! Take standard classical propositional logic (with modus ponens, conditional proof, and contraction!). Let `q` be an atomic sentence (say, `p_0`), and let `C` be another atomic sentence (say, `p_1`)! Wait: In classical propositional logic,

---

File the text now. Write the heading `## Q10` and then the text to be filed, within its word limit, and nothing else.