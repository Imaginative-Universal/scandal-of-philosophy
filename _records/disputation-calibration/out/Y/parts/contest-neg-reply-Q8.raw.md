## Q8

Working:
Let's carefully check the objection!
In standard modal logic, consistency of a set of axioms $\Gamma$ can be understood in two ways:
1. Global consistency: $\Gamma$ has a model $M$ where every $A \in \Gamma$ is valid in $M$ (true at all worlds in $M$), which corresponds to $\Gamma \vdash_K \bot$ where $\vdash_K$ allows the rule of Necessitation on derivations from $\Gamma$ (global consequence). Note: Benzmüller and Woltzenlogel Paleo (2016), "The Inconsistency in Gödel's Ontological Argument: A Success Story for AI in Metaphysics" (IJCAI 2016), assume global consequence (axioms hold at all worlds, as standard in HOL encodings of modal logic where `axiom` means $\forall w. A(w)$)!
WAIT: Let's check the affirmative's countermodel at $w$ AND at $v$!
In the affirmative's model: $W = \{w, v\}$, $R = \{(w, v)\}$ ($w$ sees only $v$, $v$ sees nothing). Domain $D = \{g\}$.
Positive properties at BOTH worlds ($w$ and $v$) are $\{ \varphi \mid \varphi_v(g) \}$ (those $g$ has at $v$).
Let's check every axiom of Gödel's 1970 manuscript at BOTH $w$ and $v$!
Wait: What are Gödel's 1970 axioms?
Ax 1: $P(\varphi) \land P(\psi) \to P(\varphi \land \psi)$ (or $P$ closed under conjunction). At $w$ and $v$: if $g$ has $\varphi$ at $v$ and $\psi$ at $v$, $g$ has $\varphi \land \psi$ at $v$. Holds at $w$ and $v$!
Ax 2: $P(\varphi) \lor P(\neg \varphi)$, or $P(\neg \varphi) \leftrightarrow \neg P(\varphi)$. Since $g$ either has $\varphi$ at $v$ or $\neg \varphi$ at $v$ (exclusively), this holds at BOTH $w$ and $v$!
Def $G(x) \leftrightarrow \forall \varphi (P(\varphi) \to \varphi(x))$. At $v$, $g$ has all positive properties, so $G(g)$ holds at $v$!
Ax 3: $P(G)$. Does $g$ have $G$ at $v$? At $v$, for all $\varphi$, if $P(\varphi)$ holds at $v$ (meaning $\varphi_v(g)$), then $\varphi_v(g)$ holds! So $G_v(g)$ is TRUE! Thus $P(G)$ holds at BOTH $w$ and $v$!
Ax 4: $P(\varphi) \to \Box P(\varphi)$. At $w$: if $P(\varphi)$ at $w$, then at $v$, $P(\varphi)$ holds (same set of positive properties!). At $v$: $v$ sees no worlds, so $\Box P(\varphi)$ is vacuously true at $v$!
Def Ess: $\varphi \text{ Ess } x \leftrightarrow \forall \psi (\psi(x) \to \Box \forall y (\varphi(y) \to \psi(y)))$.
Def NE: $NE(x) \leftrightarrow \forall \varphi (\varphi \text{ Ess } x \to \Box \exists y \varphi(y))$. At $v$, $v$ sees NO worlds! So $\Box \exists y \varphi(y)$ is VACUOUSLY TRUE at $v$ for EVERY $\varphi$! Therefore $NE_v(g)$ is TRUE at $v$! Therefore $P(NE)$ holds at BOTH $w$ and $v$! (Ax 5: $P(NE)$!)
WAIT A SECOND! WHAT ABOUT CLOSURE OF $P$ UNDER NECESSARY ENTAILMENT?!
Let's check Gödel's axiom of necessary entailment (Ax 2 or Ax 5 in 1970 manuscript: $P(\varphi) \land \Box \forall x (\varphi(x) \to \psi(x)) \to P(\psi)$)!
Check it AT $w$:
Suppose $P(\varphi)$ at $w$ (so $\varphi_v(g)$ is true) and at $w$, $\Box \forall x (\varphi(x) \to \psi(x))$. Since $w$ sees $v$, at $v$, $\forall x (\varphi(x) \to \psi(x))$, so $\varphi_v(g) \to \psi_v(g)$, hence $\psi_v(g)$ is true, so $P(\psi)$ holds at $w$!
NOW CHECK IT AT $v$!!
At $v$, let $\varphi$ be $\lambda x.\, x=x$ (so $\varphi_v(g)$ is true, hence $P(\varphi)$ holds at $v$).
Let $\psi$ be $\lambda x.\, x \neq x$ (empty property $\bot$)!
At $v$, does $\Box \forall x (\varphi(x) \to \bot(x))$ hold?!
YES! Because $v$ sees NO worlds, ANY $\Box$-formula $\Box A$ is VACUOUSLY TRUE at $v$!
So at $v$, $P(\top)$ is TRUE, and $\Box \forall x (\top(x) \to \bot(x))$ is TRUE!
By the necessary entailment axiom AT $v$, $P(\bot)$ MUST BE TRUE AT $v$!
Wait: is $\bot_v(g)$ true?! $\bot$ is $\lambda x.\, x \neq x$, so $g \neq g$ is FALSE at $v$! Thus $P(\bot)$ is FALSE at $v$!
SO THE AXIOM $P(\varphi) \land \Box \forall x(\varphi(x) \to \psi(x)) \to P(\psi)$ FAILS AT $v$!!

HOLD ON! Let's double check!
In modal logic, what does it mean for a set of axioms $\Gamma$ to be consistent in a modal logic $L$ (like K)?
There are two notions of consequence/consistency in modal logic:
1. Local consistency in $L$: $\Gamma$ is satisfiable at *some* world $w$ in *some* $L$-frame/model (i.e. $\Gamma \cup \text{Thm}(L)$ is locally satisfiable; deduction does NOT apply necessitation to non-logical axioms $\Gamma$).
Wait: in the affirmative's model, ALL of Gödel's 1970 axioms ARE TRUE AT $w$!
Wait—let's check EVERY single axiom of Gödel's 1970 manuscript AT $w$!
Let's list Gödel's exact 1970 manuscript ("Ontologischer Beweis", Feb 10, 1970, in *Collected Works* Vol. III, pp. 403–404):
Ax. 1. $P(\varphi) \land P(\psi) \supset P(\varphi \cdot \psi)$ (and for any number of summands/conjuncts). At $w$: $P_w(\varphi) \iff \varphi_v(g)$. True at $w$!
Ax. 2. $P(\varphi) \lor P(\neg \varphi)$ (exclusive or, or with $P(\neg \varphi) \equiv \neg P(\varphi)$—in 1970: Ax 2 is $P(\varphi) \lor P(\neg \varphi)$ with exclusive disjunction, i.e., $P(\varphi) \equiv \neg P(\neg \varphi)$). At $w$: $\varphi_v(g) \iff \neg (\neg \varphi)_v(g)$. True at $w$!
Def. 1. $G(x) \equiv (\varphi)[P(\varphi) \supset \varphi(x)]$.
Def. 2. $\varphi \text{ Ess } x \equiv (\psi)[\psi(x) \supset N(y)(\varphi(y) \supset \psi(y))]$.
Ax. 3. $P(\varphi) \supset N P(\varphi)$, $\neg P(\varphi) \supset N \neg P(\varphi)$. At $w$: $w$ only sees $v$, and $P_v = P_w$, so both hold at $w$!
Thm. $G(x) \supset G \text{ Ess } x$.
Def. $E(x) \equiv (\varphi)[\varphi \text{ Ess } x \supset N (\exists x)\varphi(x)]$.
Ax. 4. $P(E)$. At $w$: $P_w(E) \iff E_v(g)$. At $v$, for any $\varphi$, $N(\exists x)\varphi(x)$ is true because $v$ sees no worlds! So $E_v(g)$ is true! So $P_w(E)$ is true at $w$!
Ax. 5. $P(\varphi) \cdot N(x)[\varphi(x) \supset \psi(x)] \supset P(\psi)$. At $w$: if $P_w(\varphi)$ ($\varphi_v(g)$) and at all worlds seen by $w$ (namely $v$), $\forall x(\varphi(x) \supset \psi(x))$, then $\varphi_v(g) \supset \psi_v(g)$, so $\psi_v(g)$, so $P_w(\psi)$! True at $w$!
Wait: what about $P(G)$? In Gödel 1970, $P(G)$ follows from Ax 1 (for infinite conjunctions) or is an axiom; at $w$, $P_w(G) \iff G_v(g) \iff \forall \varphi(P_v(\varphi) \supset \varphi_v(g)) \iff \forall \varphi(\varphi_v(g) \supset \varphi_v(g))$, which is TRUE at $w$! (Even for rigid/intensional properties $\varphi$: $P_v(\varphi)$ means $\varphi_v(g)$, so $G_v(g)$ is tautologically true!)

WAIT A MINUTE!
Is every single axiom of Gödel's 1970 manuscript locally satisfied at $w$ in that K-model?!
Let's check carefully!
1. Domain: constant domain $\{g\}$ (or varying domain $\{g\}$). Higher-order properties: intensional properties are functions $W \to \mathcal{P}(D)$.
2. $P$ is a second-order predicate (an intensional property of intensional properties, i.e., at each world $u \in W$, $P_u$ is a set of intensional properties).
Define $P_w(\varphi) \iff P_v(\varphi) \iff g \in \varphi(v)$.
Let's check EVERY axiom at $w$:
- $P(\neg \varphi
