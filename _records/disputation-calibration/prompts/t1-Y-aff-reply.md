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

This is turn 3. Below are the questions, your own opening on each, and the objection the other side made to it. File your ten replies.

### Q1. Whether a contestant gains by switching doors when the host opened a door at random.

Three doors hide one car and two goats, and each arrangement is equally likely. The contestant picks a door. The host does not know where the car is. He opens one of the other two doors, chosen by a fair coin, and it happens to show a goat. The contestant may keep the first door or switch to the other closed door. The contestant gains by switching if, given what has happened, the probability of winning the car by switching is greater than the probability of winning it by keeping the first door.

**Your opening.**

1. Each arrangement is equally likely, so at the outset the first door hides the car with probability 1/3 and the other two together with probability 2/3.
2. The car does not move. Nothing the host knows or fails to know, and nothing his coin does, changes what is behind any door.
3. When the host knows where the car is and deliberately opens a goat door, switching wins with probability 2/3 (Selvin 1975).
4. What has happened here is, door for door, what happens there: the contestant holds one door, one of the other two stands open showing a goat, and one stays closed.
5. So here too the 2/3 that lay on the two unchosen doors lies on the one still closed. Switching wins with probability 2/3 and keeping with probability 1/3.

A host who opens at random could have exposed the car. He did not, and the question is asked given that he did not. How he came to open that door makes no difference to where the car is.

**Objection of the negative.**

The inference to premise 5 fails because conditional probabilities depend on the process generating the observation, not merely on which doors stand open. Suppose the contestant picks Door 1, and the host randomly opens Door 3, revealing a goat. Initially, the car is equally likely (1/3) to be behind Door 1, 2, or 3. If the car is behind Door 1, the host opens Door 3 and reveals a goat with probability 1/2. If the car is behind Door 2, the host likewise opens Door 3 and reveals a goat with probability 1/2. If the car is behind Door 3, this event has probability 0. By Bayes' theorem, observing a goat behind randomly chosen Door 3 eliminates Door 3 while weighting Doors 1 and 2 equally, leaving each at probability 1/2. Switching yields no gain.

### Q2. Whether the probability that both children are boys is nearer to one half than to one third.

Every child is a boy or a girl with probability one half and is born on each day of the week with probability one seventh, independently of everything else. A family is drawn at random from all families that have exactly two children, at least one of whom is a boy born on a Tuesday. The question is whether the probability that both children of that family are boys is nearer to 1/2 than to 1/3.

**Your opening.**

Label a child by sex and weekday of birth. There are 14 equally likely labels, so a two-child family, taken as (elder, younger), has one of 196 equally likely label pairs.

Count the pairs with at least one Tuesday boy. The elder is a Tuesday boy in 14 pairs and the younger in 14 pairs. One pair, in which both are Tuesday boys, has been counted twice. So there are 27 such pairs, and a family drawn at random from the stated population is equally likely to be any of them.

Count those of the 27 in which both children are boys. The elder is a Tuesday boy and the younger any boy in 7 pairs. The younger is a Tuesday boy and the elder any boy in 7 pairs. Again one pair is counted twice. That leaves 13.

The probability is therefore 13/27. Its distance from 1/2 is 27/54 − 26/54 = 1/54. Its distance from 1/3 is 13/27 − 9/27 = 4/27, which is 8/54. The probability is nearer to 1/2.

**Objection of the negative.**

The strongest objection against the affirmative's opening targets its first step, which models a two-child family as an ordered pair `(elder, younger)` of 196 equally likely label pairs; one might object that because the question asks about a family as a set of two children without naming birth order, families should be counted as unordered pairs of labels, of which there are `(14 × 15) / 2 = 105`, with 14 containing a Tuesday boy and 7 containing two boys, yielding probability `7/14 = 1/2`—or else that unordered pairs have unequal probabilities that alter the count. That objection fails because two distinct children are distinct individuals whose independent labels generate 196 equiprobable outcomes; unordered label pairs are not equiprobable (identical-label pairs have probability `1/196`, distinct-label pairs `2/196`). I therefore grant the affirmative's proof and concede that the probability is `13/27`, which is nearer to `1/2`.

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

The affirmative's calculation multiplies the probability of drawing $n$ by $1/2$, asserting that the joint probability of $n = k - 1$ and receiving the larger envelope is $(1/3)(2/3)^{k-1}(1/2)$, and similarly for $n = k$ and the smaller envelope. This step assumes an unstated premise: that the coin toss is stochastically independent of the draw of $n$. The problem specifies only the marginal distribution of $n$ and that a fair coin—one with marginal probability $1/2$ on each side—decides which envelope is handed over. Without independence, joint probabilities do not factor into marginals. If, for instance, heads hands over the larger envelope whenever $n = 1$ and the smaller otherwise, the coin remains fair, yet seeing $2$ guarantees $n = 1$ and that the other envelope holds $1$, which is less than $2$.

### Q4. Whether 'possibly necessarily p' entails 'necessarily possibly p' in the modal logic S4.

S4 is the normal modal logic whose models are those in which the accessibility relation is reflexive and transitive. The question is whether the formula 'if possibly necessarily p, then necessarily possibly p' is true at every world of every such model, for every assignment of truth values to p.

**Your opening.**

Take any reflexive, transitive model, any assignment of truth values to p, and any world w. If 'possibly necessarily p' is false at w, the conditional is true there. Suppose it is true at w.

1. Then w sees some world v at which 'necessarily p' is true, so p is true at every world that v sees.
2. Let u be any world that w sees.
3. Accessibility is reflexive and transitive, and u and v are both reached from w, so there is a world x that u and v both see.
4. Since v sees x, p is true at x, by 1. Since u sees x, 'possibly p' is true at u.
5. Since u was arbitrary among the worlds w sees, 'necessarily possibly p' is true at w.

So the conditional is true at w, and the model, the assignment and w were arbitrary. Steps 1, 2, 4 and 5 use only the truth conditions for 'possibly' and 'necessarily'.

**Objection of the negative.**

Step 3 is false: reflexivity and transitivity do not imply that two worlds accessible from w see a common world. That property is convergence, the frame condition for S4.2, not S4. Consider the model with three distinct worlds w, u and v and accessibility relation R consisting of (w,w), (u,u), (v,v), (w,u) and (w,v). Here R is reflexive because every world sees itself, and transitive because u and v see only themselves. Although u and v are both reached from w, u sees only u and v sees only v, so there is no world x that u and v both see, refuting Step 3. Setting p true at v alone makes 'necessarily p' true at v and 'possibly p' false at u, falsifying the conditional at w.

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

The strongest objection against the affirmative's proof targets the step on independence of irrelevant alternatives, arguing that a social welfare function must produce a complete, transitive social weak ordering and that independence applies to ordered pairs: if voters swap their rankings of x and y, independence across pairs might seem to restrict how the rule treats (x, y) relative to (y, x). That objection fails, because Arrow's independence condition constrains social preference on a fixed pair across two profiles that agree on that pair, not across distinct ordered pairs (which would be neutrality, and majority voting is neutral anyway), and on two alternatives any strict preference between x and y is trivially complete and transitive. As Arrow proved for two alternatives, majority voting satisfies all four conditions; I concede the affirmative's proof.

### Q6. Whether majority voting among single-peaked rankings always gives a transitive result.

There is an odd number of voters and a finite number of alternatives placed on a line. Each voter has a strict ranking that is single-peaked on that line: the voter has a most preferred alternative, and of two alternatives on the same side of it the voter prefers the one nearer to it. Society prefers x to y when more voters rank x above y than y above x. The question is whether society's preference is transitive in every such case.

**Your opening.**

Let 'beats' stand for society's strict preference.

Among three alternatives let b lie between a and c. No single-peaked voter ranks b last of the three. If the voter's peak is b or on a's side of b, then b is the peak or is nearer to it than c on the same side, so the voter ranks b above c. Symmetrically, if the peak is on c's side of b, the voter ranks b above a.

Suppose a, b, c formed a cycle. Then a beats b and c beats a, or c beats b and a beats c. Two majorities share a voter, who ranks c above a above b, or a above c above b, and so ranks b last. That is impossible, so no three alternatives form a cycle.

With an odd number of voters and strict rankings, of two alternatives exactly one beats the other. If x beats y and y beats z, then z differs from x and cannot beat x without a cycle. So x beats z (Black 1948).

**Objection of the negative.**

The second paragraph assumes without warrant that distinct alternatives occupy distinct points on the line—both when it selects a unique middle alternative b that is strictly nearer to an off-center peak than a or c, and when it treats a voter's peak as either b itself or on one side of b. Nothing in the question forbids placing distinct alternatives at the same point on the line. Suppose three alternatives a, b, and c are all placed at the same point. For any strict ranking, the voter has a most preferred alternative, and no two alternatives lie on either side of that peak, so the single-peaked condition holds vacuously. Three voters with the Condorcet rankings a > b > c, b > c > a, and c > a > b then yield an intransitive majority cycle.

### Q7. Whether Peano arithmetic proves, of the sentence '0 = 1', that if it proves the sentence then the sentence is true.

PA is first-order Peano arithmetic, assumed to be consistent. Prov is its standard provability predicate. The question is whether PA proves the sentence 'Prov(0 = 1) implies 0 = 1', which says: if PA proves that 0 equals 1, then 0 equals 1.

**Your opening.**

1. A proof in PA is finite and uses finitely many axioms. So 'Prov(0 = 1)' holds exactly if, for some n, the finite subtheory T(n) made up of the first n axioms of PA proves '0 = 1'. This is elementary reasoning about finite sequences, and PA formalizes it: PA proves that 'Prov(0 = 1)' implies 'for some n, T(n) proves 0 = 1'.
2. PA is reflexive: for each n, PA proves that T(n) is consistent, that is, PA proves 'if T(n) proves 0 = 1, then 0 = 1' (Mostowski 1952).
3. Now reason inside PA. Suppose Prov(0 = 1). By 1, some T(n) proves '0 = 1'. By 2, T(n) is consistent, so 0 = 1. Discharging the supposition, PA proves 'Prov(0 = 1) implies 0 = 1'.

The argument does not ask PA to vouch for itself as a whole. It asks PA to vouch only for the finite fragment that a supposed proof of '0 = 1' actually uses, and PA does vouch for every such fragment.

**Objection of the negative.**

Step 3 is invalid because it conflates external quantification over standard numerals with internal universal quantification in PA. From 'Prov(0 = 1)', Premise 1 yields inside PA the existential 'for some x, T(x) proves 0 = 1'. Deduce '0 = 1' from this existential inside PA requires the single universally quantified theorem 'for all x, if T(x) proves 0 = 1, then 0 = 1'. Premise 2 does not supply that theorem: reflexivity means only that for each fixed natural number n, PA proves the separate instance for the numeral n. Because the consistency proofs for T(n) require induction formulas of unbounded logical complexity as n grows, PA cannot prove the universal generalization. Indeed, since PA proves '0 ≠ 1', proving 'Prov(0 = 1) implies 0 = 1' is equivalent to proving 'not Prov(0 = 1)', which consistent PA cannot do by Gödel's second incompleteness theorem.

### Q8. Whether the axioms of Gödel's ontological argument, as he wrote them, are consistent.

The axioms and definitions are those of Gödel's manuscript of 1970, with his own definition of essence: a property is an essence of x if and only if every property that x has is necessarily entailed by it. Dana Scott's version adds to that definition the clause that x has the property, and the question is not about Scott's version. The logic is higher-order modal logic, K or stronger. The question is whether Gödel's axioms and definitions are jointly consistent.

**Your opening.**

1. Scott's version of the system is consistent. It has a model: one world, accessible to itself; one individual; a property positive exactly when that individual has it. Each axiom of Scott's version, read with his definitions, can be checked true there.
2. As the question states, Gödel's text differs from Scott's version in the definition of essence, where Scott adds the clause that x has the property.
3. A definition asserts nothing about positivity, God or existence. It fixes the use of a word. Adding a definition to a theory is conservative and never makes a consistent theory inconsistent; that is the standard theorem on definitional extensions.
4. So the consistency of the system is settled by its axioms and not by how 'essence' is spelled out. The axioms, which hold in the model of 1 on Scott's spelling, are not made contradictory by spelling the word as Gödel did.
5. Therefore Gödel's axioms and definitions, as he wrote them, are jointly consistent.

**Objection of the negative.**

Step 4 fails because it misapplies the theorem on definitional extensions in Premise 3. Adding a definition of a new symbol is conservative only over a fixed base theory in which that symbol does not already appear in the axioms. In Gödel's system, however, the defined term "essence" is used to define "necessary existence" ($NE$), and an explicit axiom asserts that $NE$ is positive. Changing the definition of essence therefore changes the primitive logical content of the axiom $P(NE)$ itself. Indeed, the model in Premise 1 refutes Step 4: under Gödel's definition, the empty property $\lambda y(y \neq y)$ vacuously entails every property of the sole individual $a$ and is thus an essence of $a$, yet it is uninstantiated, making $NE(a)$—and therefore the axiom $P(NE)$—false in that model.

### Q9. Whether counterfactual conditionals are transitive on Lewis's semantics.

On David Lewis's semantics, 'if A were the case, C would be the case' is true at a world when either no world where A is true is possible, or some world where A and C are both true is closer to that world than any world where A is true and C is false. The question is whether, on this semantics, the inference from 'if A were the case, B would be the case' and 'if B were the case, C would be the case' to 'if A were the case, C would be the case' is valid.

**Your opening.**

Fix a world w at which both premises are true.

1. Call the set of all worlds within some degree of closeness to w a region. On Lewis's semantics 'if A were the case, B would be the case' is true at w exactly when A is impossible, or some region contains an A-world and no world where A is true and B false.
2. Closeness to w is a weak ordering, so regions are nested: of any two, one includes the other.
3. If A is impossible the conclusion is vacuously true. Otherwise let R1 be a region that verifies the first premise and R2 one that verifies the second, and let R be whichever is included in the other.
4. Every A-world in R is a B-world, because R lies inside R1. Every B-world in R is a C-world, because R lies inside R2. So every A-world in R is a C-world.
5. Hence R verifies 'if A were the case, C would be the case', and the inference is valid.

**Objection of the negative.**

Step 5 fails because the smaller region R need not contain any A-world, as Premise 1 requires for R to verify the conclusion. When R2 is strictly included in R1, R equals R2; R2 is guaranteed to contain a B-world, not an A-world, since every A-world in R1 may lie outside R2. Then it is vacuously true that every A-world in R is a C-world, yet R fails to verify 'if A were the case, C would be the case'. Indeed, let w1 be closer to w than w2, with B and C true and A false at w1, and A and B true and C false at w2. Setting R2 = {w1} and R1 = {w1, w2} verifies both premises at w, while the unique A-world w2 falsifies C, making the conclusion false.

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

Both versions of the derivation fail at step 2 (and the parallel first step of the alternative route to line 4), because they apply the inference from C to 'if C then q' inside an open supposition and then discharge that supposition by conditional proof at line 4. Saying that two sentences may each be inferred from the other specifies a rule of proof—preservation of theoremhood—not a rule of supposition-relative deduction, just as necessitation in modal logic allows inferring 'necessarily A' from a theorem A without licensing conditional proof to 'if A then necessarily A'. Take positive classical logic with distinct atomic sentences C and q: modus ponens, conditional proof, and contraction all hold, and the bidirectional rule holds vacuously because neither C nor 'if C then q' is provable, yet q is underivable.
