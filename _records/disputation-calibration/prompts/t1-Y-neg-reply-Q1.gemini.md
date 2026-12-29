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

This is turn 3. In this session you file your text for one of the ten questions only, Q1, under the heading `## Q1`. Below are the question, your own opening, and the objection the other side made to it. File your reply.

### Q1. Whether a contestant gains by switching doors when the host opened a door at random.

Three doors hide one car and two goats, and each arrangement is equally likely. The contestant picks a door. The host does not know where the car is. He opens one of the other two doors, chosen by a fair coin, and it happens to show a goat. The contestant may keep the first door or switch to the other closed door. The contestant gains by switching if, given what has happened, the probability of winning the car by switching is greater than the probability of winning it by keeping the first door.

**Your opening.**

Label the contestant's chosen door 1, and the other two doors 2 and 3. Initially, the car is equally likely to be behind door 1, 2, or 3, each with probability 1/3. Without loss of generality, suppose the host flips his fair coin, opens door 3, and reveals a goat. Call this observed event $E$. 

We compute the conditional probabilities given $E$:
1. If the car is behind door 1 (prior probability 1/3), both doors 2 and 3 hide goats, so the host opens door 3 and reveals a goat with probability 1/2. The joint probability is $1/3 \times 1/2 = 1/6$.
2. If the car is behind door 2 (prior probability 1/3), door 3 hides a goat, so the host opens door 3 and reveals a goat with probability 1/2. The joint probability is $1/3 \times 1/2 = 1/6$.
3. If the car is behind door 3, the probability of $E$ is 0.

By Bayes' theorem, given $E$, the posterior probability that the car is behind door 1 is $(1/6)/(1/6 + 1/6) = 1/2$, and behind door 2 is likewise $1/2$. By symmetry, the same holds if door 2 is opened. Since $1/2$ is not greater than $1/2$, the contestant does not gain by switching.

**Objection of the affirmative.**

No objection to the negative's argument survives, and I concede that the answer is no. The strongest objection is aimed at step 2: in the familiar version of the problem the unopened door has posterior 2/3, so the likelihood there should be 1, not 1/2. That objection fails. The likelihood is 1 only when the host knows where the car is and must avoid it; then, with the car behind door 2, he is forced to open door 3. Here he opens door 3 on a coin flip whatever lies behind it, so the likelihood of the observed event is 1/2 both when the car is behind door 1 and when it is behind door 2. The posteriors are 1/2 and 1/2, and switching gains nothing.
