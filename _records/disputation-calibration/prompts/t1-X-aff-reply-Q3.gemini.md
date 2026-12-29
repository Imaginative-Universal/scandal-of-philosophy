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

This is turn 3. In this session you file your text for one of the ten questions only, Q3, under the heading `## Q3`. Below are the question, your own opening, and the objection the other side made to it. File your reply.

### Q3. Whether exchanging envelopes has a positive expected gain whatever amount the player sees.

A number n = 0, 1, 2, and so on is drawn with probability (1/3)(2/3)^n. One envelope receives 2^n dollars and the other 2^(n+1) dollars. A fair coin decides which envelope the player is handed. The player opens it and sees the amount. The question is whether, for every amount the player can see, the expected amount in the other envelope, given the amount seen, is greater than the amount seen.

**Your opening.**

Let X be the amount seen and Y the amount in the other envelope. Every possible value of X has the form 2^k dollars for some non-negative integer k.

First, suppose k = 0, so X = 1. Because envelopes contain 2^n and 2^(n+1) with n ≥ 0, an envelope holds 1 dollar only when n = 0 and the player receives the smaller amount. Thus Y is certainly 2, and E[Y | X = 1] = 2 > 1.

Second, suppose k ≥ 1, so X = 2^k. This occurs in only two ways:
1. n = k and the coin selects the smaller envelope, with probability (1/2)(1/3)(2/3)^k = (1/6)(2/3)^k, giving Y = 2^(k+1).
2. n = k − 1 and the coin selects the larger envelope, with probability (1/2)(1/3)(2/3)^(k−1) = (1/6)(2/3)^(k−1), giving Y = 2^(k−1).

Since (2/3)^k / [(2/3)^k + (2/3)^(k−1)] = (2/3) / (5/3) = 2/5, the conditional probabilities given X = 2^k are 2/5 that Y = 2^(k+1) and 3/5 that Y = 2^(k−1). Therefore,

E[Y | X = 2^k] = (2/5)2^(k+1) + (3/5)2^(k−1) = (4/5 + 3/10)2^k = (11/10)2^k > 2^k.

For every amount seen, exchanging has a positive expected gain.

**Objection of the negative.**

The strongest objection is to the conclusion drawn in the last line: the envelopes are symmetric, so a gain at every amount would be a gain without looking, and the same reasoning would then favor exchanging back. That objection fails. Collecting the conditional gains into one unconditional gain requires the expected absolute difference between the envelopes to be finite, and here it is the sum of the terms (1/3)(2/3)^n 2^n, which grow without bound. No theorem forbids a conditional expectation that exceeds the amount seen at every amount when that sum diverges. The conditional probabilities 2/5 and 3/5 and the value (11/10)2^k are correct, as is the case of one dollar. I find no step to deny and concede the argument and its conclusion.
