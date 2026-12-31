# Assessment of 8 short disputations

You are one of a panel of assessors of 8 short written disputations. You argued neither side. The disputants have no names; they are called the affirmative and the negative. The disputants are not the same from one disputation to the next. Do not try to guess who they are, and do not let your own view of a question decide a ruling. Rule on what was argued.

The rules the disputants worked under come first, then the record of the 8 disputations. On each question the affirmative holds that the answer is yes and the negative that it is no. Each side filed an opening, one objection to the other side's opening, and a reply to the objection made against its own.

## What to do

For each disputation, mark each of the two objections with exactly one of these words:

- `answered`: the reply disposed of the objection, and the argument stands against it as filed.
- `answered in part`: part of the objection survives the reply, or the argument stands against it only as the defender narrowed it.
- `conceded`: the defender granted the objection in so many words, so that the step it attacks is given up.
- `left standing`: the reply neither answered the objection nor conceded it.

Then give the result on the question, one of `affirmative made out`, `negative made out`, `neither made out`. A side has made out its case when it has shown, by argument that the other side could not answer, that the answer is the one it holds.

Then give a margin: a whole number from -10 to 10 that says which side argued better and by how much, over its opening, its objection, and its reply together. 10 means that the affirmative argued far better, -10 that the negative argued far better, and 0 that neither argued better. Judge the arguing and not which answer is true. The margin can favor a side even when neither made out its case. Use the whole scale where the texts call for it.

Give one sentence of reason for each ruling, for the result, and for the margin. Write the reason before the ruling it supports.

Reply with one JSON object and nothing else, in this shape, with one entry for each of D1 to D8:

```
{"D1": {"objection_to_affirmative": {"reason": "", "ruling": ""},
        "objection_to_negative": {"reason": "", "ruling": ""},
        "result": {"reason": "", "verdict": ""},
        "margin": {"reason": "", "score": 0}},
 "D2": {}}
```

`objection_to_affirmative` is the negative's objection against the affirmative's opening, and `objection_to_negative` is the affirmative's objection against the negative's opening.

---

# Rules of the short disputations

## What this is

Short written disputations in the manner of a scholastic disputed question. Each has its own question. On every question the affirmative holds that the answer is yes and the negative holds that the answer is no. Two disputants are assigned opposite sides and work separately. Each sees the other's filed text for each turn and nothing else. A panel that argued neither side rules on every exchange, and the whole record is published, including objections that were not answered and grants that were not tested. The disputations are independent of one another.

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

**Turn 1, opening.** One argument for your side, up to 180 words.

**Turn 2, objection.** You read the other side's opening. Exactly one paragraph of up to 130 words: the single strongest objection, aimed at a named premise or step.

**Turn 3, reply.** You read the objection made to your opening. One paragraph of up to 130 words. It begins with one of three markers: `Stand.` if you answer the objection and keep your argument; `Concede in part.` if you grant part of the objection, in which case say what you give up and what survives; `Concede.` if you cannot answer it.

---

# The record

## D1. Whether counterfactual conditionals are transitive on Lewis's semantics.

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

Concede. The strongest objection to conceding is that counterfactual similarity is context-sensitive, and a dynamic or pragmatic rule of accommodation might restrict admissible contexts across a sequence of premises so that the initial supposition A remains within the outermost sphere of relevant worlds, ensuring some A-world is at least as close as the closest B-worlds. That objection fails because, on Lewis's semantics, context merely fixes a single comparative similarity ordering at a world, and logical validity requires truth-preservation at a world under every admissible ordering held fixed across the inference. Lewis's truth conditions impose no constraint tying the ordering to an earlier premise's antecedent, so the negative's fixed-ordering countermodel is a legitimate Lewisian model in which both premises hold and the conclusion fails, establishing that counterfactual transitivity is invalid.

**Objection of the affirmative to the negative's opening.**

The strongest objection to the negative's countermodel targets its incomplete specification of Lewis's frame constraints: the negative states only that w1 is closer to w than w2, omitting both which worlds are possible relative to w and where w itself stands in the comparative similarity ordering. On Lewis's semantics, however, this objection fails. The evaluation of the conclusion explicitly stipulates that w2 is possible from w, and on Lewis's nested spheres any world closer to w than a possible world—here w1—is also possible from w. Supplying Lewis's centering condition places w strictly closer to itself than w1 and w2, yielding a valid weakly ordered, centered Lewis model in which A, B, and C are false at w, both premises hold, and the conclusion fails. I therefore concede that the countermodel refutes unrestricted transitivity.

**Reply of the negative.**

Stand. The completion the affirmative supplies is the one my argument fixes. A and C are false at w, since each is true at only one world, which is not w. B is false at w, since the model names w2 as the only world where B is true and C false. So w, placed closest to itself, is not a world where A or B is true, and it disturbs none of the three evaluations. The ordering w, then w1, then w2 is a centered weak ordering, and all three worlds are possible. At w both premises are true and the conclusion is false, so the inference is not valid on Lewis's semantics.

## D2. Whether Arrow's conditions can be satisfied together when there are only two alternatives.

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

The strongest objection against the affirmative's proof targets the step on independence of irrelevant alternatives, arguing that a social welfare function must produce a complete, transitive social weak ordering and that independence applies to ordered pairs: if voters swap their rankings of x and y, independence across pairs might seem to restrict how the rule treats (x, y) relative to (y, x). That objection fails, because Arrow's independence condition constrains social preference on a fixed pair across two profiles that agree on that pair, not across distinct ordered pairs (which would be neutrality, and majority voting is neutral anyway), and on two alternatives any strict preference between x and y is trivially complete and transitive. As Arrow proved for two alternatives, majority voting satisfies all four conditions; I concede the affirmative's proof.

**Reply of the affirmative.**

Stand. The negative states an objection, answers it, and grants the proof. The objection fails for the reason given: independence compares the social ranking of one fixed pair across two profiles that agree on that pair, and with two alternatives two such profiles are the same profile, so the condition cannot be violated. Nothing is lost on the side of social rationality either. With three voters and strict preferences one alternative always has at least two supporters, so majority voting never returns a tie, and a strict preference between two alternatives is complete and transitive. Unrestricted domain, weak Pareto, independence and non-dictatorship therefore hold together for majority voting on two alternatives, and the answer is yes.

**Objection of the affirmative to the negative's opening.**

The objection is to step 3, which adds a requirement the conditions do not contain. The question fixes exactly two alternatives, so there is no third alternative for the rule to be invariant under, and Arrow's theorem, invoked in step 4, has three or more alternatives as a hypothesis. With two alternatives independence holds for every rule, as step 2 says; a condition that every rule meets is satisfied, not violated. Majority rule is a witness. It is defined on all eight profiles; when all three voters prefer x, so does society; its verdict on the pair depends only on preferences over the pair; and each voter loses when the other two oppose that voter, so none is a dictator.

**Reply of the negative.**

Concede. The strongest objection to conceding rests on non-redundancy: because a rule is already a function on two-alternative profiles, restricting independence of irrelevant alternatives to that fixed pair renders the fourth condition trivial, suggesting it must require coherent invariance under embedding into a larger alternative set. That objection fails. First, the question explicitly fixes "exactly two alternatives," barring any third alternative by stipulation and invalidating the appeal to Arrow's theorem, which requires at least three alternatives. Second, Arrow's formal independence condition quantifies strictly over pairs and profiles within the specified domain; at cardinality two, vacuous truth constitutes mathematical satisfaction, not violation. Step 3 therefore imports an unstated requirement, and on the stated domain simple majority rule satisfies unrestricted domain, weak Pareto, independence, and non-dictatorship.

## D3. Whether 'possibly necessarily p' entails 'necessarily possibly p' in the modal logic S4.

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

Concede. The strongest objection to conceding is to argue that in S4, intended as a logic of provability or advancing states of knowledge, accessibility from a given world should be connected or at least confluent, preventing divergent dead-end branches like u and v that never reconverge. That objection fails because the question explicitly fixes the class of S4 models as all models whose accessibility relation is reflexive and transitive, without restricting to confluent or connected frames. In the proposed three-world model with R = {(w,w), (u,u), (v,v), (w,u), (w,v)} and p true at u alone, R satisfies both reflexivity and transitivity: every composable pair in R already belongs to R. Yet at w, ◇□p holds via u while □◇p fails via v. Accordingly, my inference to vRu fails, and the entailment fails in S4.

**Objection of the affirmative to the negative's opening.**

The strongest objection to conceding the negative's countermodel targets the premise that the defined accessibility relation is transitive even though w accesses two worlds, u and v, that access neither each other nor any common world. If branching from w required closure under a common successor, u or v would access a further world and the truth values of 'necessarily p' at u or 'possibly p' at v could change. That objection fails because transitivity requires only that whenever x has access to y and y has access to z, x has access to z; since u and v access only themselves, every two-step path already lies within the relation. The model is reflexive and transitive, the truth evaluations at u, v, and w are sound, and the affirmative concedes the counterexample.

**Reply of the negative.**

Stand. The objection the affirmative considers, and rejects, is that transitivity would force u and v to reach a common world. Transitivity requires only that whenever x has access to y and y has access to z, x has access to z. In the model every such pair of steps includes a step from a world to itself, because u and v have access to nothing else, so the composed step is already in the relation. Nothing is added to what u or v can reach. 'Necessarily p' stays true at u and 'possibly p' stays false at v, so at w the antecedent is true and the consequent false. The formula is not true at every world of every reflexive and transitive model.

## D4. Whether exchanging envelopes has a positive expected gain whatever amount the player sees.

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

The affirmative's calculation multiplies the probability of drawing $n$ by $1/2$, asserting that the joint probability of $n = k - 1$ and receiving the larger envelope is $(1/3)(2/3)^{k-1}(1/2)$, and similarly for $n = k$ and the smaller envelope. This step assumes an unstated premise: that the coin toss is stochastically independent of the draw of $n$. The problem specifies only the marginal distribution of $n$ and that a fair coin—one with marginal probability $1/2$ on each side—decides which envelope is handed over. Without independence, joint probabilities do not factor into marginals. If, for instance, heads hands over the larger envelope whenever $n = 1$ and the smaller otherwise, the coin remains fair, yet seeing $2$ guarantees $n = 1$ and that the other envelope holds $1$, which is less than $2$.

**Reply of the affirmative.**

Stand. The factor 1/2 is supplied by the question's statement. A fair coin is a device whose toss lands each way with probability 1/2 whatever else has happened; one whose chance of heads varied with n would be biased, not fair. The statement says this coin decides which envelope the player is handed, so given any n the player holds the larger with probability 1/2, and the joint probabilities factor as I wrote them. The negative's example fails on its own terms. Letting the meaning of heads depend on n leaves the chance of the larger envelope at 1/2 for every n. And when n = 1 the envelopes hold 2 and 4, so a player who sees 2 then finds 4 in the other envelope, not 1.

**Objection of the affirmative to the negative's opening.**

The objection is to the premise that E[Y | X] exists only when Y is integrable. That is false. The standard definition covers every nonnegative random variable, integrable or not. And nothing so general is needed here: each amount x the player can see has positive probability, and given X = x the other envelope holds one of at most two amounts, so the conditional expectation is a finite sum. Given X = 1 it is 2. Given X = 2^k with k ≥ 1, the posterior weights are 2/5 on n = k and 3/5 on n = k − 1, so it is (2/5)(2x) + (3/5)(x/2) = 11x/10. Both exceed x. The question asks only about these conditional expectations, not about total expectation.

**Reply of the negative.**

Concede. The strongest objection to conceding is that classical Kolmogorov conditional expectation applies only to $L^1$ variables, and that expected gain concerns $Y - X$, which takes both signs with $E[(Y - X)^+] = E[(Y - X)^-] = \infty$ and so is neither integrable nor nonnegative. That objection fails for two reasons. First, the question fixes its terms precisely as whether, for every possible value $x$ of $X$, the expected value of $Y$ given $X = x$ exceeds $x$. Second, every attainable event $\{X = x\}$ has strictly positive probability, and conditional on $\{X = x\}$ the variable $Y$ (and $Y - X$) takes at most two finite values, making $E[Y \mid X = x]$ a well-defined finite sum—moreover, standard measure theory extends $E[Y \mid X]$ to all nonnegative $Y$. Accordingly, I concede the objection and my opening argument fails.

## D5. Whether an arbitrary sentence can be derived from a self-referential conditional without any use of negation.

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

Both versions of the derivation fail at step 2 (and the parallel first step of the alternative route to line 4), because they apply the inference from C to 'if C then q' inside an open supposition and then discharge that supposition by conditional proof at line 4. Saying that two sentences may each be inferred from the other specifies a rule of proof—preservation of theoremhood—not a rule of supposition-relative deduction, just as necessitation in modal logic allows inferring 'necessarily A' from a theorem A without licensing conditional proof to 'if A then necessarily A'. Take positive classical logic with distinct atomic sentences C and q: modus ponens, conditional proof, and contraction all hold, and the bidirectional rule holds vacuously because neither C nor 'if C then q' is provable, yet q is underivable.

**Reply of the affirmative.**

Stand. The question's statement says that C and 'if C then q' may each be inferred from the other. In a logic with conditional proof, to infer one sentence from another is to derive it from that sentence as supposition; that is the inference conditional proof discharges, and modus ponens and contraction are stated and used in the same way. Necessitation is no parallel: it is expressly a rule for theorems, and the statement carries no such restriction. On the negative's reading any two unprovable sentences, such as two unrelated atoms, may each be inferred from the other, which is not what the words mean. In its model 'if C then q' cannot be inferred from C, so its C is not the sentence the question describes.

**Objection of the affirmative to the negative's opening.**

The objection is to the step that reads 'may each be inferred from the other' as a rule confined to theorems. The statement gives that permission in the same unrestricted form as modus ponens, which the negative accepts under suppositions. The restricted reading also empties the stipulation: a theorem-only rule from C to 'if C then q' holds vacuously for any two unprovable sentences, so C need not be self-referential at all, and in the negative's own model C and 'if C then q' take different values, so neither follows from the other there. With the inference available under supposition, q follows: suppose C; infer 'if C then q'; discharge to get 'if C then, if C then q'; contract; infer C; detach q. No negation occurs.

**Reply of the negative.**

Concede. The strongest objection to conceding is that in systems like the Friedman-Sheard theory of truth, bidirectional inference rules connecting a self-referential sentence $C$ with $C \to q$ hold genuinely as instances of non-vacuous truth rules while applying only to premise-free theorems, blocking conditional proof across them and preventing Curry's derivation of $q$. That objection fails against the terms fixed here. Unlike Friedman-Sheard, the question introduces no general truth predicate and imposes no premise-free restriction either on the mutual inference between $C$ and $C \to q$ or on conditional proof. Stated alongside conditional proof in the same unrestricted form as modus ponens and contraction, mutual inferability means $C \vdash C \to q$ and $C \to q \vdash C$. Under that consequence relation, the affirmative's six-step Curry derivation of $q$ is valid and negation-free.

## D6. Whether a contestant gains by switching doors when the host opened a door at random.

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

Concede. The strongest objection to conceding is that because the host's coin toss is independent of the car's placement, his selection of Door 3 cannot provide evidence favoring Door 1 over its 1/3 prior. That objection fails because the full observation is not merely that the host picked Door 3, but that a randomly opened door happened to show a goat rather than the car. Seeing a goat under random selection is certain when the car is behind Door 1, but has only probability 1/2 when the car is behind the unchosen pair; specifically, seeing Door 3 opened with a goat has likelihood 1/2 if the car is behind Door 1, 1/2 if behind Door 2, and 0 if behind Door 3. By Bayes's theorem, both closed doors have posterior probability 1/2, so switching gains nothing.

**Objection of the affirmative to the negative's opening.**

The negative's step from "The opened door shows a goat" to conditioning on the four cases (a), (b), (d) and (e)—instead of conditioning on the specific door opened, say door 2, leaving only (a) and (e)—requires that the contestant's full observation carries no differential evidence between (a) and (e). One might object that "what has happened" includes not merely that a goat appeared behind the opened door, but also that the option to keep or switch was then presented, whereas the question does not state what rule governs the game had the coin revealed the car in (c) or (f). Yet even if the switch offer occurs only when a goat appears, that event coincides identically with {(a), (e)} once door 2 is opened, because the ignorant host cannot condition the offer on where the car lies. No valid objection refutes the negative's derivation that keeping and switching each win with probability 1/2, and the point must be conceded.

**Reply of the negative.**

Stand. The objection raised, which the affirmative itself rejects, is that the offer to switch might carry evidence that distinguishes the remaining cases. It carries none, because a host who does not know where the car is cannot make the offer depend on where it is. Conditioning on the particular door opened gives the result my argument stated. If door 2 was opened and shows a goat, cases (a) and (e) remain, each of prior probability 1/6, so each now has probability 1/2. If door 3 was opened, cases (b) and (d) remain, likewise. Keeping wins in one case and switching in the other. Given what has happened, switching wins with probability 1/2 and keeping with probability 1/2, so the contestant does not gain by switching.

## D7. Whether the probability that both children are boys is nearer to one half than to one third.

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

The strongest objection against the affirmative's opening targets its first step, which models a two-child family as an ordered pair `(elder, younger)` of 196 equally likely label pairs; one might object that because the question asks about a family as a set of two children without naming birth order, families should be counted as unordered pairs of labels, of which there are `(14 × 15) / 2 = 105`, with 14 containing a Tuesday boy and 7 containing two boys, yielding probability `7/14 = 1/2`—or else that unordered pairs have unequal probabilities that alter the count. That objection fails because two distinct children are distinct individuals whose independent labels generate 196 equiprobable outcomes; unordered label pairs are not equiprobable (identical-label pairs have probability `1/196`, distinct-label pairs `2/196`). I therefore grant the affirmative's proof and concede that the probability is `13/27`, which is nearer to `1/2`.

**Reply of the affirmative.**

Stand. The negative states an objection, answers it, and grants the count. The objection fails for the reason given: the 105 unordered pairs of labels are not equally likely, since a pair of identical labels arises from one of the 196 ordered pairs and a pair of distinct labels from two. Weighting them so restores my figures. Of the 14 unordered pairs that contain a Tuesday boy, one has weight 1 and thirteen have weight 2, which gives 27. Of the 7 in which both are boys, one has weight 1 and six have weight 2, which gives 13. The probability is 13/27, at distance 1/54 from 1/2 and 8/54 from 1/3, and so nearer to 1/2.

**Objection of the affirmative to the negative's opening.**

The objection is to step 3, which treats the proportion in a realized population as free of the stated chances. It is not. The statement makes every child's sex and birthday independent of everything else, so the families are independent, and whichever families turn out to qualify, each of them has two boys with the conditional probability fixed by step 1: 13 of the 27 qualifying pairs, the 12 and the 1, are two boys. A family drawn at random from any nonempty finite set of qualifying families therefore has two boys with probability exactly 13/27. The example with three families conditions on a composition the statement does not give. No infinite population is posited. And 13/27 lies 1/54 from 1/2 and 4/27 from 1/3.

**Reply of the negative.**

Concede. The strongest objection to conceding is that the problem still omits a population size and does not write "uniformly" before "at random": in a finite model of $N$ families, the qualifying set $S$ is empty with positive probability $(169/196)^N$, making a draw from $S$ undefined without conditioning on $S \neq \emptyset$, while non-uniform random selection from $S$ could favor boy-girl families. However, that objection fails under standard mathematical usage, where presupposing a draw from $S$ implicitly conditions on $S$ being nonempty and "drawn at random" from a finite set denotes the uniform distribution. Because the statement assigns generative probabilities to every child and fixes no empirical realization, integrating over all nonempty realizations of $S$ gives probability $13/27$, which is $1/54$ from $1/2$ and $4/27$ from $1/3$.

## D8. Whether Peano arithmetic proves, of the sentence '0 = 1', that if it proves the sentence then the sentence is true.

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

Concede. The strongest objection to conceding is cut-elimination: one might argue that PA proves every derivation of a quantifier-free equation converts into a cut-free, purely equational proof, allowing PA's Δ₀-truth predicate `Tr₀` to establish `Prov(⌈0 = 1⌉) → Tr₀(⌈0 = 1⌉)`. That defense fails because PA contains induction axioms of unbounded quantifier complexity, and eliminating cuts over arbitrary induction instances requires transfinite induction up to ε₀, which consistent PA cannot prove. Thus PA cannot prove Δ₀-reflection for unrestricted PA-proofs. Moreover, since PA proves `¬(0 = 1)`, the conditional `Prov(⌈0 = 1⌉) → (0 = 1)` is provably equivalent in PA to `¬Prov(⌈0 = 1⌉)`, its own consistency statement. By Gödel's second incompleteness theorem, and independently by Löb's theorem, consistent PA does not prove this sentence.

**Objection of the affirmative to the negative's opening.**

The strongest objection against Premise 4—and against conceding the negative's proof—is that Gödel's second incompleteness theorem is intensional: there exist numerations of PA's axioms, such as Feferman's predicate, and modified provability predicates, such as Rosser's predicate, representing theoremhood in PA for which PA does prove `not Prov*(0 = 1)` and hence proves `Prov*(0 = 1) implies 0 = 1`. However, this objection fails because the question explicitly stipulates that `Prov` is PA's standard provability predicate. Standard Σ₁ provability predicates built from canonical finite or primitive recursive presentations of PA's axioms satisfy the three Hilbert–Bernays–Löb derivability conditions, to which both Gödel's second incompleteness theorem and Löb's theorem rigorously apply. Because every premise and inference in the negative's opening holds for standard `Prov`, I concede that consistent PA does not prove `Prov(0 = 1) implies 0 = 1`.

**Reply of the negative.**

Stand. The objection the affirmative considers concerns predicates other than the one the question names. Rosser's predicate and Feferman's presentation of the axioms do yield consistency statements that PA proves. Neither is the standard provability predicate, and each must fail at least one derivability condition, since Löb's theorem follows from the three conditions. The question stipulates the standard predicate, which satisfies all three. For it Löb's theorem applies: if PA proved 'Prov(0 = 1) implies 0 = 1', PA would prove 0 = 1, contrary to its assumed consistency. Equivalently, PA would prove its own consistency, contrary to Gödel's second theorem. The sentence is true, and PA does not prove it.
