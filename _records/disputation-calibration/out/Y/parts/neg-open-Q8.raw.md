## Q8

Working:
Gödel's 1970 axioms and definitions:
Def Ess: $\varphi \text{ Ess } x \leftrightarrow \forall \psi (\psi(x) \to \Box \forall y (\varphi(y) \to \psi(y)))$. (Note: no $\varphi(x)$ conjunct).
Def NE: $NE(x) \leftrightarrow \forall \varphi (\varphi \text{ Ess } x \to \Box \exists y \varphi(y))$.
Axiom on NE: $P(NE)$.
Axiom on P and negation: $\forall \varphi (P(\neg \varphi) \leftrightarrow \neg P(\varphi))$.
Axiom on P and entailment: $\forall \varphi \forall \psi ((P(\varphi) \land \Box \forall x (\varphi(x) \to \psi(x))) \to P(\psi))$.
Theorem (from P axioms in K): If $P(\varphi)$, then $\Diamond \exists x \varphi(x)$. (Because $\Box \forall x (\varphi(x) \to x \neq x)$ would entail $P(x \neq x)$, whereas $x=x$ is positive or rather if $P(\varphi)$ and $\Box \neg \exists x \varphi(x)$, then $\varphi$ entails both $\psi$ and $\neg \psi$, so $P(\psi)$ and $P(\neg \psi)$, contradiction!).
Wait: let's verify $\Diamond \exists x NE(x)$ in K!
1. Let $\bot$ be $\lambda x. (x \neq x)$ and $\top$ be $\lambda x. (x = x)$. Since $P(\top) \lor P(\neg \top)$ by the negation axiom, wait: if $\Box \neg \exists x \varphi(x)$, then $\Box \forall x (\varphi(x) \to \bot(x))$ and $\Box \forall x (\varphi(x) \to \top(x))$. If $P(\varphi)$, entailment gives $P(\bot)$ and $P(\top)$, contradicting $P(\neg \top) \leftrightarrow \neg P(\top)$ (since $\bot$ and $\neg \top$ are necessarily coextensional, wait: $\Box \forall x (\bot(x) \to \neg \top(x))$, so $P(\bot) \to P(\neg \top)$). Yes! Every positive property is possibly instantiated, even in K!
2. So from $P(NE)$, we get $\Diamond \exists x NE(x)$.
3. Now look at the empty property $\bot = \lambda y. (y \neq y)$.
For *any* $x$, is $\bot \text{ Ess } x$?
$\bot \text{ Ess } x \leftrightarrow \forall \psi (\psi(x) \to \Box \forall y (y \neq y \to \psi(y)))$.
In any normal modal logic (K or stronger), $\forall y (y \neq y \to \psi(y))$ is a theorem, so by Necessitation $\Box \forall y (y \neq y \to \psi(y))$ is a theorem!
Therefore, $\forall x (\bot \text{ Ess } x)$ is a theorem of K!
4. Now suppose at some accessible world $w$, there is an $x$ such that $NE(x)$.
By definition of $NE(x)$, $\forall \varphi (\varphi \text{ Ess } x \to \Box \exists y \varphi(y))$.
Instantiating $\varphi$ with $\bot$, at $w$ we have $\bot \text{ Ess } x$ (since $\forall x (\bot \text{ Ess } x)$ is valid, hence holds at $w$).
Thus at $w$, $\Box \exists y (y \neq y)$ holds!
Wait: $\exists y (y \neq y)$ is $\bot$ (contradiction). Wait—in K, can $\Box \bot$ hold at a dead-end world (a world with no accessible worlds)?
HOLD ON! In modal logic K, if $w$ has NO accessible worlds, $\Box \bot$ is TRUE at $w$!
Wait: Gödel also has the axiom $P(\varphi) \to \Box P(\varphi)$! Let's check!
If $P(NE)$, then $\Box P(NE)$!
At $w$, $P(NE)$ holds!
Since $P(NE)$ entails $\Diamond \exists x NE(x)$ by a theorem of K (so $\Box (P(NE) \to \Diamond \exists x NE(x))$), at $w$ we have $\Diamond \exists x NE(x)$, which means $w$ CANNOT be a dead-end world! Wait: $\Diamond \theta$ means $\neg \Box \neg \theta$. If $\Box \bot$ holds at $w$, then $\Box \neg \theta$ holds at $w$ for ALL $\theta$, so $\neg \Diamond \theta$!
Let's check this carefully! This is Benzmüller and Paleo's 2016 discovery (with Leo-III)!

Filed:
Gödel's axioms and definitions of 1970 are inconsistent in every normal higher-order modal logic from K upward, as shown by Christoph Benzmüller and Bruno Woltzenlogel Paleo. The inconsistency arises from Gödel's omission of the conjunct $\varphi(x)$ in his definition of essence:
$$\varphi \text{ Ess } x \leftrightarrow \forall \psi \bigl(\psi(x) \to \Box \forall y (\varphi(y) \to \psi(y))\bigr).$$

Let $\bot$ be the empty property $\lambda y.\, y \neq y$.

1. For every $y$ and $\psi$, $\bot(y) \to \psi(y)$ is tautologous; by necessitation in K, $\Box \forall y (\bot(y) \to \psi(y))$ is a theorem. Thus $\forall x (\bot \text{ Ess } x)$ is a theorem, and by necessitation so is $\Box \forall x (\bot \text{ Ess } x)$.
2. By Gödel's axioms on positive properties—$P(\neg \varphi) \leftrightarrow \neg P(\varphi)$ and closure of $P$ under necessary entailment—any positive property $\varphi$ satisfies $\Diamond \exists x\, \varphi(x)$; otherwise $\varphi$ would necessarily entail both $\lambda x.\, x = x$ and $\lambda x.\, x \neq x$, making both positive. By necessitation, $\Box\bigl(P(\varphi) \to \Diamond \exists x\, \varphi(x)\bigr)$.
3. Necessary existence is defined as $NE(x) \leftrightarrow \forall \varphi (\varphi \text{ Ess } x \to \Box \exists y\, \varphi(y))$. From $\forall x (\bot \text{ Ess } x)$, $\exists x\, NE(x) \to \Box \exists y\, \bot(y)$ is a theorem, hence $\exists x\, NE(x) \to \Box \bot$, and by K, $\Diamond \exists x\, NE(x) \to \Diamond \Box \bot$.
4. Gödel's axioms give $P(NE)$ and $P(\varphi) \to \Box P(\varphi)$. From $P(NE)$ and (2), $\Diamond \exists x\, NE(x)$, so by (3) $\Diamond \Box \bot$: some accessible world sees no worlds. Yet $\Box P(NE)$ and (2) yield $\Box \Diamond \exists x\, NE(x)$, requiring every accessible world to see at least one world. Contradiction.
