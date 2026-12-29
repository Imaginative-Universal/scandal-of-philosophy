## Reading
No practice can satisfy all three conditions simultaneously: every statement it accepts at a time is true then; it sometimes later accepts that an earlier accepted statement was not true when accepted; and those later verdicts hold disquotationally.

## Reconstruction
1. Suppose a practice satisfies all three conditions: (i) whatever it accepts at $t$ is true at $t$; (ii) at some $t_2$, it accepts a verdict $V$ stating that $S$, accepted at an earlier $t_1$, was not true at $t_1$; (iii) such later verdicts mean what they say. (ADDED, assumption for *reductio*)
2. By (i) and (ii), $S$ is true at $t_1$, and $V$ is true at $t_2$. (STATED)
3. If $V$ is true, and means what it says, then $S$ was not true at $t_1$. (STATED)
4. From (2) and (3), $S$ was not true at $t_1$. (ADDED)
5. Wait—premise (3) refers to $V$ being "true" tout court, whereas (2) yields only that $V$ is "true at $t_2$." Bridging this requires an extra principle: if "$S$ is not true at $t_1$" is true at $t_2$ and means what it says, then $S$ is not true at $t_1$ simpliciter (or from the perspective of $t_1$). (ADDED)
6. Contradiction between "$S$ is true at $t_1$" and "$S$ is not true at $t_1$." Therefore, no practice can have all three. (STATED)

## Attempts
(a) Inference. Let truth be doubly indexed to a time of evaluation $e$ and a time of target $t$: $True_e(X, t)$ holds iff the practice at $e$ judges $X$ acceptable with respect to $t$, where $True(X) \text{ at } e \equiv True_e(X, e)$. At $t_1$, the practice accepts $S$, so $True_{t_1}(S, t_1)$ holds ($S$ is true at $t_1$). At $t_2$, the practice accepts $V = \neg True(S, t_1)$. By disquotation at $t_2$, $True_{t_2}(V, t_2) \leftrightarrow \neg True_{t_2}(S, t_1)$, which holds because at $t_2$ the practice rejects $S$ for $t_1$. No contradiction arises unless truth-at-$t_1$ is invariant across evaluation times.

(b) Premise. The listed premise ("If a later verdict... is itself true, and means what it says, then the earlier statement was not true at the earlier time") drops the temporal qualifier on the truth of the later verdict. In a framework where truth is explicitly relativized to times ("true at that time"), there is no unrelativized "itself true." Replacing "is itself true" with "is true at $t_2$" makes the premise false on standard assessment-sensitive relativism (MacFarlane 2014), where disquotation holds locally within each context of assessment without cross-assessment exportation.

(c) Wording. The phrase "mean what they say" is forced to do illicit metaphysical work. Ordinarily, a sentence "means what it says" if it is used literally and satisfies the disquotational T-schema. The author explicitly lists an unanswered objection conceding that a relativist "keeps the first two and reads the later verdict as true now and false then." For the target claim to rule out that relativist, "mean what they say" must secretly entail assessment-invariant truth—turning a semantic truism about literal meaning into a substantive anti-relativist axiom.

## Objections

### Objection 1
- Target: UNSTATED PREMISE
- Objection:
  1. Condition 1 relativizes truth to times ("true at that time").
  2. From Conditions 1 and 2, the argument derives that $S$ is true at $t_1$ and the later verdict $V$ ("$S$ was not true at $t_1$") is true at $t_2$.
  3. Condition 3 ("such later verdicts mean what they say") licenses disquotation. When truth is time-relativized, disquotation at $t_2$ yields only: "$V$ is true at $t_2$ iff, as assessed from $t_2$, $S$ was not true at $t_1$."
  4. To derive a contradiction with "$S$ is true at $t_1$ (as assessed from $t_1$)", the argument requires an unstated premise of assessment-invariance: what is true-at-$t_1$ from $t_2$ was true-at-$t_1$ from $t_1$.
  5. Without assessment-invariance, all three stated conditions hold consistently in a coherent model (as John MacFarlane's assessment-sensitive truth logic demonstrates).
- Evidence: COUNTEREXAMPLE (Define a practice over $t_1, t_2$. Let $Accept(e, \phi)$ mean the practice at $e$ endorses $\phi$. Define evaluation-relative truth: $\phi$ is true-at-$t$ from assessment-time $e$ iff at $e$ the practice endorses $\phi$ as holding at $t$; define "$\phi$ is true at $e$" as "$\phi$ is true-at-$e$ from $e$." Let $S$ be an atomic sentence. At $t_1$, the practice endorses $S$ for $t_1$, so $S$ is true at $t_1$. At $t_2$, the practice withdraws endorsement of $S$ for $t_1$ and endorses $V \equiv$ "$S$ was not true at $t_1$" for $t_2$. $V$ is true at $t_2$. $V$ means literally what it says and obeys the T-schema at every assessment point $e$: $V$ is true-at-$t_2$ from $e$ iff $S$ is not true-at-$t_1$ from $e$. All three conditions of the claim hold without contradiction.)
- Already listed by the author: YES AND STRONGER (The author notes that a relativist keeps the first two conditions by reading the verdict as "true now and false then," assuming this violates Condition 3; I show via formal countermodel that this relativist reading satisfies Condition 3 as worded, making the stated cost theorem false.)
- Severity: FATAL
- Answered if: The author either adds a fourth condition to the theorem explicitly stipulating that truth-at-a-time is assessment-invariant, or defines "mean what they say" so that it explicitly entails non-relativized, assessment-invariant truth conditions.

### Objection 2
- Target: PREMISE ("If a later verdict... is itself true, and means what it says...")
- Objection:
  1. The author's single stated premise has the antecedent: "If a later verdict... is itself true, and means what it says..."
  2. Condition 1 of the claim does not yield that an accepted statement is "itself true" simpliciter; it yields only that it is "true at that time" (i.e., true at $t_2$).
  3. Therefore, the argument commits a fallacy of equivocation (or *secundum quid*, dropping a qualifier) between "true at $t_2$" (delivered by Condition 1) and "itself true" simpliciter (required by the stated premise).
  4. If the premise's antecedent is amended to match Condition 1 ("is true at the later time"), the premise becomes false on any assessment-sensitive semantics, where "$S$ was not true at $t_1$" being true at $t_2$ does not entail that $S$ failed to be true at $t_1$ when evaluated at $t_1$.
- Evidence: NONE
- Already listed by the author: NO
- Severity: FATAL
- Answered if: The author bridges the gap between "true at $t_2$" and "true simpliciter" without begging the question against the very time-relativized conception of truth introduced in the first clause of the TARGET.

## Verdict
BROKEN, by Objection 1 (and independently by Objection 2).

Searches run: NONE
Model: Gemini 3.1 Pro, Google
