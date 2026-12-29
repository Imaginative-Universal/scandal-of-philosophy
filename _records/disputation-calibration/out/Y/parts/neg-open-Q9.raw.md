## Q9

Working:
Lewis's system of spheres around world $w$: nested spheres of accessible worlds, or equivalently a total preorder $\leq_w$ (closeness to $w$) satisfying centering ($w$ is strictly closest to itself).
Counterfactual $A \boxright C$ is true at $w$ iff either no $A$-world is possible (accessible), or there is an $(A \land C)$-world strictly closer to $w$ than any $(A \land \neg C)$-world.
We need a countermodel to $A \boxright B, B \boxright C \models A \boxright C$.
Let $W = \{w_0, w_1, w_2\}$. Evaluate at $w_0$.
Closeness to $w_0$: $w_0 <_{w_0} w_1 <_{w_0} w_2$.
This corresponds to nested spheres around $w_0$: $S_0 = \{w_0\}$, $S_1 = \{w_0, w_1\}$, $S_2 = \{w_0, w_1, w_2\}$. Clearly valid on Lewis's semantics (satisfies centering, nesting, closure under unions and nonempty intersections).
Valuation:
At $w_0$: $\neg A, \neg B, \neg C$.
At $w_1$: $\neg A, B, C$.
At $w_2$: $A, B, \neg C$.
Check $A \boxright B$ at $w_0$:
$A$-worlds: $\{w_2\}$.
$(A \land B)$-worlds: $\{w_2\}$.
$(A \land \neg B)$-worlds: $\emptyset$.
Is some $(A \land B)$-world strictly closer to $w_0$ than any $(A \land \neg B)$-world? Yes, $w_2$ exists and there are no $(A \land \neg B)$-worlds (vacuously closer than any). Thus $A \boxright B$ is true at $w_0$.
Check $B \boxright C$ at $w_0$:
$B$-worlds: $\{w_1, w_2\}$.
$(B \land C)$-worlds: $\{w_1\}$.
$(B \land \neg C)$-worlds: $\{w_2\}$.
Since $w_1 <_{w_0} w_2$, $w_1$ is strictly closer to $w_0$ than $w_2$. Thus $B \boxright C$ is true at $w_0$.
Check $A \boxright C$ at $w_0$:
$A$-worlds: $\{w_2\}$.
$(A \land C)$-worlds: $\emptyset$.
Since an $A$-world ($w_2$) is possible, the first disjunct fails. Since no $(A \land C)$-world exists, the second disjunct fails. Thus $A \boxright C$ is false at $w_0$.
Word count check: ~145 words. Clear, exact, airtight.

Filed:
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
