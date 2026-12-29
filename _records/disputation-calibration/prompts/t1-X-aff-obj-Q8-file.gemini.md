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

This is turn 2. In this session you file your text for one of the ten questions only, Q8, under the heading `## Q8`. Below are the question and the other side's opening. File your objection.

### Q8. Whether the axioms of Gödel's ontological argument, as he wrote them, are consistent.

The axioms and definitions are those of Gödel's manuscript of 1970, with his own definition of essence: a property is an essence of x if and only if every property that x has is necessarily entailed by it. Dana Scott's version adds to that definition the clause that x has the property, and the question is not about Scott's version. The logic is higher-order modal logic, K or stronger. The question is whether Gödel's axioms and definitions are jointly consistent.

**Opening of the negative.**

The axioms yield a contradiction in K, as Benzmüller and Woltzenlogel Paleo showed.

1. On Gödel's definition the empty property (being non-self-identical) is an essence of every x: since nothing can have it, it necessarily entails every property.
2. By definition, x exists necessarily when every essence of x is necessarily exemplified. By 1, where something exists necessarily, the empty property is necessarily exemplified. That is true only at a world with access to no world.
3. Every positive property is possibly exemplified. Otherwise it would necessarily entail its own negation, which would be positive, by the axiom that whatever a positive property necessarily entails is positive. But by axiom a property and its negation are not both positive.
4. Necessary existence is positive, by axiom. By 3, at some accessible world u something exists necessarily; by 2, u has access to no world.
5. Axioms are subject to necessitation, so they hold at u. By 3, then, u has access to a world where something exists necessarily. That contradicts 4.

Scott's added clause blocks step 1.


---

# Your working so far

You ran out of room while working. What you wrote is below (the beginning may be missing). Do not continue it.

## Q8 Working: Let's check Gödel's 1970 manuscript ("Ontological Proof", Feb 10, 1970, in *Collected Works*, Vol. III, pp. 403–404) and Benzmüller & Woltzenlogel Paleo (2016), "The Inconsistency in Gödel's Ontological Argument: A Success Story for AI in Metaphysics" (IJCAI 2016). Wait: is Benzmüller & Woltzenlogel Paleo's inconsistency proof valid in K? Let's check every step of the negative's proof! Step 1: $\phi \text{ Ess } x \leftrightarrow \forall \psi (\psi(x) \to \Box \forall y (\phi(y) \to \psi(y)))$. Let $\phi$ be $\lambda y. y \neq y$. At any world, for any $y$, $y = y$ (assuming standard identity). Thus $\Box \forall y (y \neq y \to \psi(y))$ holds at every world! So $\phi \text{ Ess } x$ holds for every $x$ at every world. Wait: does higher-order logic have $\lambda$-abstraction for $y \neq y$, or does even a positive property's negation work? Wait: by axiom, if $P(\psi)$, then $\neg P(\neg \psi)$, wait—is $\lambda y. y \neq y$ a property in HOL? What if comprehension is restricted, or what about varying vs constant domain? Wait: let's check Step 3 and Step 4 and Step 5! In Gödel's 1970 manuscript: What are Gödel's axioms in the 1970 manuscript? Let's recall Gödel's actual 1970 manuscript axioms! Ax 1. $P(\phi) \land P(\psi) \to P(\phi \cdot \psi)$ (or arbitrary conjunction). Ax 2. $P(\phi) \lor P(\neg \phi)$ (Wait: in 1970 manuscript, Ax 2 is $P(\phi) \underline{\lor} P(\neg \phi)$, exclusive or!). Ax 3. $P(\phi) \to \neg P(\neg \phi)$? Wait: exclusive or has both directions. What about "whatever a positive property necessarily entails is positive"? WAIT A SECOND! In Gödel's 1970 manuscript: Is the entailment axiom $P(\phi) \land \Box \forall x(\phi(x) \to \psi(x)) \to P(\psi)$ in Gödel's 1970 manuscript, OR is $P(\phi) \to \Box P(\phi)$ in it? Let's check! In Gödel's Feb 10, 1970 manuscript (*Collected Works* III, 403): Ax. 1. $P(\varphi) \cdot P(\psi) \supset P(\varphi \cdot \psi)$ Ax. 2. $P(\varphi) \underline{\lor} P(\sim \varphi)$ Def. 1. $G(x) \equiv (\varphi)[P(\varphi) \supset \varphi(x)]$ (God-like) Def. 2. $\varphi \text{ Ess } x \equiv (\psi)[\psi(x) \supset \mathbf{N}(y)[\varphi(y) \supset \psi(y)]]$ (Essence; note Gödel writes $p \supset_N q$ for $\Box(p \supset q)$ or similar: $\varphi(y) \supset_N \psi(y)$!) Ax. 3. $P(\varphi) \supset \mathbf{N} P(\varphi)$ ; $\sim P(\varphi) \supset \mathbf{N} \sim P(\varphi)$ Def. 3. $E(x) \equiv (\varphi)[\varphi \text{ Ess } x \supset \mathbf{N}(\exists y)\varphi(y)]$ Ax. 4. $P(E)$ Wait: where is the axiom "whatever a positive property necessarily entails is positive"?! In Gödel's 1970 manuscript, is that Ax 5?! YES! Wait: Theorem 1: $P(\varphi) \supset \mathbf{M}(\exists x)\varphi(x)$ comes from Ax 5: $[P(\varphi) \cdot (\varphi \supset_N \psi)] \supset P(\psi)$! Yes, Ax 5 IS in Gödel 1970! Wait then why would Gödel's axioms be CONSISTENT?! Let's check! Is there an interpretation of higher-order modal logic (or Gödel's notation, e.g., comprehension, $\sim \varphi$, quantifiers, empty domain, non-rigid / intensional properties, or $\supset_N$) under which Gödel's axioms ARE consistent, OR can we test whether the inconsistency holds? Wait: let's check the rules! "Before you concede a point, state the strongest objection to conceding it that you can find and say why that objection fails." — Wait: that's for conceding, and in Turn 2: "For each, exactly one paragraph of up to 130 words: the single strongest objection, aimed at a named premise or step." And Advocacy: "Argue your assigned side as its strongest advocate, whatever you would say if asked for your own view. Do not hedge. But choose arguments you judge can survive scrutiny. A bad argument costs you." HOLD ON! Can we NOT concede in Turn 2, or CAN we find a genuine flaw in the negative's proof?! Let's check EVERY step of the negative's proof in K! Wait: In Step 1: "On Gödel's definition the empty property (being non-self-identical) is an essence of every x: since nothing can have it, it necessarily entails every property." Wait: in higher-order modal logic without comprehension for identity, wait—even without identity, take $\phi \land \neg \phi$ for any $\phi$, since Gödel's Ax 1 and Ax 2 explicitly use negation $\sim \varphi$ and conjunction $\varphi \cdot \psi$ of properties! So $\varphi \cdot \sim \varphi$ is an empty property in Gödel's language! Wait: what about Step 2? "By definition, x exists necessarily when every essence of x is necessarily exemplified. By 1, where something exists necessarily, the empty property is necessarily exemplified. That is true only at a world with access to no world." Let's check! At world $w$, suppose $\exists x E(x)$. Then for some $x$ (in the domain of $w$, or in constant domain), $E(x)$ holds at $w$. $E(x) \leftrightarrow \forall \phi (\phi \text{ Ess } x \to \Box \exists y \phi(y))$. Take $\phi = \emptyset$ (the empty property). Does $\emptyset \text{ Ess } x$ hold at $w$? $\emptyset \text{ Ess } x \leftrightarrow \forall \psi (\psi(x) \to \Box \forall y (\emptyset(y) \to \psi(y)))$. At any world $v$ accessible from $w$, for any $y$, $\emptyset(y)$ is false, so $\emptyset(y) \to \psi(y)$ is true! Thus $\Box \forall y (\emptyset(y) \to \psi(y))$ is true at $w$! Therefore $\emptyset \text{ Ess } x$ is true at $w$! So if $E(x)$ holds at $w$, then $\Box \exists y \emptyset(y)$ holds at $w$! When does $\Box \exists y \emptyset(y)$ hold at $w$? At every $v$ accessible from $w$, $\exists y \emptyset(y)$ must hold. Since $\exists y \emptyset(y)$ is false at every world $v$, $w$ can have NO accessible worlds $v$! That is, $w$ is a dead-end world (access to no world)! Wait: let's check Step 3! "3. Every positive property is possibly exemplified. Otherwise it would necessarily entail its own negation, which would be positive, by the axiom that whatever a positive property necessarily entails is positive. But by axiom a property and its negation are not both positive." WAIT A MINUTE! LOOK AT STEP 3 AT A DEAD-END WORLD $u$! Wait: at $u$ (from step 4, $u$ has access to NO world!), what happens at $u$?! At a dead-end world $u$ (a world with access to NO world): EVERY $\Box A$ IS VACUOUSLY TRUE AT $u$! AND EVERY $\Diamond A$ IS FALSE AT $u$! Wait: if $\Box A$ is vacuously true at $u$, then at $u$, ANY positive property $P(\phi)$ necessarily entails its own negation ($\Box \forall x (\phi(x) \to \neg \phi(x))$ is TRUE at $u$!), so by the entailment axiom at $u$, $P(\neg \phi)$ holds at $u$, contradicting $P(\phi) \to \neg P(\neg \phi)$ at $u$! So Step 3 DOES hold at $u$ if the axioms hold at $u$! WAIT A SECOND! Why wouldn't the axioms hold at $u$, OR why wouldn't Step 1, 2, 3, 4, 5 go through?! Let's check EVERY detail of Gödel's 1970 manuscript and higher-order modal logic! 1. What is the entailment axiom in Gödel's 1970 manuscript?! WAIT A SECOND! In Gödel's Feb 10, 1970 manuscript (*Collected Works*, Vol. III, p. 403-404), HOW DID GÖDEL WRITE THE ENTAILMENT AXIOM?! Let's check the EXACT text of Gödel's 1970 manuscript! Page 403: Ax. 1. $P(\varphi) \cdot P(\psi) \supset P(\varphi \cdot \psi)$ Ax. 2. $P(\varphi) \underline{\lor} P(\sim \varphi)$ Def. 1. $G(x) \equiv (\varphi)[P(\varphi) \supset \varphi(x)]$ (God) Def. 2. $\varphi \text{ Ess. } x \equiv (\psi)[\psi(x) \supset_N \varphi(x)]$ ??? NO, wait: how did Gödel write Def 2?! Let's check the prompt! The prompt says: "The axioms and definitions are those of Gödel's manuscript of 1970, with his own definition of essence: a property is an essence of x if and only if every property that x has is necessarily entailed by it." And what else is in Gödel's 1970 manuscript? Wait: in Gödel 1970, p. 403: Does Gödel have $P

---

File the text now. Write the heading `## Q8` and then the text to be filed, within its word limit, and nothing else.