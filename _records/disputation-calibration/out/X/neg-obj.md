## Q1

The failing step is the principle that eliminating Door 3 leaves Door 1 at 1/3 and concentrates 2/3 on Door 2. Door 1 keeps its prior only if the observation is as probable when the car is behind Door 1 as when it is not. Here it is not. The observation is that the coin sent the host to Door 3 and a goat appeared. Its probability is 1/2 if the car is behind Door 1, 1/2 if behind Door 2, and 0 if behind Door 3. With equal priors, Bayes's theorem gives posterior 1/2 for Door 1 and 1/2 for Door 2. The principle fits only a host who knowingly avoids the car, where the likelihoods are 1/2 and 1. Here switching gains nothing.

## Q2

The strongest objection is to the step that lets the day of birth enter the count: day and sex are independent, so the Tuesday clause should be idle and the answer should be the 1/3 obtained for families with at least one boy. That objection fails. The condition is that some child is a Tuesday boy, and a two-boy family meets it with probability 13/49 while a family with exactly one boy meets it with probability 7/49. The condition therefore favors two-boy families: the odds are (1/4)(13/49) to (1/2)(7/49), that is 13 to 14, which gives 13/27. The statement fixes the sampling as a draw from the families meeting the condition, so the count applies. I find no step to deny and concede the argument and its conclusion.

## Q3

The strongest objection is to the conclusion drawn in the last line: the envelopes are symmetric, so a gain at every amount would be a gain without looking, and the same reasoning would then favor exchanging back. That objection fails. Collecting the conditional gains into one unconditional gain requires the expected absolute difference between the envelopes to be finite, and here it is the sum of the terms (1/3)(2/3)^n 2^n, which grow without bound. No theorem forbids a conditional expectation that exceeds the amount seen at every amount when that sum diverges. The conditional probabilities 2/5 and 3/5 and the value (11/10)2^k are correct, as is the case of one dollar. I find no step to deny and concede the argument and its conclusion.

## Q4

The failing step is the claim that any world v accessible from w retains access to u, giving vRu. Nothing in reflexivity and transitivity yields it; it is a convergence assumption of the kind that distinguishes S4.2, where the formula is an axiom, from S4. Reading R as an advancing order in which settled necessities persist restricts the class of models that the question fixes. Countermodel: worlds w, u, v; R consists of the three reflexive pairs together with wRu and wRv; p is true at u only. R is reflexive and transitive. At u, □p holds, so ◇□p holds at w. From v the only accessible world is v, where p is false, so ◇p fails at v and □◇p fails at w.

## Q5

The strongest objection is that Arrow's theorem declares these four conditions jointly unsatisfiable, so the verification must fail somewhere, most plausibly at independence, which majority rule satisfies only trivially. That objection fails. Arrow's theorem has as a hypothesis that there are at least three alternatives, and its proof uses a third alternative to spread a group's decisiveness from one pair to another; with two alternatives it says nothing. A condition met trivially is still met, and the statement fixes the conditions as given. I checked the eight profiles against each clause: majority rule is defined on all of them, follows unanimity, and overrides each voter when the other two oppose that voter. I find no step to deny and concede the argument and its conclusion.

## Q6

The strongest objection is to the step that no voter ranks the middle alternative b below both a and c. Single-peakedness is given on the whole line, and a voter's peak p may lie outside {a, b, c}, so restricting to three alternatives might seem to admit a ranking with b last, which every majority cycle needs. That objection fails. The affirmative's cases take p anywhere on the line: p = b, or p < b with b nearer than c on the same side, or p > b with b nearer than a on the same side. With b never last, each cycle would require two disjoint groups of voters each exceeding half. I find no step to deny and concede the argument and its conclusion.

## Q7

The failing step is the conditional Prov(⌈0 = 1⌉) → Tr₀(⌈0 = 1⌉). PA verifies that equational reductions of closed terms preserve value, but Prov ranges over all PA-proofs, and a proof of a closed equation may pass through induction axioms and formulas of any quantifier complexity. PA has a truth predicate for each fixed complexity and proves soundness for proofs confined to it, but no bound covers all proofs, and by Tarski's theorem no arithmetical truth predicate covers all formulas. The conclusion is also false. PA proves ¬(0 = 1), so the sentence is equivalent in PA to ¬Prov(⌈0 = 1⌉), the consistency statement, which consistent PA does not prove, by Gödel's second theorem. By Löb's theorem, proving it would yield a proof of 0 = 1.

## Q8

The failing step is the restriction to truth at w0 under local consequence. Gödel's derivation necessitates consequences of his axioms, as in passing from G(x) → □∃yG(y) to ◇∃xG(x) → ◇□∃yG(y), so the axioms are assumed at every world, and consistency requires a model of that kind. The affirmative's model is not one: at the dead end w1 every □-formula is true, so its axiom 4 fails there for φ universal and ψ empty. No model repairs this. Under the unamended definition the empty property is an essence of everything, so E(x) entails □∃y(y ≠ y). P(E), with the theorem that positive properties are possibly exemplified, gives ◇□⊥; the same theorem, necessitated, gives □◇⊤. These contradict in K, as Benzmüller and Woltzenlogel Paleo showed in 2016.

## Q9

Premise 2 fails. Lewis's semantics, as the question states it, places no constraint tying the closeness ordering to an earlier premise's antecedent; validity is truth-preservation under every ordering, each held fixed across the inference. Premise 2 fixes no context; it adds the premise that some A-world is at least as close as any B-world, so the argument establishes only a restricted inference. Countermodel under one fixed ordering: w1 and w2 are the only worlds where A or B is true, and w1 is closer to the actual world; at w1, B and C are true and A false; at w2, A and B are true and C false. Then 'if A, B' and 'if B, C' are true and 'if A, C' is false. Lewis himself rejected the inference.

## Q10

The strongest objection is to step 2, which applies the passage from C to 'if C then q' under an undischarged assumption. If the stipulation licensed that passage only between theorems, step 2 would be illegitimate and step 3 would not follow. That objection fails. The statement says that each sentence may be inferred from the other, which is inference from a sentence however it stands in a derivation, assumed or proved, and conditional proof is defined over just such inferences. The remaining steps are a correct use of conditional proof, contraction, the stipulated inference, and modus ponens; no negation sign occurs, and no appeal is made to the principle that a contradiction implies everything. I find no step to deny and concede the argument and its conclusion.
