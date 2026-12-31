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

This is turn 2. In this session you file your text for one of the ten questions only, Q4, under the heading `## Q4`. Below are the question and the other side's opening. File your objection.

### Q4. Whether 'possibly necessarily p' entails 'necessarily possibly p' in the modal logic S4.

S4 is the normal modal logic whose models are those in which the accessibility relation is reflexive and transitive. The question is whether the formula 'if possibly necessarily p, then necessarily possibly p' is true at every world of every such model, for every assignment of truth values to p.

**Opening of the affirmative.**

Take any reflexive, transitive model, any assignment of truth values to p, and any world w. If 'possibly necessarily p' is false at w, the conditional is true there. Suppose it is true at w.

1. Then w sees some world v at which 'necessarily p' is true, so p is true at every world that v sees.
2. Let u be any world that w sees.
3. Accessibility is reflexive and transitive, and u and v are both reached from w, so there is a world x that u and v both see.
4. Since v sees x, p is true at x, by 1. Since u sees x, 'possibly p' is true at u.
5. Since u was arbitrary among the worlds w sees, 'necessarily possibly p' is true at w.

So the conditional is true at w, and the model, the assignment and w were arbitrary. Steps 1, 2, 4 and 5 use only the truth conditions for 'possibly' and 'necessarily'.
