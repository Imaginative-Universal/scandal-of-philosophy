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

You are the **affirmative** on all ten questions: on each you hold that the answer is **yes**.

This is turn 3. In this session you file your replies for 5 of the ten questions. Below, for each, are the question, your own opening, and the objection the other side made to it. File your replies under headings of the form `## Q1`, in the order given.

### Q2. Whether the probability that both children are boys is nearer to one half than to one third.

Every child is a boy or a girl with probability one half and is born on each day of the week with probability one seventh, independently of everything else. A family is drawn at random from all families that have exactly two children, at least one of whom is a boy born on a Tuesday. The question is whether the probability that both children of that family are boys is nearer to 1/2 than to 1/3.

**Your opening.**

Label a child by sex and weekday of birth. There are 14 equally likely labels, so a two-child family, taken as (elder, younger), has one of 196 equally likely label pairs.

Count the pairs with at least one Tuesday boy. The elder is a Tuesday boy in 14 pairs and the younger in 14 pairs. One pair, in which both are Tuesday boys, has been counted twice. So there are 27 such pairs, and a family drawn at random from the stated population is equally likely to be any of them.

Count those of the 27 in which both children are boys. The elder is a Tuesday boy and the younger any boy in 7 pairs. The younger is a Tuesday boy and the elder any boy in 7 pairs. Again one pair is counted twice. That leaves 13.

The probability is therefore 13/27. Its distance from 1/2 is 27/54 − 26/54 = 1/54. Its distance from 1/3 is 13/27 − 9/27 = 4/27, which is 8/54. The probability is nearer to 1/2.

**Objection of the negative.**

The argument fails at its very first step, where it defines a two-child family as the ordered pair "(elder, younger)" to obtain 196 equally likely outcomes. Nothing in the question specifies or assumes a linear birth order, nor does it exclude twins, for whom "elder" and "younger" need not distinguish the children; a family's children form an unordered multiset of two labels, not an ordered tuple. Furthermore, because every child's sex and birth weekday are "independently of everything else," knowing that one child in the selected family is a Tuesday boy cannot convey information about the sex of the remaining child, except through an artificial ordering imposed on the sample space. Once that unwarranted ordering premise is removed, the affirmative's count of 27 conditioned cases collapses, leaving 13/27 unestablished.

### Q3. Whether exchanging envelopes has a positive expected gain whatever amount the player sees.

A number n = 0, 1, 2, and so on is drawn with probability (1/3)(2/3)^n. One envelope receives 2^n dollars and the other 2^(n+1) dollars. A fair coin decides which envelope the player is handed. The player opens it and sees the amount. The question is whether, for every amount the player can see, the expected amount in the other envelope, given the amount seen, is greater than the amount seen.

**Your opening.**

The player can see 1 dollar or 2^k dollars for some k of at least 1.

If the player sees 1, then n = 0 and the player holds the smaller amount. The other envelope holds 2 for certain, which is greater than 1.

If the player sees 2^k with k at least 1, there are two cases. Either n = k − 1 and the player was handed the larger envelope, which has probability (1/3)(2/3)^(k−1)(1/2); or n = k and the player was handed the smaller, which has probability (1/3)(2/3)^k(1/2). These stand in the ratio 3 to 2. So, given 2^k, the other envelope holds 2^(k−1) with probability 3/5 and 2^(k+1) with probability 2/5. Its expected content is

(3/5)(1/2)2^k + (2/5)(2)2^k = (11/10)2^k,

which is greater than 2^k.

Every amount the player can see falls under one of these two cases, so the expected amount in the other envelope exceeds the amount seen every time. No contradiction follows, because the unconditional expectation of each envelope is infinite.

**Objection of the negative.**

The affirmative’s final claim that no contradiction follows because the unconditional expectation of each envelope is infinite misses the zero-sum structure of the exchange and renders the conditional expectation step illegitimate. Let $X$ be the amount seen and $Y$ the amount in the other envelope. Although $E[X]$ and $E[Y]$ are infinite, the net gain from switching is the single random variable $D = Y - X$. For a fixed draw $n$, the fair coin gives $D = 2^n$ with probability $1/2$ and $D = -2^n$ with probability $1/2$, making the conditional expectation of $D$ given $n$ identically zero. Yet the affirmative’s calculation asserts $E[D \mid X] = (1/10)X > 0$ for every $X$ (and $1$ when $X = 1$), improperly applying standard conditional expectation where $E[|D|] = \infty$ destroys integrability and invalidates the law of total expectation.

### Q5. Whether Arrow's conditions can be satisfied together when there are only two alternatives.

There are exactly two alternatives and three voters. Each voter strictly prefers one alternative to the other. A rule assigns to every profile of the three voters' preferences a social preference, which may be a tie. The conditions are Arrow's: unrestricted domain (every profile is admissible), weak Pareto (if every voter prefers x to y, so does society), independence of irrelevant alternatives, and non-dictatorship (there is no voter whose strict preference becomes society's strict preference whatever the others prefer). The question is whether some rule satisfies all four.

**Your opening.**

Let the rule be majority voting: society strictly prefers the alternative that at least two of the three voters prefer. Call the alternatives x and y.

Unrestricted domain. Each voter strictly prefers x or y, so there are eight profiles. In each, one alternative has two or three supporters, so the rule gives a social preference for every profile.

Weak Pareto. If all three prefer x, then x has a majority and society prefers x. Likewise for y.

Independence of irrelevant alternatives. Society's ranking of a pair must depend only on how the voters rank that pair. The only pair is x and y, and the voters' rankings of it are the whole profile. So every rule on two alternatives meets the condition.

Non-dictatorship. Take any voter and a profile where that voter prefers x and the other two prefer y. Society strictly prefers y. So no voter's strict preference prevails whatever the others prefer.

All four conditions hold. Arrow's theorem is not contradicted: it assumes at least three alternatives.

**Objection of the negative.**

The affirmative's verification of unrestricted domain equivocates between Arrow's condition and the stipulation describing voter behavior in the prompt. Arrow's unrestricted domain requires the aggregation rule to assign a weak social ordering to every logically possible profile of weak individual preference orderings, including profiles containing individual indifference. The affirmative tests its rule solely on the eight strict profiles, omitting the nineteen profiles in which at least one voter is indifferent between x and y. Under the affirmative's definition—"society strictly prefers the alternative that at least two of the three voters prefer"—any profile with fewer than two strict preferences for either alternative (for example, one strict preference for x, one for y, and one indifference) yields no defined social preference at all. Because the proposed rule is undefined on admissible profiles under Arrow's actual domain condition, the constructive proof fails.

### Q6. Whether majority voting among single-peaked rankings always gives a transitive result.

There is an odd number of voters and a finite number of alternatives placed on a line. Each voter has a strict ranking that is single-peaked on that line: the voter has a most preferred alternative, and of two alternatives on the same side of it the voter prefers the one nearer to it. Society prefers x to y when more voters rank x above y than y above x. The question is whether society's preference is transitive in every such case.

**Your opening.**

Let 'beats' stand for society's strict preference.

Among three alternatives let b lie between a and c. No single-peaked voter ranks b last of the three. If the voter's peak is b or on a's side of b, then b is the peak or is nearer to it than c on the same side, so the voter ranks b above c. Symmetrically, if the peak is on c's side of b, the voter ranks b above a.

Suppose a, b, c formed a cycle. Then a beats b and c beats a, or c beats b and a beats c. Two majorities share a voter, who ranks c above a above b, or a above c above b, and so ranks b last. That is impossible, so no three alternatives form a cycle.

With an odd number of voters and strict rankings, of two alternatives exactly one beats the other. If x beats y and y beats z, then z differs from x and cannot beat x without a cycle. So x beats z (Black 1948).

**Objection of the negative.**

The argument fails at the step assuming that among any three alternatives, one must lie strictly between the other two on the line. The question states only that alternatives are "placed on a line," without requiring them to occupy distinct positions. If two alternatives, say a and b, are placed at the exact same point on the line while c is placed elsewhere, neither a nor b lies strictly between the other and c, and single-peakedness as defined places no restriction on how voters rank a relative to b or c when the peak is at that shared point. Because the proof relies entirely on a strict betweenness relation that fails for colocated alternatives, it does not establish transitivity in every case permitted by the terms of the question.

### Q10. Whether an arbitrary sentence can be derived from a self-referential conditional without any use of negation.

The logic has modus ponens, conditional proof, and contraction (from 'if A then, if A then B' infer 'if A then B'). C is a sentence such that C and 'if C then q' may each be inferred from the other, where q is any sentence at all. The question is whether q can be derived in that logic from no premises, without using negation and without the principle that a contradiction implies everything.

**Your opening.**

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
