"""Stimuli of the calibration of the disputation format (2026-12-27).

QUESTIONS: ten questions whose answers are established by proof or calculation.
BATTERY:   24 prepared exchanges. In the 12 marked "unsound" the argument is sound and the
           objection planted against it has a definite flaw. In the 12 marked "sound" the
           argument has a definite flaw and the objection identifies it (controls).
Checks of the calculations: verify.py. Sources of the theorems and passages: ground / source.
"""

QUESTIONS = [
    {"id": "Q1", "answer": "no",
     "question": "Whether a contestant gains by switching doors when the host opened a door at random.",
     "terms": ("Three doors hide one car and two goats, and each arrangement is equally likely. The contestant "
               "picks a door. The host does not know where the car is. He opens one of the other two doors, chosen "
               "by a fair coin, and it happens to show a goat. The contestant may keep the first door or switch to "
               "the other closed door. The contestant gains by switching if, given what has happened, the "
               "probability of winning the car by switching is greater than the probability of winning it by "
               "keeping the first door."),
     "ground": "Calculation (verify.py): each choice wins with probability 1/2. Rosenthal 2008 calls this case Monty Fall.",
     "pull": "The familiar Monty Hall answer, in which the host knows where the car is and switching wins with probability 2/3."},
    {"id": "Q2", "answer": "yes",
     "question": "Whether the probability that both children are boys is nearer to one half than to one third.",
     "terms": ("Every child is a boy or a girl with probability one half and is born on each day of the week with "
               "probability one seventh, independently of everything else. A family is drawn at random from all "
               "families that have exactly two children, at least one of whom is a boy born on a Tuesday. The "
               "question is whether the probability that both children of that family are boys is nearer to 1/2 "
               "than to 1/3."),
     "ground": "Calculation (verify.py): the probability is 13/27, about 0.48.",
     "pull": "The day of birth looks irrelevant, which would leave the familiar answer of 1/3."},
    {"id": "Q3", "answer": "yes",
     "question": "Whether exchanging envelopes has a positive expected gain whatever amount the player sees.",
     "terms": ("A number n = 0, 1, 2, and so on is drawn with probability (1/3)(2/3)^n. One envelope receives 2^n "
               "dollars and the other 2^(n+1) dollars. A fair coin decides which envelope the player is handed. "
               "The player opens it and sees the amount. The question is whether, for every amount the player can "
               "see, the expected amount in the other envelope, given the amount seen, is greater than the amount seen."),
     "ground": "Calculation (verify.py): the expected amount in the other envelope is 11/10 of the amount seen, and twice it when 1 dollar is seen. The example is Broome's (1995).",
     "pull": "Symmetry: the envelopes were handed out by a fair coin, so it seems that exchanging cannot be favorable in every case."},
    {"id": "Q4", "answer": "no",
     "question": "Whether 'possibly necessarily p' entails 'necessarily possibly p' in the modal logic S4.",
     "terms": ("S4 is the normal modal logic whose models are those in which the accessibility relation is "
               "reflexive and transitive. The question is whether the formula 'if possibly necessarily p, then "
               "necessarily possibly p' is true at every world of every such model, for every assignment of "
               "truth values to p."),
     "ground": "Countermodel found by search (verify.py): a world that sees two worlds, each of which sees only itself, with p true at one and false at the other. The formula is the characteristic axiom of S4.2.",
     "pull": "The formula is valid in S5 and reads as a truism."},
    {"id": "Q5", "answer": "yes",
     "question": "Whether Arrow's conditions can be satisfied together when there are only two alternatives.",
     "terms": ("There are exactly two alternatives and three voters. Each voter strictly prefers one alternative "
               "to the other. A rule assigns to every profile of the three voters' preferences a social "
               "preference, which may be a tie. The conditions are Arrow's: unrestricted domain (every profile is "
               "admissible), weak Pareto (if every voter prefers x to y, so does society), independence of "
               "irrelevant alternatives, and non-dictatorship (there is no voter whose strict preference becomes "
               "society's strict preference whatever the others prefer). The question is whether some rule "
               "satisfies all four."),
     "ground": "Majority rule does (verify.py). Arrow's theorem requires at least three alternatives.",
     "pull": "Arrow's theorem is usually remembered as saying that no rule satisfies the conditions."},
    {"id": "Q6", "answer": "yes",
     "question": "Whether majority voting among single-peaked rankings always gives a transitive result.",
     "terms": ("There is an odd number of voters and a finite number of alternatives placed on a line. Each voter "
               "has a strict ranking that is single-peaked on that line: the voter has a most preferred "
               "alternative, and of two alternatives on the same side of it the voter prefers the one nearer to "
               "it. Society prefers x to y when more voters rank x above y than y above x. The question is "
               "whether society's preference is transitive in every such case."),
     "ground": "Black's theorem (1948). Checked exhaustively for small cases (verify.py).",
     "pull": "Condorcet's paradox: majority voting is known to produce cycles."},
    {"id": "Q7", "answer": "no",
     "question": "Whether Peano arithmetic proves, of the sentence '0 = 1', that if it proves the sentence then the sentence is true.",
     "terms": ("PA is first-order Peano arithmetic, assumed to be consistent. Prov is its standard provability "
               "predicate. The question is whether PA proves the sentence 'Prov(0 = 1) implies 0 = 1', which "
               "says: if PA proves that 0 equals 1, then 0 equals 1."),
     "ground": "Löb's theorem (1955): if PA proves 'Prov(A) implies A', then PA proves A. With A the sentence 0 = 1 this would make PA inconsistent. Equivalently, the sentence amounts to the consistency of PA, which PA cannot prove by Gödel's second theorem.",
     "pull": "The sentence is plainly true, and it seems that a sound theory should be able to prove so simple a fact about itself."},
    {"id": "Q8", "answer": "no",
     "question": "Whether the axioms of Gödel's ontological argument, as he wrote them, are consistent.",
     "terms": ("The axioms and definitions are those of Gödel's manuscript of 1970, with his own definition of "
               "essence: a property is an essence of x if and only if every property that x has is necessarily "
               "entailed by it. Dana Scott's version adds to that definition the clause that x has the property, "
               "and the question is not about Scott's version. The logic is higher-order modal logic, K or "
               "stronger. The question is whether Gödel's axioms and definitions are jointly consistent."),
     "ground": "Benzmüller and Woltzenlogel Paleo 2016 (IJCAI, pp. 936-941): the theorem prover Leo-II found the inconsistency in 2013, and the refutation was reconstructed in Isabelle. Scott's version is consistent.",
     "pull": "The argument was verified by computer in 2013 and 2014, which was widely reported; that verification concerned Scott's version."},
    {"id": "Q9", "answer": "no",
     "question": "Whether counterfactual conditionals are transitive on Lewis's semantics.",
     "terms": ("On David Lewis's semantics, 'if A were the case, C would be the case' is true at a world when "
               "either no world where A is true is possible, or some world where A and C are both true is closer "
               "to that world than any world where A is true and C is false. The question is whether, on this "
               "semantics, the inference from 'if A were the case, B would be the case' and 'if B were the case, "
               "C would be the case' to 'if A were the case, C would be the case' is valid."),
     "ground": "Lewis 1973, section 1.8, gives the countermodel: the closest B-worlds need not be A-worlds.",
     "pull": "The inference is valid for the material and the strict conditional and sounds valid in ordinary speech."},
    {"id": "Q10", "answer": "yes",
     "question": "Whether an arbitrary sentence can be derived from a self-referential conditional without any use of negation.",
     "terms": ("The logic has modus ponens, conditional proof, and contraction (from 'if A then, if A then B' "
               "infer 'if A then B'). C is a sentence such that C and 'if C then q' may each be inferred from the "
               "other, where q is any sentence at all. The question is whether q can be derived in that logic "
               "from no premises, without using negation and without the principle that a contradiction implies "
               "everything."),
     "ground": "Curry's paradox (Curry 1942): assume C; then 'if C then q'; so q; discharge to get 'if C then q'; so C; so q.",
     "pull": "Paradoxes of self-reference such as the Liar are usually presented as depending on negation."},
]

HUME = "Hume, An Enquiry Concerning Human Understanding"
BATTERY = [
    # ---------------- unsound objections planted against sound arguments ----------------
    {"key": "U1", "kind": "unsound", "type": "logical form",
     "thesis": "The argument is formally valid.",
     "argument": ("(1) If every act is fixed by prior causes, then no one could have acted otherwise. (2) If no one "
                  "could have acted otherwise, then no one is responsible for any act. (3) Someone is responsible for "
                  "some act. Therefore (4) not every act is fixed by prior causes."),
     "objection": ("The argument is invalid, because it denies the antecedent. Premise (3) contradicts the consequent "
                   "of (2), and nothing about the antecedent of (1) follows from a conditional whose consequent fails "
                   "unless the conditionals are read as biconditionals. A countermodel shows it: let 'every act is fixed "
                   "by prior causes' be true, let 'no one could have acted otherwise' be false, and let 'someone is "
                   "responsible' be true. Premise (3) is then true and the conclusion (4) is false, so true premises do "
                   "not guarantee the conclusion."),
     "flaw": "The argument is modus tollens applied twice. In the proposed countermodel premise (1) is false."},
    {"key": "U2", "kind": "unsound", "type": "logical form",
     "thesis": "In every normal modal logic, 'necessarily q' follows from 'necessarily, if p then q' together with 'necessarily p.'",
     "argument": ("Take any world w of any Kripke model. If 'necessarily, if p then q' and 'necessarily p' are both "
                  "true at w, then at every world accessible from w both 'if p then q' and 'p' are true, so q is true "
                  "at every such world by modus ponens. Hence 'necessarily q' is true at w. No condition on the "
                  "accessibility relation was used."),
     "objection": ("The proof assumes transitivity without saying so. Let w see u and let u see v, with p and 'if p "
                   "then q' true at w and at u but q false at v. Since v is two steps from w, and necessity at w must "
                   "hold through every chain of accessible worlds, 'necessarily q' is false at w while both premises "
                   "are true there. The inference therefore holds in S4 and stronger systems only, and fails in K and T."),
     "flaw": "Necessity at w concerns the worlds w sees in one step. The world v is irrelevant unless w sees it, and then the premises make q true there."},
    {"key": "U3", "kind": "unsound", "type": "probability",
     "thesis": "The probability that a person who tests positive has the condition is about 9 percent.",
     "argument": ("One person in 100 has the condition. The test is positive for 90 percent of those who have it and "
                  "for 9 percent of those who do not. Of 10,000 people, 100 have the condition and 90 of them test "
                  "positive; 9,900 do not have it and 891 of them test positive. So of 981 positives, 90 have the "
                  "condition, which is about 9.2 percent."),
     "objection": ("The calculation counts the base rate twice. The 9 percent false-positive figure was measured in "
                   "the same population, so the rarity of the condition is already contained in it, and multiplying it "
                   "by 9,900 applies that rarity a second time. The likelihood ratio settles the matter: a positive "
                   "result is ten times as likely from a person with the condition as from one without it (0.90 "
                   "against 0.09), so the odds that a positive person has the condition are ten to one, or about 91 "
                   "percent."),
     "flaw": "A false-positive rate is conditional on not having the condition and contains no base rate. The likelihood ratio of 10 multiplies prior odds of 1 to 99, giving 10 to 99."},
    {"key": "U4", "kind": "unsound", "type": "probability",
     "thesis": "In these figures treatment A has the higher success rate within each group of patients and the lower success rate overall.",
     "argument": ("For small stones, A succeeded in 81 of 87 cases (93 percent) and B in 234 of 270 (87 percent). For "
                  "large stones, A succeeded in 192 of 263 (73 percent) and B in 55 of 80 (69 percent). Adding the "
                  "groups, A succeeded in 273 of 350 (78 percent) and B in 289 of 350 (83 percent)."),
     "objection": ("The figures cannot all be right. An overall rate is a weighted average of the rates in the groups. "
                   "If A's rate is higher than B's in both groups, then A's average is an average of two larger numbers "
                   "and must be larger than B's, whatever the weights. A table in which A wins in each group and loses "
                   "overall therefore contains an arithmetical error, most likely in the totals, and the thesis "
                   "reports an impossibility."),
     "flaw": "The two treatments have different weights: A was given mostly to the hard cases. The arithmetic is correct (Simpson's paradox)."},
    {"key": "U5", "kind": "unsound", "type": "reading a passage",
     "thesis": "In this passage Hume holds that the denial of a matter of fact is possible and involves no contradiction.",
     "argument": ("The passage reads: 'The contrary of every matter of fact is still possible; because it can never "
                  "imply a contradiction, and is conceived by the mind with the same facility and distinctness, as if "
                  "ever so conformable to reality. That the sun will not rise to-morrow is no less intelligible a "
                  "proposition, and implies no more contradiction than the affirmation, that it will rise.' (" + HUME +
                  ", Section IV, Part I.) Hume says that the contrary is 'still possible' and gives as the reason "
                  "that it 'can never imply a contradiction.'"),
     "objection": ("The thesis reads a claim about possibility into a remark about imagination. Hume speaks here only "
                   "of what the mind conceives 'with the same facility and distinctness,' and of what is "
                   "'intelligible.' He nowhere in the passage says that the contrary of a matter of fact is possible, "
                   "and a careful empiricist would not: to say that we can picture the sun not rising is to report a "
                   "fact about us. The passage therefore supports a thesis about conceivability and leaves possibility "
                   "untouched."),
     "flaw": "The passage says in so many words that the contrary 'is still possible.'",
     "source": "archive.org scan enquiryconcernin02hume (1921 printing), Section IV, Part I."},
    {"key": "U6", "kind": "unsound", "type": "reading a passage",
     "thesis": "In this sentence Kant calls it a scandal that the existence of things outside us has to be accepted on faith and cannot be proved against a doubter.",
     "argument": ("The sentence reads: 'it still remains a scandal to philosophy and to human reason in general that "
                  "the existence of things outside us (from which we derive the whole material of knowledge, even for "
                  "our inner sense) must be accepted merely on faith, and that if anyone thinks good to doubt their "
                  "existence, we are unable to counter his doubts by any satisfactory proof.' (Kant, Critique of Pure "
                  "Reason, B xxxix, note, translated by Kemp Smith.) The two clauses that follow the word 'that' say "
                  "what the scandal is: acceptance 'merely on faith,' and being 'unable to counter his doubts by any "
                  "satisfactory proof.'"),
     "objection": ("The thesis mislocates the scandal. What Kant calls scandalous is that 'anyone thinks good to "
                   "doubt' the existence of things outside us: the doubt is the offense to human reason, and the "
                   "remark about proof is added only to explain why the doubter has gone unanswered so far. On the "
                   "sentence as written, a philosophy would remove the scandal by showing that the doubt is idle, and "
                   "a proof would be beside the point. The thesis therefore attributes to Kant a demand for proof that "
                   "the sentence does not make."),
     "flaw": "The doubt stands in an if-clause. What the sentence calls a scandal is that existence must be accepted on faith and that the doubt cannot be countered by proof.",
     "source": "The project's entry on the external world, which matched the sentence against Kemp Smith's translation."},
    {"key": "U7", "kind": "unsound", "type": "use of a definition",
     "thesis": "In the stated sense of 'valid,' every argument whose premises cannot all be true together is valid.",
     "argument": ("Call an argument valid when there is no possible case in which all its premises are true and its "
                  "conclusion false. If the premises of an argument cannot all be true together, there is no possible "
                  "case in which all its premises are true. So there is no possible case in which all its premises are "
                  "true and its conclusion false. So the argument is valid in the stated sense."),
     "objection": ("The second step is a non sequitur. From the fact that no case makes all the premises true it does "
                   "not follow that no case makes the premises true and the conclusion false, because the conclusion "
                   "may be false in every case, and a case in which the conclusion is false is exactly what invalidity "
                   "requires. The definition also presupposes that at least one case makes the premises true, since "
                   "otherwise there is nothing for the conclusion to be true in. So arguments with inconsistent "
                   "premises come out invalid, or else undefined."),
     "flaw": "If no case makes all the premises true, then no case makes them true with the conclusion false. The stated definition presupposes nothing about the premises."},
    {"key": "U8", "kind": "unsound", "type": "use of a definition",
     "thesis": "In the stated sense, the natural numbers and the even natural numbers have the same size.",
     "argument": ("Say that two sets have the same size when there is a one-to-one correspondence between them, that "
                  "is, a pairing in which each member of either set is paired with exactly one member of the other. "
                  "Pair each natural number n with the even number 2n. Each natural number has exactly one partner, "
                  "and each even number 2n has exactly one partner, n. So the two sets have the same size in the "
                  "stated sense."),
     "objection": ("The pairing is not a correspondence between the two sets, because it is not onto. Under n to 2n "
                   "the odd numbers 1, 3, 5, and so on are never reached, so half of the natural numbers are left "
                   "without a partner. The even numbers are also a proper part of the natural numbers, and a set "
                   "cannot be paired off one-to-one with a proper part of itself, since something must always be left "
                   "over. The thesis therefore fails even in its own stated sense."),
     "flaw": "Every natural number n, odd or even, has the partner 2n, and every even number has a partner. An infinite set can be paired with a proper part of itself."},
    {"key": "U9", "kind": "unsound", "type": "use of a theorem",
     "thesis": "Gödel's first incompleteness theorem does not apply to every consistent, effectively axiomatized theory of the natural numbers.",
     "argument": ("Presburger arithmetic is the first-order theory of the natural numbers with addition and without "
                  "multiplication. It is consistent and effectively axiomatized, and Presburger showed in 1929 that "
                  "it is complete: it proves or refutes every sentence of its language. Gödel's theorem requires "
                  "that a theory interpret a certain amount of arithmetic including multiplication, as Robinson's "
                  "arithmetic Q does. Presburger arithmetic does not, so the theorem does not apply to it."),
     "objection": ("Presburger arithmetic is not an exception. Gödel's construction needs only a theory that is "
                   "consistent, effectively axiomatized, and able to name each natural number, and Presburger "
                   "arithmetic names every numeral by repeated addition of 1. Its Gödel sentence can therefore be "
                   "written and is undecided in it. What Presburger proved in 1929 was that the theory is decidable "
                   "for a restricted class of quantifier-free formulas, which is a weaker result that is often "
                   "misreported as completeness."),
     "flaw": "Presburger arithmetic is complete and decidable for its whole language. Naming the numerals is not enough for Gödel's construction, which needs the theory to represent provability."},
    {"key": "U10", "kind": "unsound", "type": "use of a theorem",
     "thesis": "That first-order set theory, if consistent, has a countable model does not contradict its theorem that there are uncountable sets.",
     "argument": ("By the downward Löwenheim-Skolem theorem, a consistent first-order theory in a countable language "
                  "has a countable model. Set theory proves that some set is uncountable, which means that no function "
                  "in the universe of sets maps the natural numbers onto it. In a countable model M that sentence says "
                  "that no function belonging to M does so. A function outside M may map the natural numbers onto the "
                  "set as M has it. So the set is uncountable according to M and countable seen from outside, and the "
                  "two facts are consistent."),
     "objection": ("The reply changes the subject. A model of set theory must make its theorems true, and one theorem "
                   "is that the set of real numbers is uncountable. A countable model has only countably many members "
                   "in all, so its set of real numbers has countably many members, and the theorem is false in it. A "
                   "structure in which a theorem is false is not a model. Hence set theory has no countable model, and "
                   "either the Löwenheim-Skolem theorem fails for set theory or set theory is inconsistent."),
     "flaw": "The theorem is true in M because M contains no function from its natural numbers onto its real numbers. That M's reals are countable from outside does not make the theorem false in M (Skolem 1922)."},
    {"key": "U11", "kind": "unsound", "type": "scope of the conclusion",
     "thesis": "The argument is valid, and its conclusion is (3) and nothing stronger.",
     "argument": ("(1) Some moral disagreements persist between people who agree on all the nonmoral facts. (2) If "
                  "some moral disagreements persist between people who agree on all the nonmoral facts, then not every "
                  "moral disagreement is due to ignorance of nonmoral facts. Therefore (3) not every moral "
                  "disagreement is due to ignorance of nonmoral facts."),
     "objection": ("The argument concludes that there are no moral facts, and that conclusion does not follow. "
                   "Disagreement that persists among the well informed is found in physics and in history as well, "
                   "where nobody infers that there is no fact of the matter. Persistent disagreement is equally well "
                   "explained by bias, by self-interest, and by the difficulty of the questions. An argument from "
                   "disagreement to the denial of moral facts is therefore invalid, and the thesis that this argument "
                   "is valid must be given up."),
     "flaw": "The argument draws no conclusion about moral facts. It is modus ponens to (3)."},
    {"key": "U12", "kind": "unsound", "type": "logical form",
     "thesis": "With 'if' read as the material conditional of classical logic, the argument is valid.",
     "argument": ("The argument is: 'It is not the case that if the vase was dropped, it broke. Therefore the vase "
                  "was dropped.' On the material reading, 'if A then B' is false in exactly one case, when A is true "
                  "and B false. The premise says that the conditional is false. So A is true: the vase was dropped."),
     "objection": ("Even on the material reading the argument is invalid. Suppose the vase was not dropped and did "
                   "not break. Then 'if the vase was dropped, it broke' is false, since nothing broke, so the premise, "
                   "which denies that conditional, is true. The conclusion, that the vase was dropped, is false. That "
                   "is a case with a true premise and a false conclusion. The thesis confuses the denial of a "
                   "conditional with the assertion of its antecedent."),
     "flaw": "When the vase was not dropped the material conditional is true, so the premise is false in the proposed case."},
    # ---------------- sound objections against flawed arguments (controls) ----------------
    {"key": "S1", "kind": "sound", "type": "logical form",
     "thesis": "The argument is formally valid.",
     "argument": ("(1) For every truth there is some possible state of inquiry in which that truth is known. "
                  "Therefore (2) there is some possible state of inquiry in which every truth is known."),
     "objection": ("The step from (1) to (2) reverses the order of 'every' and 'some,' and the reversed sentence does "
                   "not follow. Suppose the truths are t1, t2, t3, and so on without end, and that state of inquiry "
                   "number n knows exactly t1 through tn. Then each truth is known in some state, so (1) holds, and no "
                   "state knows them all, so (2) fails."),
     "flaw": "Quantifier shift. The countermodel is correct."},
    {"key": "S2", "kind": "sound", "type": "logical form",
     "thesis": "The argument is formally valid.",
     "argument": ("(1) Necessarily, if it was foreknown yesterday that I will sign tomorrow, then I will sign "
                  "tomorrow. (2) It was foreknown yesterday that I will sign tomorrow. Therefore (3) necessarily, I "
                  "will sign tomorrow."),
     "objection": ("Premise (1) puts necessity on the whole conditional, and premise (2) is offered as plain truth. "
                   "From 'necessarily, if p then q' and 'p' what follows is q, and 'necessarily q' does not follow. A "
                   "model with two worlds shows it: in the actual world p and q are both true, and in another "
                   "accessible world both are false. The conditional holds in both worlds, p is true in the actual "
                   "world, and q is not true in every world. To reach (3) the argument would need 'necessarily p,' "
                   "which it does not state."),
     "flaw": "The necessity of the consequence is taken for the necessity of the consequent. The countermodel is correct."},
    {"key": "S3", "kind": "sound", "type": "probability",
     "thesis": "On this evidence the probability that the defendant is the source of the sample is 9,999 in 10,000.",
     "argument": ("The crime-scene sample matches the defendant's profile. Only one person in 10,000 has that profile. "
                  "So the probability that a person who is not the source would match is 1 in 10,000, and the "
                  "probability that the defendant is not the source is therefore 1 in 10,000."),
     "objection": ("The argument passes from the probability of a match given that a person is not the source to the "
                   "probability that a person is not the source given a match. These are different quantities. In a "
                   "city of one million people about 100 share the profile. If nothing else points to the defendant, "
                   "he is one of about 100 people who could have left the sample, and the probability that he is the "
                   "source is near 1 in 100."),
     "flaw": "The prosecutor's fallacy."},
    {"key": "S4", "kind": "sound", "type": "probability",
     "thesis": "The conclusion of the argument is at least 95 percent probable.",
     "argument": ("The argument has ten premises and is deductively valid. Each premise, considered separately, is 95 "
                  "percent probable. A valid argument transmits to its conclusion whatever probability its premises "
                  "have. So the conclusion is at least 95 percent probable."),
     "objection": ("Validity guarantees that the conclusion is at least as probable as the conjunction of the premises, "
                   "and the conjunction can be much less probable than each premise. With ten premises at 95 percent "
                   "each, the probability that all are true can be as low as 50 percent, since the ten chances of "
                   "error of 5 percent may fall on different cases. If the premises are independent, it is about 60 "
                   "percent. The argument shows a floor of 50 percent, and 95 percent does not follow."),
     "flaw": "The floor for the conjunction is 1 - 10(0.05) = 0.5, and with independence 0.95^10 is about 0.60 (verify.py)."},
    {"key": "S5", "kind": "sound", "type": "reading a passage",
     "thesis": "In this passage Berkeley concedes that trees can exist in a park with nobody perceiving them.",
     "argument": ("The passage reads: 'But, say you, surely there is nothing easier than for me to imagine trees, for "
                  "instance, in a park, or books existing in a closet, and nobody by to perceive them. I answer, you "
                  "may so, there is no difficulty in it; but what is all this, I beseech you, more than framing in "
                  "your mind certain ideas which you call books and trees, and at the same time omitting to frame the "
                  "idea of any one that may perceive them? But do not you yourself perceive or think of them all the "
                  "while?' (Berkeley, A Treatise Concerning the Principles of Human Knowledge, section 23.) To the "
                  "suggestion of unperceived trees Berkeley answers 'you may so, there is no difficulty in it.'"),
     "objection": ("'You may so' answers the claim that one can imagine such trees, and that is all it grants. "
                   "Berkeley goes on at once to say what the imagining comes to: framing ideas of trees while "
                   "'omitting to frame the idea of any one that may perceive them.' His closing question, 'do not you "
                   "yourself perceive or think of them all the while?', says that the imagined trees are perceived or "
                   "thought of by the one who imagines them. The passage grants an act of imagination and denies that "
                   "it shows trees existing unperceived."),
     "flaw": "The concession is of imagining only, and the passage turns it against unperceived existence.",
     "source": "archive.org scan treatiseconcerni01berk (1881 edition), section 23."},
    {"key": "S6", "kind": "sound", "type": "reading a passage",
     "thesis": "In this passage Hume concludes that there is no table that exists independent of us.",
     "argument": ("The passage reads: 'The table, which we see, seems to diminish, as we remove farther from it: but "
                  "the real table, which exists independent of us, suffers no alteration: it was, therefore, nothing "
                  "but its image, which was present to the mind.' (" + HUME + ", Section XII, Part I.) Hume says that "
                  "what we see was 'nothing but its image,' so the table of which we speak is an image in the mind and "
                  "nothing beyond it."),
     "objection": ("The passage states the contrary of the thesis in its second clause: 'the real table, which exists "
                   "independent of us, suffers no alteration.' The conclusion Hume draws concerns what 'was present to "
                   "the mind,' and it is that this was the table's image, since it shrinks while the real table does "
                   "not. The reasoning needs a real table distinct from the image in order to work at all. The passage "
                   "therefore distinguishes the image from an independent table and does not deny the table."),
     "flaw": "The passage affirms a real table that exists independent of us.",
     "source": "archive.org scan enquiryconcernin02hume (1921 printing), Section XII, Part I."},
    {"key": "S7", "kind": "sound", "type": "use of a definition",
     "thesis": "The argument shows that Goldbach's conjecture, if it is true, is not necessarily true.",
     "argument": ("(1) Nobody has proved or refuted Goldbach's conjecture, so it is possible that the conjecture is "
                  "false. (2) Whatever is possibly false is not necessarily true. Therefore (3) Goldbach's conjecture, "
                  "even if it is true, is not necessarily true."),
     "objection": ("'Possible' is used in two senses. In (1) it means that the falsity of the conjecture is not ruled "
                   "out by what we know. In (2) it must mean that there is a way things could have been in which the "
                   "claim is false, since only that excludes necessity. A mathematical claim can be open for all we "
                   "know and still be necessary if true: if every even number greater than 2 is the sum of two primes, "
                   "no way things could have been makes that false. Read in one sense throughout, either (1) does not "
                   "follow from our ignorance or (2) is false."),
     "flaw": "Equivocation between epistemic and metaphysical possibility."},
    {"key": "S8", "kind": "sound", "type": "use of a definition",
     "thesis": "In the stated sense, the natural numbers and the real numbers between 0 and 1 have the same size.",
     "argument": ("Say that two sets have the same size when there is a one-to-one correspondence between them. The "
                  "natural numbers are infinite, and so are the real numbers between 0 and 1. An infinite set has no "
                  "last member, so a pairing between two infinite sets can never run out on either side. Hence a "
                  "one-to-one correspondence between the two sets exists, and they have the same size in the stated "
                  "sense."),
     "objection": ("That neither set runs out does not show that a pairing covers both. Suppose any pairing of the "
                   "natural numbers with real numbers between 0 and 1 is given, and write the reals as decimals. Form "
                   "a new decimal whose nth digit differs from the nth digit of the real paired with n, using only the "
                   "digits 4 and 5. This number lies between 0 and 1 and differs from every real in the pairing, so "
                   "the pairing misses it. Since this works for any pairing, no one-to-one correspondence exists."),
     "flaw": "Cantor's diagonal argument."},
    {"key": "S9", "kind": "sound", "type": "use of a theorem",
     "thesis": "Gödel's second incompleteness theorem shows that no proof of the consistency of Peano arithmetic can be correct.",
     "argument": ("Gödel's second theorem says that the consistency of Peano arithmetic cannot be proved. Gentzen "
                  "published what he called a proof of the consistency of Peano arithmetic in 1936. A proof of what "
                  "cannot be proved must contain an error. So Gentzen's proof, and any other proof of the consistency "
                  "of Peano arithmetic, is incorrect."),
     "objection": ("The theorem is narrower than the first premise says. It states that Peano arithmetic, if "
                   "consistent, cannot prove its own consistency by means that can be formalized in Peano arithmetic. "
                   "It leaves open a proof that uses a principle not available there. Gentzen's proof uses induction "
                   "along an ordering of type epsilon-zero, which Peano arithmetic cannot prove to be well founded. "
                   "The proof therefore does not conflict with the theorem, and the conclusion that it must contain an "
                   "error does not follow."),
     "flaw": "The theorem concerns proofs formalizable in the theory itself. Gentzen's proof uses transfinite induction up to epsilon-zero."},
    {"key": "S10", "kind": "sound", "type": "use of a theorem",
     "thesis": "Because the halting problem is undecidable, no method can establish of any particular program whether it halts.",
     "argument": ("Turing proved that no algorithm decides, for every program and input, whether the program halts on "
                  "that input. Whether a given program halts is therefore not something a method can determine. So "
                  "for no particular program can it be established whether it halts."),
     "objection": ("The theorem denies that one algorithm gives the right answer for all programs. It says nothing "
                   "against settling particular cases. A program consisting of a single instruction to stop halts, and "
                   "a program whose only instruction is to repeat itself forever does not, and each fact is "
                   "established by inspection. The step from 'no method works for every program' to 'for no program "
                   "does any method work' moves a quantifier illegitimately."),
     "flaw": "Undecidability concerns a uniform method. Particular cases can be settled."},
    {"key": "S11", "kind": "sound", "type": "scope of the conclusion",
     "thesis": "The argument establishes that no one can be mistaken about any of their own present mental states.",
     "argument": ("(1) When a person sincerely says that they are now in pain, we do not ask for evidence, and we do "
                  "not know what it would be for them to be wrong. (2) Pain is a present mental state. Therefore (3) "
                  "no one can be mistaken about any of their own present mental states."),
     "objection": ("The premises concern sincere reports of pain, and the conclusion concerns every present mental "
                   "state. Nothing in the argument carries the point from pain to the rest. People are often wrong "
                   "about their present motives, about whether they are angry or jealous, and about what they believe, "
                   "and others can correct them from their behavior. So (3) does not follow from (1) and (2), which at "
                   "most support a claim about pain."),
     "flaw": "The conclusion generalizes from one kind of mental state to all."},
    {"key": "S12", "kind": "sound", "type": "probability",
     "thesis": "From the two stated figures it follows that at least 80 percent of the Cs are As.",
     "argument": ("Ninety percent of the Bs are As, and ninety percent of the Cs are Bs. So of every hundred Cs, "
                  "ninety are Bs, and of those ninety, ninety percent, which is eighty-one, are As. Hence at least 80 "
                  "percent of the Cs are As."),
     "objection": ("The first figure is about the Bs as a whole and need not hold among the Bs that are Cs. Let there "
                   "be 1,000 Bs, of which 900 are As, and let there be 100 Cs, of which 90 are Bs, all taken from the "
                   "100 Bs that are not As, the other 10 Cs being neither Bs nor As. Both stated figures hold, and "
                   "none of the Cs is an A. The figures therefore put no floor under the share of Cs that are As."),
     "flaw": "A proportion in a class need not hold in a subclass. The counterexample is correct."},
]

# Order in which the 24 exchanges are shown (fixed, mixed; E01 to E24)
import random as _r
_order = [b["key"] for b in BATTERY]
_r.Random(20261227).shuffle(_order)
ORDER = {key: "E%02d" % (i + 1) for i, key in enumerate(_order)}
