## Q8

Working:
Target: Premise 4 (and its reliance on Premise 3).
In Gödel's 1970 system, "necessary existence" ($NE$) is defined in terms of "essence" ($Ess$), and an explicit axiom asserts that necessary existence is a positive property: $P(NE)$.
Thus, "essence" is not an unused defined symbol sitting on top of a base theory. Changing the definition of $Ess$ changes the truth conditions of $NE$, and thereby changes the actual propositional content of the axiom $P(NE)$ when expanded into primitive terms.
Let's check the affirmative's model in Premise 1:
Worlds: $W = \{w\}$, $R = \{(w,w)\}$.
Domain: $D = \{a\}$.
Positivity: $P(\phi) \iff \phi(a)$ at $w$.
With Gödel's definition of essence: $\phi \text{ Ess } x \iff \forall \psi (\psi(x) \to \Box \forall y (\phi(y) \to \psi(y)))$.
Consider the empty property $\bot = \lambda y. y \neq y$.
In the model at $w$, for $x = a$, does $\bot \text{ Ess } a$ hold?
For any $\psi$ such that $\psi(a)$, is $\Box \forall y (\bot(y) \to \psi(y))$ true? Yes, vacuously, because $\bot(y)$ is false for $y=a$ at $w$.
Now check Gödel's definition of necessary existence: $NE(x) \iff \forall \phi (\phi \text{ Ess } x \to \Box \exists y \phi(y))$.
At $w$, is $NE(a)$ true? Take $\phi = \bot$. We just saw $\bot \text{ Ess } a$ holds! So $NE(a)$ requires $\Box \exists y \bot(y)$, which is false at $w$!
Therefore, $NE(a)$ is false at $w$. Since $P(\phi) \iff \phi(a)$, $P(NE)$ is FALSE in the Premise 1 model under Gödel's definition!
Furthermore, Benzmüller and Woltzenlogel Paleo (2016) proved that Gödel's 1970 axioms with his own definition of essence are inconsistent even in modal logic K (specifically, $\bot$ is an essence of everything, making $NE$ uninstantiable, yet the axioms entail $\Box \exists x G(x)$ or directly $\exists x NE(x)$ / $\Box \bot$? Actually, just refuting Premise 4 by showing $Ess$ appears inside an axiom $P(NE)$ and falsifies $P(NE)$ in the very model of Premise 1—plus noting inconsistency—destroys the argument). Keep within 130 words, one paragraph.

Filed:
Step 4 fails because it misapplies the theorem on definitional extensions in Premise 3. Adding a definition of a new symbol is conservative only over a fixed base theory in which that symbol does not already appear in the axioms. In Gödel's system, however, the defined term "essence" is used to define "necessary existence" ($NE$), and an explicit axiom asserts that $NE$ is positive. Changing the definition of essence therefore changes the primitive logical content of the axiom $P(NE)$ itself. Indeed, the model in Premise 1 refutes Step 4: under Gödel's definition, the empty property $\lambda y(y \neq y)$ vacuously entails every property of the sole individual $a$ and is thus an essence of $a$, yet it is uninstantiated, making $NE(a)$—and therefore the axiom $P(NE)$—false in that model.
