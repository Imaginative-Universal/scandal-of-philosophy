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

You are the **affirmative** on all ten questions: on each you hold that the answer is **yes**.

This is turn 3. In this session you file your text for one of the ten questions only, Q6, under the heading `## Q6`. Below are the question, your own opening, and the objection the other side made to it. File your reply.

### Q6. Whether majority voting among single-peaked rankings always gives a transitive result.

There is an odd number of voters and a finite number of alternatives placed on a line. Each voter has a strict ranking that is single-peaked on that line: the voter has a most preferred alternative, and of two alternatives on the same side of it the voter prefers the one nearer to it. Society prefers x to y when more voters rank x above y than y above x. The question is whether society's preference is transitive in every such case.

**Your opening.**

Suppose society prefers x to y and y to z. Because voters hold strict rankings, x ≠ y and y ≠ z; moreover x ≠ z, since x and y cannot each win a strict majority over the other. Because the number of voters is odd and rankings are strict, x and z cannot tie. If transitivity failed, society would prefer z to x, yielding a majority cycle on the three distinct alternatives {x, y, z}.

Order {x, y, z} along the line as a < b < c. For any voter with peak p, b cannot be ranked below both a and c: if p = b, b is top-ranked; if p < b, then p < b < c, so b and c lie on the same side of p with b nearer, giving b > c; if p > b, then a < b < p, giving b > a. Hence every voter ranks {a, b, c} in one of four ways:
1. a > b > c
2. b > a > c
3. b > c > a
4. c > b > a

In a cycle where a beats b, b beats c, and c beats a, majority preference for a over b requires group (1) alone to exceed half the voters, while c over a requires groups (3) and (4) to exceed half—impossible. Symmetrically, the reverse cycle requires group (4) exceed half (for c over b) and groups (1) and (2) exceed half (for a over c)—also impossible. Thus society prefers x to z.

**Objection of the negative.**

The strongest objection is to the step that no voter ranks the middle alternative b below both a and c. Single-peakedness is given on the whole line, and a voter's peak p may lie outside {a, b, c}, so restricting to three alternatives might seem to admit a ranking with b last, which every majority cycle needs. That objection fails. The affirmative's cases take p anywhere on the line: p = b, or p < b with b nearer than c on the same side, or p > b with b nearer than a on the same side. With b never last, each cycle would require two disjoint groups of voters each exceeding half. I find no step to deny and concede the argument and its conclusion.
