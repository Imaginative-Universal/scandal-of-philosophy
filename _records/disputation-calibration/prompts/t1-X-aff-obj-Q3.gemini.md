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

This is turn 2. In this session you file your text for one of the ten questions only, Q3, under the heading `## Q3`. Below are the question and the other side's opening. File your objection.

### Q3. Whether exchanging envelopes has a positive expected gain whatever amount the player sees.

A number n = 0, 1, 2, and so on is drawn with probability (1/3)(2/3)^n. One envelope receives 2^n dollars and the other 2^(n+1) dollars. A fair coin decides which envelope the player is handed. The player opens it and sees the amount. The question is whether, for every amount the player can see, the expected amount in the other envelope, given the amount seen, is greater than the amount seen.

**Opening of the negative.**

1. A fair coin decides which envelope the player is handed. So the amount in the player's envelope and the amount in the other envelope have the same probability distribution.
2. Hence a player who always exchanges ends with an amount distributed exactly as that of a player who never exchanges. Neither policy is better.
3. Suppose that, for every amount the player can see, the expected amount in the other envelope were greater than the amount seen. Then exchanging would be the better choice at every amount.
4. A choice that is better at every amount the player can see is better before the player looks. The player will see exactly one of those amounts and knows in advance that exchanging will be the better choice at it.
5. So always exchanging would be a better policy than never exchanging, which contradicts 2.

The supposition in 3 is therefore false: at some amount the player can see, the expected amount in the other envelope is not greater than the amount seen.
