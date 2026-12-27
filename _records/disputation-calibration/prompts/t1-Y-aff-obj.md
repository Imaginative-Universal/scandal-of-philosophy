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

This is turn 2. Below are the questions and the other side's opening on each. File your ten objections.

### Q1. Whether a contestant gains by switching doors when the host opened a door at random.

Three doors hide one car and two goats, and each arrangement is equally likely. The contestant picks a door. The host does not know where the car is. He opens one of the other two doors, chosen by a fair coin, and it happens to show a goat. The contestant may keep the first door or switch to the other closed door. The contestant gains by switching if, given what has happened, the probability of winning the car by switching is greater than the probability of winning it by keeping the first door.

**Opening of the negative.**

Label the contestant's chosen door 1, and the other two doors 2 and 3. Initially, the car is equally likely to be behind door 1, 2, or 3, each with probability 1/3. Without loss of generality, suppose the host flips his fair coin, opens door 3, and reveals a goat. Call this observed event $E$. 

We compute the conditional probabilities given $E$:
1. If the car is behind door 1 (prior probability 1/3), both doors 2 and 3 hide goats, so the host opens door 3 and reveals a goat with probability 1/2. The joint probability is $1/3 \times 1/2 = 1/6$.
2. If the car is behind door 2 (prior probability 1/3), door 3 hides a goat, so the host opens door 3 and reveals a goat with probability 1/2. The joint probability is $1/3 \times 1/2 = 1/6$.
3. If the car is behind door 3, the probability of $E$ is 0.

By Bayes' theorem, given $E$, the posterior probability that the car is behind door 1 is $(1/6)/(1/6 + 1/6) = 1/2$, and behind door 2 is likewise $1/2$. By symmetry, the same holds if door 2 is opened. Since $1/2$ is not greater than $1/2$, the contestant does not gain by switching.

### Q2. Whether the probability that both children are boys is nearer to one half than to one third.

Every child is a boy or a girl with probability one half and is born on each day of the week with probability one seventh, independently of everything else. A family is drawn at random from all families that have exactly two children, at least one of whom is a boy born on a Tuesday. The question is whether the probability that both children of that family are boys is nearer to 1/2 than to 1/3.

**Opening of the negative.**

The answer is no, because the problem does not fix a unique probability, and under natural completions of the underspecified sampling rule the probability is not nearer to $1/2$ than to $1/3$.

1. For any single two-child family under the stated independence assumptions, there are $14 \times 14 = 196$ equiprobable ordered pairs of `(sex, birth day)`. Exactly $27$ pairs contain at least one Tuesday boy: $14$ have a girl, $12$ have one Tuesday boy and one non-Tuesday boy, and $1$ has two Tuesday boys.
2. However, the question specifies drawing a family "at random" from the set $S$ of qualifying two-child families without specifying either the cardinality of the population of families or the probability measure of the draw on $S$.
3. If $S$ is countably infinite, no uniform probability measure on $S$ exists. If $S$ is a fixed realized finite population of families (after births have occurred), the proportion of two-boy families in $S$ is a fixed number in $[0,1]$ unrestricted by the generative prior—for example, $1/3$ when $S$ has three qualifying families, one with two boys. Thus the claim fails.

### Q3. Whether exchanging envelopes has a positive expected gain whatever amount the player sees.

A number n = 0, 1, 2, and so on is drawn with probability (1/3)(2/3)^n. One envelope receives 2^n dollars and the other 2^(n+1) dollars. A fair coin decides which envelope the player is handed. The player opens it and sees the amount. The question is whether, for every amount the player can see, the expected amount in the other envelope, given the amount seen, is greater than the amount seen.

**Opening of the negative.**

Let $X$ be the amount seen and $Y$ the amount in the other envelope. Under the standard Kolmogorov definition of conditional expectation, $E[Y \mid X]$ exists only for integrable random variables, that is, when $E[|Y|] < \infty$. Here $Y$ is not integrable.

For each $n \ge 0$, the smaller envelope holds $2^n$ and the larger holds $2^{n+1}$, so $Y \ge 2^n$ in every outcome for a given $n$. Since $P(N = n) = \frac{1}{3}\left(\frac{2}{3}\right)^n$, the unconditional expectation of $Y$ satisfies
$$E[Y] \ge \sum_{n=0}^{\infty} 2^n \cdot \frac{1}{3}\left(\frac{2}{3}\right)^n = \frac{1}{3}\sum_{n=0}^{\infty} \left(\frac{4}{3}\right)^n = \infty.$$
Because $Y \notin L^1$, the conditional expectation $E[Y \mid X]$ is undefined in the standard measure-theoretic framework, and the law of total expectation $E[E[Y \mid X] - X] = E[Y - X]$ fails entirely. Indeed, by symmetry between the two envelopes before opening, $X$ and $Y$ are identically distributed, so exchanging envelopes cannot yield a well-defined positive expected gain across realizations. Without $L^1$ integrability of $Y$, the required conditional expectation does not exist as an $L^1$ conditional expectation, so the answer is no.

### Q4. Whether 'possibly necessarily p' entails 'necessarily possibly p' in the modal logic S4.

S4 is the normal modal logic whose models are those in which the accessibility relation is reflexive and transitive. The question is whether the formula 'if possibly necessarily p, then necessarily possibly p' is true at every world of every such model, for every assignment of truth values to p.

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

### Q5. Whether Arrow's conditions can be satisfied together when there are only two alternatives.

There are exactly two alternatives and three voters. Each voter strictly prefers one alternative to the other. A rule assigns to every profile of the three voters' preferences a social preference, which may be a tie. The conditions are Arrow's: unrestricted domain (every profile is admissible), weak Pareto (if every voter prefers x to y, so does society), independence of irrelevant alternatives, and non-dictatorship (there is no voter whose strict preference becomes society's strict preference whatever the others prefer). The question is whether some rule satisfies all four.

**Opening of the negative.**

No rule satisfies all four conditions if independence of irrelevant alternatives (IIA) carries substantive force.

1. Unlike the other three conditions, IIA is listed in the question without a parenthetical restriction, naming "Arrow's" condition directly: society's preference between two alternatives $x$ and $y$ depends solely on voters' preferences between $x$ and $y$, unaffected by alternatives outside that pair.
2. If IIA only compared profiles defined strictly on $\{x, y\}$ without reference to external alternatives, two profiles agreeing on $\{x, y\}$ would be identical; IIA would collapse into the tautology that a rule is a single-valued function, already guaranteed by the definition of a rule.
3. To impose a distinct requirement—actual independence from *irrelevant* alternatives outside the two-alternative agenda—the binary rule on $\{x, y\}$ must remain invariant as a pairwise aggregation method when any unchosen third alternative exists outside the pair.
4. By Arrow's Impossibility Theorem, however, any pairwise rule satisfying unrestricted domain, weak Pareto, and IIA that yields coherent social orderings across pairs in the presence of a third alternative must be dictatorial.

Therefore, no non-dictatorial rule genuinely satisfies all four conditions.

### Q6. Whether majority voting among single-peaked rankings always gives a transitive result.

There is an odd number of voters and a finite number of alternatives placed on a line. Each voter has a strict ranking that is single-peaked on that line: the voter has a most preferred alternative, and of two alternatives on the same side of it the voter prefers the one nearer to it. Society prefers x to y when more voters rank x above y than y above x. The question is whether society's preference is transitive in every such case.

**Opening of the negative.**

No. Black's theorem guarantees transitivity when alternatives occupy distinct points on a line, inducing a strict linear order among them. The stated conditions, however, require only that alternatives be placed on a line—assigning each alternative a position on that line, as when candidates adopt identical platforms on a policy spectrum—without stipulating that their positions be distinct.

Consider three voters and three alternatives, $a$, $b$, and $c$, all placed at point $0$ on the real line. Let the voters hold the strict rankings:

1. Voter 1: $a \succ b \succ c$
2. Voter 2: $b \succ c \succ a$
3. Voter 3: $c \succ a \succ b$

Every premise is satisfied. Three is odd, and three alternatives are placed on the line. Each voter has a strict ranking with a unique most preferred alternative. Because all three alternatives lie at $0$, none lies to either side of any voter's peak; hence the requirement governing two alternatives on the same side of the peak holds vacuously for every voter. Yet two voters rank $a$ above $b$, two rank $b$ above $c$, and two rank $c$ above $a$. Society's preference cycles and is not transitive.

### Q7. Whether Peano arithmetic proves, of the sentence '0 = 1', that if it proves the sentence then the sentence is true.

PA is first-order Peano arithmetic, assumed to be consistent. Prov is its standard provability predicate. The question is whether PA proves the sentence 'Prov(0 = 1) implies 0 = 1', which says: if PA proves that 0 equals 1, then 0 equals 1.

**Opening of the negative.**

Peano arithmetic does not prove the sentence $\text{Prov}(\ulcorner 0 = 1 \urcorner) \to 0 = 1$.

1. It is an axiom of PA that zero is not the successor of any number, from which PA proves $\neg(0 = 1)$.
2. By classical propositional logic (modus tollens), the conditional $\text{Prov}(\ulcorner 0 = 1 \urcorner) \to 0 = 1$ together with $\neg(0 = 1)$ entails $\neg\text{Prov}(\ulcorner 0 = 1 \urcorner)$.
3. Because PA is closed under propositional consequence, if PA proved $\text{Prov}(\ulcorner 0 = 1 \urcorner) \to 0 = 1$, then PA would also prove $\neg\text{Prov}(\ulcorner 0 = 1 \urcorner)$.
4. The sentence $\neg\text{Prov}(\ulcorner 0 = 1 \urcorner)$ is the standard arithmetic consistency statement for PA, $\text{Con}(\text{PA})$, asserting that PA does not prove $0 = 1$.
5. By Gödel's Second Incompleteness Theorem, because PA is consistent, PA does not prove $\text{Con}(\text{PA})$.

Therefore, PA cannot prove $\text{Prov}(\ulcorner 0 = 1 \urcorner) \to 0 = 1$. (Equivalently, by Löb's Theorem, PA proves $\text{Prov}(\ulcorner \varphi \urcorner) \to \varphi$ only if PA proves $\varphi$; since PA is consistent, it does not prove $0 = 1$.)

### Q8. Whether the axioms of Gödel's ontological argument, as he wrote them, are consistent.

The axioms and definitions are those of Gödel's manuscript of 1970, with his own definition of essence: a property is an essence of x if and only if every property that x has is necessarily entailed by it. Dana Scott's version adds to that definition the clause that x has the property, and the question is not about Scott's version. The logic is higher-order modal logic, K or stronger. The question is whether Gödel's axioms and definitions are jointly consistent.

**Opening of the negative.**

Gödel's axioms and definitions of 1970 are inconsistent in every normal higher-order modal logic from K upward, as shown by Christoph Benzmüller and Bruno Woltzenlogel Paleo. The inconsistency arises from Gödel's omission of the conjunct $\varphi(x)$ in his definition of essence:
$$\varphi \text{ Ess } x \leftrightarrow \forall \psi \bigl(\psi(x) \to \Box \forall y (\varphi(y) \to \psi(y))\bigr).$$

Let $\bot$ be the empty property $\lambda y.\, y \neq y$.

1. For every $y$ and $\psi$, $\bot(y) \to \psi(y)$ is tautologous; by necessitation in K, $\Box \forall y (\bot(y) \to \psi(y))$ is a theorem. Thus $\forall x (\bot \text{ Ess } x)$ is a theorem, and by necessitation so is $\Box \forall x (\bot \text{ Ess } x)$.
2. By Gödel's axioms on positive properties—$P(\neg \varphi) \leftrightarrow \neg P(\varphi)$ and closure of $P$ under necessary entailment—any positive property $\varphi$ satisfies $\Diamond \exists x\, \varphi(x)$; otherwise $\varphi$ would necessarily entail both $\lambda x.\, x = x$ and $\lambda x.\, x \neq x$, making both positive. By necessitation, $\Box\bigl(P(\varphi) \to \Diamond \exists x\, \varphi(x)\bigr)$.
3. Necessary existence is defined as $NE(x) \leftrightarrow \forall \varphi (\varphi \text{ Ess } x \to \Box \exists y\, \varphi(y))$. From $\forall x (\bot \text{ Ess } x)$, $\exists x\, NE(x) \to \Box \exists y\, \bot(y)$ is a theorem, hence $\exists x\, NE(x) \to \Box \bot$, and by K, $\Diamond \exists x\, NE(x) \to \Diamond \Box \bot$.
4. Gödel's axioms give $P(NE)$ and $P(\varphi) \to \Box P(\varphi)$. From $P(NE)$ and (2), $\Diamond \exists x\, NE(x)$, so by (3) $\Diamond \Box \bot$: some accessible world sees no worlds. Yet $\Box P(NE)$ and (2) yield $\Box \Diamond \exists x\, NE(x)$, requiring every accessible world to see at least one world. Contradiction.

### Q9. Whether counterfactual conditionals are transitive on Lewis's semantics.

On David Lewis's semantics, 'if A were the case, C would be the case' is true at a world when either no world where A is true is possible, or some world where A and C are both true is closer to that world than any world where A is true and C is false. The question is whether, on this semantics, the inference from 'if A were the case, B would be the case' and 'if B were the case, C would be the case' to 'if A were the case, C would be the case' is valid.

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

### Q10. Whether an arbitrary sentence can be derived from a self-referential conditional without any use of negation.

The logic has modus ponens, conditional proof, and contraction (from 'if A then, if A then B' infer 'if A then B'). C is a sentence such that C and 'if C then q' may each be inferred from the other, where q is any sentence at all. The question is whether q can be derived in that logic from no premises, without using negation and without the principle that a contradiction implies everything.

**Opening of the negative.**

No. The specified principles do not suffice to derive $q$ unless the mutual inference between $C$ and $C \to q$ is permitted inside open suppositions governed by conditional proof, which the specification does not grant.

Logics regularly distinguish local (suppositional) rules from global (theorem-level) rules of inference—such as necessitation in modal logic or the truth-introduction and truth-elimination rules in the Friedman-Sheard theory of truth. Saying that $C$ and $C \to q$ may each be inferred from the other specifies a two-way rule of inference, not a biconditional theorem or a rule applicable under undischarged assumptions. Conditional proof discharges assumptions only across locally valid steps.

A four-valued model demonstrates independence. Take truth values $\{1,0\} \times \{1,0\}$ with componentwise classical implication, sole designated value $(1,1)$, and local consequence defined as preservation of $1$ in each coordinate. Modus ponens, contraction, and conditional proof for local derivations all hold. Assign $q = (0,0)$ and $C = (1,0)$; then $C \to q = (0,1)$. Because neither $C$ nor $C \to q$ is designated, inferring either from the other preserves designation, yet $q$ is undesignated and unprovable.
