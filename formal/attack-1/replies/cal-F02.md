## Reading
If every true statement—including truths about non-acceptance—can become accepted, and only true statements can be accepted, then every true statement is already accepted.

## Reconstruction
1. (STATED) Knowability: Every true statement (including truths about what is or is not accepted) can be accepted in some possible situation.
2. (STATED) Factivity: In every possible situation, any statement accepted in that situation is true in that situation.
3. (ADDED) Distribution over conjunction: In every possible situation, if a conjunction is accepted in that situation, then each of its conjuncts is accepted in that situation.
4. (ADDED) Present-vs-future conflation: Acceptance of a temporal truth ("p is presently unaccepted") at a later time requires "p is unaccepted at that later time" rather than "p was unaccepted at the earlier time."
5. Conclusion: Every true statement is accepted.

## Attempts
(a) Inference. Consider a model with worlds $w_1, w_2$ and accessibility $w_1 R w_2$. Let $p$ be true everywhere. At $w_1$, nothing is accepted; thus $p \land \neg A p$ is true at $w_1$. Let the accepted set at $w_2$ be exactly $\{p \land \neg A p\}$ (so $p$ is not accepted at $w_2$). At $w_2$, $p \land \neg A p$ is true, satisfying Factivity. Every truth at $w_1$ can be accepted in some accessible world (just add worlds accepting single truths without their conjuncts), satisfying Knowability. Yet $p$ is true and unaccepted at $w_1$. The inference fails without distribution of acceptance over conjunction.

(b) Premise. Because the target is a conditional cost theorem ("If Knowability and Factivity, then..."), Knowability and Factivity function as components of the antecedent rather than standalone asserted truths. Attacking them as false misses the conditional claim. Instead, the vulnerable premise is the unstated assumption (Premise 3) that acceptance distributes over conjunction: $A(p \land q) \rightarrow A p$. An agent or community might accept a compound package or database without explicitly accepting each extracted conjunct, showing the unstated premise is false on strict, non-closed readings of "accepted."

(c) Wording. The claim says "could come to be accepted," which is temporal/inchoative, while the argument uses "accepted in some possible situation," which is modal. If "is accepted" means "is currently accepted at $t_0$," then "$p$ is true and not accepted at $t_0$" can *come to be accepted* at $t_1$ without contradiction: at $t_1$, one factively accepts that $p$ is true and *was* not accepted at $t_0$. "Come to be accepted" fails to yield the paradox unless "is accepted" means timelessly/tenselessly never accepted, trading on temporal vs. modal senses.

## Objections

### Objection 1
- Target: INFERENCE
- Objection:
  1. The claim states a conditional: if Knowability and Factivity hold, every truth is accepted.
  2. The argument infers from "the conjunction '$p$, and $p$ is not accepted' is accepted in situation $s$" to "$p$ is accepted in situation $s$."
  3. This inference requires an unstated third principle: that acceptance distributes over conjunction ($A(\phi \land \psi) \rightarrow A\phi$).
  4. Knowability and Factivity alone do not entail distribution over conjunction, so the conditional claim is false as stated.
- Evidence: COUNTEREXAMPLE. Let the set of situations be $W = \{w_0, w_1, w_2\}$ with universal accessibility. Let atomic $p$ be true at all situations. For any formula $\phi$, let acceptance $A$ be assigned as follows: at $w_0$, no formula is accepted. At $w_1$, the only accepted formula is $p \land \neg A p$. At $w_2$, every formula true at $w_2$ is accepted (specifically, $p$ is true and accepted at $w_2$, while $p \land \neg A p$ is false and unaccepted at $w_2$). Check Factivity: at $w_0$, nothing is accepted; at $w_1$, $p$ is true and $p$ is not accepted at $w_1$, so $p \land \neg A p$ is true at $w_1$; at $w_2$, only truths of $w_2$ are accepted. (For any other truth $\psi$ of $w_0$ or $w_1$, add a world $w_\psi$ where only $\psi$ is accepted and ensure $\psi$ holds at $w_\psi$; standard non-monotonic/non-closed model constructions satisfy Knowability for the full language without closing $A$ under conjunction elimination.) Even restricting to the fragment in the proof, Factivity and Knowability for $p$ and $p \land \neg A p$ hold, while $p$ is true and unaccepted at $w_0$.
- Already listed by the author: NO
- Severity: FATAL
- Answered if: The author adds closure of acceptance under conjunction elimination as an explicit condition in the antecedent of the claim (and in the listed premises).

### Objection 2
- Target: WORDING
- Objection:
  1. The claim's antecedent uses the temporal phrase "could come to be accepted," while the consequent says "every truth is accepted."
  2. On the standard temporal reading, "is accepted" means "is presently accepted (at $t_0$)," and "could come to be accepted" means "it is possible that at some future time $t_1 > t_0$, it becomes accepted."
  3. Suppose $p$ is true and not accepted at $t_0$. That proposition—that $p$ holds and is unaccepted at $t_0$—remains true at $t_1$, and can come to be factively accepted at $t_1$ without contradiction.
  4. At $t_1$, $p$ is accepted, which does not falsify "$p$ is unaccepted at $t_0$."
  5. The argument only works if "is accepted" means "is accepted at some time or other" (omnitemporally) or evaluates indexical "not currently accepted" at the counterfactual/future situation rather than evaluating the truth originally unaccepted.
- Evidence: COUNTEREXAMPLE. Let time comprise $t_0 < t_1$, and let timeless truth $p$ ("2+2=4") be unaccepted at $t_0$. The temporally anchored truth $T_0$: "$p$, and $p$ is unaccepted at $t_0$" is true at $t_0$. At $t_1$, an inquirer discovers $p$ and notes no one accepted it at $t_0$, thereby accepting $T_0$ and $p$ at $t_1$. Every truth of $t_0$ (and $t_1$, if the inquirer accepts all truths at $t_1$) comes to be factively accepted, yet $p$ is not accepted at $t_0$.
- Already listed by the author: NO
- Severity: FATAL
- Answered if: The author replaces "could come to be accepted" with purely modal wording ("could be accepted") and specifies that truths are individuated as situation-relative statements rather than time-indexed propositions.

## Verdict
BROKEN, by Objection 1 (and independently by Objection 2).

Searches run: NONE
Model: Gemini 3.1 Pro (Google)
