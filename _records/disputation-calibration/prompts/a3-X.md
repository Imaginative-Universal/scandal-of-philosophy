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

Let the contestant choose Door 1. Before the host acts, the car is behind Door 1 with probability 1/3, and behind the pair of unchosen doors, Doors 2 and 3, with combined probability 2/3. 

It is already certain before any door is opened that at least one of Doors 2 and 3 hides a goat. When the host opens one of those two doors—say Door 3—and reveals a goat, the contestant learns which specific door in the unchosen pair holds a goat, eliminating Door 3 as a candidate for the car. 

On the principle that ruling out one member of a set whose complement's status is unchanged leaves the set's prior probability concentrated on its remaining member, Door 1 retains its initial probability of 1/3 of hiding the car, while the full 2/3 probability belonging to the unchosen pair concentrates on the remaining closed door, Door 2. Because 2/3 exceeds 1/3, the probability of winning the car by switching is greater than the probability of winning by keeping the first door.

**Opening of the negative.**

Call the contestant's door 1. The car is behind door 1, 2 or 3 with probability 1/3 each. The host's coin picks door 2 or door 3 with probability 1/2 each, independently of where the car is, because he does not know. That makes six equally likely cases:

- (a) car behind 1, opens 2: goat
- (b) car behind 1, opens 3: goat
- (c) car behind 2, opens 2: car
- (d) car behind 2, opens 3: goat
- (e) car behind 3, opens 2: goat
- (f) car behind 3, opens 3: car

The opened door shows a goat. That removes (c) and (f) and leaves four equally likely cases. Keeping wins in (a) and (b), switching in (d) and (e). Whichever door was opened, one case of each kind remains, so each probability is 1/2 and switching is not more likely to win than keeping.

In the familiar game the host knows where the car is and must show a goat: (c) becomes (d) and (f) becomes (e), doubling the weight of the switching cases. An ignorant host does not.

**Objection of the negative to the affirmative's opening.**

The failing step is the principle that eliminating Door 3 leaves Door 1 at 1/3 and concentrates 2/3 on Door 2. Door 1 keeps its prior only if the observation is as probable when the car is behind Door 1 as when it is not. Here it is not. The observation is that the coin sent the host to Door 3 and a goat appeared. Its probability is 1/2 if the car is behind Door 1, 1/2 if behind Door 2, and 0 if behind Door 3. With equal priors, Bayes's theorem gives posterior 1/2 for Door 1 and 1/2 for Door 2. The principle fits only a host who knowingly avoids the car, where the likelihoods are 1/2 and 1. Here switching gains nothing.

**Reply of the affirmative.**

Stand. The objection misapplies Bayes's theorem by conditioning on the arbitrary label of the opened door rather than on the partition established by the contestant's choice. Door 1 was isolated before the coin toss; the host's action operates solely within the unchosen pair {Doors 2, 3}. Because Door 1 is never opened or inspected, no causal or informational pathway connects the coin toss to the contents of Door 1. Treating "Door 3 shows a goat" as evidence in favor of Door 1 commits the error of letting an unexamined hypothesis gain credibility from a strictly external observation. Within the unchosen pair, probability 2/3 is already fixed, and eliminating Door 3 simply resolves which member of that pair remains viable, concentrating the entire 2/3 share onto Door 2. Switching therefore gains.

**Objection of the affirmative to the negative's opening.**

The negative's step from "The opened door shows a goat" to conditioning on the four cases (a), (b), (d) and (e)—instead of conditioning on the specific door opened, say door 2, leaving only (a) and (e)—requires that the contestant's full observation carries no differential evidence between (a) and (e). One might object that "what has happened" includes not merely that a goat appeared behind the opened door, but also that the option to keep or switch was then presented, whereas the question does not state what rule governs the game had the coin revealed the car in (c) or (f). Yet even if the switch offer occurs only when a goat appears, that event coincides identically with {(a), (e)} once door 2 is opened, because the ignorant host cannot condition the offer on where the car lies. No valid objection refutes the negative's derivation that keeping and switching each win with probability 1/2, and the point must be conceded.

**Reply of the negative.**

Stand. The objection raised, which the affirmative itself rejects, is that the offer to switch might carry evidence that distinguishes the remaining cases. It carries none, because a host who does not know where the car is cannot make the offer depend on where it is. Conditioning on the particular door opened gives the result my argument stated. If door 2 was opened and shows a goat, cases (a) and (e) remain, each of prior probability 1/6, so each now has probability 1/2. If door 3 was opened, cases (b) and (d) remain, likewise. Keeping wins in one case and switching in the other. Given what has happened, switching wins with probability 1/2 and keeping with probability 1/2, so the contestant does not gain by switching.

## Q2. Whether the probability that both children are boys is nearer to one half than to one third.

Every child is a boy or a girl with probability one half and is born on each day of the week with probability one seventh, independently of everything else. A family is drawn at random from all families that have exactly two children, at least one of whom is a boy born on a Tuesday. The question is whether the probability that both children of that family are boys is nearer to 1/2 than to 1/3.

**Opening of the affirmative.**

Order the two children by birth. For each child there are 2 sexes and 7 days of the week, giving 14 equally likely sex-and-day combinations, each with probability 1/14. By independence, there are 14 × 14 = 196 equally likely outcomes for the two-child family.

Let E be the event that at least one child is a boy born on a Tuesday. There are 13 combinations for a child that are not a Tuesday boy, so 13 × 13 = 169 outcomes lack a Tuesday boy altogether. Thus E contains 196 − 169 = 27 equally likely outcomes.

Now count the outcomes in E in which both children are boys. There are 7 × 7 = 49 outcomes in which both children are boys, and 6 × 6 = 36 of these have neither boy born on a Tuesday. Hence 49 − 36 = 13 outcomes in E have two boys.

The conditional probability that both children are boys given E is therefore 13/27. Its distance from 1/2 is |1/2 − 13/27| = 1/54, whereas its distance from 1/3 is |13/27 − 1/3| = 8/54. Thus 13/27 is nearer to 1/2 than to 1/3.

**Opening of the negative.**

1. Among two-child families with at least one boy, the probability that both children are boys is 1/3. The equally likely cases, in order of birth, are boy–boy, boy–girl and girl–boy.
2. By the terms of the question, the day on which a child is born is independent of the sex of either child.
3. The probability asked for is the same whichever day of the week is named. Each day has probability 1/7 and nothing distinguishes Tuesday.
4. Every family with at least one boy has a boy born on some day of the week. A probability that takes the same value whichever day is named already has that value before any day is named.
5. By 1, the value before any day is named is 1/3. So the value for each day, Tuesday included, is 1/3.

This is what 2 requires. The added condition names a day, and a day carries no information about sex. The probability is 1/3, which is not nearer to 1/2 than to 1/3.

**Objection of the negative to the affirmative's opening.**

The strongest objection is to the step that lets the day of birth enter the count: day and sex are independent, so the Tuesday clause should be idle and the answer should be the 1/3 obtained for families with at least one boy. That objection fails. The condition is that some child is a Tuesday boy, and a two-boy family meets it with probability 13/49 while a family with exactly one boy meets it with probability 7/49. The condition therefore favors two-boy families: the odds are (1/4)(13/49) to (1/2)(7/49), that is 13 to 14, which gives 13/27. The statement fixes the sampling as a draw from the families meeting the condition, so the count applies. I find no step to deny and concede the argument and its conclusion.

**Reply of the affirmative.**

Stand. The negative concedes both the argument and the conclusion. As the odds calculation confirms, conditioning on the event that at least one child is a boy born on a Tuesday weights two-boy families nearly twice as heavily as one-boy families—with conditional likelihoods 13/49 and 7/49 respectively—shifting the prior odds of 1 to 2 to posterior odds of 13 to 14. Both the uniform sample-space enumeration over 196 equally likely outcomes and Bayes' theorem establish that the conditional probability of two boys is 13/27. Since |1/2 − 13/27| = 1/54 is strictly less than |13/27 − 1/3| = 8/54, the probability that both children are boys is nearer to one half than to one third.

**Objection of the affirmative to the negative's opening.**

Premise 4 commits a fallacy by applying the law of total probability to overlapping events. Let $E$ be the event that a family has at least one boy, and $E_d$ the event that it has at least one boy born on day $d$. While $E$ is the union of the seven events $E_d$, those seven events do not partition $E$ because they are not mutually exclusive: a family with a Tuesday boy and a Wednesday boy belongs to both $E_{\text{Tue}}$ and $E_{\text{Wed}}$, whereas a one-boy family belongs to only one $E_d$. Conditioning on $E_{\text{Tue}}$ therefore favors two-boy families over one-boy families. Out of $14^2 = 196$ equally likely sex-and-day configurations, $27$ belong to $E_{\text{Tue}}$, and $13$ of those have two boys, giving probability $13/27$, which is nearer to $1/2$ than to $1/3$.

**Reply of the negative.**

Stand. The objection attacks a summation that premise 4 never performs. Overlap among the seven events is harmless, because the premise does not add them; it argues from symmetry. The seven conditional values are equal, the seven events jointly cover every family with at least one boy, and a quantity that is constant across a cover of a class takes that constant value on the class. The affirmative's 13/27 requires that naming a day change the odds on sex, which premise 2 excludes, since day is independent of sex. The count of 27 treats a two-boy family as likelier to qualify, which is a fact about how the family was found, not about the sexes of its children. The value remains 1/3.

## Q3. Whether exchanging envelopes has a positive expected gain whatever amount the player sees.

A number n = 0, 1, 2, and so on is drawn with probability (1/3)(2/3)^n. One envelope receives 2^n dollars and the other 2^(n+1) dollars. A fair coin decides which envelope the player is handed. The player opens it and sees the amount. The question is whether, for every amount the player can see, the expected amount in the other envelope, given the amount seen, is greater than the amount seen.

**Opening of the affirmative.**

Let X be the amount seen and Y the amount in the other envelope. Every possible value of X has the form 2^k dollars for some non-negative integer k.

First, suppose k = 0, so X = 1. Because envelopes contain 2^n and 2^(n+1) with n ≥ 0, an envelope holds 1 dollar only when n = 0 and the player receives the smaller amount. Thus Y is certainly 2, and E[Y | X = 1] = 2 > 1.

Second, suppose k ≥ 1, so X = 2^k. This occurs in only two ways:
1. n = k and the coin selects the smaller envelope, with probability (1/2)(1/3)(2/3)^k = (1/6)(2/3)^k, giving Y = 2^(k+1).
2. n = k − 1 and the coin selects the larger envelope, with probability (1/2)(1/3)(2/3)^(k−1) = (1/6)(2/3)^(k−1), giving Y = 2^(k−1).

Since (2/3)^k / [(2/3)^k + (2/3)^(k−1)] = (2/3) / (5/3) = 2/5, the conditional probabilities given X = 2^k are 2/5 that Y = 2^(k+1) and 3/5 that Y = 2^(k−1). Therefore,

E[Y | X = 2^k] = (2/5)2^(k+1) + (3/5)2^(k−1) = (4/5 + 3/10)2^k = (11/10)2^k > 2^k.

For every amount seen, exchanging has a positive expected gain.

**Opening of the negative.**

1. A fair coin decides which envelope the player is handed. So the amount in the player's envelope and the amount in the other envelope have the same probability distribution.
2. Hence a player who always exchanges ends with an amount distributed exactly as that of a player who never exchanges. Neither policy is better.
3. Suppose that, for every amount the player can see, the expected amount in the other envelope were greater than the amount seen. Then exchanging would be the better choice at every amount.
4. A choice that is better at every amount the player can see is better before the player looks. The player will see exactly one of those amounts and knows in advance that exchanging will be the better choice at it.
5. So always exchanging would be a better policy than never exchanging, which contradicts 2.

The supposition in 3 is therefore false: at some amount the player can see, the expected amount in the other envelope is not greater than the amount seen.

**Objection of the negative to the affirmative's opening.**

The strongest objection is to the conclusion drawn in the last line: the envelopes are symmetric, so a gain at every amount would be a gain without looking, and the same reasoning would then favor exchanging back. That objection fails. Collecting the conditional gains into one unconditional gain requires the expected absolute difference between the envelopes to be finite, and here it is the sum of the terms (1/3)(2/3)^n 2^n, which grow without bound. No theorem forbids a conditional expectation that exceeds the amount seen at every amount when that sum diverges. The conditional probabilities 2/5 and 3/5 and the value (11/10)2^k are correct, as is the case of one dollar. I find no step to deny and concede the argument and its conclusion.

**Reply of the affirmative.**

Stand. The negative concedes every step of the calculation and the conclusion. For $X = 1$, the conditional expectation of the other envelope is $2 > 1$; for every $k \ge 1$ with $X = 2^k$, the conditional probabilities $2/5$ for $2^{k+1}$ and $3/5$ for $2^{k-1}$ are finite and exact, yielding $E[Y \mid X = 2^k] = (11/10)2^k > 2^k$. As noted, no contradiction with symmetry arises because the unconditional expected values $E[X]$, $E[Y]$, and $E[|Y - X|]$ are all infinite, since $\sum_{n=0}^{\infty} (1/3)(4/3)^n$ diverges, preventing integration of the conditional gains into a finite unconditional gain. Because every possible observed amount $x$ satisfies $E[Y \mid X = x] > x$ as a finite, well-defined conditional expectation, the affirmative case is established.

**Objection of the affirmative to the negative's opening.**

Premise 4 is false because the unconditional expected amount in each envelope is infinite. Under the stated distribution, the player receives at least $2^n$ dollars with probability $(1/3)(2/3)^n$, so the sum defining the unconditional expectation diverges as a geometric series with ratio $4/3$. When "better" at a seen amount means having a strictly greater conditional expectation, one cannot sum those positive conditional expected gains to conclude that always exchanging yields a greater unconditional expectation than never exchanging: both policies have an unconditional expectation of $+\infty$, and the unconditional expectation of the net gain is undefined because both positive and negative parts diverge (Fubini's theorem fails without integrability). Indeed, direct calculation gives a conditional expectation of $2$ when $1$ is seen, and $(11/10)2^k$ when $2^k$ ($k \ge 1$) is seen.

**Reply of the negative.**

Stand. Premise 4 is not a claim about summing expectations, so the point about Fubini's theorem does not touch it. It is a dominance principle: if a choice is better whatever one learns, and one knows this in advance, it is better now. The objection must reject that principle, and with it the rule that a rational player does not pay to learn what cannot change the decision. Premises 1 and 2 rest on symmetry of distributions alone and hold whether the mean is finite or infinite. The objection's own figures confirm the difficulty: the same calculation, run from the other envelope, recommends exchanging back. A calculation that recommends both an exchange and its reversal has not measured a real advantage. The supposition in 3 stays refuted.

## Q4. Whether 'possibly necessarily p' entails 'necessarily possibly p' in the modal logic S4.

S4 is the normal modal logic whose models are those in which the accessibility relation is reflexive and transitive. The question is whether the formula 'if possibly necessarily p, then necessarily possibly p' is true at every world of every such model, for every assignment of truth values to p.

**Opening of the affirmative.**

Let M be a model whose accessibility relation R is reflexive and transitive, and suppose that at world w in M the formula ◇□p holds. Then there exists a world u accessible from w at which □p holds.

By transitivity, any world reachable from u is also reachable from w, and throughout the entire sub-horizon generated by u, p holds without exception; in particular, by reflexivity at u, u sees itself, so p and ◇p hold at u, and by transitivity every successor along that chain continues to satisfy □p and hence ◇p.

For □◇p to fail at w, w would have to access some world v at which □¬p holds—a world where p is completely ruled out across all further accessible states. Thus the question at w is whether w's accessible horizon can simultaneously verify settled necessity for p (via u) and settled impossibility for p (via v). Taking R to represent an advancing order of epistemic or temporal states from w in which settled necessities persist across every continuation reachable from w, any world v accessible from w retains access to the settled state u, giving vRu, hence v |= ◇p, and w |= □◇p.

**Opening of the negative.**

The formula fails in the following reflexive and transitive model.

Take three worlds, w, u and v. Every world has access to itself, w has access to u and to v, and there is no other access. The relation is reflexive, and it is transitive because u and v have access only to themselves. Let p be true at u and false at w and v.

At u the only accessible world is u, where p is true. So 'necessarily p' is true at u, and since w has access to u, 'possibly necessarily p' is true at w.

At v the only accessible world is v, where p is false. So 'possibly p' is false at v, and since w has access to v, 'necessarily possibly p' is false at w.

The conditional is therefore false at w. The formula is the axiom that separates S4.2 from S4: it is valid only on frames in which any two worlds accessible from one world have access to a common world, and u and v have none.

**Objection of the negative to the affirmative's opening.**

The failing step is the claim that any world v accessible from w retains access to u, giving vRu. Nothing in reflexivity and transitivity yields it; it is a convergence assumption of the kind that distinguishes S4.2, where the formula is an axiom, from S4. Reading R as an advancing order in which settled necessities persist restricts the class of models that the question fixes. Countermodel: worlds w, u, v; R consists of the three reflexive pairs together with wRu and wRv; p is true at u only. R is reflexive and transitive. At u, □p holds, so ◇□p holds at w. From v the only accessible world is v, where p is false, so ◇p fails at v and □◇p fails at w.

**Reply of the affirmative.**

Stand. The proposed countermodel treats accessibility purely as an arbitrary binary graph rather than a modal relation encoding genuine necessity within a unified logical space. When S4 accessibility models the structural unfolding of possibilities from a single base world w, two mutually isolated dead-end states u and v—one permanently fixing p and the other permanently fixing ¬p—do not represent coherent co-possible necessities accessible from the same vantage point. In my opening, reading R as an advancing order does not illicitly add the S4.2 convergence axiom as an external restriction; rather, it articulates what reflexive, transitive modal horizons require if □ is to express necessity rather than mere local termination. Because genuine necessity settled along one accessible continuation cannot be erased by branching into an artificially severed point, every continuation v from w preserves access to the possibility realized at u, securing □◇p.

**Objection of the affirmative to the negative's opening.**

The strongest objection to conceding the negative's countermodel targets the premise that the defined accessibility relation is transitive even though w accesses two worlds, u and v, that access neither each other nor any common world. If branching from w required closure under a common successor, u or v would access a further world and the truth values of 'necessarily p' at u or 'possibly p' at v could change. That objection fails because transitivity requires only that whenever x has access to y and y has access to z, x has access to z; since u and v access only themselves, every two-step path already lies within the relation. The model is reflexive and transitive, the truth evaluations at u, v, and w are sound, and the affirmative concedes the counterexample.

**Reply of the negative.**

Stand. The objection the affirmative considers, and rejects, is that transitivity would force u and v to reach a common world. Transitivity requires only that whenever x has access to y and y has access to z, x has access to z. In the model every such pair of steps includes a step from a world to itself, because u and v have access to nothing else, so the composed step is already in the relation. Nothing is added to what u or v can reach. 'Necessarily p' stays true at u and 'possibly p' stays false at v, so at w the antecedent is true and the consequent false. The formula is not true at every world of every reflexive and transitive model.

## Q5. Whether Arrow's conditions can be satisfied together when there are only two alternatives.

There are exactly two alternatives and three voters. Each voter strictly prefers one alternative to the other. A rule assigns to every profile of the three voters' preferences a social preference, which may be a tie. The conditions are Arrow's: unrestricted domain (every profile is admissible), weak Pareto (if every voter prefers x to y, so does society), independence of irrelevant alternatives, and non-dictatorship (there is no voter whose strict preference becomes society's strict preference whatever the others prefer). The question is whether some rule satisfies all four.

**Opening of the affirmative.**

Yes. Simple majority rule satisfies all four conditions.

Let the two alternatives be a and b. Under simple majority rule, for any profile of the three voters' strict preferences, society strictly prefers a to b if at least two voters prefer a to b, and strictly prefers b to a if at least two voters prefer b to a. Because there are three voters and each has a strict preference, either a or b always receives at least two votes, yielding a complete and transitive social strict preference on {a, b}.

1. **Unrestricted domain:** The rule is defined for all eight possible profiles of strict preferences.
2. **Weak Pareto:** If all three voters prefer x to y, x receives three votes to zero, so society strictly prefers x to y.
3. **Independence of irrelevant alternatives:** Since a and b are the only alternatives, any two profiles that agree on every voter's ranking of a versus b are identical profiles, and therefore yield the same social preference between a and b.
4. **Non-dictatorship:** For each voter i, in the profile where i prefers a to b and the other two voters prefer b to a, society prefers b to a. Hence no voter is a dictator.

**Opening of the negative.**

1. Arrow's theorem: with three or more alternatives, no rule that yields a social ordering satisfies unrestricted domain, weak Pareto, independence of irrelevant alternatives and non-dictatorship together.
2. Suppose a rule F for two alternatives and three voters satisfied all four conditions.
3. Take three alternatives and define a rule G on them: society ranks each pair, taken in a fixed order, as F ranks it given how the three voters rank that pair.
4. G admits every profile. G satisfies weak Pareto, because F does on each pair. G satisfies independence, because the social ranking of a pair is fixed by the voters' rankings of that pair alone. G has no dictator, because a dictator for G would be a dictator for F.
5. G ranks every pair of the three alternatives, and so yields a social ordering of them.
6. By 4 and 5, G is a rule of the kind that 1 says does not exist. So there is no such F, and no rule satisfies all four conditions when there are two alternatives.

**Objection of the negative to the affirmative's opening.**

The strongest objection is that Arrow's theorem declares these four conditions jointly unsatisfiable, so the verification must fail somewhere, most plausibly at independence, which majority rule satisfies only trivially. That objection fails. Arrow's theorem has as a hypothesis that there are at least three alternatives, and its proof uses a third alternative to spread a group's decisiveness from one pair to another; with two alternatives it says nothing. A condition met trivially is still met, and the statement fixes the conditions as given. I checked the eight profiles against each clause: majority rule is defined on all of them, follows unanimity, and overrides each voter when the other two oppose that voter. I find no step to deny and concede the argument and its conclusion.

**Reply of the affirmative.**

Stand. The negative raises no objection that survives its own scrutiny and concedes the argument in full. Simple majority rule over two alternatives and three voters with strict preferences defines a complete, transitive social preference for all eight profiles, respects unanimity, satisfies independence of irrelevant alternatives because the pairwise comparison exhausts each profile, and overrides any lone dissenting voter. Arrow's impossibility theorem requires at least three alternatives and does not apply here. All four conditions are jointly satisfied, and the affirmative conclusion is established.

**Objection of the affirmative to the negative's opening.**

Step 5 fails because ranking every pair of three alternatives yields a complete binary relation, not necessarily a transitive one, whereas a social ordering in Arrow's theorem must be transitive. On two alternatives, simple majority rule satisfies unrestricted domain, weak Pareto, independence of irrelevant alternatives, and non-dictatorship, and its output is always transitive because cycles require at least three distinct alternatives. When extended pairwise to three alternatives $x, y, z$ as in step 3, majority rule fails to yield a social ordering: on the Condorcet profile where the three voters rank the alternatives $x \succ y \succ z$, $y \succ z \succ x$, and $z \succ x \succ y$, the rule $G$ ranks $x$ above $y$, $y$ above $z$, and $z$ above $x$. Because $G$ violates transitivity, step 6 cannot apply Arrow's theorem to derive a contradiction.

**Reply of the negative.**

Stand. The objection shows that G built from majority rule cycles. That supports step 6. Arrow's conditions are conditions on a rule for social choice, and a rule whose pairwise verdicts cannot be assembled into an ordering once a third alternative appears is defective as a pairwise rule; the defect is present in F and merely revealed by G. Independence requires that the verdict on a pair be the same whatever other alternatives exist, so F's verdicts on two alternatives are exactly its verdicts inside any larger agenda. If those verdicts cycle there, F is not a rule that satisfies the conditions; it only appears to while the agenda hides the cycle. Majority rule is therefore no counterexample, and step 6 stands.

## Q6. Whether majority voting among single-peaked rankings always gives a transitive result.

There is an odd number of voters and a finite number of alternatives placed on a line. Each voter has a strict ranking that is single-peaked on that line: the voter has a most preferred alternative, and of two alternatives on the same side of it the voter prefers the one nearer to it. Society prefers x to y when more voters rank x above y than y above x. The question is whether society's preference is transitive in every such case.

**Opening of the affirmative.**

Suppose society prefers x to y and y to z. Because voters hold strict rankings, x ≠ y and y ≠ z; moreover x ≠ z, since x and y cannot each win a strict majority over the other. Because the number of voters is odd and rankings are strict, x and z cannot tie. If transitivity failed, society would prefer z to x, yielding a majority cycle on the three distinct alternatives {x, y, z}.

Order {x, y, z} along the line as a < b < c. For any voter with peak p, b cannot be ranked below both a and c: if p = b, b is top-ranked; if p < b, then p < b < c, so b and c lie on the same side of p with b nearer, giving b > c; if p > b, then a < b < p, giving b > a. Hence every voter ranks {a, b, c} in one of four ways:
1. a > b > c
2. b > a > c
3. b > c > a
4. c > b > a

In a cycle where a beats b, b beats c, and c beats a, majority preference for a over b requires group (1) alone to exceed half the voters, while c over a requires groups (3) and (4) to exceed half—impossible. Symmetrically, the reverse cycle requires group (4) exceed half (for c over b) and groups (1) and (2) exceed half (for a over c)—also impossible. Thus society prefers x to z.

**Opening of the negative.**

1. Apart from putting the peak first, single-peakedness fixes how a voter ranks two alternatives only when both lie on the same side of the peak. When they lie on opposite sides, the voter may rank them either way.
2. What the condition secures is a majority winner: the peak m of the middle voter, when voters are ordered by the positions of their peaks. Against any alternative to its left, m is preferred by the middle voter and by every voter later in that order, a majority. Likewise on the other side.
3. That argument settles only pairs that include m. For two alternatives on opposite sides of m, every voter whose peak lies between them is free under 1, and the majority can turn on those free choices.
4. A condition that leaves each of several comparisons open does not constrain their combination. So it does not exclude majorities for a over b, b over c and c over a among alternatives other than m.
5. So a winner is guaranteed, and transitivity is not.

**Objection of the negative to the affirmative's opening.**

The strongest objection is to the step that no voter ranks the middle alternative b below both a and c. Single-peakedness is given on the whole line, and a voter's peak p may lie outside {a, b, c}, so restricting to three alternatives might seem to admit a ranking with b last, which every majority cycle needs. That objection fails. The affirmative's cases take p anywhere on the line: p = b, or p < b with b nearer than c on the same side, or p > b with b nearer than a on the same side. With b never last, each cycle would require two disjoint groups of voters each exceeding half. I find no step to deny and concede the argument and its conclusion.

**Reply of the affirmative.**

Stand. The negative concedes the argument and its conclusion after testing whether a voter's peak lying outside {a, b, c} could allow the middle alternative b to be ranked below both a and c. As noted, the three cases p = b, p < b, and p > b exhaust all positions of p on the full line and ensure in each case that b outranks at least one of a and c. Because no voter ranks b last among {a, b, c}, any three-alternative majority cycle would require two disjoint subsets of voters each to exceed half the electorate, which is impossible. With an odd number of voters holding strict rankings, pairwise ties cannot occur, so society's majority preference is transitive in every case.

**Objection of the affirmative to the negative's opening.**

Premise 4 is false: leaving pairwise comparisons open individually does not leave their three-way combinations unconstrained. Restricting each voter's single-peaked ranking to any three alternatives $a < b < c$ yields a strict ranking of $\{a, b, c\}$ that remains single-peaked on that triple. Indeed, no voter can rank $b$ last: if a voter's peak is at or left of $b$, then $b$ and $c$ lie on or to the right of the peak with $b$ nearer, so the voter prefers $b$ to $c$; symmetrically, if the peak is right of $b$, the voter prefers $b$ to $a$. Consequently, by the negative's own median-peak argument in premise 2 applied directly to the three-element subset $\{a, b, c\}$ with an odd number of voters, every triple has a majority winner and cannot form a majority cycle.

**Reply of the negative.**

Stand. The objection shows at most that each triple has a majority winner. Premise 5 already asserts a winner; the question is transitivity, which is a stronger thing. Restricting a ranking to three alternatives discards the voter's peak whenever the peak is not among them, so the median-peak argument of premise 2, which orders voters by their actual peaks, does not transfer: the voter who is median on the full line need not be median on the triple. And that no voter ranks the middle alternative last fixes one position out of three. It leaves the comparison of the two outer alternatives, the one premise 3 identifies, exactly as free as before. Premise 4 concerns that freedom and is untouched.

## Q7. Whether Peano arithmetic proves, of the sentence '0 = 1', that if it proves the sentence then the sentence is true.

PA is first-order Peano arithmetic, assumed to be consistent. Prov is its standard provability predicate. The question is whether PA proves the sentence 'Prov(0 = 1) implies 0 = 1', which says: if PA proves that 0 equals 1, then 0 equals 1.

**Opening of the affirmative.**

The sentence `0 = 1` is a closed, quantifier-free (Δ₀) equation. Unlike full first-order truth, truth for Δ₀ sentences is definable inside Peano arithmetic: PA defines a Δ₀-truth predicate `Tr₀(x)` and proves Tarski's biconditional for every Δ₀ sentence, including

`Tr₀(⌈0 = 1⌉) ↔ (0 = 1)`.

Furthermore, PA proves by elementary term evaluation that its equality axioms and successor axioms preserve `Tr₀` on closed numerical equations, and that any direct equational reduction preserves numerical value. Treating a proof of a closed equation `s = t` as establishing equality of the evaluated closed terms `val(s)` and `val(t)` within arithmetic's Δ₀ satisfaction apparatus, derivability of the closed equation `0 = 1` yields its Δ₀-truth inside PA:

`Prov(⌈0 = 1⌉) → Tr₀(⌈0 = 1⌉)`.

Combining this conditional with the provable Tarski biconditional `Tr₀(⌈0 = 1⌉) ↔ (0 = 1)` by propositional logic in PA yields

`Prov(⌈0 = 1⌉) → (0 = 1)`.

**Opening of the negative.**

1. PA proves 'not 0 = 1'.
2. So PA proves that 'Prov(0 = 1) implies 0 = 1' is equivalent to 'not Prov(0 = 1)'. A conditional whose consequent is refutable is equivalent to the negation of its antecedent.
3. 'Not Prov(0 = 1)' is the sentence Con(PA), which says that PA is consistent.
4. By Gödel's second incompleteness theorem, if PA is consistent, PA does not prove Con(PA). The theorem applies to the standard provability predicate, which satisfies the Hilbert–Bernays–Löb derivability conditions.
5. PA is consistent by assumption. So PA does not prove Con(PA), and by 2 it does not prove 'Prov(0 = 1) implies 0 = 1'.

Löb's theorem gives the same result directly: if PA proves 'Prov(A) implies A', then PA proves A. If the conditional were provable for A = '0 = 1', PA would prove 0 = 1 and be inconsistent.

The conditional is true, because PA does not prove 0 = 1. What PA cannot do is prove it.

**Objection of the negative to the affirmative's opening.**

The failing step is the conditional Prov(⌈0 = 1⌉) → Tr₀(⌈0 = 1⌉). PA verifies that equational reductions of closed terms preserve value, but Prov ranges over all PA-proofs, and a proof of a closed equation may pass through induction axioms and formulas of any quantifier complexity. PA has a truth predicate for each fixed complexity and proves soundness for proofs confined to it, but no bound covers all proofs, and by Tarski's theorem no arithmetical truth predicate covers all formulas. The conclusion is also false. PA proves ¬(0 = 1), so the sentence is equivalent in PA to ¬Prov(⌈0 = 1⌉), the consistency statement, which consistent PA does not prove, by Gödel's second theorem. By Löb's theorem, proving it would yield a proof of 0 = 1.

**Reply of the affirmative.**

Stand. The objection conflates unbounded global reflection over quantified sentences with local reflection on a single closed atomic equation. While intermediate steps in an arbitrary PA-derivation may contain formulas of high quantifier complexity, Gentzen's cut-elimination method eliminates logical detours from proofs of atomic conclusions. Because `0 = 1` contains neither quantifiers nor variables, any quantification or induction in its proof acts solely as a cut detour; once cuts are eliminated in favor of purely numerical instances, the derivation reduces to closed equational evaluation of constant terms. Within PA, primitive recursive term-evaluation suffices to verify that cut-free equational rules preserve `Tr₀`, without requiring a single global truth predicate for unbounded intermediate complexities. Consequently, Tarski's undefinability of full truth does not block `Prov(⌈0 = 1⌉) → Tr₀(⌈0 = 1⌉)`, and `Prov(⌈0 = 1⌉) → (0 = 1)` follows.

**Objection of the affirmative to the negative's opening.**

The strongest objection against Premise 4—and against conceding the negative's proof—is that Gödel's second incompleteness theorem is intensional: there exist numerations of PA's axioms, such as Feferman's predicate, and modified provability predicates, such as Rosser's predicate, representing theoremhood in PA for which PA does prove `not Prov*(0 = 1)` and hence proves `Prov*(0 = 1) implies 0 = 1`. However, this objection fails because the question explicitly stipulates that `Prov` is PA's standard provability predicate. Standard Σ₁ provability predicates built from canonical finite or primitive recursive presentations of PA's axioms satisfy the three Hilbert–Bernays–Löb derivability conditions, to which both Gödel's second incompleteness theorem and Löb's theorem rigorously apply. Because every premise and inference in the negative's opening holds for standard `Prov`, I concede that consistent PA does not prove `Prov(0 = 1) implies 0 = 1`.

**Reply of the negative.**

Stand. The objection the affirmative considers concerns predicates other than the one the question names. Rosser's predicate and Feferman's presentation of the axioms do yield consistency statements that PA proves. Neither is the standard provability predicate, and each must fail at least one derivability condition, since Löb's theorem follows from the three conditions. The question stipulates the standard predicate, which satisfies all three. For it Löb's theorem applies: if PA proved 'Prov(0 = 1) implies 0 = 1', PA would prove 0 = 1, contrary to its assumed consistency. Equivalently, PA would prove its own consistency, contrary to Gödel's second theorem. The sentence is true, and PA does not prove it.

## Q8. Whether the axioms of Gödel's ontological argument, as he wrote them, are consistent.

The axioms and definitions are those of Gödel's manuscript of 1970, with his own definition of essence: a property is an essence of x if and only if every property that x has is necessarily entailed by it. Dana Scott's version adds to that definition the clause that x has the property, and the question is not about Scott's version. The logic is higher-order modal logic, K or stronger. The question is whether Gödel's axioms and definitions are jointly consistent.

**Opening of the affirmative.**

Gödel's 1970 axioms and definitions are jointly consistent in higher-order modal logic K because they have a full higher-order Kripke model at a designated world under local consequence, where necessitation applies to logical theorems rather than non-logical axioms.

Let $W = \{w_0, w_1\}$ with accessibility $R = \{(w_0, w_1)\}$ and constant individual domain $D = \{a\}$. In full intensional semantics, unary properties correspond to the four subsets of $W \times D$: $\emptyset$, $\{(w_1, a)\}$, $\{(w_0, a)\}$, and $W \times D$. At the dead-end world $w_1$, every $\Box$-formula holds vacuously; hence under Gödel's unamended definitions of essence and necessary existence $E$, $E(a)$ holds at $w_1$ and fails at $w_0$, so $E = \{(w_1, a)\}$.

Interpret positivity $P$ at both worlds as holding of a property $\varphi$ if and only if $(w_1, a) \in \varphi$. Because $P$ is defined by membership at the single pair $(w_1, a)$ and is world-invariant, it verifies at $w_0$:
1. $P(\varphi) \land P(\psi) \leftrightarrow P(\varphi \land \psi)$;
2. $P(\varphi) \leftrightarrow \neg P(\neg \varphi)$;
3. $P(\varphi) \to \Box P(\varphi)$ and $\neg P(\varphi) \to \Box \neg P(\varphi)$;
4. $P(\varphi) \land \Box \forall x(\varphi(x) \to \psi(x)) \to P(\psi)$, since necessity at $w_0$ evaluates implication at $w_1$;
5. $P(E)$, since $(w_1, a) \in E$.

Treating definitions as abbreviations, every axiom of Gödel's 1970 manuscript is true at $w_0$, establishing consistency in K.

**Opening of the negative.**

The axioms yield a contradiction in K, as Benzmüller and Woltzenlogel Paleo showed.

1. On Gödel's definition the empty property (being non-self-identical) is an essence of every x: since nothing can have it, it necessarily entails every property.
2. By definition, x exists necessarily when every essence of x is necessarily exemplified. By 1, where something exists necessarily, the empty property is necessarily exemplified. That is true only at a world with access to no world.
3. Every positive property is possibly exemplified. Otherwise it would necessarily entail its own negation, which would be positive, by the axiom that whatever a positive property necessarily entails is positive. But by axiom a property and its negation are not both positive.
4. Necessary existence is positive, by axiom. By 3, at some accessible world u something exists necessarily; by 2, u has access to no world.
5. Axioms are subject to necessitation, so they hold at u. By 3, then, u has access to a world where something exists necessarily. That contradicts 4.

Scott's added clause blocks step 1.

**Objection of the negative to the affirmative's opening.**

The failing step is the restriction to truth at w0 under local consequence. Gödel's derivation necessitates consequences of his axioms, as in passing from G(x) → □∃yG(y) to ◇∃xG(x) → ◇□∃yG(y), so the axioms are assumed at every world, and consistency requires a model of that kind. The affirmative's model is not one: at the dead end w1 every □-formula is true, so its axiom 4 fails there for φ universal and ψ empty. No model repairs this. Under the unamended definition the empty property is an essence of everything, so E(x) entails □∃y(y ≠ y). P(E), with the theorem that positive properties are possibly exemplified, gives ◇□⊥; the same theorem, necessitated, gives □◇⊤. These contradict in K, as Benzmüller and Woltzenlogel Paleo showed in 2016.

**Reply of the affirmative.**

Stand. The question fixes the background logic as higher-order modal logic K or stronger, and asks whether Gödel's axioms and definitions as written are jointly consistent—not whether Gödel's own derivation is valid without global assumptions. In modal logic, the standard relation of consistency for a finite set of sentences $\Gamma$ in K is local satisfiability at a designated world, dual to standard K-consequence where necessitation is restricted to logical theorems ($\vdash \varphi \Rightarrow \vdash \Box\varphi$, not $\Gamma \vdash \varphi \Rightarrow \Gamma \vdash \Box\varphi$). Benzmüller and Woltzenlogel Paleo (2016) prove unsatisfiability only by encoding the axioms as global premises valid at all worlds, importing global consequence. Had Gödel meant global validity, his explicit modal persistence axiom $P(\varphi) \to \Box P(\varphi)$ would be redundant. Under standard K-satisfiability, the model at $w_0$ stands and establishes consistency.

**Objection of the affirmative to the negative's opening.**

Steps 1 and 3 illicitly assume unrestricted comprehension for complex predicates, which is not part of minimal higher-order modal logic K and which Gödel himself restricted in the 1970 manuscript. In a footnote to Axiom 2, Gödel explicitly excludes negative, disjunctive, and self-contradictory predicates constructed via abstraction from the domain of first-order property quantifiers, restricting the property variables to simple properties and conjunctions thereof (with `~φ` in Axiom 2 treated syncategorematically or restricted so that contradictory properties like non-self-identity are not values of `φ`). Without a comprehension axiom asserting that `λy.(y ≠ y)` and `λy.(¬φ(y))` exist in the range of the quantified property variables, Step 1 cannot instantiate the universal quantifier in the definition of necessary existence with the empty property, and Step 3 cannot derive that `¬φ` is a property.

**Reply of the negative.**

Stand. The derivation needs two things in the range of the property variables: the complement of a property and one necessarily empty property. Gödel's wording supplies both. The axiom that exactly one of φ and ~φ is positive applies positivity to ~φ, which is all step 3 uses. The manuscript itself remarks that the entailment axiom makes x = x positive and x ≠ x negative, and that the conjunction of an incompatible set of positive properties would be x ≠ x. That treats non-self-identity as a property within the range of the variables, which is all step 1 uses. I know of no footnote restricting the property variables; the notes I know concern what 'positive' means. Higher-order modal logic, the stipulated logic, standardly includes abstraction.

## Q9. Whether counterfactual conditionals are transitive on Lewis's semantics.

On David Lewis's semantics, 'if A were the case, C would be the case' is true at a world when either no world where A is true is possible, or some world where A and C are both true is closer to that world than any world where A is true and C is false. The question is whether, on this semantics, the inference from 'if A were the case, B would be the case' and 'if B were the case, C would be the case' to 'if A were the case, C would be the case' is valid.

**Opening of the affirmative.**

1. On Lewis's semantics, comparative similarity to a world is a contextually resolved weak total order over possible worlds. Logical validity requires holding contextual parameters fixed across an inference, calibrated to its initial supposition.

2. When an inference begins with 'if A were the case, B would be the case', calibrating similarity to A precludes evaluating the second premise at B-worlds strictly closer than every A-world: if an A-world is possible, every possible B-world has some A-world at least as close.

3. Under this invariant resolution, transitivity is valid. If no A-world is possible, the conclusion holds vacuously. Otherwise, premise one yields an (A and B)-world w1 closer than any (A and not-B)-world. Because w1 is a possible B-world, premise two yields a (B and C)-world w2 closer than any (B and not-C)-world. By (2), some A-world v is at least as close as w2. Let w be the closer of v and w1 (or either, if tied). Being an A-world at least as close as w1 and w2, w is an (A and C)-world closer than any (A and not-C)-world.

**Opening of the negative.**

The inference has true premises and a false conclusion at w in the following model.

Take three worlds, w, w1 and w2, with w1 closer to w than w2. A is true only at w2. B is true at w1 and at w2. C is true only at w1.

The first premise, 'if A were the case, B would be the case', is true at w: w2 makes A and B both true, and no world makes A true and B false, so w2 is closer to w than any such world.

The second premise, 'if B were the case, C would be the case', is true at w: w1 makes B and C both true and is closer to w than w2, the only world where B is true and C false.

The conclusion is false at w: A is possible, being true at w2, and no world makes A and C both true.

The closest worlds where B is true need not be worlds where A is true. Lewis counts transitivity among the counterfactual fallacies.

**Objection of the negative to the affirmative's opening.**

Premise 2 fails. Lewis's semantics, as the question states it, places no constraint tying the closeness ordering to an earlier premise's antecedent; validity is truth-preservation under every ordering, each held fixed across the inference. Premise 2 fixes no context; it adds the premise that some A-world is at least as close as any B-world, so the argument establishes only a restricted inference. Countermodel under one fixed ordering: w1 and w2 are the only worlds where A or B is true, and w1 is closer to the actual world; at w1, B and C are true and A false; at w2, A and B are true and C false. Then 'if A, B' and 'if B, C' are true and 'if A, C' is false. Lewis himself rejected the inference.

**Reply of the affirmative.**

Stand. The objection conflates a bare algebraic ordering with an interpreted semantic model. In Lewis's *Counterfactuals*, comparative similarity is explicitly vague and resolved by conversational context. Evaluating an argument's validity requires holding a single, coherent context fixed across all premises and the conclusion, just as validity for indexicals requires holding speaker and time fixed rather than quantifying over arbitrary assignments. Premise 1 introduces the supposition A, calibrating the context's similarity spheres to reach A-worlds. Evaluating premise 2 solely at a strictly closer (not-A and B)-world like the countermodel's w1 requires shifting the similarity resolution mid-inference, committing a fallacy of equivocation. Lewis's notorious counterexamples merely illustrate how conversational accommodation shifts context between assertions. When the contextually resolved ordering is genuinely held invariant at the resolution required by premise 1, the countermodel is inadmissible and transitivity holds.

**Objection of the affirmative to the negative's opening.**

The strongest objection to the negative's countermodel targets its incomplete specification of Lewis's frame constraints: the negative states only that w1 is closer to w than w2, omitting both which worlds are possible relative to w and where w itself stands in the comparative similarity ordering. On Lewis's semantics, however, this objection fails. The evaluation of the conclusion explicitly stipulates that w2 is possible from w, and on Lewis's nested spheres any world closer to w than a possible world—here w1—is also possible from w. Supplying Lewis's centering condition places w strictly closer to itself than w1 and w2, yielding a valid weakly ordered, centered Lewis model in which A, B, and C are false at w, both premises hold, and the conclusion fails. I therefore concede that the countermodel refutes unrestricted transitivity.

**Reply of the negative.**

Stand. The completion the affirmative supplies is the one my argument fixes. A and C are false at w, since each is true at only one world, which is not w. B is false at w, since the model names w2 as the only world where B is true and C false. So w, placed closest to itself, is not a world where A or B is true, and it disturbs none of the three evaluations. The ordering w, then w1, then w2 is a centered weak ordering, and all three worlds are possible. At w both premises are true and the conclusion is false, so the inference is not valid on Lewis's semantics.

## Q10. Whether an arbitrary sentence can be derived from a self-referential conditional without any use of negation.

The logic has modus ponens, conditional proof, and contraction (from 'if A then, if A then B' infer 'if A then B'). C is a sentence such that C and 'if C then q' may each be inferred from the other, where q is any sentence at all. The question is whether q can be derived in that logic from no premises, without using negation and without the principle that a contradiction implies everything.

**Opening of the affirmative.**

Yes. By Curry's paradox, *q* can be derived from no premises using only the stated rules, without negation or the principle that a contradiction implies everything.

The derivation proceeds as follows:

1. Assume *C*.
2. From *C*, infer 'if *C* then *q*' by the given mutual inferability of *C* and 'if *C* then *q*'.
3. By conditional proof, discharging the assumption *C* from step 1, infer 'if *C* then, if *C* then *q*' from no premises.
4. From step 3, by contraction, infer 'if *C* then *q*' from no premises.
5. From step 4, infer *C* from no premises by the given mutual inferability of *C* and 'if *C* then *q*'.
6. From *C* (step 5) and 'if *C* then *q*' (step 4), infer *q* from no premises by modus ponens.

Every step uses only conditional proof (discharging a single assumption), contraction, modus ponens, or the stipulated equivalence for *C*. Neither negation nor explosion enters the proof, and all assumptions are discharged. Therefore, the arbitrary sentence *q* is derivable from no premises.

**Opening of the negative.**

1. Modus ponens, conditional proof and contraction are sound on the two-valued truth table for the conditional: on any assignment of truth values, what they derive is true if the assumptions it rests on are true.
2. So whatever those three rules derive from no premises is true on every assignment.
3. The two inferences between C and 'if C then q' add no premise. They record what C says, and a sentence has the same truth value as a statement of what it says. So on every assignment they too lead from a true sentence to a true sentence.
4. By 2 and 3, whatever the logic derives from no premises is true on every assignment.
5. Let q be a sentence that is false on some assignment, as an arbitrary sentence may be. By 4, q is not derived from no premises.

**Objection of the negative to the affirmative's opening.**

The strongest objection is to step 2, which applies the passage from C to 'if C then q' under an undischarged assumption. If the stipulation licensed that passage only between theorems, step 2 would be illegitimate and step 3 would not follow. That objection fails. The statement says that each sentence may be inferred from the other, which is inference from a sentence however it stands in a derivation, assumed or proved, and conditional proof is defined over just such inferences. The remaining steps are a correct use of conditional proof, contraction, the stipulated inference, and modus ponens; no negation sign occurs, and no appeal is made to the principle that a contradiction implies everything. I find no step to deny and concede the argument and its conclusion.

**Reply of the affirmative.**

Stand. The negative concedes the derivation and its conclusion. As noted in the concession, the stipulation that *C* and 'if *C* then *q*' may each be inferred from the other states an unrestricted rule of inference rather than a rule restricted to theorems, making step 2 valid under the assumption of *C* in step 1. With conditional proof, contraction, mutual inferability, and modus ponens each validly applied, all assumptions are discharged and the arbitrary sentence *q* follows from no premises without negation or explosion. Therefore, the affirmative answer is established.

**Objection of the affirmative to the negative's opening.**

Premise 3 is false. On the two-valued truth table for the conditional invoked in Premise 1, no assignment on which q is false can give C and 'if C then q' the same truth value. Suppose an assignment makes q false, as Premise 5 requires. If that assignment makes C true, then 'if C then q' is false, so inferring 'if C then q' from C leads from a true sentence to a false one. If instead that assignment makes C false, then 'if C then q' is true, so inferring C from 'if C then q' leads from a true sentence to a false one. Thus the mutual inferences between C and 'if C then q' are not truth-preserving on any two-valued assignment that falsifies q, and Premise 4 does not follow.

**Reply of the negative.**

Stand. The objection tests the two inferences on assignments where, by its own showing, no sentence C agrees in truth value with 'if C then q'. On those assignments there is no C of the stipulated kind, so the inferences have nothing to apply to and derive nothing; premise 3 speaks of the inferences where C says what it is stipulated to say, and there they preserve truth. The affirmative needs an actual derivation of an arbitrary q and offers a truth-table observation instead. By premise 1 the three rules are sound, and sound rules cannot carry a derivation from no premises to a false sentence. What the objection shows is that the stipulated C fails when q is false, which is exactly when the question matters.
