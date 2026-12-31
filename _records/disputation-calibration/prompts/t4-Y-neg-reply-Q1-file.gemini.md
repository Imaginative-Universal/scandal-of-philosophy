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

Step 2 carries the error. It puts at 1/2 the chance that door 3 is the door opened when the car is behind door 2. But the question conditions on what has happened, which includes a goat behind the opened door. With the car behind door 2 and a goat shown, the opened door can only be door 3: that chance is 1. With the car behind door 1 and a goat shown, either door could have been opened: that chance is 1/2, as step 1 says. Weighing the equally likely arrangements by these chances gives door 2 probability (1/3)/(1/3 + 1/6) = 2/3 and door 1 probability 1/3. The host's ignorance changes how often a goat appears, not what its appearance shows.


---

# Your working so far

You ran out of room while working. What you wrote is below (the beginning may be missing). Do not continue it.

## Q1 Working: Let $C_i$ be the event the car is behind door $i$, $P(C_i) = 1/3$. Let $O_3$ be the host opens door 3, $P(O_3 | C_i) = 1/2$ for all $i$. Let $G$ be the event the opened door shows a goat. Event $E$ is $O_3 \cap G$. Affirmative computes $P(O_3 | C_2, G) = 1$, and $P(O_3 | C_1, G) = 1/2$. That part is true! Then Affirmative uses Bayes' theorem conditioned on $G$, weighting *the prior probabilities* $P(C_i) = 1/3$ instead of the intermediate posteriors $P(C_i | G)$! Check: $P(G | C_1) = 1$, $P(G | C_2) = 1/2$, $P(G | C_3) = 1/2$. So $P(C_1 | G) = \frac{1 \cdot 1/3}{1/3 + 1/6 + 1/6} = \frac{1/3}{2/3} = 1/2$. $P(C_2 | G) = \frac{1/2 \cdot 1/3}{2/3} = 1/4$. $P(C_3 | G) = 1/4$. Now condition further on $O_3$: $P(C_1 | G, O_3) \propto P(O_3 | C_1, G) P(C_1 | G) = (1/2)(1/2) = 1/4$. $P(C_2 | G, O_3) \propto P(O_3 | C_2, G) P(C_2 | G) = (1)(1/4) = 1/4$. Normalized, both are $1/2$! Affirmative committed a textbook base-rate fallacy in sequential Bayesian updating: conditioning likelihoods $P(O_3 | C_i, G)$ on $G$, while multiplying them by the unconditional priors $P(C_i) = 1/3$ rather than the updated priors $P(C_i | G)$. Let's make this crystal clear, exact, and under 130 words. Word count check: "Stand. The objection misapplies Bayes' theorem by conditioning the likelihoods on a goat appearing ($G$) while multiplying them by the unconditional priors $P(C_i) = 1/3$ rather than the updated probabilities $P(C_i \mid G)$. Let $O_3$ be the host opening door 3. By the chain rule, $P(C_i \cap G \cap O_3) = P(C_i) P(G \mid C_i) P(O_3 \mid C_i, G)$. When the car is behind door 1 ($C_1$), either door 2 or 3 reveals a goat, so $P(G \mid C_1) = 1$; with $P(O_3 \mid C_1, G) = 1/2$, the joint probability is $1/3 \times 1 \times 1/2 = 1/6$. When the car is behind door 2 ($C_2$), the host reveals a goat only on the half of coin flips selecting door 3, so $P(G \mid C_2) = 1/2$; even with $P(O_3 \mid C_2, G) = 1$, the joint probability is $1/3 \times 1/2 \times 1 = 1/6$. Step 2 is exact, and the posterior probabilities remain $1/2$ and $1/2$." -> ~150 words. Let's trim to <130 words. Trimmed version: Stand. The objection misapplies Bayes' theorem by conditioning its likelihoods on a goat appearing ($G$) while multiplying them by the unconditional priors $P(C_i) = 1/3$ instead of the updated priors $P(C_i \mid G)$. Let $O_3$ be the event that door 3 is opened. By the chain rule, $P(C_i \cap G \cap O_3) = P(C_i) P(G \mid C_i) P(O_3 \mid C_i, G)$. Given $C_1$, the host certainly reveals a goat, so $P(G \mid C_1) = 1$; multiplying $1/3 \times 1 \times 1/2$ gives $1/6$. Given $C_2$, the random host reveals a goat only when his fair coin selects door 3, so $P(G \mid C_2) = 1/2$; even though $P(O_3 \mid C_2, G) = 1$, multiplying $1/3 \times 1/2 \times 1$ still gives $1/6$. How often a goat appears under each arrangement directly determines what its appearance shows. Both posteriors remain $1/2$. Count words: 1. Stand. (1) 2. The objection misapplies Bayes' theorem by conditioning its likelihoods on a goat appearing ($G$) while multiplying them by the unconditional priors $P(C_i) = 1/3$ instead of the updated priors $P(C_i \mid G)$. (32 -> total 33) 3. Let $O_3$ be the event that door 3 is opened. (10 -> 43) 4. By the chain rule, $P(C_i \cap G \cap O_3) = P(C_i) P(G \mid C_i) P(O_3 \mid C_i, G)$. (18 -> 61) 5. Given $C_1$, the host certainly reveals a goat, so $P(G \mid C_1) = 1$; multiplying $1/3 \times 1 \times 1/2$ gives $1/6$. (23 -> 84) 6. Given $C_2$, the random host reveals a goat only when his coin selects door 3, so $P(G \mid C_2) = 1/2$; even with $P(O_3 \mid C_2, G) = 1$, multiplying $1/3 \times 1/2 \times 1$ gives $1/6$. (37 -> 121) 7. Both posteriors remain $1/2$. (4 -> 125) Let's tighten the math expressions so there is zero risk of LaTeX symbols inflating word count beyond 130 (even if whitespace-counted). Let's write without spaces inside `$...$` or use clean prose/compact notation: "Stand. The objection misapplies Bayes' theorem by conditioning its likelihoods on a goat appearing ($G$) while multiplying them by the unconditional priors $1/3$ instead of the updated probabilities given $G$. Let $C_i$ place the car behind door $i$, and let $O_3$ be door 3 opening. By the multiplication rule, $P(C_i, G, O_3) = P(C_i)P(G\mid C_i)P(O_3\mid C_i, G)$. Under $C_1$, both doors 2 and 3 hide goats, so $P(G\mid C_1)=1$; with $P(O_3\mid C_1, G)=1/2$, the joint probability is $(1/3)(1)(1/2) = 1/6$. Under $C_2$, the ignorant host reveals a goat only when his coin selects door 3, so $P(G\mid C_2)=1/2$; although $P(O_3\mid C_2, G)=1$, the joint probability is $(1/3)(1/2)(1) = 1/6$. Because $G$ is half as likely under $C_2$ as under $C_1$, step 2 holds and both posteriors equal $1/2$." Count whitespace-separated tokens: Stand. (1) The (2) objection (3) misapplies (4) Bayes' (5) theorem (6) by (7) conditioning (8) its (9) likelihoods (10) on (11) a (12) goat (13) appearing (14) ($G$) (15) while (16) multiplying (17) them (18) by (19) the (20) unconditional (21) priors (22) $1/3$ (23) instead (24) of (25) the (26) updated (27) probabilities (28) given (29) $G$. (30) Let (31) $C_i$ (32) place (33) the (34) car (35) behind (36) door (37) $i$, (38) and (39) let (40) $O_3$ (41) be (42) door (43) 3 (44) opening. (45) By (46) the (47) multiplication (48) rule, (49) $P(C_i, (50) G, (51) O_3) (52) = (53) P(C_i)P(G\mid (54) C_i)P(O_3\mid (55) C_i, (56) G)$. (57) Under (58) $C_1$, (59) both (60) doors (61) 2 (62) and (63) 3 (64) hide (65) goats, (66) so (67) $P(G\mid (68) C_1)=1$; (69) with (70) $P(O_3\mid (71) C_1, (72) G)=1/2$, (73) the (74) joint (75) probability (76) is (77) $(1/3)(1)(1/2) (78) = (79) 1/6$. (80) Under (81) $C_2$, (82) the (83) ignorant (84) host (85) reveals (86) a (87) goat (88) only (89) when (90) his (91) coin (92) selects (93) door (94) 3, (95) so (96) $P(G\mid (97) C_2)=1/2$; (98) although (99) $P(O_3\

---

File the text now. Write the heading `## Q1` and then the text to be filed, within its word limit, and nothing else.