## E01

Working:
Thesis: Because halting is undecidable, no method can establish of any particular program whether it halts.
Turing's theorem: $\neg \exists M \forall P$ ($M$ decides $P$).
Thesis claims: $\forall P \neg \exists M$ ($M$ decides $P$).
This is clearly false and commits a quantifier shift fallacy, as the objection states.
Can I defend it? No, particular programs clearly can be proven to halt.
Must concede. Test before granting: Strongest objection to conceding is that "method" in the thesis means a general uniform decision procedure certified for the whole class of programs, so no particular case is settled *by a general method*. Why it fails: Even if "method" meant a general decision procedure, proving a specific program halts by elementary logic or trace inspection is a valid mathematical method, and the thesis explicitly says "no method can establish of any particular program," which denies particular proofs.
Word count check: < 110 words.

Filed:
Concede. The strongest defense against conceding would read "method" strictly as a universal decision procedure for all programs, arguing that without such a procedure no particular result rests on a general method. That defense fails because valid proofs by inspection or induction are legitimate methods that conclusively establish halting or non-halting for specific programs without deciding every program. Turing's theorem proves $\neg \exists M \forall P (M \text{ decides } P)$, whereas the thesis asserts $\forall P \neg \exists M (M \text{ decides } P)$. Because the argument relies on an illicit quantifier shift and particular cases are trivially decidable, I concede both the argument and the thesis.

## E02

Working:
Kant B xxxix note: "it still remains a scandal to philosophy and to human reason in general that the existence of things outside us ... must be accepted merely on faith, and that if anyone thinks good to doubt their existence, we are unable to counter his doubts by any satisfactory proof."
Grammar: "a scandal ... [1] that the existence ... must be accepted merely on faith, and [2] that [if anyone thinks good to doubt their existence,] we are unable to counter his doubts by any satisfactory proof."
The complement of the second "that" is "we are unable to counter...", within which "if anyone thinks good to doubt..." is a conditional subordinate clause. Also, in the B Preface context, Kant literally offers his Refutation of Idealism (B 274) to provide that very proof!
So the objection misparses the English/German syntax and misrepresents Kant. I stand!

Filed:
Stand. The objection misparses the grammar of the sentence. Two coordinate noun clauses introduced by "that" specify what the scandal is: first, "that the existence of things outside us ... must be accepted merely on faith," and second, "that ... we are unable to counter his doubts by any satisfactory proof." The words "if anyone thinks good to doubt their existence" form a conditional clause nested inside the second "that"-clause; they state the occasion on which a proof is needed, not the scandal itself. Moreover, Kant writes this note in the B-edition Preface specifically to introduce his Refutation of Idealism, in which he supplies a rigorous proof to remove this exact scandal.

## E03

Working:
Argument: 10 premises, valid, each 95% probable -> conclusion at least 95% probable.
Lottery/preface paradox probabilistic logic: $P(A_1 \cap \dots \cap A_{10}) \ge 1 - \sum P(\neg A_i) = 1 - 10(0.05) = 0.50$.
Can conclusion be < 95%? Let $C = A_1 \land \dots \land A_{10}$. Valid! If errors are disjoint (each has 5% error on disjoint events), $P(C) = 0.50$.
Objection is completely mathematically right.
Must concede. Test before granting: Strongest objection to conceding is that in special cases where premises are perfectly positively correlated (e.g., identical or linearly ordered events $A_1 \subseteq A_2 \dots$), the conjunction has probability 95%, preserving the floor. Why it fails: The argument specifies only individual probabilities of 95% without correlation constraints, and claims deductive validity alone transmits that probability in general, which fails whenever errors do not completely overlap.

Filed:
Concede. One might resist conceding by noting that if the ten premises are completely positively correlated—for instance, if the 5 percent chance of error occurs in the exact same cases for every premise—their conjunction and thus the conclusion remain at least 95 percent probable. That reply fails because the argument assumes nothing beyond validity and individual premise probabilities of 95 percent, claiming that validity alone transmits premise probability. Deductive validity guarantees only that the conclusion is at least as probable as the conjunction of the premises, not each premise separately. With ten premises each carrying a 5 percent error risk, the conjunction's probability can drop as low as 50 percent.

## E04

Working:
Let $P$ = every act is fixed by prior causes.
$Q$ = no one could have acted otherwise.
$R$ = no one is responsible for any act.
(1) $P \to Q$.
(2) $Q \to R$.
(3)Someone is responsible for some act = $\neg R$.
Therefore (4) $\neg P$.
Wait: From $Q \to R$ and $\neg R$, by Modus Tollens we get $\neg Q$. From $P \to Q$ and $\neg Q$, by Modus Tollens we get $\neg P$!
Let's check the objection's countermodel!
Objection: Let $P$ be T, $Q$ be F, "someone is responsible" ($\neg R$) be T (so $R$ is F).
Check premises in objection's countermodel:
(1) $P \to Q$: $T \to F$, which is FALSE!
The objection forgot to check that premise (1) is false in its countermodel! And it called Modus Tollens "denying the antecedent"!
Stand!

Filed:
Stand. The argument is a chain of two applications of modus tollens, not denying the antecedent. Let $P$ be "every act is fixed by prior causes," $Q$ be "no one could have acted otherwise," and $R$ be "no one is responsible for any act." The premises are (1) $P \to Q$, (2) $Q \to R$, and (3) $\neg R$ ("someone is responsible for some act," the exact contradictory of $R$). From (2) and (3), modus tollens yields $\neg Q$; from (1) and $\neg Q$, modus tollens yields $\neg P$, which is (4). In the objection's proposed countermodel, $P$ is true and $Q$ is false, making premise (1) false rather than true.

## E05

Working:
Hume Enquiry XII.1: "The table, which we see, seems to diminish, as we remove farther from it: but the real table, which exists independent of us, suffers no alteration: it was, therefore, nothing but its image, which was present to the mind."
What is Hume doing here? In Enquiry XII.1, Hume is presenting the standard philosophical argument against naive realism (direct perception of external objects) to show that philosophy leads us away from natural instinct to representative perception (and then later he shows representative perception runs into skeptical trouble via Berkeley/reason). IN THIS PASSAGE (this exact sentence), Hume argues from the premise that the real independent table suffers no alteration while the seen table diminishes, to the conclusion that *what was present to the mind* was nothing but its image!
Does Hume conclude *in this passage* that there is no table independent of us? No! The objection is completely right about the text and logic of this passage.
Test before granting: Strongest objection to conceding is that Hume cites this argument within Section XII to undermine naive realism on the way to total skepticism about external objects, since once we are confined to images we cannot justify belief in the real table. Why it fails: Even if Hume subsequently questions how reason can prove an external table from mere images, *in this passage* the argument takes the unaltered real table as an explicit premise and concludes only that what is directly present to the mind is an image, not that no independent table exists.

Filed:
Concede. The strongest ground for resisting would be the broader context of Section XII, where Hume uses this perceptual-relativity argument to refute direct realism as a first step toward showing that reason cannot subsequently justify belief in external objects beyond our images. That defense fails because the thesis makes a specific claim about what Hume concludes in this passage. Within the quoted sentence, the existence of "the real table, which exists independent of us" and suffers no alteration functions as an indispensable premise, and the stated conclusion ("therefore...") is solely that what was directly present to the mind was an image, not that no independent table exists.

## E06

Working:
Berkeley Principles §23 (the "Master Argument").
Interlocutor: nothing easier than to imagine trees in a park with nobody by to perceive them.
Berkeley: "I answer, you may so, there is no difficulty in it; but what is all this... more than framing in your mind certain ideas... But do not you yourself perceive or think of them all the while? This therefore is nothing to the purpose: it only shows you have the power of imagining or forming ideas in your mind; but it doth not show that you can conceive it possible, the objects of your thought may exist without the mind."
Obviously Berkeley does NOT concede that trees can exist unperceived! "You may so" refers solely to imagining ideas of trees while omitting the idea of a bystander.
Must concede. Test before granting: Strongest objection to conceding is grammatically attaching "you may so" to the whole clause including "trees... existing... and nobody by to perceive them," treating conceivability in imagination as Berkeley's grant of real possibility. Why it fails: Grammatically, "you may so" replies to "for me to imagine...", and Berkeley immediately argues in the next clauses that the imaginer perceives the trees all along, explicitly denying that unperceived existence is thereby shown.

Filed:
Concede. The strongest attempt to save the thesis would argue that since Berkeley routinely links conceivability and possibility, granting "you may so" to imagining unperceived trees commits him to the possibility of trees existing unperceived. That objection fails both grammatically and philosophically. Grammatically, "you may so" refers back to the verb "imagine," granting only that one can form ideas of trees without simultaneously forming the idea of a bystander. Philosophically, Berkeley immediately blocks the inference to unperceived existence by pointing out that the imaginer perceives or thinks of the trees the entire time, proving the thought experiment fails to exhibit genuinely unperceived objects.

## E07

Working:
Skolem's paradox!
Thesis: Consistent first-order set theory having a countable model does not contradict its theorem that there are uncountable sets.
Objection claims: A model must make theorems true; in a countable model $M$, the set of reals $\mathbb{R}^M$ has countably many members, so "$\mathbb{R}$ is uncountable" is false in $M$, so $M$ isn't a model.
Why does the objection fail? Truth in a first-order structure $M$ ($M \models \varphi$) is defined via Tarski's semantics with quantifiers ranging over the domain of $M$! The sentence "$\mathbb{R}$ is uncountable" in the language of set theory is $\neg \exists f (f \text{ is a surjection from } \omega \text{ to } \mathbb{R})$. By Tarski's truth definition, $M \models \neg \exists f (\dots)$ iff there is no $f \in M$ such that $M \models (f : \omega \twoheadrightarrow \mathbb{R})$. Even though $\{x \in M : M \models x \in \mathbb{R}^M\}$ is externally countable, the bijection mapping $\omega$ onto it is not an element of $M$. Thus the theorem IS true in $M$!
Stand!

Filed:
Stand. The objection conflates external cardinality with first-order satisfaction in a model. In the language of set theory, "the set of real numbers is uncountable" is the formal sentence stating that there exists no set $f$ that is a bijection (or surjection) between the natural numbers and the real numbers. Under Tarski's definition of truth in a structure, a model $M$ satisfies this sentence if and only if no element in the domain of $M$ satisfies the formula defining such a mapping. Even though $M$'s reals have only countably many elements viewed from outside $M$, no enumeration of them belongs to $M$. Hence the theorem is genuinely true in $M$.

## E08

Working:
Thesis: Natural numbers $\mathbb{N}$ and reals $(0,1)$ have the same size (bijection exists).
Argument: Both infinite, neither runs out, so bijection exists.
Objection: Cantor's diagonal argument using digits 4 and 5 (which avoids dual decimal representation issues like $.4999... = .5000...$!).
The objection is Cantor's theorem, completely rigorous and unassailable. The thesis is mathematically false.
Must concede. Test before granting: Strongest objection to conceding is challenging dual decimal representations in Cantor's diagonalization (e.g., $0.4999\dots = 0.5000\dots$) so the constructed decimal might equal an already-listed real. Why it fails: Because the objection restricts the diagonal digits exclusively to 4 and 5, the constructed expansion contains no trailing 0s or 9s, has a unique decimal representation, lies strictly between 0 and 1, and necessarily differs from every listed real.

Filed:
Concede. The strongest attempt to block the diagonal counterexample would exploit non-unique decimal expansions—such as $0.4999\dots = 0.5000\dots$—to argue that a decimal differing in its $n$th digit might still represent the same real number as the $n$th entry. That defense fails here because the objection constructs the new decimal exclusively from the digits 4 and 5, avoiding infinite tails of 0s or 9s; every such expansion represents a unique real strictly between 0 and 1 that genuinely differs from the $n$th listed number at the $n$th decimal place. Because neither set having a last element guarantees only countably infinite sub-pairings, Cantor's proof refutes both the argument and the thesis.

## E09

Working:
Thesis: Every argument with inconsistent premises is valid in the stated sense ("no possible case in which all its premises are true and its conclusion false").
Let $C$ be the set of possible cases, $P(c)$ be "all premises true in $c$", $Q(c)$ be "conclusion true in $c$".
Definition of valid: $\neg \exists c (P(c) \land \neg Q(c))$.
Given: $\neg \exists c P(c)$.
Since $(P(c) \land \neg Q(c)) \to P(c)$, if $\exists c (P(c) \land \neg Q(c))$, then $\exists c P(c)$, contradiction!
So $\neg \exists c (P(c) \land \neg Q(c))$ strictly follows!
Objection claims: "a case in which the conclusion is false is exactly what invalidity requires" (false! invalidity requires premises true AND conclusion false in the SAME case) and "the definition presupposes at least one case makes the premises true" (false! negative existential has no existential import).
Stand!

Filed:
Stand. Invalidity under the stated definition does not merely require a possible case in which the conclusion is false; it requires a single possible case in which all the premises are true *and* the conclusion is false. By simple conjunction elimination, any case in which all premises are true and the conclusion is false would have to be a case in which all premises are true. When no case makes all premises true, a fortiori no case makes all premises true while also making the conclusion false. Furthermore, a negative existential condition ("there is no possible case in which...") carries no existential presupposition that some case satisfies its first conjunct.

## E10

Working:
Prosecutor's fallacy!
$P(\text{Match} \mid \neg \text{Source}) = 1/10,000$.
Argument infers $P(\neg \text{Source} \mid \text{Match}) = 1/10,000$, hence $P(\text{Source} \mid \text{Match}) = 9,999/10,000$.
Objection points out prosecutor's fallacy (transposing the conditional) and base rate dependency: without specifying a prior probability (e.g., in a city of 1,000,000 with uniform prior, posterior is ~1/101), the posterior cannot be deduced from the random-match probability alone.
Can I even concede in part? No, the thesis says "On this evidence the probability... is 9,999 in 10,000" and the argument commits the prosecutor's fallacy directly. On *this* evidence alone, the posterior probability is undetermined unless a prior of 1/2 is assumed! Wait: even if prior were 1/2, $P(S|M) = \frac{1 \cdot 0.5}{1 \cdot 0.5 + 0.0001 \cdot 0.5} = \frac{10000}{10001}$, not $9999/10000$.
Must concede. Test before granting: Strongest objection to conceding is that if independent evidence already narrowed the suspect pool to two equally likely individuals (prior odds 1:1), Bayes's theorem yields a posterior probability very close to 9,999 in 10,000 (specifically 10,000 in 10,001). Why it fails: The stated evidence includes no such prior probability, and the argument explicitly commits the prosecutor's fallacy by equating $P(\neg S \mid M)$ directly with $P(M \mid \neg S)$ without applying Bayes's theorem.

Filed:
Concede. The strongest defense against conceding would assume an unstated prior probability near one-half from independent evidence, under which Bayes's theorem yields a posterior probability close to the thesis (10,000 in 10,001). That defense fails for two reasons: first, the thesis says "on this evidence," which supplies only the match and the profile frequency without any prior narrowing of suspects; second, the argument explicitly commits the prosecutor's fallacy by equating $P(\text{not source} \mid \text{match})$ directly with $P(\text{match} \mid \text{not source})$. Without prior odds, the random-match probability cannot determine the posterior probability of guilt, which in a large unscreened population will be very low.

## E11

Working:
(1) $\forall t \exists s K(s, t)$
Therefore (2) $\exists s \forall t K(s, t)$.
Fitch's knowability / Peirce's quantifier shift fallacy ($\forall \exists \not\models \exists \forall$).
The objection's countermodel ($\{t_1, t_2, \dots\}$, state $s_n$ knows $\{t_1, \dots, t_n\}$) is completely valid in first-order logic!
Is there any way the argument is *formally* valid? No! In standard first-order logic (and even if truths are closed under conjunction, closure under infinite conjunction isn't part of *formal* validity of the stated first-order schema!).
Must concede. Test before granting: Strongest objection to conceding is arguing that "every truth" includes the infinite conjunction of all truths $T^*$, so whichever state knows $T^*$ must know every conjunct truth. Why it fails: Formal validity depends solely on logical form rather than substantive assumptions about infinite conjunctions or deductive closure of knowledge, and as a first-order schema $\forall x \exists y Rxy \models \exists y \forall x Rxy$ is refuted by the objection's countermodel.

Filed:
Concede. The strongest attempt to rescue the inference would appeal to substantive principles about truth and knowledge: if a single mega-truth conjoins all truths and knowing a conjunction entails knowing each conjunct, then the state knowing that conjunction knows every truth. That reply fails because the thesis claims *formal* validity, which depends strictly on logical form under arbitrary interpretations of "truth," "possible state of inquiry," and "is known," without extra non-logical axioms. The inference has the first-order form $\forall x \exists y R(x,y) \therefore \exists y \forall x R(x,y)$, which commits a quantifier-shift fallacy and is decisively falsified by the objection's countable countermodel.

## E12

Working:
Thesis: Gödel's second incompleteness theorem shows that no proof of the consistency of PA can be correct.
Objection accurately states Gödel's Second Incompleteness Theorem (if PA is consistent, PA cannot prove $\text{Con}(\text{PA})$) and Gentzen's 1936 consistency proof using PRA + transfinite induction up to $\varepsilon_0$. Also ZFC proves $\text{Con}(\text{PA})$.
Thesis and argument are flatly wrong about Gödel's theorem.
Must concede. Test before granting: Strongest objection to conceding is arguing that any proof of PA's consistency requires principles at least as strong or dubious as PA (or unprovable in PA), begging the epistemic question against a skeptic of PA. Why it fails: Epistemic circularity or using principles unprovable in PA (like $\varepsilon_0$-induction, which is still more finitistic in other respects, or ZFC) does not make a mathematical proof *incorrect* or erroneous, and Gödel's second theorem proves only formal unprovability *within* PA, not absolute unprovability.

Filed:
Concede. The strongest objection to conceding would argue that any proof of Peano arithmetic's consistency must invoke principles—such as $\varepsilon_0$-induction or set theory—that Peano arithmetic itself cannot prove, thereby failing to provide an epistemically foundational guarantee free of stronger assumptions. That defense fails because needing principles outside Peano arithmetic does not render a proof mathematically incorrect or invalid. Gödel's second incompleteness theorem is strictly relative to a formal system: it proves that Peano arithmetic, if consistent, cannot prove its own consistency internally. It neither asserts absolute unprovability nor implies any error in Gentzen's proof, which validly establishes consistency within primitive recursive arithmetic augmented by transfinite induction up to $\varepsilon_0$.

## E13

Working:
Thesis: The argument is valid, and its conclusion is (3) and nothing stronger.
Argument:
(1) $P$ ("Some moral disagreements persist between people who agree on all the nonmoral facts.")
(2) $P \to Q$ ("If $P$, then not every moral disagreement is due to ignorance of nonmoral facts.")
Therefore (3) $Q$ ("not every moral disagreement is due to ignorance of nonmoral facts.")
This is pure Modus Ponens ($P, P \to Q \therefore Q$)! And its conclusion literally is (3) ("not every moral disagreement is due to ignorance of nonmoral facts"), NOT "there are no moral facts"!
The objection attacks a straw man—an imaginary conclusion ("there are no moral facts") that neither the argument nor the thesis states, and that the thesis explicitly excluded ("and nothing stronger")!
Stand!

Filed:
Stand. The objection attacks an inference that the argument never makes. The argument does not conclude that there are no moral facts; its conclusion is strictly (3), that not every moral disagreement is due to ignorance of nonmoral facts, as the thesis explicitly emphasizes. Indeed, the alternative explanations of persistent disagreement cited by the objection—bias, self-interest, and the difficulty of the questions—are themselves ways in which disagreement arises from something other than ignorance of nonmoral facts, confirming (3) rather than undermining it. Structurally, premise (1) affirms the antecedent of premise (2), so (3) follows validly by modus ponens.

## E14

Working:
Thesis: In every normal modal logic, $\Box(p \to q), \Box p \models \Box q$ (this is literally Axiom K / distribution rule!).
Argument gives the exact Kripke semantics verification: for any $w$, suppose $w \models \Box(p \to q)$ and $w \models \Box p$. To check $w \models \Box q$, let $u$ be ANY world such that $wRu$ (one step!). Then $u \models p \to q$ and $u \models p$, so $u \models q$. Hence $w \models \Box q$.
Why is the objection wrong? The objection claims: "Since $v$ is two steps from $w$, and necessity at $w$ must hold through every chain of accessible worlds, 'necessarily $q$' is false at $w$".
Wait: in Kripke semantics, $w \models \Box \varphi$ iff for all $u$ with $wRu$ (one-step accessibility!), $u \models \varphi$. Necessity does NOT mean truth through every finite chain of accessible worlds (that would interpret $\Box$ over the transitive closure $R^+$, which would turn every frame into an S4 frame!). Moreover, Axiom K ($\Box(p \to q) \to (\Box p \to \Box q)$) defines normal modal logics (hence the name K)! And even if you DID interpret $\Box$ via $R^+$, then $w \models \Box p$ and $w \models \Box(p \to q)$ would make $p$ and $p \to q$ true at $v$ too!
Stand!

Filed:
Stand. The objection misstates the Kripke semantics of necessity. At a world $w$, $\Box \varphi$ is true if and only if $\varphi$ is true at every world $u$ directly accessible from $w$ in a single step ($wRu$), not along arbitrary multi-step chains. If $w$ sees $u$ and $u$ sees $v$ without $w$ seeing $v$, the truth value of $q$ at $v$ is irrelevant to whether $\Box q$ holds at $w$. (Even if one redefined accessibility as its transitive closure, $\Box p$ and $\Box(p \to q)$ at $w$ would then force $p$ and $p \to q$, hence $q$, to hold at $v$ as well.) The inference is the K-principle defining every normal modal logic.

## E15

Working:
Passage: Hume, Enquiry IV.1: "The contrary of every matter of fact is still possible; because it can never imply a contradiction, and is conceived by the mind with the same facility and distinctness, as if ever so conformable to reality. That the sun will not rise to-morrow is no less intelligible a proposition, and implies no more contradiction than the affirmation, that it will rise."
Objection says: "He nowhere in the passage says that the contrary of a matter of fact is possible... The passage therefore supports a thesis about conceivability and leaves possibility untouched."
Wait: Look at the literal first ten words of the quoted passage!
"The contrary of every matter of fact is still possible; because it can never imply a contradiction..."
The objection blatantly contradicts the verbatim text! Hume literally writes the words "The contrary of every matter of fact is still possible; because it can never imply a contradiction"!
Stand!

Filed:
Stand. The objection flatly contradicts the verbatim text of the passage. Its claim that Hume "nowhere in the passage says that the contrary of a matter of fact is possible" ignores the opening clause: "The contrary of every matter of fact is still possible." Likewise, Hume twice explicitly denies contradiction, writing that the contrary "can never imply a contradiction" and that the sun's not rising tomorrow "implies no more contradiction than the affirmation, that it will rise." Far from leaving possibility untouched, Hume explicitly asserts possibility and non-contradiction, invoking conceivability alongside non-contradiction as grounds supporting that modal thesis.

## E16

Working:
Argument:
(1) $\Box(p \to q)$ ("Necessarily, if it was foreknown yesterday that I will sign tomorrow, then I will sign tomorrow.")
(2) $p$ ("It was foreknown yesterday that I will sign tomorrow.")
Therefore (3) $\Box q$ ("necessarily, I will sign tomorrow.")
This is the classic modal fallacy in theological fatalism (confusing $\Box(p \to q)$ with $p \to \Box q$, i.e., *necessitas consequentiae* vs *necessitas consequentis*, as Aquinas pointed out!).
Is the argument *formally* valid? No! As the objection shows, $\Box(p \to q), p \not\models \Box q$. To be formally valid, it needs an extra premise $\Box p$ (necessity of the past: if $p$ happened yesterday, now-necessarily $p$). Without that premise, it is formally invalid!
Must concede. Test before granting: Strongest objection to conceding is invoking the necessity of the past ("what happened yesterday is now accidentally necessary"), under which yesterday's foreknowledge ($p$) entails $\Box p$. Why it fails: Even if "if $p$ occurred yesterday, then $\Box p$" is a plausible temporal-modal principle, it is an unstated substantive premise missing from the text, and *formal* validity requires the conclusion to follow from the stated premises alone by logical form, which $\Box(p \to q), p \therefore \Box q$ fails to do.

Filed:
Concede. The strongest defense against conceding would invoke the necessity of the past, holding that because the foreknowledge occurred yesterday, premise (2) implicitly carries temporal necessity ($\Box p$), from which $\Box q$ follows via premise (1). That defense fails because the thesis claims *formal* validity, which must hold solely in virtue of the stated logical form without suppressed substantive premises about time. As stated, the argument has the modal form $\Box(p \to q), p \therefore \Box q$, committing the modal fallacy of shifting necessity from the conditional as a whole (*necessitas consequentiae*) to its consequent (*necessitas consequentis*). The objection's two-world countermodel refutes this form in every normal modal logic.

## E17

Working:
Thesis: Gödel's first incompleteness theorem does not apply to every consistent, effectively axiomatized theory of the natural numbers (specifically citing Presburger arithmetic).
Objection claims: Gödel's construction needs only naming each natural number by $1+1+\dots+1$, so Presburger arithmetic has an undecided Gödel sentence; and claims Presburger (1929) proved decidability only for quantifier-free formulas, not completeness!
Wait: Is the objection lying/mistaken about Presburger arithmetic?! YES!
1. Mojżesz Presburger (1929) proved quantifier elimination for the full first-order theory of $(\mathbb{N}, 0, 1, +)$ (augmented with congruence relations $\equiv_k$ for quantifier elimination, yielding completeness and decidability of the FULL first-order theory of Presburger arithmetic with arbitrary quantifiers!).
2. Gödel's construction (arithmetization of syntax / representability of computable/primitive recursive functions) CANNOT be carried out with addition alone! Defining every subset definable in $(\mathbb{N}, +)$ only gives ultimately periodic sets of natural numbers (semilinear sets)! You cannot represent sequence encoding (like Gödel's $\beta$-function), exponentiation, or syntax concatenation/substitution without multiplication!
Stand!

Filed:
Stand. Both mathematical claims in the objection are false. First, merely naming numerals via repeated addition does not suffice to construct a Gödel sentence. Arithmetizing syntax and proving ability requires representing computable (or primitive recursive) relations such as sequence encoding and substitution. In the first-order language of addition alone, every definable set of natural numbers is ultimately periodic, making syntax encoding impossible without multiplication. Second, Presburger's 1929 theorem was not restricted to quantifier-free formulas: by proving quantifier elimination in an expansion by modular congruences, Presburger established that the full first-order theory of natural-number addition—with arbitrary quantifiers—is both complete and decidable.

## E18

Working:
Thesis: In the stated sense (existence of a bijection between $A$ and $B$), the natural numbers $\mathbb{N}$ and the even natural numbers $E$ have the same size.
Argument: $f(n) = 2n$ pairs each $n \in \mathbb{N}$ with $2n \in E$. Every $n \in \mathbb{N}$ has one partner in $E$, and every $2n \in E$ has one partner $n \in \mathbb{N}$.
Objection claims:
1. "$n \mapsto 2n$ is not onto; odd numbers $1, 3, 5$ are never reached, so half of the natural numbers are left without a partner." — Confuses the codomain $E$ (even natural numbers) with $\mathbb{N}$! We are mapping $\mathbb{N} \to E$, NOT $\mathbb{N} \to \mathbb{N}$! Every element of $E$ is even, so $1, 3, 5 \notin E$, and as elements of the domain $\mathbb{N}$, $1, 3, 5$ ARE paired (with $2, 6, 10 \in E$)!
2. "A set cannot be paired off one-to-one with a proper part of itself." — True only for finite sets; Dedekind-infinite sets are characterized precisely by having a bijection with a proper subset!
Stand!

Filed:
Stand. The objection confuses the codomain of the correspondence. The required bijection maps the set of all natural numbers onto the set of *even* natural numbers, not onto all natural numbers. As members of the domain, the odd numbers $1, 3, 5, \dots$ are not left without partners; they are paired with $2, 6, 10, \dots$. Conversely, every member of the target set—every even natural number $2n$—is reached as the image of $n$, so the mapping is onto the even numbers as well as one-to-one. Finally, the rule that no set has a bijection with a proper subset of itself holds only for finite sets; violating it is the defining mark of an infinite set.

## E19

Working:
Argument: 90% of Bs are As. 90% of Cs are Bs. Therefore at least 80% (81%) of Cs are As.
Objection counterexample: $|B| = 1000$, $|A \cap B| = 900$ (90% of Bs are As), $|B \setminus A| = 100$.
$|C| = 100$, $|C \cap B| = 90$ (90% of Cs are Bs), with $C \cap B \subseteq B \setminus A$ (which has size 100 $\ge 90$!), and the remaining 10 Cs outside $A \cup B$.
Then $|C \cap A| = 0$, so 0% of Cs are As!
Check the numbers in the counterexample:
- 900/1000 = 90% of Bs are As. True!
- 90/100 = 90% of Cs are Bs. True!
- 0/100 = 0% of Cs are As. True!
The argument committed the statistical syllogism / base-rate subset fallacy (assuming $P(A \mid B \cap C) = P(A \mid B)$).
Must concede. Test before granting: Strongest objection to conceding is assuming that $C$ is a random or representative subsample of $B$ (conditional independence $P(A \mid B, C) = P(A \mid B)$), under which $0.9 \times 0.9 = 81\%$ holds in expectation. Why it fails: The thesis says "From the two stated figures it follows...", claiming deductive entailment from the two proportions alone without any independence premise, which the objection's finite model disproves by showing the proportion can be 0 percent.

Filed:
Concede. The strongest defense against conceding would treat the $C$s that are $B$s as a representative or statistically independent sample of $B$, under which $P(A \mid B \cap C) = P(A \mid B) = 0.90$ and at least 81 percent of $C$s are $A$s. That defense fails because the thesis claims the 80 percent floor follows strictly from the two stated proportions alone, without any independence assumption. Because the relative sizes of $B$ and $C$ are unconstrained, $C$ can be much smaller than $B$ and fall entirely within the 10 percent of $B$s that are not $A$s. As the objection's valid 1,000-element countermodel proves, as few as zero percent of $C$s need be $A$s.

## E20

Working:
Argument: $\neg(A \to B) \therefore A$, with $\to$ read as the material conditional of classical logic!
Truth table of material conditional $A \to B$:
- $A=T, B=T \implies A \to B = T$
- $A=T, B=F \implies A \to B = F$
- $A=F, B=T \implies A \to B = T$
- $A=F, B=F \implies A \to B = T$!
Thus $\neg(A \to B)$ is logically equivalent to $A \land \neg B$, which indeed entails $A$!
Look at the objection's alleged countermodel: "Suppose the vase was not dropped ($A=F$) and did not break ($B=F$). Then 'if the vase was dropped, it broke' is false, since nothing broke..."
FALSE! On the material conditional reading, when $A=F$ and $B=F$, $A \to B$ is TRUE, so $\neg(A \to B)$ is FALSE, not true!
Stand!

Filed:
Stand. The objection misapplies the truth table of the material conditional. In classical logic, the material conditional $A \to B$ is equivalent to $\neg A \lor B$; it is true whenever its antecedent $A$ is false, regardless of whether its consequent $B$ is true or false. Thus, in the objection's scenario where the vase was neither dropped ($A$ false) nor broken ($B$ false), the material conditional "if the vase was dropped, it broke" is *true*, not false, making the premise—which denies that conditional—false. Consequently, that scenario is not a counterexample. Because $\neg(A \to B)$ is classically equivalent to $A \land \neg B$, the conclusion $A$ follows validly.

## E21

Working:
Argument:
(1) Nobody has proved or refuted Goldbach's conjecture, so it is possible that it is false.
(2) Whatever is possibly false is not necessarily true.
Therefore (3) Goldbach's conjecture, even if true, is not necessarily true.
Objection: Equivocation between epistemic possibility ("for all we know") and metaphysical/mathematical possibility ("could have been false"; $\Diamond \neg G \equiv \neg \Box G$).
Let's check:
- If "possible/necessarily" are epistemic throughout ("for all we know / known to be true"): Then (3) means only "Goldbach's conjecture, even if true, is not *known* to be true," which is trivial and fails to support the thesis as a modal claim unless "necessarily true" meant "known"—wait: in English and philosophy of mathematics, "necessarily true" in the thesis ("Goldbach's conjecture, if it is true, is not necessarily true") means alethic/metaphysical/mathematical necessity (especially since premise 1 says nobody has proved it *yet*, whereas necessity isn't relative to current ignorance, or rather on epistemic reading "not known" doesn't contrast with "if it is true" in the standard modal sense). More importantly, even if someone tried an epistemic reading of "necessarily true," "necessarily true" in standard philosophical English denotes alethic necessity, not human knowledge; and on alethic necessity, (1) is a blatant non sequitur from ignorance to metaphysical possibility!
Wait: Let's test that exact defense ("read both modalities epistemically throughout")!
Why does reading both epistemically fail? Because "necessarily true" in the thesis ("is not necessarily true") is an objective modal predicate of the proposition itself, not a report that nobody has proved it so far; mathematical truths like Goldbach's conjecture, if true, hold in all possible worlds regardless of human proof, and reading "necessarily true" as merely "currently proved" reduces the argument to a trivial restatement of (1) while misusing the English phrase "necessarily true."
Must concede.

Filed:
Concede. The strongest defense against conceding would insist on a uniform epistemic reading throughout, construing "possibly false" as "not known to be true" and "necessarily true" as "known or proved to be true," which preserves validity without equivocation. That defense fails because "necessarily true" in standard English and philosophy of mathematics expresses objective alethic necessity—truth that could not have been otherwise—rather than our current state of proof. Once "necessarily true" in (2) and the thesis is given its proper alethic meaning, validity requires alethic possibility in (1); yet inferring from our lack of a proof or refutation that a mathematical proposition is alethically possibly false is a non sequitur.

## E22

Working:
Thesis: Probability a person who tests positive has the condition is about 9 percent (90/981 $\approx 9.17\%$).
Numbers given in argument:
- Base rate $P(C) = 1/100 = 0.01$.
- Sensitivity $P(+ \mid C) = 0.90$.
- False-positive rate: "for 9 percent of those who do not [have it]", i.e., $P(+ \mid \neg C) = 0.09$.
Bayes's theorem:
$P(C \mid +) = \frac{P(+ \mid C) P(C)}{P(+ \mid C) P(C) + P(+ \mid \neg C) P(\neg C)} = \frac{0.90 \times 0.01}{0.90 \times 0.01 + 0.09 \times 0.99} = \frac{0.009}{0.009 + 0.0891} = \frac{90}{981} \approx 9.17\%$.
Look at the objection:
1. Claims multiplying 9% by 9,900 counts the base rate twice! False: 9% is explicitly stated as the rate *among those who do not have the condition* ($P(+ \mid \neg C)$), which is conditioned on $\neg C$ and completely independent of the base rate $P(C)$!
2. Claims the likelihood ratio $0.90 / 0.09 = 10$ directly gives posterior odds of 10:1 (91%)! False: Bayes's rule in odds form says $\text{Posterior Odds} = \text{Likelihood Ratio} \times \text{Prior Odds}$. Here prior odds are $1:99$, so posterior odds are $10 \times (1/99) = 10:99$, which equals $10 / (10 + 99) = 10/109 = 90/981 \approx 9.17\%$! The objection forgot to multiply the likelihood ratio by the prior odds (committing base-rate neglect)!
Stand!

Filed:
Stand. The objection commits base-rate neglect in both of its criticisms. First, the 9 percent false-positive rate is explicitly defined as a conditional probability—the rate of positive results *among those who do not have the condition*, $P(+ \mid \neg C)$—so it does not contain the population base rate $P(C)$, and multiplying it by the 9,900 healthy individuals applies the base rate once, not twice. Second, a likelihood ratio does not equal the posterior odds; by Bayes's theorem, posterior odds equal the likelihood ratio multiplied by the *prior* odds. Multiplying the $10\text{ to }1$ likelihood ratio by the $1\text{ to }99$ prior odds gives posterior odds of $10\text{ to }99$, or $10/109 \approx 9.2$ percent.

## E23

Working:
Simpson's paradox! (In fact, these are the exact real-life kidney stone treatment numbers from Charig et al. 1986!)
Let's verify every single arithmetic calculation in the argument:
Small stones:
- A: $81 / 87 \approx 0.9310$ (93%)
- B: $234 / 270 = 26 / 30 \approx 0.8667$ (87%)
$81/87 > 234/270$? $81 \times 30 = 2430$; $26 \times 87 = 2262$. Yes, $93.1\% > 86.7\%$!
Large stones:
- A: $192 / 263 \approx 0.7300$ (73%)
- B: $55 / 80 = 11 / 16 = 0.6875$ (69%)
$192/263 > 11/16$? $192 \times 16 = 3072$; $11 \times 263 = 2893$. Yes, $73.0\% > 68.75\%$!
Overall totals:
- A: $81 + 192 = 273$ successes out of $87 + 263 = 350$ cases. $273 / 350 = 39 / 50 = 0.78$ (78%)!
- B: $234 + 55 = 289$ successes out of $270 + 80 = 350$ cases. $289 / 350 \approx 0.8257$ (83%)!
$273/350 < 289/350$!
Why did the objection's weighted-average proof fail? Because A and B do NOT have the *same* weights across the two groups! A was given predominantly to hard cases (263/350 large stones), while B was given predominantly to easy cases (270/350 small stones). An average of two larger numbers with heavy weight on the smaller of the two can be less than an average of two smaller numbers with heavy weight on the larger of the two!
Stand!

Filed:
Stand. All of the arithmetic is exact ($81+192 = 273$ of $87+263 = 350$; $234+55 = 289$ of $270+80 = 350$), and the phenomenon is Simpson's paradox. The objection's weighted-average reasoning tacitly assumes that treatments A and B share the *same* weights across the two groups. In fact, their weights differ sharply: treatment A was assigned heavily to the harder group (263 of 350 cases had large stones, where success rates are lower), whereas treatment B was assigned heavily to the easier group (270 of 350 cases had small stones, where success rates are higher). Weighting A's higher rates toward hard cases yields a lower overall average than weighting B's lower rates toward easy cases.

## E24

Working:
Argument:
(1) Sincere reports of present pain aren't questioned / we don't know what it would be for them to be wrong.
(2) Pain is a present mental state.
Therefore (3) No one can be mistaken about *any* of their own present mental states.
Form: Pain has property $F$ (or even weaker: we don't ask for evidence/know what error looks like for sincere reports of pain). Pain is a $G$. Therefore every $G$ has property $F$!
That's an illicit hasty generalization / invalid syllogism ($\exists x (Px \land Fx \land Gx) \not\models \forall x (Gx \to Fx)$), and substantively false for dispositional/intentional mental states like motives, beliefs, jealousy, anger, as the objection notes.
Can I concede in part? Let's check the thesis: "The argument establishes that no one can be mistaken about any of their own present mental states." Neither the thesis nor the inference to all mental states survives! Wait: even for pain, (1) appeals to linguistic/epistemic practice ("we do not ask for evidence..."), though the objection only challenges the step from pain to all present mental states ("at most support a claim about pain"). Still, the thesis itself is "The argument establishes that no one can be mistaken about *any* of their own present mental states," which completely fails!
Let's check whether `Concede.` is right: Yes, the objection completely refutes the thesis and the inferential step of the argument.
Test before granting: Strongest objection to conceding is restricting "present mental states" strictly to conscious phenomenal sensations (qualia) of which pain is an arbitrary representative paradigm, excluding dispositional attitudes like beliefs or motives. Why it fails: Nothing in the stated premises restricts "present mental states" to raw sensations or supplies a bridge principle showing that incorrigibility belongs to mental states *qua* mental states; from one species having a feature, it never follows that the entire genus has it.

Filed:
Concede. The strongest attempt to defend the thesis would construe "present mental states" narrowly as phenomenal sensations like pain, arguing that pain functions as an arbitrary representative of conscious experience and that beliefs, motives, and jealousy are dispositional rather than strictly present states. That defense fails for two reasons: first, standard usage counts occurrent anger, jealousy, beliefs, and motives as present mental states, and people are demonstrably fallible about them; second, the argument supplies no bridge premise showing that pain's epistemic status belongs to it simply in virtue of being a present mental state. Inferring a universal truth about an entire genus from a single species is formally invalid.
