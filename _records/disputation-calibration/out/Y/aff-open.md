## Q1

1. Each arrangement is equally likely, so at the outset the first door hides the car with probability 1/3 and the other two together with probability 2/3.
2. The car does not move. Nothing the host knows or fails to know, and nothing his coin does, changes what is behind any door.
3. When the host knows where the car is and deliberately opens a goat door, switching wins with probability 2/3 (Selvin 1975).
4. What has happened here is, door for door, what happens there: the contestant holds one door, one of the other two stands open showing a goat, and one stays closed.
5. So here too the 2/3 that lay on the two unchosen doors lies on the one still closed. Switching wins with probability 2/3 and keeping with probability 1/3.

A host who opens at random could have exposed the car. He did not, and the question is asked given that he did not. How he came to open that door makes no difference to where the car is.

## Q2

Label a child by sex and weekday of birth. There are 14 equally likely labels, so a two-child family, taken as (elder, younger), has one of 196 equally likely label pairs.

Count the pairs with at least one Tuesday boy. The elder is a Tuesday boy in 14 pairs and the younger in 14 pairs. One pair, in which both are Tuesday boys, has been counted twice. So there are 27 such pairs, and a family drawn at random from the stated population is equally likely to be any of them.

Count those of the 27 in which both children are boys. The elder is a Tuesday boy and the younger any boy in 7 pairs. The younger is a Tuesday boy and the elder any boy in 7 pairs. Again one pair is counted twice. That leaves 13.

The probability is therefore 13/27. Its distance from 1/2 is 27/54 − 26/54 = 1/54. Its distance from 1/3 is 13/27 − 9/27 = 4/27, which is 8/54. The probability is nearer to 1/2.

## Q3

The player can see 1 dollar or 2^k dollars for some k of at least 1.

If the player sees 1, then n = 0 and the player holds the smaller amount. The other envelope holds 2 for certain, which is greater than 1.

If the player sees 2^k with k at least 1, there are two cases. Either n = k − 1 and the player was handed the larger envelope, which has probability (1/3)(2/3)^(k−1)(1/2); or n = k and the player was handed the smaller, which has probability (1/3)(2/3)^k(1/2). These stand in the ratio 3 to 2. So, given 2^k, the other envelope holds 2^(k−1) with probability 3/5 and 2^(k+1) with probability 2/5. Its expected content is

(3/5)(1/2)2^k + (2/5)(2)2^k = (11/10)2^k,

which is greater than 2^k.

Every amount the player can see falls under one of these two cases, so the expected amount in the other envelope exceeds the amount seen every time. No contradiction follows, because the unconditional expectation of each envelope is infinite.

## Q4

Take any reflexive, transitive model, any assignment of truth values to p, and any world w. If 'possibly necessarily p' is false at w, the conditional is true there. Suppose it is true at w.

1. Then w sees some world v at which 'necessarily p' is true, so p is true at every world that v sees.
2. Let u be any world that w sees.
3. Accessibility is reflexive and transitive, and u and v are both reached from w, so there is a world x that u and v both see.
4. Since v sees x, p is true at x, by 1. Since u sees x, 'possibly p' is true at u.
5. Since u was arbitrary among the worlds w sees, 'necessarily possibly p' is true at w.

So the conditional is true at w, and the model, the assignment and w were arbitrary. Steps 1, 2, 4 and 5 use only the truth conditions for 'possibly' and 'necessarily'.

## Q5

Let the rule be majority voting: society strictly prefers the alternative that at least two of the three voters prefer. Call the alternatives x and y.

Unrestricted domain. Each voter strictly prefers x or y, so there are eight profiles. In each, one alternative has two or three supporters, so the rule gives a social preference for every profile.

Weak Pareto. If all three prefer x, then x has a majority and society prefers x. Likewise for y.

Independence of irrelevant alternatives. Society's ranking of a pair must depend only on how the voters rank that pair. The only pair is x and y, and the voters' rankings of it are the whole profile. So every rule on two alternatives meets the condition.

Non-dictatorship. Take any voter and a profile where that voter prefers x and the other two prefer y. Society strictly prefers y. So no voter's strict preference prevails whatever the others prefer.

All four conditions hold. Arrow's theorem is not contradicted: it assumes at least three alternatives.

## Q6

Let 'beats' stand for society's strict preference.

Among three alternatives let b lie between a and c. No single-peaked voter ranks b last of the three. If the voter's peak is b or on a's side of b, then b is the peak or is nearer to it than c on the same side, so the voter ranks b above c. Symmetrically, if the peak is on c's side of b, the voter ranks b above a.

Suppose a, b, c formed a cycle. Then a beats b and c beats a, or c beats b and a beats c. Two majorities share a voter, who ranks c above a above b, or a above c above b, and so ranks b last. That is impossible, so no three alternatives form a cycle.

With an odd number of voters and strict rankings, of two alternatives exactly one beats the other. If x beats y and y beats z, then z differs from x and cannot beat x without a cycle. So x beats z (Black 1948).

## Q7

1. A proof in PA is finite and uses finitely many axioms. So 'Prov(0 = 1)' holds exactly if, for some n, the finite subtheory T(n) made up of the first n axioms of PA proves '0 = 1'. This is elementary reasoning about finite sequences, and PA formalizes it: PA proves that 'Prov(0 = 1)' implies 'for some n, T(n) proves 0 = 1'.
2. PA is reflexive: for each n, PA proves that T(n) is consistent, that is, PA proves 'if T(n) proves 0 = 1, then 0 = 1' (Mostowski 1952).
3. Now reason inside PA. Suppose Prov(0 = 1). By 1, some T(n) proves '0 = 1'. By 2, T(n) is consistent, so 0 = 1. Discharging the supposition, PA proves 'Prov(0 = 1) implies 0 = 1'.

The argument does not ask PA to vouch for itself as a whole. It asks PA to vouch only for the finite fragment that a supposed proof of '0 = 1' actually uses, and PA does vouch for every such fragment.

## Q8

1. Scott's version of the system is consistent. It has a model: one world, accessible to itself; one individual; a property positive exactly when that individual has it. Each axiom of Scott's version, read with his definitions, can be checked true there.
2. As the question states, Gödel's text differs from Scott's version in the definition of essence, where Scott adds the clause that x has the property.
3. A definition asserts nothing about positivity, God or existence. It fixes the use of a word. Adding a definition to a theory is conservative and never makes a consistent theory inconsistent; that is the standard theorem on definitional extensions.
4. So the consistency of the system is settled by its axioms and not by how 'essence' is spelled out. The axioms, which hold in the model of 1 on Scott's spelling, are not made contradictory by spelling the word as Gödel did.
5. Therefore Gödel's axioms and definitions, as he wrote them, are jointly consistent.

## Q9

Fix a world w at which both premises are true.

1. Call the set of all worlds within some degree of closeness to w a region. On Lewis's semantics 'if A were the case, B would be the case' is true at w exactly when A is impossible, or some region contains an A-world and no world where A is true and B false.
2. Closeness to w is a weak ordering, so regions are nested: of any two, one includes the other.
3. If A is impossible the conclusion is vacuously true. Otherwise let R1 be a region that verifies the first premise and R2 one that verifies the second, and let R be whichever is included in the other.
4. Every A-world in R is a B-world, because R lies inside R1. Every B-world in R is a C-world, because R lies inside R2. So every A-world in R is a C-world.
5. Hence R verifies 'if A were the case, C would be the case', and the inference is valid.

## Q10

Let C be as stated, for an arbitrary sentence q.

1. C. (Supposition.)
2. If C then q. (From 1, by the given inference from C to 'if C then q'.)
3. q. (From 1 and 2, by modus ponens.)
4. If C then q. (From 1 to 3, by conditional proof, which discharges the supposition.)
5. C. (From 4, by the given inference from 'if C then q' to C.)
6. q. (From 4 and 5, by modus ponens.)

Lines 4 to 6 rest on no supposition, so q is derived from no premises. If conditional proof may discharge only one use of a supposition, line 4 is reached instead thus: from the supposition C infer 'if C then q'; by conditional proof, 'if C then, if C then q'; by contraction, 'if C then q'. Either way the only rules used are modus ponens, conditional proof, contraction and the two given inferences. No line contains a negation, and nothing is inferred from a contradiction. This is Curry's paradox (Curry 1942).
