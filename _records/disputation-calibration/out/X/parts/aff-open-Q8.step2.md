## Q8

Gödel's 1970 axioms and definitions are jointly consistent in higher-order modal logic K because they have a full higher-order Kripke model at a designated world under local consequence, where necessitation applies to logical theorems rather than non-logical axioms.

Let $W = \{w_0, w_1\}$ with accessibility $R = \{(w_0, w_1)\}$ and constant individual domain $D = \{a\}$. In full intensional semantics, unary properties correspond to the four subsets of $W \times D$: $\emptyset$, $\{(w_1, a)\}$, $\{(w_0, a)\}$, and $W \times D$. At the dead-end world $w_1$, every $\Box$-formula holds vacuously; hence under Gödel's unamended definitions of essence and necessary existence $E$, $E(a)$ holds at $w_1$ and fails at $w_0$, so $E = \{(w_1, a)\}$.

Interpret positivity $P$ at both worlds as holding of a property $\varphi$ if and only if $(w_1, a) \in \varphi$. Because $P$ is defined by membership at the single pair $(w_1, a)$ and is world-invariant, it verifies at $w_0$:
1. $P(\varphi) \land P(\psi) \leftrightarrow P(\varphi \land \psi)$;
2. $P(\varphi) \leftrightarrow \neg P(\neg \varphi)$;
3. $P(\varphi) \to \Box P(\varphi)$ and $\neg P(\varphi) \to \Box \neg P(\varphi)$;
4. $P(\varphi) \land \Box \forall x(\varphi(x) \to \psi(x)) \to P(\psi)$, since necessity at $w_0$ evaluates implication at $w_1$;
5. $P(E)$, since $(w_1, a) \in E$.

Treating definitions as abbreviations, every axiom of Gödel's 1970 manuscript is true at $w_0$, establishing consistency in K.
