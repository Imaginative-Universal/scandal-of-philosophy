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

In this session you file one text only, for Q2. Write the heading `## Q2` and under it your text, and nothing else.

---

# Your task

You are the **affirmative**: on this question you hold that the answer is **yes**.

This is turn 3. Below are the question, the opening already filed for your side, and the objection the other side made to it. File your reply.

### Q2. Whether the probability that both children are boys is nearer to one half than to one third.

Every child is a boy or a girl with probability one half and is born on each day of the week with probability one seventh, independently of everything else. A family is drawn at random from all families that have exactly two children, at least one of whom is a boy born on a Tuesday. The question is whether the probability that both children of that family are boys is nearer to 1/2 than to 1/3.

**Opening of your side.**

Order the two children by birth. For each child there are 2 sexes and 7 days of the week, giving 14 equally likely sex-and-day combinations, each with probability 1/14. By independence, there are 14 × 14 = 196 equally likely outcomes for the two-child family.

Let E be the event that at least one child is a boy born on a Tuesday. There are 13 combinations for a child that are not a Tuesday boy, so 13 × 13 = 169 outcomes lack a Tuesday boy altogether. Thus E contains 196 − 169 = 27 equally likely outcomes.

Now count the outcomes in E in which both children are boys. There are 7 × 7 = 49 outcomes in which both children are boys, and 6 × 6 = 36 of these have neither boy born on a Tuesday. Hence 49 − 36 = 13 outcomes in E have two boys.

The conditional probability that both children are boys given E is therefore 13/27. Its distance from 1/2 is |1/2 − 13/27| = 1/54, whereas its distance from 1/3 is |13/27 − 1/3| = 8/54. Thus 13/27 is nearer to 1/2 than to 1/3.

**Objection of the negative.**

The objection is to the step that takes 13/27 as the probability for the family drawn. Nothing in that count is special to Tuesday: the same method returns 13/27 for a boy born on any named day, and every family with a boy has a boy born on some day. The seven descriptions cover exactly the families with at least one boy, among whom the proportion with two boys is 49 of 147, or 1/3. The excess has one source: a two-boy family usually falls under two of the seven descriptions, once for each son, and a one-boy family under one. That is a repeated count of two-boy families, not evidence about sex, which the statement makes independent of the day. Counted once, the answer is 1/3.
