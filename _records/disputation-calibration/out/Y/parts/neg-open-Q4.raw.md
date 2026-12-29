## Q4

Working:
Formula: $\Diamond\Box p \to \Box\Diamond p$ (the Geach/McKinsey-style convergent axiom, characterizing S4.2 over S4).
Does it hold in all S4 models (reflexive and transitive Kripke models)? No.
Counterexample:
Worlds $W = \{w_0, w_1, w_2\}$.
Accessibility $R$:
Reflexive: $(w_0, w_0), (w_1, w_1), (w_2, w_2)$.
From $w_0$: $(w_0, w_1), (w_0, w_2)$.
Check transitivity:
Pairs $(x,y), (y,z)$:
If $x=y$ or $y=z$, $(x,z)$ is already in $R$.
If $x \neq y$ and $y \neq z$: the only arrows with distinct endpoints are $(w_0, w_1)$ and $(w_0, w_2)$. Neither $w_1$ nor $w_2$ has outgoing arrows to distinct worlds. So transitivity holds vacuously for non-trivial steps.
Valuation $V$: $p$ is true at $w_1$, false at $w_0$ and $w_2$. (Actually $p$ at $w_0$ doesn't even matter, let $V(p) = \{w_1\}$).
Check $\Diamond\Box p$ at $w_0$:
$w_0 R w_1$. What worlds are accessible from $w_1$? Only $w_1$. At $w_1$, $p$ is true. Thus $w_1 \models \Box p$. Since $w_0 R w_1$, $w_0 \models \Diamond\Box p$.
Check $\Box\Diamond p$ at $w_0$:
$w_0 R w_2$. What worlds are accessible from $w_2$? Only $w_2$. At $w_2$, $p$ is false. Thus no world accessible from $w_2$ satisfies $p$, so $w_2 \not\models \Diamond p$. Since $w_0 R w_2$, $w_0 \not\models \Box\Diamond p$.
Therefore, at $w_0$, $\Diamond\Box p \to \Box\Diamond p$ is false.
Word count check: very short, around 140 words. Double check everything carefully.

Filed:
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
