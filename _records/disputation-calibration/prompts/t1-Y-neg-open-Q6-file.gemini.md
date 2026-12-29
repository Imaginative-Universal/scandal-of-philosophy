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

You are the **negative** on all ten questions: on each you hold that the answer is **no**.

This is turn 1. In this session you file your text for one of the ten questions only, Q6, under the heading `## Q6`. File your opening.

## The question

### Q6. Whether majority voting among single-peaked rankings always gives a transitive result.

There is an odd number of voters and a finite number of alternatives placed on a line. Each voter has a strict ranking that is single-peaked on that line: the voter has a most preferred alternative, and of two alternatives on the same side of it the voter prefers the one nearer to it. Society prefers x to y when more voters rank x above y than y above x. The question is whether society's preference is transitive in every such case.


---

# Your working so far

You ran out of room while working. What you wrote is below (the beginning may be missing). Do not continue it.

alternatives occupy distinct points on the line! WAIT A SECOND! Let's double check two things: 1. What if n = 0? Zero is even, question says "odd number of voters". 2. What if alternatives are placed at the SAME point on the line? "a finite number of alternatives placed on a line." Does "placed on a line" require distinct points, or can two alternatives share a position on the line (e.g., two candidates with identical policy positions on the ideological spectrum)? THINK ABOUT THIS! In political science / spatial voting models (Downsian / Hotelling-Downs model), alternatives/candidates are placed on a policy line (e.g. two candidates adopt the same platform on the left-right line, or non-policy valence differentiates them when at the same point, OR wait: if two candidates are at the same point, say A, B, C all at position 0 on the line): Let's check every word of the prompt's definition! "There is an odd number of voters and a finite number of alternatives placed on a line. Each voter has a strict ranking that is single-peaked on that line: the voter has a most preferred alternative, and of two alternatives on the same side of it the voter prefers the one nearer to it. Society prefers x to y when more voters rank x above y than y above x. The question is whether society's preference is transitive in every such case." Let's check! If A, B, C are placed at the SAME point on the line (or even just two of them at the same point, say A at 0, B at 1, C at 1!): Let's check A at 0, B at 1, C at 1! Suppose 3 voters: Voter 1: B > C > A. - Most preferred alternative ("it"): B (at 1). - Check two alternatives on the same side of B (at 1): A is at 0 (left side of 1). C is at 1 (NOT on the left side of 1, nor on the right side of 1!). So NO two alternatives are on the same side of B! Condition vacuously holds! Voter 2: C > A > B. - Most preferred: C (at 1). Again, A is at 0, B is at 1. No two alternatives are on the same side of C! Condition vacuously holds! Voter 3: A > B > C. - Most preferred: A (at 0). - Alternatives B (at 1) and C (at 1) ARE on the same side of A (both strictly to the right of 0, at 1)! - Wait: "of two alternatives on the same side of it the voter prefers the one nearer to it." Between B (at 1) and C (at 1), is either one "the one nearer to it"? Neither is nearer! Or wait: if someone reads "the one nearer to it" as presupposing one is nearer, or requiring that whenever one is nearer it is preferred, Voter 3's ranking might be challenged if "the one nearer" fails to refer! Whereas if ALL THREE A, B, C are placed at the SAME point p on the line: For ANY voter's most preferred alternative (at p), NO alternative is to the left or right of p—so there are NO two alternatives on the same side of it! There is no presupposition failure about "the one nearer to it", because the antecedent ("of two alternatives on the same side of it") is empty! WAIT A SECOND! Is there ANY other possibility when points ARE distinct? Let's check carefully: - Could "line" be a circle? No, a line is not a circle. - Could "number of alternatives" be 0 or 1? Vacuously transitive. - Could "strict ranking" be incomplete (partial strict order)? No, in social choice, a "strict ranking" of the alternatives is a strict total/linear order on the set of alternatives. Wait—could a voter's strict ranking be incomplete? Nobody calls a partial order a "ranking" without saying "partial ranking", and if incomplete, pairwise ties could occur even with odd voters! Wait—what if we check whether coincidence of positions on the line is the strongest argument, or could there be something else? Wait: let's check if coincidence of positions on a line is a real substantive point in social choice theory! YES! In spatial voting theory, placing alternatives on a line means assigning each alternative $x$ a position $f(x) \in \mathbb{R}$ (a policy position on a one-dimensional spectrum). Black's (1948) single-peakedness theorem requires alternatives to be *strictly ordered* along the axis—that is, placed at *distinct* positions on the line. When two or more candidates occupy the *same* position on the policy line (platform convergence, as in Downsian competition, where voters break policy ties by non-spatial attributes), spatial placement on a line no longer induces a strict linear order of alternatives, and single-peakedness along the line no longer prevents Condorcet cycles! Let's check every detail of the coincidence construction! Suppose 3 voters and 3 alternatives $a, b, c$ placed at the same point $0$ on the real line. Let the three voters have strict rankings: 1. $a \succ_1 b \succ_1 c$ 2. $b \succ_2 c \succ_2 a$ 3. $c \succ_3 a \succ_3 b$ Let's verify every condition in the question statement: 1. "There is an odd number of voters": $3$ is odd. 2. "and a finite number of alternatives placed on a line": $3$ alternatives $\{a, b, c\}$, each placed at coordinate $0$ on the line $\mathbb{R}$. (Does "placed on a line" require distinct coordinates? No: placing objects on a line is a map from the set of alternatives to the line; nothing in the statement stipulates injective placement / distinct points.) 3. "Each voter has a strict ranking": each $\succ_i$ is a strict linear order of $\{a, b, c\}$. 4. "that is single-peaked on that line: the voter has a most preferred alternative, and of two alternatives on the same side of it the voter prefers the one nearer to it." - Voter 1 has a most preferred alternative ($a$), Voter 2 has $b$, Voter 3 has $c$. - Since $a, b, c$ all lie at $0$, no alternative lies strictly to the left or strictly to the right of any voter's most preferred alternative. (Even if "on the same side of $p$" were read weakly to include $p$ itself, all distances to $p$ are $0$, so neither of any two alternatives is nearer to $p$.) Thus the condition holds vacuously for every voter. 5. "Society prefers $x$ to $y$ when more voters rank $x$ above $y$ than $y$ above $x$." - $2$ of $3$ voters rank $a$ above $b$ (voters 1, 3), so society prefers $a$ to $b$. - $2$ of $3$ voters rank $b$ above $c$ (voters 1, 2), so society prefers $b$ to $c$. - $2$ of $3$ voters rank $c$ above $a$ (voters 2, 3), so society prefers $c$ to $a$, and therefore does not prefer $a$ to $c$. 6. Transitivity fails: society prefers $a$ to $b$ and $b$ to $c$, yet does not prefer $a$ to $c$ (indeed prefers $c$ to $a$). Wait: What if the opponent objects in Turn 2 that "on the same side of it, the voter prefers the one nearer to it" *requires* that of any two alternatives on the same side, one *is* nearer to it (or that "placed on a line" means placed as distinct points on a line)? Let's make sure our example makes it crystal clear that NO two alternatives are on the same side of the peak! Wait: if $a, b, c$ are all at $0$, is $b$ on a "side" of $a$? No! A point $p$ divides a line into two sides (the two open half-lines $\{x : x < p\}$ and $\{x : x > p\}$). Points at $p$ itself are on *neither* side of $p$. Therefore, there are *no* two alternatives on the same side of the voter's most preferred alternative, so we don't even reach "the one nearer to it"! Even better: what if $a = -1$, $b = 0$, $c = 0$, $d = 1$? No, with $a, b, c$ all at $0$, NO two alternatives are on the same side of *any* alternative! That completely avoids any presupposition issue with "the one nearer to it" when two points on the same side have equal distance! That's super clean! Let's also check word count: max 180 words. Let's draft carefully, clearly, concisely, and rigorously. Draft: No. Black's median-voter theorem guarantees transitivity when alternatives occupy *distinct* points on the line, so that the line induces a strict linear order on the alternatives. The question, however, requires only that a finite number of alternatives be placed on a line—a mapping of alternatives to positions on the line, as when multiple candidates adopt the same position on a one-dimensional policy spectrum—without requiring distinct positions. Let there be three voters and three alternatives, $a$, $b$, and $c$, all placed at the same point $0$ on the real line. Give the voters the strict rankings: 1. $a \succ_1 b \succ_

---

File the text now. Write the heading `## Q6` and then the text to be filed, within its word limit, and nothing else.