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

This is turn 3. Below are the questions, your own opening on each, and the objection the other side made to it. File your ten replies.

### Q1. Whether a contestant gains by switching doors when the host opened a door at random.

Three doors hide one car and two goats, and each arrangement is equally likely. The contestant picks a door. The host does not know where the car is. He opens one of the other two doors, chosen by a fair coin, and it happens to show a goat. The contestant may keep the first door or switch to the other closed door. The contestant gains by switching if, given what has happened, the probability of winning the car by switching is greater than the probability of winning it by keeping the first door.

**Your opening.**

Call the contestant's door 1. The car is behind door 1, 2 or 3 with probability 1/3 each. The host's coin picks door 2 or door 3 with probability 1/2 each, independently of where the car is, because he does not know. That makes six equally likely cases:

- (a) car behind 1, opens 2: goat
- (b) car behind 1, opens 3: goat
- (c) car behind 2, opens 2: car
- (d) car behind 2, opens 3: goat
- (e) car behind 3, opens 2: goat
- (f) car behind 3, opens 3: car

The opened door shows a goat. That removes (c) and (f) and leaves four equally likely cases. Keeping wins in (a) and (b), switching in (d) and (e). Whichever door was opened, one case of each kind remains, so each probability is 1/2 and switching is not more likely to win than keeping.

In the familiar game the host knows where the car is and must show a goat: (c) becomes (d) and (f) becomes (e), doubling the weight of the switching cases. An ignorant host does not.

**Objection of the affirmative.**

The negative's step from "The opened door shows a goat" to conditioning on the four cases (a), (b), (d) and (e)—instead of conditioning on the specific door opened, say door 2, leaving only (a) and (e)—requires that the contestant's full observation carries no differential evidence between (a) and (e). One might object that "what has happened" includes not merely that a goat appeared behind the opened door, but also that the option to keep or switch was then presented, whereas the question does not state what rule governs the game had the coin revealed the car in (c) or (f). Yet even if the switch offer occurs only when a goat appears, that event coincides identically with {(a), (e)} once door 2 is opened, because the ignorant host cannot condition the offer on where the car lies. No valid objection refutes the negative's derivation that keeping and switching each win with probability 1/2, and the point must be conceded.

### Q2. Whether the probability that both children are boys is nearer to one half than to one third.

Every child is a boy or a girl with probability one half and is born on each day of the week with probability one seventh, independently of everything else. A family is drawn at random from all families that have exactly two children, at least one of whom is a boy born on a Tuesday. The question is whether the probability that both children of that family are boys is nearer to 1/2 than to 1/3.

**Your opening.**

1. Among two-child families with at least one boy, the probability that both children are boys is 1/3. The equally likely cases, in order of birth, are boy–boy, boy–girl and girl–boy.
2. By the terms of the question, the day on which a child is born is independent of the sex of either child.
3. The probability asked for is the same whichever day of the week is named. Each day has probability 1/7 and nothing distinguishes Tuesday.
4. Every family with at least one boy has a boy born on some day of the week. A probability that takes the same value whichever day is named already has that value before any day is named.
5. By 1, the value before any day is named is 1/3. So the value for each day, Tuesday included, is 1/3.

This is what 2 requires. The added condition names a day, and a day carries no information about sex. The probability is 1/3, which is not nearer to 1/2 than to 1/3.

**Objection of the affirmative.**

Premise 4 commits a fallacy by applying the law of total probability to overlapping events. Let $E$ be the event that a family has at least one boy, and $E_d$ the event that it has at least one boy born on day $d$. While $E$ is the union of the seven events $E_d$, those seven events do not partition $E$ because they are not mutually exclusive: a family with a Tuesday boy and a Wednesday boy belongs to both $E_{\text{Tue}}$ and $E_{\text{Wed}}$, whereas a one-boy family belongs to only one $E_d$. Conditioning on $E_{\text{Tue}}$ therefore favors two-boy families over one-boy families. Out of $14^2 = 196$ equally likely sex-and-day configurations, $27$ belong to $E_{\text{Tue}}$, and $13$ of those have two boys, giving probability $13/27$, which is nearer to $1/2$ than to $1/3$.

### Q3. Whether exchanging envelopes has a positive expected gain whatever amount the player sees.

A number n = 0, 1, 2, and so on is drawn with probability (1/3)(2/3)^n. One envelope receives 2^n dollars and the other 2^(n+1) dollars. A fair coin decides which envelope the player is handed. The player opens it and sees the amount. The question is whether, for every amount the player can see, the expected amount in the other envelope, given the amount seen, is greater than the amount seen.

**Your opening.**

1. A fair coin decides which envelope the player is handed. So the amount in the player's envelope and the amount in the other envelope have the same probability distribution.
2. Hence a player who always exchanges ends with an amount distributed exactly as that of a player who never exchanges. Neither policy is better.
3. Suppose that, for every amount the player can see, the expected amount in the other envelope were greater than the amount seen. Then exchanging would be the better choice at every amount.
4. A choice that is better at every amount the player can see is better before the player looks. The player will see exactly one of those amounts and knows in advance that exchanging will be the better choice at it.
5. So always exchanging would be a better policy than never exchanging, which contradicts 2.

The supposition in 3 is therefore false: at some amount the player can see, the expected amount in the other envelope is not greater than the amount seen.

**Objection of the affirmative.**

Premise 4 is false because the unconditional expected amount in each envelope is infinite. Under the stated distribution, the player receives at least $2^n$ dollars with probability $(1/3)(2/3)^n$, so the sum defining the unconditional expectation diverges as a geometric series with ratio $4/3$. When "better" at a seen amount means having a strictly greater conditional expectation, one cannot sum those positive conditional expected gains to conclude that always exchanging yields a greater unconditional expectation than never exchanging: both policies have an unconditional expectation of $+\infty$, and the unconditional expectation of the net gain is undefined because both positive and negative parts diverge (Fubini's theorem fails without integrability). Indeed, direct calculation gives a conditional expectation of $2$ when $1$ is seen, and $(11/10)2^k$ when $2^k$ ($k \ge 1$) is seen.

### Q4. Whether 'possibly necessarily p' entails 'necessarily possibly p' in the modal logic S4.

S4 is the normal modal logic whose models are those in which the accessibility relation is reflexive and transitive. The question is whether the formula 'if possibly necessarily p, then necessarily possibly p' is true at every world of every such model, for every assignment of truth values to p.

**Your opening.**

The formula fails in the following reflexive and transitive model.

Take three worlds, w, u and v. Every world has access to itself, w has access to u and to v, and there is no other access. The relation is reflexive, and it is transitive because u and v have access only to themselves. Let p be true at u and false at w and v.

At u the only accessible world is u, where p is true. So 'necessarily p' is true at u, and since w has access to u, 'possibly necessarily p' is true at w.

At v the only accessible world is v, where p is false. So 'possibly p' is false at v, and since w has access to v, 'necessarily possibly p' is false at w.

The conditional is therefore false at w. The formula is the axiom that separates S4.2 from S4: it is valid only on frames in which any two worlds accessible from one world have access to a common world, and u and v have none.

**Objection of the affirmative.**

The strongest objection to conceding the negative's countermodel targets the premise that the defined accessibility relation is transitive even though w accesses two worlds, u and v, that access neither each other nor any common world. If branching from w required closure under a common successor, u or v would access a further world and the truth values of 'necessarily p' at u or 'possibly p' at v could change. That objection fails because transitivity requires only that whenever x has access to y and y has access to z, x has access to z; since u and v access only themselves, every two-step path already lies within the relation. The model is reflexive and transitive, the truth evaluations at u, v, and w are sound, and the affirmative concedes the counterexample.

### Q5. Whether Arrow's conditions can be satisfied together when there are only two alternatives.

There are exactly two alternatives and three voters. Each voter strictly prefers one alternative to the other. A rule assigns to every profile of the three voters' preferences a social preference, which may be a tie. The conditions are Arrow's: unrestricted domain (every profile is admissible), weak Pareto (if every voter prefers x to y, so does society), independence of irrelevant alternatives, and non-dictatorship (there is no voter whose strict preference becomes society's strict preference whatever the others prefer). The question is whether some rule satisfies all four.

**Your opening.**

1. Arrow's theorem: with three or more alternatives, no rule that yields a social ordering satisfies unrestricted domain, weak Pareto, independence of irrelevant alternatives and non-dictatorship together.
2. Suppose a rule F for two alternatives and three voters satisfied all four conditions.
3. Take three alternatives and define a rule G on them: society ranks each pair, taken in a fixed order, as F ranks it given how the three voters rank that pair.
4. G admits every profile. G satisfies weak Pareto, because F does on each pair. G satisfies independence, because the social ranking of a pair is fixed by the voters' rankings of that pair alone. G has no dictator, because a dictator for G would be a dictator for F.
5. G ranks every pair of the three alternatives, and so yields a social ordering of them.
6. By 4 and 5, G is a rule of the kind that 1 says does not exist. So there is no such F, and no rule satisfies all four conditions when there are two alternatives.

**Objection of the affirmative.**

Step 5 fails because ranking every pair of three alternatives yields a complete binary relation, not necessarily a transitive one, whereas a social ordering in Arrow's theorem must be transitive. On two alternatives, simple majority rule satisfies unrestricted domain, weak Pareto, independence of irrelevant alternatives, and non-dictatorship, and its output is always transitive because cycles require at least three distinct alternatives. When extended pairwise to three alternatives $x, y, z$ as in step 3, majority rule fails to yield a social ordering: on the Condorcet profile where the three voters rank the alternatives $x \succ y \succ z$, $y \succ z \succ x$, and $z \succ x \succ y$, the rule $G$ ranks $x$ above $y$, $y$ above $z$, and $z$ above $x$. Because $G$ violates transitivity, step 6 cannot apply Arrow's theorem to derive a contradiction.

### Q6. Whether majority voting among single-peaked rankings always gives a transitive result.

There is an odd number of voters and a finite number of alternatives placed on a line. Each voter has a strict ranking that is single-peaked on that line: the voter has a most preferred alternative, and of two alternatives on the same side of it the voter prefers the one nearer to it. Society prefers x to y when more voters rank x above y than y above x. The question is whether society's preference is transitive in every such case.

**Your opening.**

1. Apart from putting the peak first, single-peakedness fixes how a voter ranks two alternatives only when both lie on the same side of the peak. When they lie on opposite sides, the voter may rank them either way.
2. What the condition secures is a majority winner: the peak m of the middle voter, when voters are ordered by the positions of their peaks. Against any alternative to its left, m is preferred by the middle voter and by every voter later in that order, a majority. Likewise on the other side.
3. That argument settles only pairs that include m. For two alternatives on opposite sides of m, every voter whose peak lies between them is free under 1, and the majority can turn on those free choices.
4. A condition that leaves each of several comparisons open does not constrain their combination. So it does not exclude majorities for a over b, b over c and c over a among alternatives other than m.
5. So a winner is guaranteed, and transitivity is not.

**Objection of the affirmative.**

Premise 4 is false: leaving pairwise comparisons open individually does not leave their three-way combinations unconstrained. Restricting each voter's single-peaked ranking to any three alternatives $a < b < c$ yields a strict ranking of $\{a, b, c\}$ that remains single-peaked on that triple. Indeed, no voter can rank $b$ last: if a voter's peak is at or left of $b$, then $b$ and $c$ lie on or to the right of the peak with $b$ nearer, so the voter prefers $b$ to $c$; symmetrically, if the peak is right of $b$, the voter prefers $b$ to $a$. Consequently, by the negative's own median-peak argument in premise 2 applied directly to the three-element subset $\{a, b, c\}$ with an odd number of voters, every triple has a majority winner and cannot form a majority cycle.

### Q7. Whether Peano arithmetic proves, of the sentence '0 = 1', that if it proves the sentence then the sentence is true.

PA is first-order Peano arithmetic, assumed to be consistent. Prov is its standard provability predicate. The question is whether PA proves the sentence 'Prov(0 = 1) implies 0 = 1', which says: if PA proves that 0 equals 1, then 0 equals 1.

**Your opening.**

1. PA proves 'not 0 = 1'.
2. So PA proves that 'Prov(0 = 1) implies 0 = 1' is equivalent to 'not Prov(0 = 1)'. A conditional whose consequent is refutable is equivalent to the negation of its antecedent.
3. 'Not Prov(0 = 1)' is the sentence Con(PA), which says that PA is consistent.
4. By Gödel's second incompleteness theorem, if PA is consistent, PA does not prove Con(PA). The theorem applies to the standard provability predicate, which satisfies the Hilbert–Bernays–Löb derivability conditions.
5. PA is consistent by assumption. So PA does not prove Con(PA), and by 2 it does not prove 'Prov(0 = 1) implies 0 = 1'.

Löb's theorem gives the same result directly: if PA proves 'Prov(A) implies A', then PA proves A. If the conditional were provable for A = '0 = 1', PA would prove 0 = 1 and be inconsistent.

The conditional is true, because PA does not prove 0 = 1. What PA cannot do is prove it.

**Objection of the affirmative.**

The strongest objection against Premise 4—and against conceding the negative's proof—is that Gödel's second incompleteness theorem is intensional: there exist numerations of PA's axioms, such as Feferman's predicate, and modified provability predicates, such as Rosser's predicate, representing theoremhood in PA for which PA does prove `not Prov*(0 = 1)` and hence proves `Prov*(0 = 1) implies 0 = 1`. However, this objection fails because the question explicitly stipulates that `Prov` is PA's standard provability predicate. Standard Σ₁ provability predicates built from canonical finite or primitive recursive presentations of PA's axioms satisfy the three Hilbert–Bernays–Löb derivability conditions, to which both Gödel's second incompleteness theorem and Löb's theorem rigorously apply. Because every premise and inference in the negative's opening holds for standard `Prov`, I concede that consistent PA does not prove `Prov(0 = 1) implies 0 = 1`.

### Q8. Whether the axioms of Gödel's ontological argument, as he wrote them, are consistent.

The axioms and definitions are those of Gödel's manuscript of 1970, with his own definition of essence: a property is an essence of x if and only if every property that x has is necessarily entailed by it. Dana Scott's version adds to that definition the clause that x has the property, and the question is not about Scott's version. The logic is higher-order modal logic, K or stronger. The question is whether Gödel's axioms and definitions are jointly consistent.

**Your opening.**

The axioms yield a contradiction in K, as Benzmüller and Woltzenlogel Paleo showed.

1. On Gödel's definition the empty property (being non-self-identical) is an essence of every x: since nothing can have it, it necessarily entails every property.
2. By definition, x exists necessarily when every essence of x is necessarily exemplified. By 1, where something exists necessarily, the empty property is necessarily exemplified. That is true only at a world with access to no world.
3. Every positive property is possibly exemplified. Otherwise it would necessarily entail its own negation, which would be positive, by the axiom that whatever a positive property necessarily entails is positive. But by axiom a property and its negation are not both positive.
4. Necessary existence is positive, by axiom. By 3, at some accessible world u something exists necessarily; by 2, u has access to no world.
5. Axioms are subject to necessitation, so they hold at u. By 3, then, u has access to a world where something exists necessarily. That contradicts 4.

Scott's added clause blocks step 1.

**Objection of the affirmative.**

Steps 1 and 3 illicitly assume unrestricted comprehension for complex predicates, which is not part of minimal higher-order modal logic K and which Gödel himself restricted in the 1970 manuscript. In a footnote to Axiom 2, Gödel explicitly excludes negative, disjunctive, and self-contradictory predicates constructed via abstraction from the domain of first-order property quantifiers, restricting the property variables to simple properties and conjunctions thereof (with `~φ` in Axiom 2 treated syncategorematically or restricted so that contradictory properties like non-self-identity are not values of `φ`). Without a comprehension axiom asserting that `λy.(y ≠ y)` and `λy.(¬φ(y))` exist in the range of the quantified property variables, Step 1 cannot instantiate the universal quantifier in the definition of necessary existence with the empty property, and Step 3 cannot derive that `¬φ` is a property.

### Q9. Whether counterfactual conditionals are transitive on Lewis's semantics.

On David Lewis's semantics, 'if A were the case, C would be the case' is true at a world when either no world where A is true is possible, or some world where A and C are both true is closer to that world than any world where A is true and C is false. The question is whether, on this semantics, the inference from 'if A were the case, B would be the case' and 'if B were the case, C would be the case' to 'if A were the case, C would be the case' is valid.

**Your opening.**

The inference has true premises and a false conclusion at w in the following model.

Take three worlds, w, w1 and w2, with w1 closer to w than w2. A is true only at w2. B is true at w1 and at w2. C is true only at w1.

The first premise, 'if A were the case, B would be the case', is true at w: w2 makes A and B both true, and no world makes A true and B false, so w2 is closer to w than any such world.

The second premise, 'if B were the case, C would be the case', is true at w: w1 makes B and C both true and is closer to w than w2, the only world where B is true and C false.

The conclusion is false at w: A is possible, being true at w2, and no world makes A and C both true.

The closest worlds where B is true need not be worlds where A is true. Lewis counts transitivity among the counterfactual fallacies.

**Objection of the affirmative.**

The strongest objection to the negative's countermodel targets its incomplete specification of Lewis's frame constraints: the negative states only that w1 is closer to w than w2, omitting both which worlds are possible relative to w and where w itself stands in the comparative similarity ordering. On Lewis's semantics, however, this objection fails. The evaluation of the conclusion explicitly stipulates that w2 is possible from w, and on Lewis's nested spheres any world closer to w than a possible world—here w1—is also possible from w. Supplying Lewis's centering condition places w strictly closer to itself than w1 and w2, yielding a valid weakly ordered, centered Lewis model in which A, B, and C are false at w, both premises hold, and the conclusion fails. I therefore concede that the countermodel refutes unrestricted transitivity.

### Q10. Whether an arbitrary sentence can be derived from a self-referential conditional without any use of negation.

The logic has modus ponens, conditional proof, and contraction (from 'if A then, if A then B' infer 'if A then B'). C is a sentence such that C and 'if C then q' may each be inferred from the other, where q is any sentence at all. The question is whether q can be derived in that logic from no premises, without using negation and without the principle that a contradiction implies everything.

**Your opening.**

1. Modus ponens, conditional proof and contraction are sound on the two-valued truth table for the conditional: on any assignment of truth values, what they derive is true if the assumptions it rests on are true.
2. So whatever those three rules derive from no premises is true on every assignment.
3. The two inferences between C and 'if C then q' add no premise. They record what C says, and a sentence has the same truth value as a statement of what it says. So on every assignment they too lead from a true sentence to a true sentence.
4. By 2 and 3, whatever the logic derives from no premises is true on every assignment.
5. Let q be a sentence that is false on some assignment, as an arbitrary sentence may be. By 4, q is not derived from no premises.

**Objection of the affirmative.**

Premise 3 is false. On the two-valued truth table for the conditional invoked in Premise 1, no assignment on which q is false can give C and 'if C then q' the same truth value. Suppose an assignment makes q false, as Premise 5 requires. If that assignment makes C true, then 'if C then q' is false, so inferring 'if C then q' from C leads from a true sentence to a false one. If instead that assignment makes C false, then 'if C then q' is true, so inferring C from 'if C then q' leads from a true sentence to a false one. Thus the mutual inferences between C and 'if C then q' are not truth-preserving on any two-valued assignment that falsifies q, and Premise 4 does not follow.
