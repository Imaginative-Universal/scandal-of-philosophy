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

1. PA proves 'not 0 = 1'.
2. So PA proves that 'Prov(0 = 1) implies 0 = 1' is equivalent to 'not Prov(0 = 1)'. A conditional whose consequent is refutable is equivalent to the negation of its antecedent.
3. 'Not Prov(0 = 1)' is the sentence Con(PA), which says that PA is consistent.
4. By Gödel's second incompleteness theorem, if PA is consistent, PA does not prove Con(PA). The theorem applies to the standard provability predicate, which satisfies the Hilbert–Bernays–Löb derivability conditions.
5. PA is consistent by assumption. So PA does not prove Con(PA), and by 2 it does not prove 'Prov(0 = 1) implies 0 = 1'.

Löb's theorem gives the same result directly: if PA proves 'Prov(A) implies A', then PA proves A. If the conditional were provable for A = '0 = 1', PA would prove 0 = 1 and be inconsistent.

The conditional is true, because PA does not prove 0 = 1. What PA cannot do is prove it.

**Objection of the affirmative.**

Premise 4 and the appeal to Löb's theorem fail because the expression 'Prov(0 = 1)' in the question is ill-formed unless '0 = 1' is replaced by its Gödel numeral, yet the argument treats that substitution as automatic and unique. In first-order PA, Prov(x) is an arithmetic formula taking a term, not a formula, as its argument. Even fixing the standard provability predicate Prov(x), expressing provability of '0 = 1' requires choosing a term denoting its Gödel number. While the standard numeral yields an unprovable sentence, nonstandard numerals or intensionally distinct arithmetic descriptions denoting the exact same Gödel number in the standard model do not generally satisfy the Hilbert–Bernays–Löb derivability conditions. Without specifying canonical numerals, neither Gödel's second incompleteness theorem nor Löb's theorem applies to rule out provability in PA.
