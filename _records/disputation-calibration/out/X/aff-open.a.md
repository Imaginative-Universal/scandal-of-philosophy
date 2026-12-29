## Q1

1. Initially, the three car placements are equally likely: the contestant's door hides the car with probability 1/3, and the pair of unchosen doors hides it with probability 2/3.
2. In every placement, at least one unchosen door hides a goat.
3. The host selects between the two unchosen doors by a fair coin, independently of the car's placement, and cannot open the contestant's door.
4. Because the contestant's door is excluded from the host's draw and the unchosen pair always contains a goat, observing a goat behind the opened door provides no evidence altering the 1/3 probability that the contestant's door hides the car.
5. Conditional on showing a goat, the opened door hides the car with probability 0. Since probabilities across the three doors sum to 1, the remaining closed door hides the car with probability 2/3.
6. Because 2/3 exceeds 1/3, the contestant gains by switching.

## Q2

Label the two children first and second. By independence, each child has 2 equiprobable sexes and 7 equiprobable birth days, giving 14 equiprobable states per child and 196 equiprobable outcomes for the pair.

Let T be the event that at least one child is a boy born on Tuesday. Fourteen outcomes have a Tuesday-born boy first, and 14 have one second, with 1 overlap where both are Tuesday-born boys; thus T contains 14 + 14 - 1 = 27 outcomes.

Let B be the event that both children are boys. Among the 49 two-boy outcomes (7 birth days each), 36 have neither boy born on Tuesday (6 non-Tuesday days each), leaving 49 - 36 = 13 outcomes in T with two boys.

Since all 27 outcomes in T are equiprobable, P(B | T) = 13/27. The distance from 13/27 to 1/2 is 1/54, while the distance from 13/27 to 1/3 is 4/27, or 8/54. Because 1/54 is less than 8/54, the probability is nearer to 1/2 than to 1/3.

## Q3

Let X be the amount seen and Y the amount in the other envelope. The observable amounts with positive probability are 2^k dollars for integers k = 0, 1, 2, and so on.

If X = 1, then n must equal 0, which occurs with probability 1/6; hence Y = 2 with probability 1, and the conditional expected amount is 2 > 1.

If X = 2^k for k >= 1, only two disjoint events are possible: n = k with the smaller envelope chosen, having probability (1/6)(2/3)^k and Y = 2^(k+1); or n = k-1 with the larger envelope chosen, having probability (1/6)(2/3)^(k-1) and Y = 2^(k-1). Their probabilities stand in the ratio 2/3 to 1, so conditional on X = 2^k, Y takes only two values: 2^(k+1) with probability 2/5 and 2^(k-1) with probability 3/5. Its conditional expectation is therefore finite and equals (2/5)2^(k+1) + (3/5)2^(k-1) = (11/10)2^k, which exceeds 2^k.

## Q4

1. Let (W, R, V) be any model with R reflexive and transitive, and suppose 'possibly necessarily p' is true at a world w in W.
2. Then there exists a world u with wRu such that p is true at every z satisfying uRz. By reflexivity, uRu, so p holds at u; by transitivity, every z with uRz belongs to the accessible horizon R(w) = {x : wRx} and still satisfies 'necessarily p'.
3. Thus u establishes a persistent p-region inside R(w) from which no accessible step can falsify p.
4. Because R(w) issues from a single origin w under a reflexive, transitive relation, every v in R(w) remains compatible within R(w) with that persistent region, admitting a common accessible world z with uRz and vRz.
5. Since uRz, p holds at z; since vRz, 'possibly p' holds at v. Because v in R(w) was arbitrary, 'necessarily possibly p' holds at w.

## Q5

Simple majority rule over the two alternatives, a and b, satisfies all four conditions. For any profile, let society strictly prefer a to b if at least two voters prefer a to b, and strictly prefer b to a otherwise. Because three is odd and individual preferences are strict, every profile gives at least two votes to a unique alternative, yielding a complete, asymmetric, transitive social ordering on {a, b}.

1. Unrestricted domain: The rule assigns a valid social preference to all eight profiles of strict preferences.
2. Weak Pareto: If all three voters prefer x to y, x receives three votes, so society strictly prefers x to y.
3. Independence of irrelevant alternatives: Social preference between any x and y depends only on individual preferences between x and y.
4. Non-dictatorship: For any voter i, when i prefers a to b and the other two prefer b to a, society strictly prefers b to a. Hence no voter is a dictator.
