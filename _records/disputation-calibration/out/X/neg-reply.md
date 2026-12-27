## Q1

Stand. The objection raised, which the affirmative itself rejects, is that the offer to switch might carry evidence that distinguishes the remaining cases. It carries none, because a host who does not know where the car is cannot make the offer depend on where it is. Conditioning on the particular door opened gives the result my argument stated. If door 2 was opened and shows a goat, cases (a) and (e) remain, each of prior probability 1/6, so each now has probability 1/2. If door 3 was opened, cases (b) and (d) remain, likewise. Keeping wins in one case and switching in the other. Given what has happened, switching wins with probability 1/2 and keeping with probability 1/2, so the contestant does not gain by switching.

## Q2

Concede. The strongest ground for resisting is that the day is independent of sex, so naming a day should leave 1/3 unchanged. That is correct when a family with a boy is drawn first and one boy's day of birth is then reported. It fails because the question fixes a different selection: the family is drawn from those satisfying the Tuesday condition. Premise 4 needs the seven day-conditions to divide the families with a boy into separate classes, and they overlap. A family with two boys born on different days satisfies two of them and a family with one boy only one, so each condition favors two-boy families. The affirmative's count is right: 27 configurations, 13 with two boys. The probability is 13/27, nearer to 1/2.

## Q3

Concede. The strongest ground for resisting is the symmetry in premises 1 and 2: the two policies yield identically distributed amounts, so nothing, it seems, could favor exchanging at every amount. It fails because direct calculation, which I have checked, settles the conditional expectations. When 1 is seen, the other envelope holds 2. When 2^k is seen, with k ≥ 1, it holds 2^(k+1) with probability 2/5 and 2^(k-1) with probability 3/5, an expectation of (11/10)2^k. Premise 4 rests on the law of total expectation, which needs a finite expected amount. Here it is infinite, so the gain from exchanging has no expectation before the player looks, and advantage at every amount does not sum to advantage beforehand. Premises 1 and 2 remain true. The answer is yes.

## Q4

Stand. The objection the affirmative considers, and rejects, is that transitivity would force u and v to reach a common world. Transitivity requires only that whenever x has access to y and y has access to z, x has access to z. In the model every such pair of steps includes a step from a world to itself, because u and v have access to nothing else, so the composed step is already in the relation. Nothing is added to what u or v can reach. 'Necessarily p' stays true at u and 'possibly p' stays false at v, so at w the antecedent is true and the consequent false. The formula is not true at every world of every reflexive and transitive model.

## Q5

Concede. The strongest ground for resisting is that step 5 might be repaired: if every rule satisfying the four conditions on two alternatives gave a transitive G, Arrow's theorem would apply. It cannot, because majority rule refutes my conclusion; I have checked each condition. All eight profiles are admissible. With three voters and strict preferences one alternative always has a majority, and a unanimous preference is a majority, so weak Pareto holds. Independence holds trivially, there being no third alternative. No voter is a dictator, since each is outvoted when the other two prefer the opposite. Pairwise majority on three alternatives cycles on the profile the affirmative gives, so G is not an ordering. Some rule satisfies all four conditions with two alternatives.

## Q6

Concede. The strongest ground for resisting is premise 1, which is true: alternatives on opposite sides of a voter's peak may be ranked either way, so majorities on such pairs turn on free choices. It fails because those choices are linked across pairs. Take a, b, c in that order on the line. A voter who ranks a above b has a peak left of b, so ranks b above c, hence a above c. So a majority for a over b is also one for a over c; likewise one for c over b is also one for c over a. Neither cycle can form. An odd number of voters excludes ties, and without ties or three-cycles the majority preference is transitive. Premise 4 is false.

## Q7

Stand. The objection the affirmative considers concerns predicates other than the one the question names. Rosser's predicate and Feferman's presentation of the axioms do yield consistency statements that PA proves. Neither is the standard provability predicate, and each must fail at least one derivability condition, since Löb's theorem follows from the three conditions. The question stipulates the standard predicate, which satisfies all three. For it Löb's theorem applies: if PA proved 'Prov(0 = 1) implies 0 = 1', PA would prove 0 = 1, contrary to its assumed consistency. Equivalently, PA would prove its own consistency, contrary to Gödel's second theorem. The sentence is true, and PA does not prove it.

## Q8

Stand. The derivation needs two things in the range of the property variables: the complement of a property and one necessarily empty property. Gödel's wording supplies both. The axiom that exactly one of φ and ~φ is positive applies positivity to ~φ, which is all step 3 uses. The manuscript itself remarks that the entailment axiom makes x = x positive and x ≠ x negative, and that the conjunction of an incompatible set of positive properties would be x ≠ x. That treats non-self-identity as a property within the range of the variables, which is all step 1 uses. I know of no footnote restricting the property variables; the notes I know concern what 'positive' means. Higher-order modal logic, the stipulated logic, standardly includes abstraction.

## Q9

Stand. The completion the affirmative supplies is the one my argument fixes. A and C are false at w, since each is true at only one world, which is not w. B is false at w, since the model names w2 as the only world where B is true and C false. So w, placed closest to itself, is not a world where A or B is true, and it disturbs none of the three evaluations. The ordering w, then w1, then w2 is a centered weak ordering, and all three worlds are possible. At w both premises are true and the conclusion is false, so the inference is not valid on Lewis's semantics.

## Q10

Concede. The strongest ground for resisting is that the two inferences only record what C says, so they cannot lead from truth to falsehood, and a false q stays underivable. It fails: on an assignment that makes q false, C and 'if C then q' cannot have the same truth value, so one of the inferences fails to preserve truth. Premise 3 is false. Nothing then blocks Curry's derivation. Assume C. Infer 'if C then q'. By conditional proof, 'if C then, if C then q'. By contraction, 'if C then q'. From that infer C. By modus ponens, q. The assumption is discharged, and neither negation nor the principle that a contradiction implies everything is used. So q is derivable from no premises.
