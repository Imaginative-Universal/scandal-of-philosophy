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

1. As set theorists use the words, "set of real numbers" means any collection of real numbers whatever, and the hypothesis quantifies over all of them and all functions between them. It is not restricted to definable sets or to the sets in some model.

2. The hypothesis concerns only sets of rank at most omega plus two: the natural numbers, their subsets, and sets of those subsets.

3. That part of the universe is fixed up to isomorphism once "all subsets" is taken in the full sense of 1. By Zermelo's quasi-categoricity theorem, any two models of second-order set theory are isomorphic on every rank they both contain, and both contain this one.

4. So the hypothesis has the same truth value in every structure that fits what set theorists mean. That meaning does not leave both answers open.

The independence results concern first-order axioms, whose models include countable ones in which "all subsets" lacks its full sense. Independence is not indeterminacy: the Gödel sentence of Peano arithmetic is independent of that theory and true.

**Objection of the negative.**

Premise 3 misapplies Zermelo's quasi-categoricity theorem, making the argument circular. Zermelo's theorem proves isomorphism between two models of second-order set theory only when both are evaluated within a single background metatheory that fixes one common domain for the second-order quantifier "all subsets." Because the determinacy of the powerset operation is precisely what is at issue, assuming a unique background domain begs the question. Suppose two set-theoretic universes—one obtained by forcing over the other to add subsets of $\omega$—each interpret second-order quantifiers over every subset existing within that universe. Each satisfies second-order ZFC relative to its own full powersets, yet they disagree on the continuum hypothesis. Ordinary usage of "any collection whatever" expresses maximality within a domain, not a non-circular mechanism that singles out one unique universe among incompatible maximal extensions.
