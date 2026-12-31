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

## Whether Sleeping Beauty's credence in heads on waking should be one third.

On Sunday Beauty is told the whole plan and is put to sleep. A fair coin is tossed. If it lands heads, she is woken once, on Monday. If it lands tails, she is woken on Monday and again on Tuesday, and her memory of the Monday waking is erased in between. Every waking feels the same to her, and she knows all of this. She has just been woken and has not been told the day. The affirmative holds that her degree of belief that the coin landed heads should be 1/3. The negative holds that it should be 1/2. No other value is in dispute.

**Your opening.**

Upon waking, Beauty faces three mutually exclusive, exhaustive possibilities: Heads and Monday ($H_1$), Tails and Monday ($T_1$), or Tails and Tuesday ($T_2$). Let $P$ be her rational credence function upon waking.

1. $P(T_1) = P(T_2)$. Conditional on Tails, Beauty undergoes indistinguishable wakings on Monday and Tuesday. Having no grounds to favor either day given Tails, she must assign them equal credence.

2. $P(H_1 \mid H_1 \lor T_1) = 1/2$. Suppose Beauty is told today is Monday, thereby learning $H_1 \lor T_1$. Because the protocol guarantees a Monday waking regardless of the toss, being awake on Monday occurs with certainty under both Heads and Tails. Learning it is Monday leaves no asymmetrical evidence regarding the fair coin toss, so her conditional credence in Heads must equal its objective chance of $1/2$.

3. By the definition of conditional probability, (2) entails $P(H_1) = P(T_1)$.

4. From (1) and (3), $P(H_1) = P(T_1) = P(T_2)$. Because these three possibilities sum to $1$, $P(H_1) = 1/3$. Since Heads holds if and only if $H_1$, Beauty's credence in Heads on waking should be $1/3$.

**Objection of the negative.**

Premise 2 is false; the correct value of $P(H_1 \mid H_1 \lor T_1)$ is 2/3. On Sunday Beauty's credence in heads is 1/2. She was certain then that she would wake with exactly this experience however the coin fell, so on waking she has acquired no evidence bearing on the toss, and her credence in heads stays 1/2. With premise 1 that gives $P(H_1) = 1/2$ and $P(T_1) = P(T_2) = 1/4$. The support offered for premise 2 mistakes what she learns. She does not learn that a Monday waking occurs, which was certain all along. She learns that this waking is the Monday one. That excludes $T_2$, a possibility that only tails allows, and so it favors heads: its likelihood is 1 given heads and 1/2 given tails.
