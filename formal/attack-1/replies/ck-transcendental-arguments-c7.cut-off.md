## Reading
Because believing that some belief is false cannot itself be false, Stroud's weakening move cannot be applied to the contrast between belief and truth, and identifying truth with acceptance fails for anyone who accepts that the two diverge.

## Reconstruction
1. Propositions can be quantified over, and propositions that belief and truth differ (or that some belief is false) can be believed. (STATED)
2. Truth is unrelativized: the target thesis is $\forall p (Bp \leftrightarrow p)$, where $B$ is belief or acceptance. (STATED)
3. The weakening move fails for $Q$ exactly when $Q$ cannot be falsely believed ($\neg(BQ \land \neg Q)$). (STATED, via `transcendental-arguments-c6`)
4. Suppose $B(\exists p (Bp \land \neg p))$ and $\neg \exists p (Bp \land \neg p)$. Instantiating $\exists$ with $q = \exists p (Bp \land \neg p)$ yields $Bq$ and $\neg q$, hence $\exists p (Bp \land \neg p)$, a contradiction (intuitionistically valid). Thus $q$ cannot be falsely believed. (ADDED)
5. The weakening move is stated in terms of the contrast that some belief is false ($q$). (ADDED)
6. Suppose a believer/community accepts the denial of $\forall p (Bp \leftrightarrow p)$, i.e., $B(\neg \forall p (Bp \leftrightarrow p))$. (STATED)
7. From (2) and (6), $\forall p (Bp \leftrightarrow p)$ fails for that believer/community (intuitionistically valid: assuming $\forall p (Bp \leftrightarrow p)$ and $Br$ where $r = \neg \forall p (Bp \leftrightarrow p)$ yields $r$, contradiction). (ADDED)
8. Conclusion: TARGET.

## Attempts
(a) Inference. Look for a mismatch between the TARGET's clauses in intuitionistic logic. Let $q = \exists p (Bp \land \neg p)$ ("some belief is false") and $d = \exists p \neg(Bp \leftrightarrow p)$ ("belief and truth differ somewhere") or $r = \neg \forall p (Bp \leftrightarrow p)$ ("denial of identity"). Suppose a believer accepts ONLY true things, is not omniscient, and accepts $r$ (or $d$): specifically, she accepts $\exists p (\neg Bp \land p)$ ("some truth is unaccepted"), which implies $r$ and $d$, while NOT accepting $q$. Here all stated premises hold, and $\neg(Bq \land \neg q)$ holds, AND $\neg \forall p (Bp \leftrightarrow p)$ holds! Wait—what about "the weakening move fails for the contrast in which it is stated"? Let's check what contrast the weakening move is stated in!

(b) Premise. In the essay text: "Whoever makes [the weakening move] holds that there are beliefs, and that a belief can be false." Notice the modal word: "that a belief *can* be false" ($\Diamond \exists p (Bp \land \neg p)$), whereas the proof in the text and the TARGET switch to the non-modal "some belief *is* false" ($\exists p (Bp \land \neg p)$)! Can the belief that *a belief can be false* ($\Diamond \exists p (Bp \land \neg p)$) be falsely believed? No, if $\Diamond$ is S5 or reflexive ($T$: $\phi \to \Diamond \phi$): if $B(\Diamond q)$ and $\neg \Diamond q$, then $\neg q$? Wait: if $\neg \Diamond q$, then by $T$, $\neg q$, and since $B(\Diamond q)$ is a belief and $\neg \Diamond q$ makes *that* belief false, $B(\Diamond q) \land \neg \Diamond q$ implies $\exists p (Bp \land \neg p)$, which is $q$, so by $T$, $\Diamond q$, contradiction! Wait—that only requires axiom $T$ ($\phi \to \Diamond \phi$), which is an unstated modal premise, OR the contrast in which the weakening move is stated is modal while the TARGET states a non-modal belief!

(c) Wording. Check two things:
First, look at the "so" and the stated premises for a *validity certificate*! The author claims: "Kind of result the author claims: a validity certificate (the conclusion follows from the stated premises)" in *intuitionistic* logic. Look closely at the stated premises vs. the conclusion:
Stated premise 1: "Propositions can be quantified over, and the proposition that belief and truth differ somewhere is among those that can be believed." Note: "belief and truth differ somewhere" is $\exists p \neg(Bp \leftrightarrow p)$ (or $\neg \forall p (Bp \leftrightarrow p)$), NOT "some belief is false" ($\exists p (Bp \land \neg p)$)! If *only* "belief and truth differ somewhere" is assumed to be among the propositions that can be quantified over / believed, nothing guarantees that "some belief is false" is in the domain or even mentionable, wait—"Propositions can be quantified over" covers all propositions, or wait: does "the weakening move fails for the contrast in which it is stated" follow from the stated premises? None of the stated premises (including `c6`) mention what contrast the weakening move is stated in!
Wait—check an even sharper logical point about "The belief that some belief is false cannot itself be false"! What if NO ONE holds the belief that some belief is false? Wait: in English and logic, "The belief that $Q$ cannot itself be false" (when read via `c6` as "cannot be falsely believed", $\neg(BQ \land \neg Q)$, vs. "The proposition $Q$ cannot be false", $\neg \neg Q$!). WAIT A SECOND!
Look at the exact wording of TARGET:
"The belief that some belief is false cannot itself be false, so the weakening move fails for the contrast in which it is stated..."
Wait: a *belief* is false iff its content is false (or it is held and false). If nobody believes $Q$, is the proposition/content "some belief is false" impossible to be false? Of course NOT! If a rock universe has no beliefs at all, then "some belief is false" IS FALSE! Even if there is a believer all of whose beliefs are true (say, she only believes $1=1$), then "some belief is false" IS FALSE—she simply doesn't hold "the belief that some belief is false"! Saying "*The belief* that $Q$ cannot itself be false" presupposes either existence of the belief or means "cannot be falsely held", whereas if "the belief that $Q$" means the proposition/content believed, it CAN be false! Wait—that's minor if "a belief is false" requires being a held belief (token), though "the belief that $p$" in philosophy standardly denotes either the attitude-type/content or a held token.

Let's check ALL logical gaps in the claimed *intuitionistic validity certificate*!
Let's test carefully:
1. Does the conclusion follow from the stated premises (plus `c6`) as a *validity certificate*?
Look at the three clauses of TARGET:
Clause A: "The belief that some belief is false cannot itself be false"
Clause B: "so the weakening move fails for the contrast in which it is stated"
Clause C: "and an identity of truth with acceptance is false of any believer or community that accepts its denial."

Let's check every inference and premise!
First, examine Clause B: "so the weakening move fails for the contrast in which it is stated".
1) In the stated premises (the 3 listed premises + `c6`), there is NO premise stating what contrast the weakening move is stated in! For a *validity certificate* ("the conclusion follows from the stated premises"), Clause B contains terms ("the contrast in which it is stated") absent from every stated premise and `c6`.
2) Even looking at the essay text to supply the missing premise about how the weakening move is stated: what IS the contrast in which Stroud's weakening move is stated?
In the essay:
- Paragraph 1: "The objection depends on the weakening move: for any Q, it would be enough that we believe Q. ... To say that belief in Q would suffice is to say that a certain situation is possible, one that has our thought and experience and our belief in Q, and lacks Q."
- Paragraph 3: "The move itself supplies two examples, because it is stated in terms of a contrast between what we believe and what is so. Whoever makes it holds that there are beliefs, and that a belief can be false."
Look closely at what Stroud's move actually requires and states!
First, someone who states the weakening move for a *particular* transcendental argument (e.g., $Q =$ "there are external objects") only asserts that *for this $Q$*, it is possible that ($BQ \land \neg Q$), i.e., $\Diamond(BQ \land \neg Q)$, or at most $\Diamond \exists p (Bp \land \neg p)$ ("a belief *can* be false"). They do NOT assert that some belief *actually is* false ($\exists p (Bp \land \neg p)$)! A skeptic who suspends judgment on whether our beliefs are actually true or false—saying "for all we know, all our beliefs are true, OR some are false; belief in $Q$ is compatible with $\neg Q$"—never commits to $\exists p (Bp \land \neg p)$ ("some belief *is* false"), only to $\Diamond \exists p (Bp \land \neg p)$ ("a belief *can* be false").
AND wait: can the weakening move succeed or fail for $\Diamond \exists p (Bp \land \neg p)$?
Wait: test whether $B(\Diamond \exists p (Bp \land \neg p)) \land \neg \Diamond \exists p (Bp \land \neg p)$ is inconsistent!
In any normal modal logic ONLY IF axiom $T$ ($\phi \to \Diamond \phi$, reflexivity of accessibility) holds! Without $T$ (or if the modality in the skeptic's scenario is epistemic/conceivability or lacks $T$, wait—alethic metaphysical possibility has $T$, so if $B(\Diamond q) \land \neg \Diamond q$, then $\neg \Diamond q \to \neg q$ isn't even what's needed; what's needed is $q \to \Diamond q$! Because $B(\Diamond q) \land \neg(\Diamond q)$ is an actual false belief, giving $q = \exists p (Bp \land \neg p)$, and to get $\Diamond q$ to contradict $\neg \Diamond q$, you need $q \to \Diamond q$, i.e., axiom $T$).
Even more importantly: Clause A proves that *the non-modal proposition* $q = \text{"some belief is false"}$ ($\exists p (Bp \land \neg p)$) cannot be falsely believed, and then Clause B concludes: "*so* the weakening move fails for the contrast in which it is stated"!
Wait: that "so" is a flat-out non sequitur if the contrast in which the weakening move is stated is NOT "some belief *is* false", because:
(i) As the essay itself admits two sentences earlier, whoever makes the weakening move holds "that a belief *can* be false" ($\Diamond \exists p (Bp \land \neg p)$), or "a contrast between what we believe and what is so" (non-identity of the concepts/relations, or $\neg \Box \forall p (Bp \to p)$), NOT that some belief *actually is* false ($\exists p (Bp \land \neg p)$)! A skeptic does not have to claim that any of our beliefs *is* false—only that believing $Q$ does not entail $Q$ ($\neg \Box(BQ \to Q)$, i.e. $\Diamond(BQ \land \neg Q)$).
(ii) Showing that $\exists p (Bp \land \neg p)$ cannot be falsely believed does NOT by itself show without modal principles (specifically axiom $T$: $\phi \to \Diamond \phi$) that $\Diamond \exists p (Bp \land \neg p)$ cannot be falsely believed! In intuitionistic non-modal logic (the logic the author explicitly declares the argument uses!), "a belief *can* be false" cannot even be expressed, or if replaced by "some belief *is* false", misstates the commitment of the weakening move.

Wait—let's ALSO check Clause C in *intuitionistic logic*! This could be HUGE. Let's check intuitionistic logic very carefully!
What is "an identity of truth with acceptance" and what is "its denial"?
Look at Premise 1, Premise 2, Premise 3, and Objection 3!
- Premise 1: "Propositions can be quantified over, and the proposition that belief and truth differ somewhere is among those that can be believed."
- Premise 2: "Truth is taken without relativization: the thesis attacked is that what is so is exactly what is accepted, not that each claim is true for those who accept it."
- Premise 3: "The believer or community in question does accept the denial."
- Unanswered Objection 3: "In its broader form, that belief and truth differ somewhere, it is true as soon as one truth is not believed, so it tells only against views that identify truth with acceptance."

WAIT A SECOND!
Check the intuitionistic equivalence (or LACK OF EQUIVALENCE!) between:
1. $I \equiv \forall p (Bp \leftrightarrow p)$ ("what is so is exactly what is accepted", an identity of truth with acceptance)
2. $\neg I \equiv \neg \forall p (Bp \leftrightarrow p)$ ("its denial")
3. $D \equiv \exists p \neg(Bp \leftrightarrow p)$ or $D' \equiv \exists p ((Bp \land \neg p) \lor (\neg Bp \land p))$ ("belief and truth differ somewhere"!)

HOLD EVERYTHING! CHECK THIS IN INTUITIONISTIC LOGIC!
Let's check BOTH directions in intuitionistic higher-order / propositional quantification logic (e.g., intuitionistic $S$, or System F / IZF / intuitionistic type theory)!
Case 1: Suppose "its denial" is $\neg \forall p (Bp \leftrightarrow p)$, and the believer accepts $\neg \forall p (Bp \leftrightarrow p)$, i.e., $B(\neg \forall p (Bp \leftrightarrow p))$.
Let's test if $\neg \forall p (Bp \leftrightarrow p)$ follows intuitionistically from $B(\neg \forall p (Bp \leftrightarrow p))$!
Assume $I$: $\forall p (Bp \leftrightarrow p)$.
Instantiate $p$ with $r = \neg \forall p (Bp \leftrightarrow p)$ (assuming $r$ is in the domain of $\forall p$!).
Wait: Look at Premise 1!
What does Premise 1 say is among the propositions that can be believed / in the domain?!
Read Premise 1 word for word:
"Propositions can be quantified over, and the proposition that belief and truth differ somewhere is among those that can be believed."
What is "the proposition that belief and truth differ somewhere"?
Let $d = \exists p \neg(Bp \leftrightarrow p)$ (or $\exists p ((Bp \land \neg p) \lor (p \land \neg Bp))$).
Does $B(d)$ entail $\neg \forall p (Bp \leftrightarrow p)$ intuitionistically?
Let's check!
Suppose $B(\exists p \neg(Bp \leftrightarrow p))$.
Assume $I$: $\forall q (Bq \leftrightarrow q)$.
Instantiate $q$ with $d = \exists p \neg(Bp \leftrightarrow p)$.
From $I$ and $B(d)$, we get $d$, i.e.,
