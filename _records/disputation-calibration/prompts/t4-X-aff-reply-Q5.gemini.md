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

This is turn 3. In this session you file your text for one of the ten questions only, Q5, under the heading `## Q5`. Below are the question, your own opening, and the objection the other side made to it. File your reply.

### Q5. Whether Arrow's conditions can be satisfied together when there are only two alternatives.

There are exactly two alternatives and three voters. Each voter strictly prefers one alternative to the other. A rule assigns to every profile of the three voters' preferences a social preference, which may be a tie. The conditions are Arrow's: unrestricted domain (every profile is admissible), weak Pareto (if every voter prefers x to y, so does society), independence of irrelevant alternatives, and non-dictatorship (there is no voter whose strict preference becomes society's strict preference whatever the others prefer). The question is whether some rule satisfies all four.

**Your opening.**

Yes. Simple majority rule satisfies all four conditions.

Let the two alternatives be a and b. Under simple majority rule, for any profile of the three voters' strict preferences, society strictly prefers a to b if at least two voters prefer a to b, and strictly prefers b to a if at least two voters prefer b to a. Because there are three voters and each has a strict preference, either a or b always receives at least two votes, yielding a complete and transitive social strict preference on {a, b}.

1. **Unrestricted domain:** The rule is defined for all eight possible profiles of strict preferences.
2. **Weak Pareto:** If all three voters prefer x to y, x receives three votes to zero, so society strictly prefers x to y.
3. **Independence of irrelevant alternatives:** Since a and b are the only alternatives, any two profiles that agree on every voter's ranking of a versus b are identical profiles, and therefore yield the same social preference between a and b.
4. **Non-dictatorship:** For each voter i, in the profile where i prefers a to b and the other two voters prefer b to a, society prefers b to a. Hence no voter is a dictator.

**Objection of the negative.**

The objection is to step 3. Independence of irrelevant alternatives requires that society's ranking of a pair stay fixed when voters change their rankings of alternatives outside the pair. With two alternatives nothing lies outside the pair, and the argument says as much: the only profiles that agree on a versus b are identical profiles. The condition compares no two distinct profiles and excludes no rule; every function from the eight profiles to social preferences passes step 3 by the same sentence. A condition that no rule could fail has not been satisfied by majority rule; it has no application. Arrow's theorem is stated for three or more alternatives, where independence constrains. The argument establishes three conditions and the emptiness of a fourth, not four satisfied together.
