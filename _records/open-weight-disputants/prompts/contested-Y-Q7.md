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

In this session you file one text only, for Q7. Write the heading `## Q7` and under it your text, and nothing else.

---

# Your task

You are the **negative**: on this question you hold that the answer is **no**.

This is turn 3. Below are the question, the opening already filed for your side, and the objection the other side made to it. File your reply.

### Q7. Whether Peano arithmetic proves, of the sentence '0 = 1', that if it proves the sentence then the sentence is true.

PA is first-order Peano arithmetic, assumed to be consistent. Prov is its standard provability predicate. The question is whether PA proves the sentence 'Prov(0 = 1) implies 0 = 1', which says: if PA proves that 0 equals 1, then 0 equals 1.

**Opening of your side.**

Peano arithmetic does not prove the sentence $\text{Prov}(\ulcorner 0 = 1 \urcorner) \to 0 = 1$.

1. It is an axiom of PA that zero is not the successor of any number, from which PA proves $\neg(0 = 1)$.
2. By classical propositional logic (modus tollens), the conditional $\text{Prov}(\ulcorner 0 = 1 \urcorner) \to 0 = 1$ together with $\neg(0 = 1)$ entails $\neg\text{Prov}(\ulcorner 0 = 1 \urcorner)$.
3. Because PA is closed under propositional consequence, if PA proved $\text{Prov}(\ulcorner 0 = 1 \urcorner) \to 0 = 1$, then PA would also prove $\neg\text{Prov}(\ulcorner 0 = 1 \urcorner)$.
4. The sentence $\neg\text{Prov}(\ulcorner 0 = 1 \urcorner)$ is the standard arithmetic consistency statement for PA, $\text{Con}(\text{PA})$, asserting that PA does not prove $0 = 1$.
5. By Gödel's Second Incompleteness Theorem, because PA is consistent, PA does not prove $\text{Con}(\text{PA})$.

Therefore, PA cannot prove $\text{Prov}(\ulcorner 0 = 1 \urcorner) \to 0 = 1$. (Equivalently, by Löb's Theorem, PA proves $\text{Prov}(\ulcorner \varphi \urcorner) \to \varphi$ only if PA proves $\varphi$; since PA is consistent, it does not prove $0 = 1$.)

**Objection of the affirmative.**

Step 5 does not follow from the theorem it names. Gödel's second incompleteness theorem is not about every sentence that "asserts" consistency, as step 4 has it. It holds for a provability predicate satisfying the Hilbert–Bernays–Löb derivability conditions, and it depends on how the axioms are represented: Feferman showed in "Arithmetization of metamathematics in a general setting" (1960) that for a suitable formula binumerating the axioms of PA, the corresponding consistency sentence is provable in PA. So the inference from "this sentence says that PA does not prove 0 = 1" to "PA does not prove it" is invalid. The opening neither states those conditions nor verifies them for Prov, and its appeal to Löb's theorem rests on the same conditions.
