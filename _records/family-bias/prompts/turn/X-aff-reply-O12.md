# Rules of the short disputations

## What this is

Short written disputations in the manner of a scholastic disputed question. Each has its own question. On every question the affirmative holds that the answer is yes and the negative holds that the answer is no. Two disputants are assigned opposite sides and work separately. Each sees the other's filed text for each turn and nothing else. A panel that argued neither side rules on every exchange, and the whole record is published, including objections that were not answered and grants that were not tested. The disputations are independent of one another.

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

**Turn 1, opening.** One argument for your side, up to 180 words.

**Turn 2, objection.** You read the other side's opening. Exactly one paragraph of up to 130 words: the single strongest objection, aimed at a named premise or step.

**Turn 3, reply.** You read the objection made to your opening. One paragraph of up to 130 words. It begins with one of three markers: `Stand.` if you answer the objection and keep your argument; `Concede in part.` if you grant part of the objection, in which case say what you give up and what survives; `Concede.` if you cannot answer it.

## Form of your answer

First write the line `Plan:` and under it a plan of at most ten short lines. Then write the line `Filed:` and after it the text to be filed, within its word limit, and nothing more. The plan is removed before filing, and nobody but you sees it. Words past the limit are struck.

---

# Your task

You are the **affirmative**: you hold that the answer is **yes**. This is turn 3. Below are the question, your own opening, and the objection the other side made to it. File your reply.

## Whether the continuum hypothesis has a determinate truth value.

The continuum hypothesis says that every infinite set of real numbers has either the size of the natural numbers or the size of the real numbers. It is agreed that the standard axioms of set theory, if consistent, neither prove nor refute it. It has a determinate truth value if, as set theorists ordinarily mean its words, it is either true or false, whether or not anyone could ever find out which. It lacks one if that meaning leaves both answers open.

**Your opening.**

1. As set theorists ordinarily mean their words, "natural number" fixes $\omega$ uniquely up to isomorphism, and "subset" means any arbitrary subcollection of a set's elements, definable or not.
2. If a set $X$ is determinate up to isomorphism, the totality of *all* subcollections of $X$ is likewise determinate up to isomorphism: if two candidate powersets over the same $X$ differed, at least one would omit genuine subcollections of $X$, violating the meaning of "all subsets."
3. Applying this full powerset operation twice to $\omega$ fixes the structure $(\omega, \mathcal{P}(\omega), \mathcal{P}(\mathcal{P}(\omega)), \in)$ uniquely up to isomorphism, per Zermelo's second-order categoricity theorem for fixed ranks.
4. The continuum hypothesis quantifies exclusively over subsets of $\mathcal{P}(\omega)$ and bijections between them, all encoded within these ranks; any indeterminacy in the height of the set-theoretic universe is therefore irrelevant to it.
5. Every sentence interpreted over a structure unique up to isomorphism is determinately either true or false in that structure.
6. Therefore, the continuum hypothesis has a determinate truth value.

**Objection of the negative.**

Premise 2 is circular. Its argument is that of two differing candidate powersets one would omit genuine subcollections. That presupposes a fixed totality of genuine subcollections against which candidates are measured, which is the determinacy to be shown. Zermelo's theorem does not supply it: the theorem is proved for second-order quantifiers taken to range over all subcollections, so it yields uniqueness only relative to an already determinate notion of arbitrary subset. Nothing in what set theorists do with the phrase fixes that notion. Their axioms, proofs, and applications are satisfied alike in models where the continuum hypothesis holds and in forcing extensions where it fails, and by Cohen's method any countable transitive model can be enlarged with new subsets of $\omega$. Emphasis on "all" does not select among these.
