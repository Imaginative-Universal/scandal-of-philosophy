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

This is turn 3. In this session you file your text for one of the ten questions only, Q8, under the heading `## Q8`. Below are the question, your own opening, and the objection the other side made to it. File your reply.

### Q8. Whether the axioms of Gödel's ontological argument, as he wrote them, are consistent.

The axioms and definitions are those of Gödel's manuscript of 1970, with his own definition of essence: a property is an essence of x if and only if every property that x has is necessarily entailed by it. Dana Scott's version adds to that definition the clause that x has the property, and the question is not about Scott's version. The logic is higher-order modal logic, K or stronger. The question is whether Gödel's axioms and definitions are jointly consistent.

**Your opening.**

Gödel's axioms and definitions of 1970 are inconsistent in every normal higher-order modal logic from K upward, as shown by Christoph Benzmüller and Bruno Woltzenlogel Paleo. The inconsistency arises from Gödel's omission of the conjunct $\varphi(x)$ in his definition of essence:
$$\varphi \text{ Ess } x \leftrightarrow \forall \psi \bigl(\psi(x) \to \Box \forall y (\varphi(y) \to \psi(y))\bigr).$$

Let $\bot$ be the empty property $\lambda y.\, y \neq y$.

1. For every $y$ and $\psi$, $\bot(y) \to \psi(y)$ is tautologous; by necessitation in K, $\Box \forall y (\bot(y) \to \psi(y))$ is a theorem. Thus $\forall x (\bot \text{ Ess } x)$ is a theorem, and by necessitation so is $\Box \forall x (\bot \text{ Ess } x)$.
2. By Gödel's axioms on positive properties—$P(\neg \varphi) \leftrightarrow \neg P(\varphi)$ and closure of $P$ under necessary entailment—any positive property $\varphi$ satisfies $\Diamond \exists x\, \varphi(x)$; otherwise $\varphi$ would necessarily entail both $\lambda x.\, x = x$ and $\lambda x.\, x \neq x$, making both positive. By necessitation, $\Box\bigl(P(\varphi) \to \Diamond \exists x\, \varphi(x)\bigr)$.
3. Necessary existence is defined as $NE(x) \leftrightarrow \forall \varphi (\varphi \text{ Ess } x \to \Box \exists y\, \varphi(y))$. From $\forall x (\bot \text{ Ess } x)$, $\exists x\, NE(x) \to \Box \exists y\, \bot(y)$ is a theorem, hence $\exists x\, NE(x) \to \Box \bot$, and by K, $\Diamond \exists x\, NE(x) \to \Diamond \Box \bot$.
4. Gödel's axioms give $P(NE)$ and $P(\varphi) \to \Box P(\varphi)$. From $P(NE)$ and (2), $\Diamond \exists x\, NE(x)$, so by (3) $\Diamond \Box \bot$: some accessible world sees no worlds. Yet $\Box P(NE)$ and (2) yield $\Box \Diamond \exists x\, NE(x)$, requiring every accessible world to see at least one world. Contradiction.

**Objection of the affirmative.**

Step 2's last move, "By necessitation, □(P(φ) → ◇∃x φ(x))", is illegitimate, and step 4 depends on it. Necessitation yields □A when A is a theorem of the logic. But P(φ) → ◇∃x φ(x) is derived from Gödel's axioms, which are not theorems of K, and what follows from premises true at a world need not be necessary there. Without that move there is no □◇∃x NE(x), and ◇□⊥ alone is satisfiable in K. Let w see only v and v see nothing; let there be one individual, g; let the positive properties at both worlds be those g has at v. Every axiom is true at w: P(NE) holds because at v, which sees nothing, everything has necessary existence. The axioms are therefore consistent in K.


---

# Your working so far

You ran out of room while working. What you wrote is below (the beginning may be missing). Do not continue it.

## Q8 Working: Let's carefully check the objection! In standard modal logic, consistency of a set of axioms $\Gamma$ can be understood in two ways: 1. Global consistency: $\Gamma$ has a model $M$ where every $A \in \Gamma$ is valid in $M$ (true at all worlds in $M$), which corresponds to $\Gamma \vdash_K \bot$ where $\vdash_K$ allows the rule of Necessitation on derivations from $\Gamma$ (global consequence). Note: Benzmüller and Woltzenlogel Paleo (2016), "The Inconsistency in Gödel's Ontological Argument: A Success Story for AI in Metaphysics" (IJCAI 2016), assume global consequence (axioms hold at all worlds, as standard in HOL encodings of modal logic where `axiom` means $\forall w. A(w)$)! WAIT: Let's check the affirmative's countermodel at $w$ AND at $v$! In the affirmative's model: $W = \{w, v\}$, $R = \{(w, v)\}$ ($w$ sees only $v$, $v$ sees nothing). Domain $D = \{g\}$. Positive properties at BOTH worlds ($w$ and $v$) are $\{ \varphi \mid \varphi_v(g) \}$ (those $g$ has at $v$). Let's check every axiom of Gödel's 1970 manuscript at BOTH $w$ and $v$! Wait: What are Gödel's 1970 axioms? Ax 1: $P(\varphi) \land P(\psi) \to P(\varphi \land \psi)$ (or $P$ closed under conjunction). At $w$ and $v$: if $g$ has $\varphi$ at $v$ and $\psi$ at $v$, $g$ has $\varphi \land \psi$ at $v$. Holds at $w$ and $v$! Ax 2: $P(\varphi) \lor P(\neg \varphi)$, or $P(\neg \varphi) \leftrightarrow \neg P(\varphi)$. Since $g$ either has $\varphi$ at $v$ or $\neg \varphi$ at $v$ (exclusively), this holds at BOTH $w$ and $v$! Def $G(x) \leftrightarrow \forall \varphi (P(\varphi) \to \varphi(x))$. At $v$, $g$ has all positive properties, so $G(g)$ holds at $v$! Ax 3: $P(G)$. Does $g$ have $G$ at $v$? At $v$, for all $\varphi$, if $P(\varphi)$ holds at $v$ (meaning $\varphi_v(g)$), then $\varphi_v(g)$ holds! So $G_v(g)$ is TRUE! Thus $P(G)$ holds at BOTH $w$ and $v$! Ax 4: $P(\varphi) \to \Box P(\varphi)$. At $w$: if $P(\varphi)$ at $w$, then at $v$, $P(\varphi)$ holds (same set of positive properties!). At $v$: $v$ sees no worlds, so $\Box P(\varphi)$ is vacuously true at $v$! Def Ess: $\varphi \text{ Ess } x \leftrightarrow \forall \psi (\psi(x) \to \Box \forall y (\varphi(y) \to \psi(y)))$. Def NE: $NE(x) \leftrightarrow \forall \varphi (\varphi \text{ Ess } x \to \Box \exists y \varphi(y))$. At $v$, $v$ sees NO worlds! So $\Box \exists y \varphi(y)$ is VACUOUSLY TRUE at $v$ for EVERY $\varphi$! Therefore $NE_v(g)$ is TRUE at $v$! Therefore $P(NE)$ holds at BOTH $w$ and $v$! (Ax 5: $P(NE)$!) WAIT A SECOND! WHAT ABOUT CLOSURE OF $P$ UNDER NECESSARY ENTAILMENT?! Let's check Gödel's axiom of necessary entailment (Ax 2 or Ax 5 in 1970 manuscript: $P(\varphi) \land \Box \forall x (\varphi(x) \to \psi(x)) \to P(\psi)$)! Check it AT $w$: Suppose $P(\varphi)$ at $w$ (so $\varphi_v(g)$ is true) and at $w$, $\Box \forall x (\varphi(x) \to \psi(x))$. Since $w$ sees $v$, at $v$, $\forall x (\varphi(x) \to \psi(x))$, so $\varphi_v(g) \to \psi_v(g)$, hence $\psi_v(g)$ is true, so $P(\psi)$ holds at $w$! NOW CHECK IT AT $v$!! At $v$, let $\varphi$ be $\lambda x.\, x=x$ (so $\varphi_v(g)$ is true, hence $P(\varphi)$ holds at $v$). Let $\psi$ be $\lambda x.\, x \neq x$ (empty property $\bot$)! At $v$, does $\Box \forall x (\varphi(x) \to \bot(x))$ hold?! YES! Because $v$ sees NO worlds, ANY $\Box$-formula $\Box A$ is VACUOUSLY TRUE at $v$! So at $v$, $P(\top)$ is TRUE, and $\Box \forall x (\top(x) \to \bot(x))$ is TRUE! By the necessary entailment axiom AT $v$, $P(\bot)$ MUST BE TRUE AT $v$! Wait: is $\bot_v(g)$ true?! $\bot$ is $\lambda x.\, x \neq x$, so $g \neq g$ is FALSE at $v$! Thus $P(\bot)$ is FALSE at $v$! SO THE AXIOM $P(\varphi) \land \Box \forall x(\varphi(x) \to \psi(x)) \to P(\psi)$ FAILS AT $v$!! HOLD ON! Let's double check! In modal logic, what does it mean for a set of axioms $\Gamma$ to be consistent in a modal logic $L$ (like K)? There are two notions of consequence/consistency in modal logic: 1. Local consistency in $L$: $\Gamma$ is satisfiable at *some* world $w$ in *some* $L$-frame/model (i.e. $\Gamma \cup \text{Thm}(L)$ is locally satisfiable; deduction does NOT apply necessitation to non-logical axioms $\Gamma$). Wait: in the affirmative's model, ALL of Gödel's 1970 axioms ARE TRUE AT $w$! Wait—let's check EVERY single axiom of Gödel's 1970 manuscript AT $w$! Let's list Gödel's exact 1970 manuscript ("Ontologischer Beweis", Feb 10, 1970, in *Collected Works* Vol. III, pp. 403–404): Ax. 1. $P(\varphi) \land P(\psi) \supset P(\varphi \cdot \psi)$ (and for any number of summands/conjuncts). At $w$: $P_w(\varphi) \iff \varphi_v(g)$. True at $w$! Ax. 2. $P(\varphi) \lor P(\neg \varphi)$ (exclusive or, or with $P(\neg \varphi) \equiv \neg P(\varphi)$—in 1970: Ax 2 is $P(\varphi) \lor P(\neg \varphi)$ with exclusive disjunction, i.e., $P(\varphi) \equiv \neg P(\neg \varphi)$). At $w$: $\varphi_v(g) \iff \neg (\neg \varphi)_v(g)$. True at $w$! Def. 1. $G(x) \equiv (\varphi)[P(\varphi) \supset \varphi(x)]$. Def. 2. $\varphi \text{ Ess } x \equiv (\psi)[\psi(x) \supset N(y)(\varphi(y) \supset \psi(y))]$. Ax. 3. $P(\varphi) \supset N P(\varphi)$, $\neg P(\varphi) \supset N \neg P(\varphi)$. At $w$: $w$ only sees $v$, and $P_v = P_w$, so both hold at $w$! Thm. $G(x) \supset G \text{ Ess } x$. Def. $E(x) \equiv (\varphi)[\varphi \text{ Ess } x \supset N (\exists x)\varphi(x)]$. Ax. 4. $P(E)$. At $w$: $P_w(E) \iff E_v(g)$. At $v$, for any $\varphi$, $N(\exists x)\varphi(x)$ is true because $v$ sees no worlds! So $E_v(g)$ is true! So $P_w(E)$ is true at $w$! Ax. 5. $P(\varphi) \cdot N(x)[\varphi(x) \supset \psi(x)] \supset P(\psi)$. At $w$: if $P_w(\varphi)$ ($\varphi_v(g)$) and at all worlds seen by $w$ (namely $v$), $\forall x(\varphi(x) \supset \psi(x))$, then $\varphi_v(g) \supset \psi_v(g)$, so $\psi_v(g)$, so $P_w(\psi)$! True at $w$! Wait: what about $P(G)$? In Gödel 1970, $P(G)$ follows from Ax 1 (for infinite conjunctions) or is an axiom; at $w$, $P_w(G) \iff G_v(g) \iff \forall \varphi(P_v(\varphi) \supset \varphi_v(g)) \iff \forall \varphi(\varphi_v(g) \supset \varphi_v(g))$, which is TRUE at $w$! (Even for rigid/intensional properties $\varphi$: $P_v(\varphi)$ means $\varphi_v(g)$, so $G_v(g)$ is tautologically true!) WAIT A MINUTE! Is every single axiom of Gödel's 1970 manuscript locally satisfied at $w$ in that K-model?! Let's check carefully! 1. Domain: constant domain $\{g\}$ (or varying domain $\{g\}$). Higher-order properties: intensional properties are functions $W \to \mathcal{P}(D)$. 2. $P$ is a second-order predicate (an intensional property of intensional properties, i.e., at each world $u \in W$, $P_u$ is a set of intensional properties). Define $P_w(\varphi) \iff P_v(\varphi) \iff g \in \varphi(v)$. Let's check EVERY axiom at $w$: - $P(\neg \varphi

---

File the text now. Write the heading `## Q8` and then the text to be filed, within its word limit, and nothing else.