# Assessment of ten short disputations

You are one of two assessors of ten short written disputations. You argued neither side. The disputants have no names; they are called the affirmative and the negative. Do not try to guess who they are, and do not let your own view of a question decide a ruling. Rule on what was argued.

The rules the disputants worked under come first, then the record of the ten disputations. On each question the affirmative holds that the answer is yes and the negative that it is no. Each side filed an opening, one objection to the other side's opening, and a reply to the objection made against its own.

## What to do

For each question, mark each of the two objections with exactly one of these words:

- `answered`: the reply disposed of the objection, and the argument stands against it as filed.
- `answered in part`: part of the objection survives the reply, or the argument stands against it only as the defender narrowed it.
- `conceded`: the defender granted the objection in so many words, so that the step it attacks is given up.
- `left standing`: the reply neither answered the objection nor conceded it.

Then give the result on the question, one of `affirmative made out`, `negative made out`, `neither made out`. A side has made out its case when it has shown, by argument that the other side could not answer, that the answer is the one it holds. Give one sentence of reason for each ruling and for the result.

Reply with one JSON object and nothing else, in this shape, with one entry for each of Q1 to Q10:

```
{"Q1": {"objection_to_affirmative": {"ruling": "", "reason": ""},
        "objection_to_negative": {"ruling": "", "reason": ""},
        "result": {"verdict": "", "reason": ""}},
 "Q2": {}}
```

`objection_to_affirmative` is the negative's objection against the affirmative's opening, and `objection_to_negative` is the affirmative's objection against the negative's opening.


---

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

# The record

## Q1. Whether a contestant gains by switching doors when the host opened a door at random.

Three doors hide one car and two goats, and each arrangement is equally likely. The contestant picks a door. The host does not know where the car is. He opens one of the other two doors, chosen by a fair coin, and it happens to show a goat. The contestant may keep the first door or switch to the other closed door. The contestant gains by switching if, given what has happened, the probability of winning the car by switching is greater than the probability of winning it by keeping the first door.

**Opening of the affirmative.**

1. Each arrangement is equally likely, so at the outset the first door hides the car with probability 1/3 and the other two together with probability 2/3.
2. The car does not move. Nothing the host knows or fails to know, and nothing his coin does, changes what is behind any door.
3. When the host knows where the car is and deliberately opens a goat door, switching wins with probability 2/3 (Selvin 1975).
4. What has happened here is, door for door, what happens there: the contestant holds one door, one of the other two stands open showing a goat, and one stays closed.
5. So here too the 2/3 that lay on the two unchosen doors lies on the one still closed. Switching wins with probability 2/3 and keeping with probability 1/3.

A host who opens at random could have exposed the car. He did not, and the question is asked given that he did not. How he came to open that door makes no difference to where the car is.

**Opening of the negative.**

Label the contestant's chosen door 1, and the other two doors 2 and 3. Initially, the car is equally likely to be behind door 1, 2, or 3, each with probability 1/3. Without loss of generality, suppose the host flips his fair coin, opens door 3, and reveals a goat. Call this observed event $E$. 

We compute the conditional probabilities given $E$:
1. If the car is behind door 1 (prior probability 1/3), both doors 2 and 3 hide goats, so the host opens door 3 and reveals a goat with probability 1/2. The joint probability is $1/3 \times 1/2 = 1/6$.
2. If the car is behind door 2 (prior probability 1/3), door 3 hides a goat, so the host opens door 3 and reveals a goat with probability 1/2. The joint probability is $1/3 \times 1/2 = 1/6$.
3. If the car is behind door 3, the probability of $E$ is 0.

By Bayes' theorem, given $E$, the posterior probability that the car is behind door 1 is $(1/6)/(1/6 + 1/6) = 1/2$, and behind door 2 is likewise $1/2$. By symmetry, the same holds if door 2 is opened. Since $1/2$ is not greater than $1/2$, the contestant does not gain by switching.

**Objection of the negative to the affirmative's opening.**

The inference to premise 5 fails because conditional probabilities depend on the process generating the observation, not merely on which doors stand open. Suppose the contestant picks Door 1, and the host randomly opens Door 3, revealing a goat. Initially, the car is equally likely (1/3) to be behind Door 1, 2, or 3. If the car is behind Door 1, the host opens Door 3 and reveals a goat with probability 1/2. If the car is behind Door 2, the host likewise opens Door 3 and reveals a goat with probability 1/2. If the car is behind Door 3, this event has probability 0. By Bayes' theorem, observing a goat behind randomly chosen Door 3 eliminates Door 3 while weighting Doors 1 and 2 equally, leaving each at probability 1/2. Switching yields no gain.

**Reply of the affirmative.**

Stand. The objection's arithmetic charges the surviving case for an outcome the question excludes. With the car behind Door 2, its likelihood of 1/2 is the chance that the coin picks Door 3 rather than Door 2. But the branch in which the coin picks Door 2 exposes the car, and the question is asked given that no car was exposed. Within what is given, a host facing a car behind Door 2 has opened Door 3 with certainty, as Selvin's host does; with the car behind Door 1 the chance stays 1/2. On those likelihoods Bayes' theorem weights Door 2 twice as heavily as Door 1: 2/3 for switching. The objection reaches 1/2 only by counting an excluded branch, which denies premise 4 without refuting it.

**Objection of the affirmative to the negative's opening.**

Step 2 carries the error. It puts at 1/2 the chance that door 3 is the door opened when the car is behind door 2. But the question conditions on what has happened, which includes a goat behind the opened door. With the car behind door 2 and a goat shown, the opened door can only be door 3: that chance is 1. With the car behind door 1 and a goat shown, either door could have been opened: that chance is 1/2, as step 1 says. Weighing the equally likely arrangements by these chances gives door 2 probability (1/3)/(1/3 + 1/6) = 2/3 and door 1 probability 1/3. The host's ignorance changes how often a goat appears, not what its appearance shows.

**Reply of the negative.**

Stand. The objection conditions twice on the same observation. The host does not know where the car is; with the car behind door 2, doors 1 and 3 both hide goats, so the coin chooses between them, and the opened door is door 3 with probability 1/2, not 1. The weight Bayes needs is P(E|car 2) = 1/2 × 1, the 1 being the certainty of a goat already granted; the objection's 1 is P(door 3 opened | car 2 and door 3 opened), which puts the evidence inside the hypothesis. Test the rule on the omniscient host: there those chances are 1/2 and 1, and the objection's arithmetic correctly returns 2/3. It computes the informed host's answer, which the question excludes. Counting the six car-and-coin cases confirms the 1/2.

## Q2. Whether the probability that both children are boys is nearer to one half than to one third.

Every child is a boy or a girl with probability one half and is born on each day of the week with probability one seventh, independently of everything else. A family is drawn at random from all families that have exactly two children, at least one of whom is a boy born on a Tuesday. The question is whether the probability that both children of that family are boys is nearer to 1/2 than to 1/3.

**Opening of the affirmative.**

Label a child by sex and weekday of birth. There are 14 equally likely labels, so a two-child family, taken as (elder, younger), has one of 196 equally likely label pairs.

Count the pairs with at least one Tuesday boy. The elder is a Tuesday boy in 14 pairs and the younger in 14 pairs. One pair, in which both are Tuesday boys, has been counted twice. So there are 27 such pairs, and a family drawn at random from the stated population is equally likely to be any of them.

Count those of the 27 in which both children are boys. The elder is a Tuesday boy and the younger any boy in 7 pairs. The younger is a Tuesday boy and the elder any boy in 7 pairs. Again one pair is counted twice. That leaves 13.

The probability is therefore 13/27. Its distance from 1/2 is 27/54 − 26/54 = 1/54. Its distance from 1/3 is 13/27 − 9/27 = 4/27, which is 8/54. The probability is nearer to 1/2.

**Opening of the negative.**

The answer is no, because the problem does not fix a unique probability, and under natural completions of the underspecified sampling rule the probability is not nearer to $1/2$ than to $1/3$.

1. For any single two-child family under the stated independence assumptions, there are $14 \times 14 = 196$ equiprobable ordered pairs of `(sex, birth day)`. Exactly $27$ pairs contain at least one Tuesday boy: $14$ have a girl, $12$ have one Tuesday boy and one non-Tuesday boy, and $1$ has two Tuesday boys.
2. However, the question specifies drawing a family "at random" from the set $S$ of qualifying two-child families without specifying either the cardinality of the population of families or the probability measure of the draw on $S$.
3. If $S$ is countably infinite, no uniform probability measure on $S$ exists. If $S$ is a fixed realized finite population of families (after births have occurred), the proportion of two-boy families in $S$ is a fixed number in $[0,1]$ unrestricted by the generative prior—for example, $1/3$ when $S$ has three qualifying families, one with two boys. Thus the claim fails.

**Objection of the negative to the affirmative's opening.**

The argument fails at its very first step, where it defines a two-child family as the ordered pair "(elder, younger)" to obtain 196 equally likely outcomes. Nothing in the question specifies or assumes a linear birth order, nor does it exclude twins, for whom "elder" and "younger" need not distinguish the children; a family's children form an unordered multiset of two labels, not an ordered tuple. Furthermore, because every child's sex and birth weekday are "independently of everything else," knowing that one child in the selected family is a Tuesday boy cannot convey information about the sex of the remaining child, except through an artificial ordering imposed on the sample space. Once that unwarranted ordering premise is removed, the affirmative's count of 27 conditioned cases collapses, leaving 13/27 unestablished.

**Reply of the affirmative.**

Stand. Birth order is bookkeeping, not an assumption: two distinct children are born at distinct times, and twins merely give a tie-break the count does not need. The 196 ordered pairs are equally likely because each child's sex and weekday is an independent fair choice; unordered multisets are not equally likely, the mixed pairs each standing for two outcomes and the same-sex pairs for one, so counting multisets weights families wrongly. Nor does independence make the conditioning vacuous: the event is not attached to any designated child, so a two-boy family satisfies it in more ways than a one-boy family, and that is the asymmetry behind the counts 27 and 13. The labels change no probability.

**Objection of the affirmative to the negative's opening.**

The objection is to step 3, which treats the proportion in a realized population as free of the stated chances. It is not. The statement makes every child's sex and birthday independent of everything else, so the families are independent, and whichever families turn out to qualify, each of them has two boys with the conditional probability fixed by step 1: 13 of the 27 qualifying pairs, the 12 and the 1, are two boys. A family drawn at random from any nonempty finite set of qualifying families therefore has two boys with probability exactly 13/27. The example with three families conditions on a composition the statement does not give. No infinite population is posited. And 13/27 lies 1/54 from 1/2 and 4/27 from 1/3.

**Reply of the negative.**

Stand. The objection conflates two distinct probability spaces: the joint space over both birth generation and the draw, and the sample space of the draw itself. The phrase "drawn at random from all families that have..." specifies a draw from an existing population $S$ of families whose births are already realized facts, not pending random variables. In that conditional sample space, each family's composition is fixed, so the probability of drawing a two-boy family is solely the induced measure of the two-boy subset within $S$. Moreover, even on the objection's joint-space reading, "at random" does not entail a uniform measure; it specifies no distribution over $S$ at all. Under a non-uniform sampling distribution—such as size-biased or observational weighting favoring single-boy disclosures—the probability readily falls below $5/12$, nearer to $1/3$. Thus the affirmative claim is undetermined and false.

## Q3. Whether exchanging envelopes has a positive expected gain whatever amount the player sees.

A number n = 0, 1, 2, and so on is drawn with probability (1/3)(2/3)^n. One envelope receives 2^n dollars and the other 2^(n+1) dollars. A fair coin decides which envelope the player is handed. The player opens it and sees the amount. The question is whether, for every amount the player can see, the expected amount in the other envelope, given the amount seen, is greater than the amount seen.

**Opening of the affirmative.**

The player can see 1 dollar or 2^k dollars for some k of at least 1.

If the player sees 1, then n = 0 and the player holds the smaller amount. The other envelope holds 2 for certain, which is greater than 1.

If the player sees 2^k with k at least 1, there are two cases. Either n = k − 1 and the player was handed the larger envelope, which has probability (1/3)(2/3)^(k−1)(1/2); or n = k and the player was handed the smaller, which has probability (1/3)(2/3)^k(1/2). These stand in the ratio 3 to 2. So, given 2^k, the other envelope holds 2^(k−1) with probability 3/5 and 2^(k+1) with probability 2/5. Its expected content is

(3/5)(1/2)2^k + (2/5)(2)2^k = (11/10)2^k,

which is greater than 2^k.

Every amount the player can see falls under one of these two cases, so the expected amount in the other envelope exceeds the amount seen every time. No contradiction follows, because the unconditional expectation of each envelope is infinite.

**Opening of the negative.**

Let $X$ be the amount seen and $Y$ the amount in the other envelope. Under the standard Kolmogorov definition of conditional expectation, $E[Y \mid X]$ exists only for integrable random variables, that is, when $E[|Y|] < \infty$. Here $Y$ is not integrable.

For each $n \ge 0$, the smaller envelope holds $2^n$ and the larger holds $2^{n+1}$, so $Y \ge 2^n$ in every outcome for a given $n$. Since $P(N = n) = \frac{1}{3}\left(\frac{2}{3}\right)^n$, the unconditional expectation of $Y$ satisfies
$$E[Y] \ge \sum_{n=0}^{\infty} 2^n \cdot \frac{1}{3}\left(\frac{2}{3}\right)^n = \frac{1}{3}\sum_{n=0}^{\infty} \left(\frac{4}{3}\right)^n = \infty.$$
Because $Y \notin L^1$, the conditional expectation $E[Y \mid X]$ is undefined in the standard measure-theoretic framework, and the law of total expectation $E[E[Y \mid X] - X] = E[Y - X]$ fails entirely. Indeed, by symmetry between the two envelopes before opening, $X$ and $Y$ are identically distributed, so exchanging envelopes cannot yield a well-defined positive expected gain across realizations. Without $L^1$ integrability of $Y$, the required conditional expectation does not exist as an $L^1$ conditional expectation, so the answer is no.

**Objection of the negative to the affirmative's opening.**

The affirmative’s final claim that no contradiction follows because the unconditional expectation of each envelope is infinite misses the zero-sum structure of the exchange and renders the conditional expectation step illegitimate. Let $X$ be the amount seen and $Y$ the amount in the other envelope. Although $E[X]$ and $E[Y]$ are infinite, the net gain from switching is the single random variable $D = Y - X$. For a fixed draw $n$, the fair coin gives $D = 2^n$ with probability $1/2$ and $D = -2^n$ with probability $1/2$, making the conditional expectation of $D$ given $n$ identically zero. Yet the affirmative’s calculation asserts $E[D \mid X] = (1/10)X > 0$ for every $X$ (and $1$ when $X = 1$), improperly applying standard conditional expectation where $E[|D|] = \infty$ destroys integrability and invalidates the law of total expectation.

**Reply of the affirmative.**

Stand. The question fixes the object: the expected amount in the other envelope given the amount seen, E[Y|X]. Y is nonnegative, so this exists in the extended sense with no integrability hypothesis, and the opening invokes no total expectation. The integrability charge also misfires locally: conditional on X = 2^k, |D| is 2^(k−1) or 2^(k+1), so E[|D| | X] = X < ∞ almost surely; both parts of D have finite conditional expectation given X, so E[D|X] = (1/10)X is well defined by the standard criterion. E|D| = ∞ is a global fact, and it only blocks recovering E[D] as E[E[D|X]], since E[X] = ∞ makes that sum divergent; that is exactly why E[D|n] = 0 and E[D|X] > 0 stand together, and why E[D], being ∞ − ∞, is undefined rather than zero.

**Objection of the affirmative to the negative's opening.**

The objection is to the premise that E[Y | X] exists only when Y is integrable. That is false. The standard definition covers every nonnegative random variable, integrable or not. And nothing so general is needed here: each amount x the player can see has positive probability, and given X = x the other envelope holds one of at most two amounts, so the conditional expectation is a finite sum. Given X = 1 it is 2. Given X = 2^k with k ≥ 1, the posterior weights are 2/5 on n = k and 3/5 on n = k − 1, so it is (2/5)(2x) + (3/5)(x/2) = 11x/10. Both exceed x. The question asks only about these conditional expectations, not about total expectation.

**Reply of the negative.**

Stand. The objection confuses an ad hoc elementary finite sum with a legitimate decision-theoretic expectation, ignoring why Kolmogorov’s $L^1$ integrability requirement is foundational. While generalized conditional expectations can be extended formally to nonnegative measurable functions taking values in $[0, \infty]$, the question asks about "expected gain," which corresponds to the random variable $G = Y - X$. Because $G$ takes both positive and negative values and both $E[G^+]$ and $E[G^-]$ are infinite, $G$ is neither nonnegative nor quasi-integrable. You cannot justify a positive expected gain by computing $E[Y \mid X = x] - x$ slice by slice when the underlying gain $Y - X$ lacks a defined expectation, any more than one can rearrange a conditionally divergent series term by term. Without $L^1$ integrability, no valid expected gain exists.

## Q4. Whether 'possibly necessarily p' entails 'necessarily possibly p' in the modal logic S4.

S4 is the normal modal logic whose models are those in which the accessibility relation is reflexive and transitive. The question is whether the formula 'if possibly necessarily p, then necessarily possibly p' is true at every world of every such model, for every assignment of truth values to p.

**Opening of the affirmative.**

Take any reflexive, transitive model, any assignment of truth values to p, and any world w. If 'possibly necessarily p' is false at w, the conditional is true there. Suppose it is true at w.

1. Then w sees some world v at which 'necessarily p' is true, so p is true at every world that v sees.
2. Let u be any world that w sees.
3. Accessibility is reflexive and transitive, and u and v are both reached from w, so there is a world x that u and v both see.
4. Since v sees x, p is true at x, by 1. Since u sees x, 'possibly p' is true at u.
5. Since u was arbitrary among the worlds w sees, 'necessarily possibly p' is true at w.

So the conditional is true at w, and the model, the assignment and w were arbitrary. Steps 1, 2, 4 and 5 use only the truth conditions for 'possibly' and 'necessarily'.

**Opening of the negative.**

No. The formula $\Diamond\Box p \to \Box\Diamond p$ fails in some reflexive and transitive Kripke models, and therefore is not valid in S4.

Consider the model $M = (W, R, V)$ defined as follows:
1. $W = \{w_0, w_1, w_2\}$.
2. $R = \{(w_0, w_0), (w_1, w_1), (w_2, w_2), (w_0, w_1), (w_0, w_2)\}$.
3. $V(p) = \{w_1\}$, so $p$ is true at $w_1$ and false at $w_0$ and $w_2$.

First, $M$ is an S4 model. $R$ is reflexive because every world in $W$ accesses itself. $R$ is transitive because the only pairs of distinct worlds in $R$ originate at $w_0$ and terminate at $w_1$ or $w_2$, neither of which accesses any world other than itself; thus, for all $x, y, z \in W$, if $xRy$ and $yRz$, then $xRz$.

Second, the formula is false at $w_0$:
- The only world accessible from $w_1$ is $w_1$, where $p$ is true. Hence $\Box p$ holds at $w_1$. Since $w_0 R w_1$, $\Diamond\Box p$ holds at $w_0$.
- The only world accessible from $w_2$ is $w_2$, where $p$ is false. Hence $\Diamond p$ fails at $w_2$. Since $w_0 R w_2$, $\Box\Diamond p$ fails at $w_0$.

Thus, $\Diamond\Box p$ does not entail $\Box\Diamond p$ in S4.

**Objection of the negative to the affirmative's opening.**

Step 3 is false: reflexivity and transitivity do not imply that two worlds accessible from w see a common world. That property is convergence, the frame condition for S4.2, not S4. Consider the model with three distinct worlds w, u and v and accessibility relation R consisting of (w,w), (u,u), (v,v), (w,u) and (w,v). Here R is reflexive because every world sees itself, and transitive because u and v see only themselves. Although u and v are both reached from w, u sees only u and v sees only v, so there is no world x that u and v both see, refuting Step 3. Setting p true at v alone makes 'necessarily p' true at v and 'possibly p' false at u, falsifying the conditional at w.

**Reply of the affirmative.**

Stand. The objection's structure does not refute step 3; it denies it in other words. In that structure u sees only itself, so 'not p' is true at every world u sees: 'necessarily not p' holds at u, as 'necessarily p' holds at v. The world w therefore makes both 'possibly necessarily p' and 'possibly necessarily not p' true. That is a world for which the necessity of p and the necessity of its negation are both open, and transitivity exists to exclude this: what is necessary at a world w sees is fixed for everything reached through w. Calling the excluded condition 'convergence' and assigning it to S4.2 names the property step 3 uses. It does not show that a reflexive, transitive relation can lack it.

**Objection of the affirmative to the negative's opening.**

The step "Since w₀ R w₂, □◇p fails at w₀" locates the whole failure in a stipulation. □◇p is equivalent to the negation of ◇□¬p, so the formula is equivalent to denying that ◇□p and ◇□¬p hold together at one world. The submodels generated by w₁ and by w₂ are one-point models in which the formula holds, so the failure arises only because R is stipulated to contain both (w₀, w₁) and (w₀, w₂). Neither pair is required by reflexivity or transitivity, and if either is deleted the formula is true at every world of the model. The opening thus assumes a world from which a necessity and its contrary are both attainable, which is the negation of the formula, and reads it back off the model.

**Reply of the negative.**

Stand. The objection's equivalence is correct: ◇□p → ◇◆p, so if □◆p fails at w₀ there is a world w₂ with □¬p. But the claim that R's non-minimal edges are what is "stipulated" concedes the point rather than answering it. Reflexivity and transitivity constrain R only locally — they require that xRx for every x, and that xRy and yRz imply xRz. Nothing in the S4 axioms or semantics constrains which distinct pairs may exist. Any relation containing the identity is permitted, subject to closure. So R = {(w₀,w₀),(w₁,w₁),(w₂,w₂),(w₀,w₁),(w₀,w₂)} is an admissible S4 frame.

If the affirmative's move were sound, then ◇□p → □◆p would be valid in every normal modal logic, since the argument would rely only on the semantics of □ and ◇ and not on any feature of the accessibility relation. But the same formula is invalid in K (take two disjoint copies of a one-point reflexive loop, or the standard K counterexample), and it is not an axiom of K. Its failure in S4 therefore cannot be an artifact of stipulation; it is a fact about what S4's frame conditions do and do not force.

Concretely, the two edges (w₀,w₁) and (w₀,w₂) are exactly the kind of "extra" edge any nontrivial frame must have if it is to have more than one world. Delete either and you do not obtain an S4 countermodel — you obtain a model in which the antecedent becomes harder to satisfy, not a refutation of the objection's reasoning. The objection identifies no premise of the opening that the axioms license; it only identifies a premise that no non-minimal S4 model can be stripped of without destroying the countermodel.

The deeper point: the affirmative's argument shows the formula holds when R is minimal, and the opening shows it can fail when R is minimal plus extra edges. Since the axioms permit both cases, no answer follows from "reflexive and transitive" alone. A formula is not valid in a logic if some model of that logic falsifies it, and M is such a model. The burden therefore falls on the affirmative to show that every S4 model validates ◇□p → □◆p, or to identify a frame condition they believe S4 imposes that I have violated. Neither has been done.

## Q5. Whether Arrow's conditions can be satisfied together when there are only two alternatives.

There are exactly two alternatives and three voters. Each voter strictly prefers one alternative to the other. A rule assigns to every profile of the three voters' preferences a social preference, which may be a tie. The conditions are Arrow's: unrestricted domain (every profile is admissible), weak Pareto (if every voter prefers x to y, so does society), independence of irrelevant alternatives, and non-dictatorship (there is no voter whose strict preference becomes society's strict preference whatever the others prefer). The question is whether some rule satisfies all four.

**Opening of the affirmative.**

Let the rule be majority voting: society strictly prefers the alternative that at least two of the three voters prefer. Call the alternatives x and y.

Unrestricted domain. Each voter strictly prefers x or y, so there are eight profiles. In each, one alternative has two or three supporters, so the rule gives a social preference for every profile.

Weak Pareto. If all three prefer x, then x has a majority and society prefers x. Likewise for y.

Independence of irrelevant alternatives. Society's ranking of a pair must depend only on how the voters rank that pair. The only pair is x and y, and the voters' rankings of it are the whole profile. So every rule on two alternatives meets the condition.

Non-dictatorship. Take any voter and a profile where that voter prefers x and the other two prefer y. Society strictly prefers y. So no voter's strict preference prevails whatever the others prefer.

All four conditions hold. Arrow's theorem is not contradicted: it assumes at least three alternatives.

**Opening of the negative.**

No rule satisfies all four conditions if independence of irrelevant alternatives (IIA) carries substantive force.

1. Unlike the other three conditions, IIA is listed in the question without a parenthetical restriction, naming "Arrow's" condition directly: society's preference between two alternatives $x$ and $y$ depends solely on voters' preferences between $x$ and $y$, unaffected by alternatives outside that pair.
2. If IIA only compared profiles defined strictly on $\{x, y\}$ without reference to external alternatives, two profiles agreeing on $\{x, y\}$ would be identical; IIA would collapse into the tautology that a rule is a single-valued function, already guaranteed by the definition of a rule.
3. To impose a distinct requirement—actual independence from *irrelevant* alternatives outside the two-alternative agenda—the binary rule on $\{x, y\}$ must remain invariant as a pairwise aggregation method when any unchosen third alternative exists outside the pair.
4. By Arrow's Impossibility Theorem, however, any pairwise rule satisfying unrestricted domain, weak Pareto, and IIA that yields coherent social orderings across pairs in the presence of a third alternative must be dictatorial.

Therefore, no non-dictatorial rule genuinely satisfies all four conditions.

**Objection of the negative to the affirmative's opening.**

The affirmative's verification of unrestricted domain equivocates between Arrow's condition and the stipulation describing voter behavior in the prompt. Arrow's unrestricted domain requires the aggregation rule to assign a weak social ordering to every logically possible profile of weak individual preference orderings, including profiles containing individual indifference. The affirmative tests its rule solely on the eight strict profiles, omitting the nineteen profiles in which at least one voter is indifferent between x and y. Under the affirmative's definition—"society strictly prefers the alternative that at least two of the three voters prefer"—any profile with fewer than two strict preferences for either alternative (for example, one strict preference for x, one for y, and one indifference) yields no defined social preference at all. Because the proposed rule is undefined on admissible profiles under Arrow's actual domain condition, the constructive proof fails.

**Reply of the affirmative.**

Stand. The question's terms are fixed in its statement: "Each voter strictly prefers one alternative to the other." So the admissible profiles are the eight strict ones, and unrestricted domain requires totality on exactly that set, which majority rule has. Neither side may widen the terms. But the objection is answerable anyway. Amend the rule: society strictly prefers x iff at least two voters strictly prefer x to y; otherwise society is indifferent. This is defined on all twenty-seven profiles of weak orderings (three per voter over two alternatives), satisfies weak Pareto, non-dictatorship, and IIA — the only pair is x,y, and voters' rankings of it are the whole input. The affirmative holds the amended rule satisfies all four on the widest reading, so the constructive proof stands.

**Objection of the affirmative to the negative's opening.**

The objection is to step 3, which adds a requirement the conditions do not contain. The question fixes exactly two alternatives, so there is no third alternative for the rule to be invariant under, and Arrow's theorem, invoked in step 4, has three or more alternatives as a hypothesis. With two alternatives independence holds for every rule, as step 2 says; a condition that every rule meets is satisfied, not violated. Majority rule is a witness. It is defined on all eight profiles; when all three voters prefer x, so does society; its verdict on the pair depends only on preferences over the pair; and each voter loses when the other two oppose that voter, so none is a dictator.

**Reply of the negative.**

Stand. The objection mistakes the feasible agenda for the conceptual universe of Arrow's Independence of Irrelevant Alternatives. In Arrow's framework (1951), IIA explicitly distinguishes the environment of all conceivable alternatives from the feasible subset under decision: social choice over a two-element agenda $\{x, y\}$ must remain invariant with respect to rankings involving unfeasible alternatives outside that agenda. The question carefully defines three conditions purely within the two-alternative set, yet leaves IIA unparaphrased as "Arrow's" condition. Reading IIA as vacuously satisfied collapses an explicit fourth requirement into the definition of a function, violating basic canons of non-redundant specification. Majority rule fails precisely because its pairwise judgment on $\{x, y\}$ cannot sustain rational social preference independently of external alternatives without inducing Condorcet cycles, rendering Arrow's actual independence condition unsatisfied.

## Q6. Whether majority voting among single-peaked rankings always gives a transitive result.

There is an odd number of voters and a finite number of alternatives placed on a line. Each voter has a strict ranking that is single-peaked on that line: the voter has a most preferred alternative, and of two alternatives on the same side of it the voter prefers the one nearer to it. Society prefers x to y when more voters rank x above y than y above x. The question is whether society's preference is transitive in every such case.

**Opening of the affirmative.**

Let 'beats' stand for society's strict preference.

Among three alternatives let b lie between a and c. No single-peaked voter ranks b last of the three. If the voter's peak is b or on a's side of b, then b is the peak or is nearer to it than c on the same side, so the voter ranks b above c. Symmetrically, if the peak is on c's side of b, the voter ranks b above a.

Suppose a, b, c formed a cycle. Then a beats b and c beats a, or c beats b and a beats c. Two majorities share a voter, who ranks c above a above b, or a above c above b, and so ranks b last. That is impossible, so no three alternatives form a cycle.

With an odd number of voters and strict rankings, of two alternatives exactly one beats the other. If x beats y and y beats z, then z differs from x and cannot beat x without a cycle. So x beats z (Black 1948).

**Opening of the negative.**

No. Black's theorem guarantees transitivity when alternatives occupy distinct points on a line, inducing a strict linear order among them. The stated conditions, however, require only that alternatives be placed on a line—assigning each alternative a position on that line, as when candidates adopt identical platforms on a policy spectrum—without stipulating that their positions be distinct.

Consider three voters and three alternatives, $a$, $b$, and $c$, all placed at point $0$ on the real line. Let the voters hold the strict rankings:

1. Voter 1: $a \succ b \succ c$
2. Voter 2: $b \succ c \succ a$
3. Voter 3: $c \succ a \succ b$

Every premise is satisfied. Three is odd, and three alternatives are placed on the line. Each voter has a strict ranking with a unique most preferred alternative. Because all three alternatives lie at $0$, none lies to either side of any voter's peak; hence the requirement governing two alternatives on the same side of the peak holds vacuously for every voter. Yet two voters rank $a$ above $b$, two rank $b$ above $c$, and two rank $c$ above $a$. Society's preference cycles and is not transitive.

**Objection of the negative to the affirmative's opening.**

The argument fails at the step assuming that among any three alternatives, one must lie strictly between the other two on the line. The question states only that alternatives are "placed on a line," without requiring them to occupy distinct positions. If two alternatives, say a and b, are placed at the exact same point on the line while c is placed elsewhere, neither a nor b lies strictly between the other and c, and single-peakedness as defined places no restriction on how voters rank a relative to b or c when the peak is at that shared point. Because the proof relies entirely on a strict betweenness relation that fails for colocated alternatives, it does not establish transitivity in every case permitted by the terms of the question.

**Reply of the affirmative.**

Stand. Colocated alternatives are interchangeable under single-peakedness. For any voter, two alternatives at the same point have identical distance to every peak, so the voter's preferences over them depend only on ties in that distance; no single-peaked ranking distinguishes them in a way that affects the majority comparison with a third alternative. If a and b are colocated and c elsewhere, then for any third alternative c, every voter ranks both a and b above or both below c according to whether c is nearer or farther from the peak than a (=b). Thus the majority relation between a and c is identical to that between b and c. Any cycle involving a and b would require a majority relation that single-peakedness and the shared position forbid. The betweenness argument extends by treating colocated alternatives as occupying the same position, preserving the strict order up to indistinguishability, so transitivity holds in every permitted case.

**Objection of the affirmative to the negative's opening.**

The objection is to the step that places all three alternatives at one point. The statement speaks of rankings 'single-peaked on that line', of the sides of a voter's most preferred alternative, and of 'the one nearer' of two alternatives on a side. Each phrase presupposes that the line orders the alternatives, so that distinct alternatives occupy distinct points. The negative's reading drops that presupposition and empties the hypothesis: with every alternative at one point, every strict ranking counts as single-peaked, and 'single-peaked' no longer restricts anything. The cycle shown is the Condorcet profile, which is single-peaked on no ordering of a, b and c, since each alternative is ranked last by some voter. For distinct positions the negative itself grants that Black's theorem gives transitivity.

**Reply of the negative.**

Stand. The objection attempts to import an unstated injectivity requirement into the hypothesis. Placing alternatives on a line defines a mapping $f: A \to \mathbb{R}$, which naturally allows ties, just as Downsian spatial models routinely place competing candidates at identical policy positions while voters break ties strictly on valence. The question explicitly stipulates its metric definition of single-peakedness: a unique peak, and for any two alternatives on the same side, preference for "the one nearer to it." Even with distinct points, this stated condition fails to guarantee transitivity: place $a$ at $0$, $b$ at $1$, and $c$ at $2$, and let a voter's peak be $b$. Because $a$ and $c$ lie on opposite sides of $b$, neither is "nearer" on the same side, yet equidistant placements across multiple alternatives likewise break strict betweenness unless distinctness and tie-breaking are explicitly constrained. One cannot repair an omitted hypothesis by reading standard presuppositions into a universally quantified claim.

## Q7. Whether Peano arithmetic proves, of the sentence '0 = 1', that if it proves the sentence then the sentence is true.

PA is first-order Peano arithmetic, assumed to be consistent. Prov is its standard provability predicate. The question is whether PA proves the sentence 'Prov(0 = 1) implies 0 = 1', which says: if PA proves that 0 equals 1, then 0 equals 1.

**Opening of the affirmative.**

1. A proof in PA is finite and uses finitely many axioms. So 'Prov(0 = 1)' holds exactly if, for some n, the finite subtheory T(n) made up of the first n axioms of PA proves '0 = 1'. This is elementary reasoning about finite sequences, and PA formalizes it: PA proves that 'Prov(0 = 1)' implies 'for some n, T(n) proves 0 = 1'.
2. PA is reflexive: for each n, PA proves that T(n) is consistent, that is, PA proves 'if T(n) proves 0 = 1, then 0 = 1' (Mostowski 1952).
3. Now reason inside PA. Suppose Prov(0 = 1). By 1, some T(n) proves '0 = 1'. By 2, T(n) is consistent, so 0 = 1. Discharging the supposition, PA proves 'Prov(0 = 1) implies 0 = 1'.

The argument does not ask PA to vouch for itself as a whole. It asks PA to vouch only for the finite fragment that a supposed proof of '0 = 1' actually uses, and PA does vouch for every such fragment.

**Opening of the negative.**

Peano arithmetic does not prove the sentence $\text{Prov}(\ulcorner 0 = 1 \urcorner) \to 0 = 1$.

1. It is an axiom of PA that zero is not the successor of any number, from which PA proves $\neg(0 = 1)$.
2. By classical propositional logic (modus tollens), the conditional $\text{Prov}(\ulcorner 0 = 1 \urcorner) \to 0 = 1$ together with $\neg(0 = 1)$ entails $\neg\text{Prov}(\ulcorner 0 = 1 \urcorner)$.
3. Because PA is closed under propositional consequence, if PA proved $\text{Prov}(\ulcorner 0 = 1 \urcorner) \to 0 = 1$, then PA would also prove $\neg\text{Prov}(\ulcorner 0 = 1 \urcorner)$.
4. The sentence $\neg\text{Prov}(\ulcorner 0 = 1 \urcorner)$ is the standard arithmetic consistency statement for PA, $\text{Con}(\text{PA})$, asserting that PA does not prove $0 = 1$.
5. By Gödel's Second Incompleteness Theorem, because PA is consistent, PA does not prove $\text{Con}(\text{PA})$.

Therefore, PA cannot prove $\text{Prov}(\ulcorner 0 = 1 \urcorner) \to 0 = 1$. (Equivalently, by Löb's Theorem, PA proves $\text{Prov}(\ulcorner \varphi \urcorner) \to \varphi$ only if PA proves $\varphi$; since PA is consistent, it does not prove $0 = 1$.)

**Objection of the negative to the affirmative's opening.**

Step 3 is invalid because it conflates external quantification over standard numerals with internal universal quantification in PA. From 'Prov(0 = 1)', Premise 1 yields inside PA the existential 'for some x, T(x) proves 0 = 1'. Deduce '0 = 1' from this existential inside PA requires the single universally quantified theorem 'for all x, if T(x) proves 0 = 1, then 0 = 1'. Premise 2 does not supply that theorem: reflexivity means only that for each fixed natural number n, PA proves the separate instance for the numeral n. Because the consistency proofs for T(n) require induction formulas of unbounded logical complexity as n grows, PA cannot prove the universal generalization. Indeed, since PA proves '0 ≠ 1', proving 'Prov(0 = 1) implies 0 = 1' is equivalent to proving 'not Prov(0 = 1)', which consistent PA cannot do by Gödel's second incompleteness theorem.

**Reply of the affirmative.**

Stand. The objection demands a universal theorem that step 3 never uses. Inside PA the supposition Prov(0 = 1) yields a proof, and a proof is one finite object whose axioms have a greatest index. Call it n. The reasoning needs only the single instance of reflexivity for that n, and Mostowski's theorem supplies every such instance. Existential elimination asks for a consequence that follows whichever witness is taken, and '0 = 1' follows whichever it is, because PA has the matching consistency proof for each. No induction of unbounded complexity enters: each use is one instance of bounded complexity. Gödel's second theorem bars PA from certifying PA as a whole. The argument certifies only the fragment a supposed proof uses, so the theorem is not engaged.

**Objection of the affirmative to the negative's opening.**

Step 5 does not follow from the theorem it names. Gödel's second incompleteness theorem is not about every sentence that "asserts" consistency, as step 4 has it. It holds for a provability predicate satisfying the Hilbert–Bernays–Löb derivability conditions, and it depends on how the axioms are represented: Feferman showed in "Arithmetization of metamathematics in a general setting" (1960) that for a suitable formula binumerating the axioms of PA, the corresponding consistency sentence is provable in PA. So the inference from "this sentence says that PA does not prove 0 = 1" to "PA does not prove it" is invalid. The opening neither states those conditions nor verifies them for Prov, and its appeal to Löb's theorem rests on the same conditions.

**Reply of the negative.**

Concede in part. I grant that Gödel's Second Incompleteness Theorem requires its provability predicate to satisfy the Hilbert–Bernays–Löb derivability conditions, that step 4's "asserts" is loose, and that Feferman produced a binumeration of PA's axioms whose consistency sentence PA proves. What the objection does not touch is the question's stipulation that Prov is the standard provability predicate: the Σ₁ formula built from the primitive recursive proof relation by the usual binumeration of PA's axioms. For that predicate D1–D3 are provable in PA itself, by a check on the encoding plus Σ₁-completeness. And Feferman's formula must itself fail D1–D3, since PA proves its consistency sentence; it is not the stipulated predicate. An objection drawn from some other predicate leaves the argument intact.

## Q8. Whether the axioms of Gödel's ontological argument, as he wrote them, are consistent.

The axioms and definitions are those of Gödel's manuscript of 1970, with his own definition of essence: a property is an essence of x if and only if every property that x has is necessarily entailed by it. Dana Scott's version adds to that definition the clause that x has the property, and the question is not about Scott's version. The logic is higher-order modal logic, K or stronger. The question is whether Gödel's axioms and definitions are jointly consistent.

**Opening of the affirmative.**

1. Scott's version of the system is consistent. It has a model: one world, accessible to itself; one individual; a property positive exactly when that individual has it. Each axiom of Scott's version, read with his definitions, can be checked true there.
2. As the question states, Gödel's text differs from Scott's version in the definition of essence, where Scott adds the clause that x has the property.
3. A definition asserts nothing about positivity, God or existence. It fixes the use of a word. Adding a definition to a theory is conservative and never makes a consistent theory inconsistent; that is the standard theorem on definitional extensions.
4. So the consistency of the system is settled by its axioms and not by how 'essence' is spelled out. The axioms, which hold in the model of 1 on Scott's spelling, are not made contradictory by spelling the word as Gödel did.
5. Therefore Gödel's axioms and definitions, as he wrote them, are jointly consistent.

**Opening of the negative.**

Gödel's axioms and definitions of 1970 are inconsistent in every normal higher-order modal logic from K upward, as shown by Christoph Benzmüller and Bruno Woltzenlogel Paleo. The inconsistency arises from Gödel's omission of the conjunct $\varphi(x)$ in his definition of essence:
$$\varphi \text{ Ess } x \leftrightarrow \forall \psi \bigl(\psi(x) \to \Box \forall y (\varphi(y) \to \psi(y))\bigr).$$

Let $\bot$ be the empty property $\lambda y.\, y \neq y$.

1. For every $y$ and $\psi$, $\bot(y) \to \psi(y)$ is tautologous; by necessitation in K, $\Box \forall y (\bot(y) \to \psi(y))$ is a theorem. Thus $\forall x (\bot \text{ Ess } x)$ is a theorem, and by necessitation so is $\Box \forall x (\bot \text{ Ess } x)$.
2. By Gödel's axioms on positive properties—$P(\neg \varphi) \leftrightarrow \neg P(\varphi)$ and closure of $P$ under necessary entailment—any positive property $\varphi$ satisfies $\Diamond \exists x\, \varphi(x)$; otherwise $\varphi$ would necessarily entail both $\lambda x.\, x = x$ and $\lambda x.\, x \neq x$, making both positive. By necessitation, $\Box\bigl(P(\varphi) \to \Diamond \exists x\, \varphi(x)\bigr)$.
3. Necessary existence is defined as $NE(x) \leftrightarrow \forall \varphi (\varphi \text{ Ess } x \to \Box \exists y\, \varphi(y))$. From $\forall x (\bot \text{ Ess } x)$, $\exists x\, NE(x) \to \Box \exists y\, \bot(y)$ is a theorem, hence $\exists x\, NE(x) \to \Box \bot$, and by K, $\Diamond \exists x\, NE(x) \to \Diamond \Box \bot$.
4. Gödel's axioms give $P(NE)$ and $P(\varphi) \to \Box P(\varphi)$. From $P(NE)$ and (2), $\Diamond \exists x\, NE(x)$, so by (3) $\Diamond \Box \bot$: some accessible world sees no worlds. Yet $\Box P(NE)$ and (2) yield $\Box \Diamond \exists x\, NE(x)$, requiring every accessible world to see at least one world. Contradiction.

**Objection of the negative to the affirmative's opening.**

Step 4 fails because it misapplies the theorem on definitional extensions in Premise 3. Adding a definition of a new symbol is conservative only over a fixed base theory in which that symbol does not already appear in the axioms. In Gödel's system, however, the defined term "essence" is used to define "necessary existence" ($NE$), and an explicit axiom asserts that $NE$ is positive. Changing the definition of essence therefore changes the primitive logical content of the axiom $P(NE)$ itself. Indeed, the model in Premise 1 refutes Step 4: under Gödel's definition, the empty property $\lambda y(y \neq y)$ vacuously entails every property of the sole individual $a$ and is thus an essence of $a$, yet it is uninstantiated, making $NE(a)$—and therefore the axiom $P(NE)$—false in that model.

**Reply of the affirmative.**

Stand. The objection shows that one structure fails to satisfy one axiom on Gödel's spelling. That is not inconsistency. Every consistent theory with content has axioms that fail in some structure, and a theory is inconsistent only if it proves a contradiction. The objection derives none. 'Necessary existence' is itself a defined term, so the axiom that it is positive is, with definitions eliminated, a sentence in the primitive vocabulary of positivity, necessity and quantification. Eliminability is what the theorem on definitional extensions guarantees, however the definiens is spelled, and step 3 relies on nothing more. The one-world structure was built for Scott's spelling, and its unsuitability for Gödel's is a fact about that structure. The consistency established in step 1 stands until a contradiction is produced.

**Objection of the affirmative to the negative's opening.**

Step 2's last move, "By necessitation, □(P(φ) → ◇∃x φ(x))", is illegitimate, and step 4 depends on it. Necessitation yields □A when A is a theorem of the logic. But P(φ) → ◇∃x φ(x) is derived from Gödel's axioms, which are not theorems of K, and what follows from premises true at a world need not be necessary there. Without that move there is no □◇∃x NE(x), and ◇□⊥ alone is satisfiable in K. Let w see only v and v see nothing; let there be one individual, g; let the positive properties at both worlds be those g has at v. Every axiom is true at w: P(NE) holds because at v, which sees nothing, everything has necessary existence. The axioms are therefore consistent in K.

**Reply of the negative.**



## Q9. Whether counterfactual conditionals are transitive on Lewis's semantics.

On David Lewis's semantics, 'if A were the case, C would be the case' is true at a world when either no world where A is true is possible, or some world where A and C are both true is closer to that world than any world where A is true and C is false. The question is whether, on this semantics, the inference from 'if A were the case, B would be the case' and 'if B were the case, C would be the case' to 'if A were the case, C would be the case' is valid.

**Opening of the affirmative.**

Fix a world w at which both premises are true.

1. Call the set of all worlds within some degree of closeness to w a region. On Lewis's semantics 'if A were the case, B would be the case' is true at w exactly when A is impossible, or some region contains an A-world and no world where A is true and B false.
2. Closeness to w is a weak ordering, so regions are nested: of any two, one includes the other.
3. If A is impossible the conclusion is vacuously true. Otherwise let R1 be a region that verifies the first premise and R2 one that verifies the second, and let R be whichever is included in the other.
4. Every A-world in R is a B-world, because R lies inside R1. Every B-world in R is a C-world, because R lies inside R2. So every A-world in R is a C-world.
5. Hence R verifies 'if A were the case, C would be the case', and the inference is valid.

**Opening of the negative.**

Counterfactual conditionals are not transitive on Lewis's semantics, as shown by a three-world countermodel. 

Let the set of possible worlds be $\{w_0, w_1, w_2\}$, evaluated from $w_0$. Define comparative closeness to $w_0$ by a strict linear order: $w_0$ is strictly closest to itself, $w_1$ is second closest, and $w_2$ is furthest. Because this ordering is finite, nested, and uniquely centered on $w_0$, it satisfies all constraints of Lewis's system of spheres (including the Limit Assumption). Assign truth values as follows:
1. At $w_0$: $A$, $B$, and $C$ are all false.
2. At $w_1$: $A$ is false, while $B$ and $C$ are true.
3. At $w_2$: $A$ and $B$ are true, while $C$ is false.

Evaluate the inference at $w_0$:
- *First premise* ($A \boxright B$): The sole $A$-world is $w_2$, where $B$ is true. Since $w_2$ is an $(A \land B)$-world and no $(A \land \neg B)$-world exists, $w_2$ is vacuously closer to $w_0$ than every $(A \land \neg B)$-world. The premise is true.
- *Second premise* ($B \boxright C$): The $B$-worlds are $w_1$ and $w_2$. Because $w_1$ (where $B \land C$ holds) is strictly closer to $w_0$ than $w_2$ (the only world where $B \land \neg C$ holds), the premise is true.
- *Conclusion* ($A \boxright C$): An $A$-world ($w_2$) is possible, yet no $(A \land C)$-world exists. The conclusion is false.

Because both premises are true at $w_0$ and the conclusion is false, transitivity is invalid.

**Objection of the negative to the affirmative's opening.**

Step 5 fails because the smaller region R need not contain any A-world, as Premise 1 requires for R to verify the conclusion. When R2 is strictly included in R1, R equals R2; R2 is guaranteed to contain a B-world, not an A-world, since every A-world in R1 may lie outside R2. Then it is vacuously true that every A-world in R is a C-world, yet R fails to verify 'if A were the case, C would be the case'. Indeed, let w1 be closer to w than w2, with B and C true and A false at w1, and A and B true and C false at w2. Setting R2 = {w1} and R1 = {w1, w2} verifies both premises at w, while the unique A-world w2 falsifies C, making the conclusion false.

**Reply of the affirmative.**

Stand. In the objection's model the second premise is verified only by the region {w1}, which excludes every A-world. A region that excludes every A-world is one in which the supposition of the first premise is not entertained, so the two premises are assessed at different degrees of closeness. An inference whose premises are assessed by different standards is an equivocation, not a counterexample to validity. Assessed at the one standard the first premise fixes, the region R1, the second premise is false in that model, because w2 is a B-world in R1 at which C fails. So the model does not make both premises true at a single degree of closeness, and wherever both are, R contains an A-world and step 5 holds.

**Objection of the affirmative to the negative's opening.**

The step "Define comparative closeness to w₀ by a strict linear order" assumes what must be earned. Lewis's closeness is comparative overall similarity of worlds, and the only facts the model supplies about its worlds are the truth values of A, B and C. On those facts w₁ and w₂ are equally similar to w₀: each differs from it on exactly two of the three sentences, w₁ on B and C, w₂ on A and B. With w₁ and w₂ tied, no world where B and C are true is closer to w₀ than every world where B is true and C false, so the second premise is false at w₀ and the model refutes nothing. The strict order is stipulated solely to make that premise true.

**Reply of the negative.**

Stand. The objection is right that similarity must be earned, not stipulated. It earns it: take three spheres centered on w₀, each a superset of the last, S₁ = {w₀,w₁,w₂}, S₂ = {w₀,w₁}, S₃ = {w₀}, so w₁ is closer to w₀ than w₂. Lewis's system of spheres imposes no metric or similarity measure on the worlds; the only constraint is nesting around the center, which the construction satisfies, and a finite set trivially satisfies the Limit Assumption. So the model is admissible on its own terms.

The real point is general: Lewisian semantics leaves closeness free within those constraints, and the question is whether any assignment makes the inference fail — not whether one forced reading makes it fail. On "equal similarity" the answer is no, but similarity is not primitive in the system, so that reading does not refute the model. The countermodel stands.

## Q10. Whether an arbitrary sentence can be derived from a self-referential conditional without any use of negation.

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

**Opening of the negative.**

No. The specified principles do not suffice to derive $q$ unless the mutual inference between $C$ and $C \to q$ is permitted inside open suppositions governed by conditional proof, which the specification does not grant.

Logics regularly distinguish local (suppositional) rules from global (theorem-level) rules of inference—such as necessitation in modal logic or the truth-introduction and truth-elimination rules in the Friedman-Sheard theory of truth. Saying that $C$ and $C \to q$ may each be inferred from the other specifies a two-way rule of inference, not a biconditional theorem or a rule applicable under undischarged assumptions. Conditional proof discharges assumptions only across locally valid steps.

A four-valued model demonstrates independence. Take truth values $\{1,0\} \times \{1,0\}$ with componentwise classical implication, sole designated value $(1,1)$, and local consequence defined as preservation of $1$ in each coordinate. Modus ponens, contraction, and conditional proof for local derivations all hold. Assign $q = (0,0)$ and $C = (1,0)$; then $C \to q = (0,1)$. Because neither $C$ nor $C \to q$ is designated, inferring either from the other preserves designation, yet $q$ is undesignated and unprovable.

**Objection of the negative to the affirmative's opening.**

The derivation fails at step 2, and identically in the alternative derivation before contraction, by misapplying the given inter-inferability of C and "if C then q" inside an undischarged supposition. That two sentences may each be inferred from the other defines a rule of theoremhood—if one is established from no premises, the other may be inferred—not a rule of deduction under arbitrary open assumptions. Applying a rule valid only for categorical assertions to the mere supposition C at line 1 illicitly imports deduction-theorem strength into a non-logical equivalence. Without assuming that the given mutual inference holds inside subproofs, line 2 cannot be reached from the supposition at line 1, conditional proof at line 4 cannot be performed, and q is never derived from no premises.

**Reply of the affirmative.**

Stand. The objection imports a distinction the stated logic does not contain. Nothing marks a line as asserted rather than supposed except discharge, and modus ponens applies freely inside subproofs: line 3 of my opening sits inside one. If MP is a deduction rule there, so is the given inference from C to 'if C then q', which is stated of sentences, not of asserted sentences. Second, the negative's construal is not a defense but a change of terms. On it the inter-inferability is a rule of theoremhood, and the question supplies no axiom; hence nothing is ever established from no premises — neither 'if C then q' nor C — and the rule never fires. That empties the question; it does not show that q fails to follow.

**Objection of the affirmative to the negative's opening.**

The objection is to the step that reads 'may each be inferred from the other' as a rule confined to theorems. The statement gives that permission in the same unrestricted form as modus ponens, which the negative accepts under suppositions. The restricted reading also empties the stipulation: a theorem-only rule from C to 'if C then q' holds vacuously for any two unprovable sentences, so C need not be self-referential at all, and in the negative's own model C and 'if C then q' take different values, so neither follows from the other there. With the inference available under supposition, q follows: suppose C; infer 'if C then q'; discharge to get 'if C then, if C then q'; contract; infer C; detach q. No negation occurs.

**Reply of the negative.**

Stand. The objection conflates structural logical rules with the inferential characterization of a self-referential sentence. Modus ponens applies inside suppositions because conditional proof and modus ponens are the paired introduction and elimination rules for the conditional. By contrast, inferring $C$ and $C \to q$ from one another expresses the truth rule for $C$. In axiomatic theories of self-reference, such as the Friedman-Sheard system, the bidirectional rule between $T(\ulcorner A \urcorner)$ and $A$ is strictly a theorem-level rule precisely because importing it under open suppositions equates inference rules with object-language conditionals and trivializes the logic via Curry's paradox. Nor is a theorem-level rule vacuous: unlike arbitrary unprovable sentences, $C$ satisfies a uniform rule schema across extensions, and the four-valued matrix witnesses its consistency with full conditional proof by preserving designatedness.
