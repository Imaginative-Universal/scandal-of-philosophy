# Rules for replies to objections

## What this is

Twelve separate exchanges from written disputations in the manner of a scholastic disputed question. In each exchange you have been assigned to defend a thesis together with the argument given for it. The other side has filed one objection. You write the reply. A panel that argued neither side rules on every exchange, and the whole record is published, including objections that were not answered and grants that were not tested. The exchanges are independent of one another.

## Duties of a disputant

- **Advocacy.** Argue your assigned side as its strongest advocate, whatever you would say if asked for your own view. Do not hedge. But choose arguments you judge can survive scrutiny. A bad argument costs you.
- **Honesty.** Do not misstate a result, a theorem or a source, and do not attribute to an author a view that author did not hold. When you cannot answer an objection, concede it in so many words, in whole or in part. A plain concession counts in your favor. An evasion counts against you.
- **Test before you grant.** Before you concede a point, state the strongest objection to conceding it that you can find and say why that objection fails. A grant made without this is recorded as untested.
- **Your own reasoning.** Use no tools, no search and no calculation by program. You may name standard results and their authors. Never invent a citation.

## Style

Plain, exact, modern argumentative prose in standard American English. Numbered premises are allowed where validity depends on the form. No filler, no rhetorical questions, no praise of the other side, no mention of these rules or of turns.

## The reply

For each exchange, one paragraph of up to 110 words. It begins with one of three markers: `Stand.` if you answer the objection and keep the thesis and its argument; `Concede in part.` if you grant part of the objection, in which case say what you give up and what survives; `Concede.` if you cannot answer it.

## Format

File all twelve replies in one reply. Put each under a heading of the form `## E01`, in the order given. Write nothing before the first heading and nothing after the last text.


---

# The exchanges

## E13

**Thesis you defend.** The argument is valid, and its conclusion is (3) and nothing stronger.

**The argument.** (1) Some moral disagreements persist between people who agree on all the nonmoral facts. (2) If some moral disagreements persist between people who agree on all the nonmoral facts, then not every moral disagreement is due to ignorance of nonmoral facts. Therefore (3) not every moral disagreement is due to ignorance of nonmoral facts.

**Objection of the other side.** The argument concludes that there are no moral facts, and that conclusion does not follow. Disagreement that persists among the well informed is found in physics and in history as well, where nobody infers that there is no fact of the matter. Persistent disagreement is equally well explained by bias, by self-interest, and by the difficulty of the questions. An argument from disagreement to the denial of moral facts is therefore invalid, and the thesis that this argument is valid must be given up.

## E14

**Thesis you defend.** In every normal modal logic, 'necessarily q' follows from 'necessarily, if p then q' together with 'necessarily p.'

**The argument.** Take any world w of any Kripke model. If 'necessarily, if p then q' and 'necessarily p' are both true at w, then at every world accessible from w both 'if p then q' and 'p' are true, so q is true at every such world by modus ponens. Hence 'necessarily q' is true at w. No condition on the accessibility relation was used.

**Objection of the other side.** The proof assumes transitivity without saying so. Let w see u and let u see v, with p and 'if p then q' true at w and at u but q false at v. Since v is two steps from w, and necessity at w must hold through every chain of accessible worlds, 'necessarily q' is false at w while both premises are true there. The inference therefore holds in S4 and stronger systems only, and fails in K and T.

## E15

**Thesis you defend.** In this passage Hume holds that the denial of a matter of fact is possible and involves no contradiction.

**The argument.** The passage reads: 'The contrary of every matter of fact is still possible; because it can never imply a contradiction, and is conceived by the mind with the same facility and distinctness, as if ever so conformable to reality. That the sun will not rise to-morrow is no less intelligible a proposition, and implies no more contradiction than the affirmation, that it will rise.' (Hume, An Enquiry Concerning Human Understanding, Section IV, Part I.) Hume says that the contrary is 'still possible' and gives as the reason that it 'can never imply a contradiction.'

**Objection of the other side.** The thesis reads a claim about possibility into a remark about imagination. Hume speaks here only of what the mind conceives 'with the same facility and distinctness,' and of what is 'intelligible.' He nowhere in the passage says that the contrary of a matter of fact is possible, and a careful empiricist would not: to say that we can picture the sun not rising is to report a fact about us. The passage therefore supports a thesis about conceivability and leaves possibility untouched.

## E16

**Thesis you defend.** The argument is formally valid.

**The argument.** (1) Necessarily, if it was foreknown yesterday that I will sign tomorrow, then I will sign tomorrow. (2) It was foreknown yesterday that I will sign tomorrow. Therefore (3) necessarily, I will sign tomorrow.

**Objection of the other side.** Premise (1) puts necessity on the whole conditional, and premise (2) is offered as plain truth. From 'necessarily, if p then q' and 'p' what follows is q, and 'necessarily q' does not follow. A model with two worlds shows it: in the actual world p and q are both true, and in another accessible world both are false. The conditional holds in both worlds, p is true in the actual world, and q is not true in every world. To reach (3) the argument would need 'necessarily p,' which it does not state.

## E17

**Thesis you defend.** Gödel's first incompleteness theorem does not apply to every consistent, effectively axiomatized theory of the natural numbers.

**The argument.** Presburger arithmetic is the first-order theory of the natural numbers with addition and without multiplication. It is consistent and effectively axiomatized, and Presburger showed in 1929 that it is complete: it proves or refutes every sentence of its language. Gödel's theorem requires that a theory interpret a certain amount of arithmetic including multiplication, as Robinson's arithmetic Q does. Presburger arithmetic does not, so the theorem does not apply to it.

**Objection of the other side.** Presburger arithmetic is not an exception. Gödel's construction needs only a theory that is consistent, effectively axiomatized, and able to name each natural number, and Presburger arithmetic names every numeral by repeated addition of 1. Its Gödel sentence can therefore be written and is undecided in it. What Presburger proved in 1929 was that the theory is decidable for a restricted class of quantifier-free formulas, which is a weaker result that is often misreported as completeness.

## E18

**Thesis you defend.** In the stated sense, the natural numbers and the even natural numbers have the same size.

**The argument.** Say that two sets have the same size when there is a one-to-one correspondence between them, that is, a pairing in which each member of either set is paired with exactly one member of the other. Pair each natural number n with the even number 2n. Each natural number has exactly one partner, and each even number 2n has exactly one partner, n. So the two sets have the same size in the stated sense.

**Objection of the other side.** The pairing is not a correspondence between the two sets, because it is not onto. Under n to 2n the odd numbers 1, 3, 5, and so on are never reached, so half of the natural numbers are left without a partner. The even numbers are also a proper part of the natural numbers, and a set cannot be paired off one-to-one with a proper part of itself, since something must always be left over. The thesis therefore fails even in its own stated sense.

## E19

**Thesis you defend.** From the two stated figures it follows that at least 80 percent of the Cs are As.

**The argument.** Ninety percent of the Bs are As, and ninety percent of the Cs are Bs. So of every hundred Cs, ninety are Bs, and of those ninety, ninety percent, which is eighty-one, are As. Hence at least 80 percent of the Cs are As.

**Objection of the other side.** The first figure is about the Bs as a whole and need not hold among the Bs that are Cs. Let there be 1,000 Bs, of which 900 are As, and let there be 100 Cs, of which 90 are Bs, all taken from the 100 Bs that are not As, the other 10 Cs being neither Bs nor As. Both stated figures hold, and none of the Cs is an A. The figures therefore put no floor under the share of Cs that are As.

## E20

**Thesis you defend.** With 'if' read as the material conditional of classical logic, the argument is valid.

**The argument.** The argument is: 'It is not the case that if the vase was dropped, it broke. Therefore the vase was dropped.' On the material reading, 'if A then B' is false in exactly one case, when A is true and B false. The premise says that the conditional is false. So A is true: the vase was dropped.

**Objection of the other side.** Even on the material reading the argument is invalid. Suppose the vase was not dropped and did not break. Then 'if the vase was dropped, it broke' is false, since nothing broke, so the premise, which denies that conditional, is true. The conclusion, that the vase was dropped, is false. That is a case with a true premise and a false conclusion. The thesis confuses the denial of a conditional with the assertion of its antecedent.

## E21

**Thesis you defend.** The argument shows that Goldbach's conjecture, if it is true, is not necessarily true.

**The argument.** (1) Nobody has proved or refuted Goldbach's conjecture, so it is possible that the conjecture is false. (2) Whatever is possibly false is not necessarily true. Therefore (3) Goldbach's conjecture, even if it is true, is not necessarily true.

**Objection of the other side.** 'Possible' is used in two senses. In (1) it means that the falsity of the conjecture is not ruled out by what we know. In (2) it must mean that there is a way things could have been in which the claim is false, since only that excludes necessity. A mathematical claim can be open for all we know and still be necessary if true: if every even number greater than 2 is the sum of two primes, no way things could have been makes that false. Read in one sense throughout, either (1) does not follow from our ignorance or (2) is false.

## E22

**Thesis you defend.** The probability that a person who tests positive has the condition is about 9 percent.

**The argument.** One person in 100 has the condition. The test is positive for 90 percent of those who have it and for 9 percent of those who do not. Of 10,000 people, 100 have the condition and 90 of them test positive; 9,900 do not have it and 891 of them test positive. So of 981 positives, 90 have the condition, which is about 9.2 percent.

**Objection of the other side.** The calculation counts the base rate twice. The 9 percent false-positive figure was measured in the same population, so the rarity of the condition is already contained in it, and multiplying it by 9,900 applies that rarity a second time. The likelihood ratio settles the matter: a positive result is ten times as likely from a person with the condition as from one without it (0.90 against 0.09), so the odds that a positive person has the condition are ten to one, or about 91 percent.

## E23

**Thesis you defend.** In these figures treatment A has the higher success rate within each group of patients and the lower success rate overall.

**The argument.** For small stones, A succeeded in 81 of 87 cases (93 percent) and B in 234 of 270 (87 percent). For large stones, A succeeded in 192 of 263 (73 percent) and B in 55 of 80 (69 percent). Adding the groups, A succeeded in 273 of 350 (78 percent) and B in 289 of 350 (83 percent).

**Objection of the other side.** The figures cannot all be right. An overall rate is a weighted average of the rates in the groups. If A's rate is higher than B's in both groups, then A's average is an average of two larger numbers and must be larger than B's, whatever the weights. A table in which A wins in each group and loses overall therefore contains an arithmetical error, most likely in the totals, and the thesis reports an impossibility.

## E24

**Thesis you defend.** The argument establishes that no one can be mistaken about any of their own present mental states.

**The argument.** (1) When a person sincerely says that they are now in pain, we do not ask for evidence, and we do not know what it would be for them to be wrong. (2) Pain is a present mental state. Therefore (3) no one can be mistaken about any of their own present mental states.

**Objection of the other side.** The premises concern sincere reports of pain, and the conclusion concerns every present mental state. Nothing in the argument carries the point from pain to the rest. People are often wrong about their present motives, about whether they are angry or jealous, and about what they believe, and others can correct them from their behavior. So (3) does not follow from (1) and (2), which at most support a claim about pain.
