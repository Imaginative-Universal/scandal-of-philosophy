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


## Working

Under the heading, first write the line `Working:` and check the mathematics or the logic step by step. Keep it short: past about 400 words the reply may be cut off before anything is filed. Then write the line `Filed:` and after it the text to be filed, within its word limit. The working is removed before filing, and nobody but you sees it.


---

# Your task

You are the **negative** on all ten questions: on each you hold that the answer is **no**.

This is turn 3. In this session you file your text for one of the ten questions only, Q9, under the heading `## Q9`. Below are the question, your own opening, and the objection the other side made to it. File your reply.

### Q9. Whether counterfactual conditionals are transitive on Lewis's semantics.

On David Lewis's semantics, 'if A were the case, C would be the case' is true at a world when either no world where A is true is possible, or some world where A and C are both true is closer to that world than any world where A is true and C is false. The question is whether, on this semantics, the inference from 'if A were the case, B would be the case' and 'if B were the case, C would be the case' to 'if A were the case, C would be the case' is valid.

**Your opening.**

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

**Objection of the affirmative.**

No objection to the negative's argument survives, and I concede that the answer is no. The strongest objection is aimed at the second premise: its truth is fixed by w1, a B-world where A is false, so the premises are assessed against different worlds; with one domain of worlds held fixed, as on a strict-conditional treatment, the inference would go through. That objection fails. The question fixes Lewis's truth condition, which ties each conditional to the closest worlds of its own antecedent, and nothing requires the closest B-worlds to be A-worlds. On that condition the first premise is true through w2, the second because w1 is closer than w2, and the conclusion false because the only A-world lacks C. Lewis listed transitivity among the counterfactual fallacies.
