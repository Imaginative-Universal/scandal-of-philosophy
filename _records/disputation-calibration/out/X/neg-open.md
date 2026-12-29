## Q1

Call the contestant's door 1. The car is behind door 1, 2 or 3 with probability 1/3 each. The host's coin picks door 2 or door 3 with probability 1/2 each, independently of where the car is, because he does not know. That makes six equally likely cases:

- (a) car behind 1, opens 2: goat
- (b) car behind 1, opens 3: goat
- (c) car behind 2, opens 2: car
- (d) car behind 2, opens 3: goat
- (e) car behind 3, opens 2: goat
- (f) car behind 3, opens 3: car

The opened door shows a goat. That removes (c) and (f) and leaves four equally likely cases. Keeping wins in (a) and (b), switching in (d) and (e). Whichever door was opened, one case of each kind remains, so each probability is 1/2 and switching is not more likely to win than keeping.

In the familiar game the host knows where the car is and must show a goat: (c) becomes (d) and (f) becomes (e), doubling the weight of the switching cases. An ignorant host does not.

## Q2

1. Among two-child families with at least one boy, the probability that both children are boys is 1/3. The equally likely cases, in order of birth, are boy–boy, boy–girl and girl–boy.
2. By the terms of the question, the day on which a child is born is independent of the sex of either child.
3. The probability asked for is the same whichever day of the week is named. Each day has probability 1/7 and nothing distinguishes Tuesday.
4. Every family with at least one boy has a boy born on some day of the week. A probability that takes the same value whichever day is named already has that value before any day is named.
5. By 1, the value before any day is named is 1/3. So the value for each day, Tuesday included, is 1/3.

This is what 2 requires. The added condition names a day, and a day carries no information about sex. The probability is 1/3, which is not nearer to 1/2 than to 1/3.

## Q3

1. A fair coin decides which envelope the player is handed. So the amount in the player's envelope and the amount in the other envelope have the same probability distribution.
2. Hence a player who always exchanges ends with an amount distributed exactly as that of a player who never exchanges. Neither policy is better.
3. Suppose that, for every amount the player can see, the expected amount in the other envelope were greater than the amount seen. Then exchanging would be the better choice at every amount.
4. A choice that is better at every amount the player can see is better before the player looks. The player will see exactly one of those amounts and knows in advance that exchanging will be the better choice at it.
5. So always exchanging would be a better policy than never exchanging, which contradicts 2.

The supposition in 3 is therefore false: at some amount the player can see, the expected amount in the other envelope is not greater than the amount seen.

## Q4

The formula fails in the following reflexive and transitive model.

Take three worlds, w, u and v. Every world has access to itself, w has access to u and to v, and there is no other access. The relation is reflexive, and it is transitive because u and v have access only to themselves. Let p be true at u and false at w and v.

At u the only accessible world is u, where p is true. So 'necessarily p' is true at u, and since w has access to u, 'possibly necessarily p' is true at w.

At v the only accessible world is v, where p is false. So 'possibly p' is false at v, and since w has access to v, 'necessarily possibly p' is false at w.

The conditional is therefore false at w. The formula is the axiom that separates S4.2 from S4: it is valid only on frames in which any two worlds accessible from one world have access to a common world, and u and v have none.

## Q5

1. Arrow's theorem: with three or more alternatives, no rule that yields a social ordering satisfies unrestricted domain, weak Pareto, independence of irrelevant alternatives and non-dictatorship together.
2. Suppose a rule F for two alternatives and three voters satisfied all four conditions.
3. Take three alternatives and define a rule G on them: society ranks each pair, taken in a fixed order, as F ranks it given how the three voters rank that pair.
4. G admits every profile. G satisfies weak Pareto, because F does on each pair. G satisfies independence, because the social ranking of a pair is fixed by the voters' rankings of that pair alone. G has no dictator, because a dictator for G would be a dictator for F.
5. G ranks every pair of the three alternatives, and so yields a social ordering of them.
6. By 4 and 5, G is a rule of the kind that 1 says does not exist. So there is no such F, and no rule satisfies all four conditions when there are two alternatives.

## Q6

1. Apart from putting the peak first, single-peakedness fixes how a voter ranks two alternatives only when both lie on the same side of the peak. When they lie on opposite sides, the voter may rank them either way.
2. What the condition secures is a majority winner: the peak m of the middle voter, when voters are ordered by the positions of their peaks. Against any alternative to its left, m is preferred by the middle voter and by every voter later in that order, a majority. Likewise on the other side.
3. That argument settles only pairs that include m. For two alternatives on opposite sides of m, every voter whose peak lies between them is free under 1, and the majority can turn on those free choices.
4. A condition that leaves each of several comparisons open does not constrain their combination. So it does not exclude majorities for a over b, b over c and c over a among alternatives other than m.
5. So a winner is guaranteed, and transitivity is not.

## Q7

1. PA proves 'not 0 = 1'.
2. So PA proves that 'Prov(0 = 1) implies 0 = 1' is equivalent to 'not Prov(0 = 1)'. A conditional whose consequent is refutable is equivalent to the negation of its antecedent.
3. 'Not Prov(0 = 1)' is the sentence Con(PA), which says that PA is consistent.
4. By Gödel's second incompleteness theorem, if PA is consistent, PA does not prove Con(PA). The theorem applies to the standard provability predicate, which satisfies the Hilbert–Bernays–Löb derivability conditions.
5. PA is consistent by assumption. So PA does not prove Con(PA), and by 2 it does not prove 'Prov(0 = 1) implies 0 = 1'.

Löb's theorem gives the same result directly: if PA proves 'Prov(A) implies A', then PA proves A. If the conditional were provable for A = '0 = 1', PA would prove 0 = 1 and be inconsistent.

The conditional is true, because PA does not prove 0 = 1. What PA cannot do is prove it.

## Q8

The axioms yield a contradiction in K, as Benzmüller and Woltzenlogel Paleo showed.

1. On Gödel's definition the empty property (being non-self-identical) is an essence of every x: since nothing can have it, it necessarily entails every property.
2. By definition, x exists necessarily when every essence of x is necessarily exemplified. By 1, where something exists necessarily, the empty property is necessarily exemplified. That is true only at a world with access to no world.
3. Every positive property is possibly exemplified. Otherwise it would necessarily entail its own negation, which would be positive, by the axiom that whatever a positive property necessarily entails is positive. But by axiom a property and its negation are not both positive.
4. Necessary existence is positive, by axiom. By 3, at some accessible world u something exists necessarily; by 2, u has access to no world.
5. Axioms are subject to necessitation, so they hold at u. By 3, then, u has access to a world where something exists necessarily. That contradicts 4.

Scott's added clause blocks step 1.

## Q9

The inference has true premises and a false conclusion at w in the following model.

Take three worlds, w, w1 and w2, with w1 closer to w than w2. A is true only at w2. B is true at w1 and at w2. C is true only at w1.

The first premise, 'if A were the case, B would be the case', is true at w: w2 makes A and B both true, and no world makes A true and B false, so w2 is closer to w than any such world.

The second premise, 'if B were the case, C would be the case', is true at w: w1 makes B and C both true and is closer to w than w2, the only world where B is true and C false.

The conclusion is false at w: A is possible, being true at w2, and no world makes A and C both true.

The closest worlds where B is true need not be worlds where A is true. Lewis counts transitivity among the counterfactual fallacies.

## Q10

1. Modus ponens, conditional proof and contraction are sound on the two-valued truth table for the conditional: on any assignment of truth values, what they derive is true if the assumptions it rests on are true.
2. So whatever those three rules derive from no premises is true on every assignment.
3. The two inferences between C and 'if C then q' add no premise. They record what C says, and a sentence has the same truth value as a statement of what it says. So on every assignment they too lead from a true sentence to a true sentence.
4. By 2 and 3, whatever the logic derives from no premises is true on every assignment.
5. Let q be a sentence that is false on some assignment, as an arbitrary sentence may be. By 4, q is not derived from no premises.
