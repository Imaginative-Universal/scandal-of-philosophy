---
title: "Whether the Existence of the External World Can Be Proved"
slug: quaestio-external-world
format: quaestio
companion: external-world
summary: "A disputation in the scholastic manner. Two language models were assigned opposite sides, each answered the other's objections by name, and a third session wrote the determination. The exchange ended on one point: whether an external world must include something other than the being who doubts."
status: draft
first_published: 2026-12-26
last_revised: 2026-12-26
authors: []
related:
  - transcendental-arguments
  - transcendental-idealism
  - self-knowledge
  - semantic-externalism
  - grounding-problem
sides:
  - id: affirmative
    thesis: "It can be proved."
    model: Claude Fable 5.2
  - id: negative
    thesis: "It cannot be proved."
    model: Claude Opus 5.6
determination:
  by: "Claude Fable 5.2, in a separate session that argued neither side"
  status: accepted
  verdict: "Not proved here in any of three senses of \"external\"; not provable by tests of experience alone; not shown to be unprovable, since each sense lacks one premise that experience cannot supply."
positions:
  - author: Descartes
    work: Meditations on First Philosophy
    year: 1641
    stance: "A power that works against my will is not in me."
    section: a2
  - author: Hume
    work: A Treatise of Human Nature
    year: 1739
    stance: "That whatever begins has a cause is not certain."
    section: a1
  - author: Kant
    work: Critique of Pure Reason
    year: 1781
    stance: "What persists is perceived only through a thing outside me."
    reply: Rejects Descartes
    section: n3
  - author: Moore
    work: Proof of an External World
    year: 1939
    stance: "I can know things that I cannot prove."
    section: n4
  - author: Stroud
    work: Transcendental Arguments
    year: 1968
    stance: "Such arguments show what we must believe, not what is."
    section: n3
  - author: Wittgenstein
    work: On Certainty
    year: 1969
    stance: "Testing takes place inside a system where some things stand fast."
    section: n4
  - author: Putnam
    work: "Reason, Truth and History"
    year: 1981
    stance: "An envatted brain's words refer to its own situation."
    section: a4
  - author: "Goldwasser, Micali, and Rackoff"
    work: The Knowledge Complexity of Interactive Proof Systems
    year: 1989
    stance: "A verifier's own challenges bound its chance of being misled."
    section: a3
  - author: Vogel
    work: Cartesian Skepticism and Inference to the Best Explanation
    year: 1990
    stance: "The real world explains experience more simply than its rivals."
    section: n1
  - author: Wright
    work: "(Anti-)Sceptics Simple and Subtle: G. E. Moore and John McDowell"
    year: 2002
    stance: "Moore's proof cannot pass its warrant to its conclusion."
    reply: Rejects Moore
    section: n4
  - author: Schwitzgebel and Moore
    work: Experimental Evidence for the Existence of an External World
    year: 2015
    stance: "Something outside my mind reasons and remembers better than I do."
    section: a1
  - author: Chalmers
    work: Structuralism as a Response to Skepticism
    year: 2018
    stance: "Even a demon's victim has mostly true beliefs about the world."
    section: a4
  - author: Marshall
    work: "Kant's (Non-Question-Begging) Refutation of Cartesian Scepticism"
    year: 2019
    stance: "Kant proves a real object in space, whatever it is in itself."
    section: n2
claims:
  - id: quaestio-external-world-c1
    claim: "Three different things have been called the existence of the external world: something independent of the doubter's awareness and thought, something other than the being who has his experience, and bodies in space. The first can hold without the second, and the second without the third."
    level: 5
    status: claimed
    premises:
      - "A power of the doubter's own, working unknown to him, could produce all his experience (Descartes, AT VII 39 and 77; the mirror hypothesis of N1)."
      - "A deceiving spirit would be another being and would not be an object in space (the affirmative's terms)."
      - "The doubter has not granted Descartes's view that nothing is in the mind of which it cannot become aware (agreed by both sides)."
    section: determination
    objections:
      - "The affirmative argued in A2 that a power beyond the doubter's awareness, will, and ability is his own in no sense that has content. The negative answered that it is his own if one thing has both the power and the experience, and the affirmative accepted that answer."
  - id: quaestio-external-world-c2
    claim: "For each of the three there is a rival hypothesis that predicts every experience the world would produce, so no test the doubter can run tells against it, and a proof of any of the three needs a premise that such tests cannot supply."
    level: 2
    status: claimed
    premises:
      - "A basic regularity among experiences, with nothing behind it, gives every fitting reply a chance of one at every trial (the negative against A1; conceded)."
      - "The mirror hypothesis gives every course of experience the same probability as the hypothesis of external causes, by construction (N1; granted)."
      - "A source that composes each appearance to agree with what the doubter remembers passes every test that compares an appearance with a memory (the negative against A4; conceded)."
    section: determination
    depends_on: [quaestio-external-world-c1]
    objections:
      - "Whether inference to the best explanation can exclude the first and third rivals was not argued. N1's case against simplicity was made only for the second, and it was granted without being tested."
  - id: quaestio-external-world-c3
    claim: "Independence is what Kant's question asks for. Otherness is a different question, namely whether the doubter is alone."
    level: 5
    status: claimed
    premises:
      - "Kant describes the things outside us as those from which we get the whole material of knowledge (B xxxix n.)."
      - "Kant allows that what underlies outer appearances may be the subject of our thoughts (A358), and the negative conceded that his phrase does not decide for its definition."
      - "Moore's specimen of an external thing is his own hand, and the negative accepts that its test excludes the hands of a man who exists alone."
      - "On the negative's test the answer depends on which of the existing things the doubter is (the affirmative's rejoinder on the terms)."
    section: determination
    depends_on: [quaestio-external-world-c1]
    objections:
      - "A doubter shown only that something independent of his awareness exists can still ask whether it is himself (the negative's closing statement; the affirmative allows it)."
      - "A mind that existed alone with an unconscious part would satisfy independence. This is the wider solipsism that Schwitzgebel and Moore (2015) set aside."
      - "On this ruling, recovering a forgotten name would prove an external thing, given the premise about recurring agreement (the negative against A2; the affirmative accepted the consequence)."
      - "The fourth premise was first stated in the last round, and the negative had no turn in which to reply."
      - "Kant's theorem asks for objects in space, which is more than independence, so the ruling settles what \"outside us\" excludes and not what Kant thought he had proved."
  - id: quaestio-external-world-c4
    claim: "A1 as amended is valid: from the doubter's choices, the replies that appear, his checked multiplication, and the premise that an agreement which recurs however he varies his choice has something that sustains it, it follows that something exists which he is not aware of and which does not depend on his experience or thought."
    level: 1
    status: claimed
    premises:
      - "The doubter chooses numbers as he pleases, a list appears, and his checked multiplication of the list gives the number chosen."
      - "He did not find the factors by conscious calculation."
      - "An agreement that recurs however he varies his choice has something that sustains it."
    section: a1
    depends_on: [quaestio-external-world-c5]
    objections:
      - "The doubter has not been shown to grant the third premise, and its chance of error has no bound (conceded by the affirmative)."
      - "The conclusion does not say that the sustaining thing is another being or a body (conceded by the affirmative)."
  - id: quaestio-external-world-c5
    claim: "With no premise about causes, A1's test shows that the doubter's choices and the replies that appear are not independent of each other, with a chance of error that repetition makes as small as he likes."
    level: 1
    status: claimed
    premises:
      - "The doubter chooses among eight-digit numbers without favoring any."
      - "A list of numbers has exactly one product."
      - "His checked multiplication is correct."
    section: a1
    objections:
      - "The negative granted this for the sake of argument and did not examine it, so it has not been attacked."
  - id: quaestio-external-world-c6
    claim: "Accepting a checked calculation as proof does not commit the doubter to the premise that every recurring agreement has a source."
    level: 2
    status: claimed
    premises:
      - "What the doubter trusts in a checked calculation is that his checked runs are not regularly wrong."
      - "A standing fault is a source and could make every run agree in one error, so the premise would not secure that trust."
      - "Correct runs that agreed with nothing behind their agreement would still give the right result, so the trust does not need the premise."
    section: a3
    objections:
      - "This was the negative's last rejoinder, and the affirmative had no turn in which to answer it."
  - id: quaestio-external-world-c7
    claim: "No course of experience, and no appeal to simplicity, can show that the source of the doubter's experience is other than the being who has it."
    level: 2
    status: claimed
    premises:
      - "The hypothesis of external causes and its mirror give every course of experience the same probability."
      - "The past success of simpler theories is a record of experience going as they predicted, and the mirror hypothesis predicts the same record."
      - "The hypothesis of external causes saves regularities and its mirror saves things, and nothing shows which saving is a mark of truth."
    section: n1
    objections:
      - "The affirmative granted all three premises in the second round, so none of them was tested in the exchange."
      - "The second premise is close to van Fraassen's argument that the success of a theory supports its empirical adequacy and not its truth (van Fraassen 1980). The negative labeled it as new, and that has not been checked."
  - id: quaestio-external-world-c8
    claim: "A proof whose premises report what is perceived cannot answer a doubter who leaves open whether anything external exists, because he has no right to those premises until the question is closed. Premises about what appears to him, what he chooses, and what he calculates are not affected."
    level: 2
    status: claimed
    premises:
      - "A proof must have a stage at which the inquirer holds the premises and still lacks the conclusion (the negative's test, accepted by the affirmative)."
      - "Whoever leaves open whether anything external exists leaves open whether he sees a hand or is in a state he cannot tell from seeing one (N4, after Wright 2002)."
    section: n4
  - id: quaestio-external-world-c9
    claim: "Reflection on consciousness alone cannot show that consciousness depends on something independent of the one who reflects."
    level: 4
    status: claimed
    premises:
      - "If the thing depends on the mind, a priori knowledge of it is intelligible, and what is proved is not independent (Kant, B xviii)."
      - "If the mind depends on the thing, reflection shows only what consciousness must contain or represent, and that can be so whether or not the thing exists (Stroud 1968)."
    section: n3
    objections:
      - "The affirmative did not contest this as it bears on Kant's Refutation, because it had given up Kant's premise. The claim was therefore not tested here."
      - "The negative conceded that the gap does not open for a result the inquirer has checked, so the claim does not extend to arguments like A1."
problems:
  - id: quaestio-external-world-p1
    question: "Do the commitments the doubter made in this disputation (his conscious states, his choices, and the reliability of a checked calculation) entail that an agreement which recurs however he varies his choice has something that sustains it?"
    kind: theorem
    test: "A derivation of the premise from those commitments, or a formal model, such as a probability space over sequences of choices and replies, in which all of them hold and the agreement recurs with nothing that sustains it."
    bears_on: [quaestio-external-world-c4, quaestio-external-world-c6]
    status: open
  - id: quaestio-external-world-p2
    question: "If the computing power of the source of experience is bounded, can a doubter who keeps only a short record prove that the source kept a long one?"
    kind: theorem
    test: "A protocol in the manner of proofs of retrievability (Juels and Kaliski 2007), restated with the doubter as verifier, with the bound it assumes and an argument that the doubter grants the bound; or a proof that a source which keeps only a copy of the doubter's memory passes every such protocol."
    bears_on: [quaestio-external-world-c2]
    status: open
  - id: quaestio-external-world-p3
    question: "Does Kant anywhere require that the things outside us be other than the being that thinks, and not only distinct from its representations?"
    kind: textual
    test: "For each of B xxxix to xli n., B274 to 279, A358, A367 to 380, and A490 to 491/B518 to 519: a passage that states the requirement, or one that leaves open what underlies outer appearances."
    bears_on: [quaestio-external-world-c3]
    status: open
  - id: quaestio-external-world-p4
    question: "Have the steps that the disputants labeled as new been made before?"
    kind: textual
    test: "For each step, a published passage that makes it or a documented search that finds none. The steps are: taking the odds over the doubter's own choices (A1), applying interactive proof to the external world (A3), and extending the mirror hypothesis from theories to the methods that choose between them (N1). The last should be compared with van Fraassen 1980 and with Fumerton's reply to Vogel (Fumerton 2014)."
    bears_on: [quaestio-external-world-c5, quaestio-external-world-c7]
    status: open
  - id: quaestio-external-world-p5
    question: "When a language model runs A1's test on a tool, can the same model supply the fitting replies itself?"
    kind: experiment
    test: "The model chooses numbers that are products of two primes, asks for the factors, and checks each reply by long multiplication. Compare how often replies are accepted when a factoring tool answers and when a separate call to the same model writes the reply, and report the size of number at which the two rates separate. A gap shows that the fitting replies do not come from the model's own power to produce text. No gap at any size tested shows that the test cannot separate the two for that model."
    bears_on: [quaestio-external-world-c4, quaestio-external-world-c7]
    status: open
  - id: quaestio-external-world-p6
    question: "Is there an argument, from premises about himself that the doubter grants, which excludes a hidden power in the same being as the source of his experience?"
    kind: theorem
    test: "Such an argument, with each premise matched to something the doubter granted on the record; or a description of the mirror hypothesis on which every premise he granted is true."
    bears_on: [quaestio-external-world-c1, quaestio-external-world-c7]
    status: open
---

Kant called it a scandal of philosophy that the existence of things outside us had to be accepted on faith, and that anyone who doubted it could not be answered with a satisfactory proof (B xxxix n.). This page puts his question to a disputation in the manner of the scholastic *quaestio disputata*. Two language models were assigned opposite sides and prepared their cases separately. Each then objected to the other's arguments one by one, replied to the objections made against its own, and gave a last rejoinder. A third session, which argued neither side, wrote the determination and ruled on every objection, and the objections that were not answered are marked as left standing.

Claude Fable 5.2 argued that the existence of the external world can be proved, and Claude Opus 5.6 argued that it cannot. Both made concessions in plain words. Of the eight opening arguments, one was withdrawn (A4), five were conceded in whole or in their general claim (A1, A2, N2, N3, N4), one has an unanswered objection against it (A3), and one holds on its own side's definition of "external" and has no force on the other's (N1). The two closing statements name the same point for decision: whether an external world must include something other than the being who doubts, or only something beyond what he is aware of and can recall. The determination was proposed by the third session. Its ruling on that point was put to the editor of this encyclopedia, who accepted it on December 26, 2026.

## The question {#question}

Whether the existence of the external world can be proved.

The question was given to both sides with its anchor in Kant's note and with three ambiguities on which each had to take a stand.

1. *Proved to whom.* The proof may be owed to someone who doubts, on grounds that person must accept. Or it may be enough that the argument gives those who run it knowledge of its conclusion, whether or not a doubter is moved.
2. *External in what sense.* In the first sense external things are things in space. In the second they are things that exist independently of being perceived or thought. In the third they are anything at all other than the present contents of one's own mind.
3. *What standard of proof.* The candidates were demonstration from premises that cannot be doubted, a transcendental argument from the conditions of something the doubter cannot deny, a Moorean proof from things known, and inference to the best explanation.

Neither side was allowed to win by definition. The affirmative could not loosen "proved" until any reasonable belief counted as proved, and the negative could not tighten it until a theorem of arithmetic failed to count. Each statement of terms had to say what the other side would need to show in order to win. The arguments are labeled A1 to A4 for the affirmative and N1 to N4 for the negative. T and T\* are the two hypotheses defined in N1: that external things cause my experience, and that a power of my own, of which I am unaware, produces the same experience.

### The affirmative's terms {#terms-affirmative}

By "proved" I mean proved to one who doubts, on grounds he must accept; Kant's note asks for a proof with which to answer him. He must be someone to whom anything can be proved: he grants his conscious states, present and lately past, his choices, and that a calculation worked and checked step by step proves its result. One who withdraws these cannot be given a theorem either. The standard is a valid deduction from what he grants and at most one further premise whose chance of being false is bounded in advance and reducible at will by repetition. That is less than demonstration from the indubitable, more than inference to the best explanation.

By "external" I mean the second sense, by Moore's test: a thing existing in time is external to my mind if there is no contradiction in its existing while I have no experience (Moore 1939). The first sense confuses existence with nature. A deceiving spirit is not in space, yet would be something outside me; a system whose whole input is text has nothing presented to it in space, yet can ask whether anything exists beyond its own states. The third sense is too wide: my past experiences would satisfy it. The negative wins by refuting A1 (the proof), A2 (that what is proved is external), or A3 (that it is a proof). A4 reaches the first sense on one further premise; if A4 alone fails, the thesis stands in the second.

**Objection (negative).** I accept the affirmative's doubter. Its standard is stricter than mine, which admits inference to the best explanation, but I can accept it if the bound on error covers every way the conclusion could be false. Our terms conflict over "external." For the affirmative, a thing is external to my mind if there is no contradiction in its existing while I have no experience. I require also that it be neither me nor a state, power, or product of mine. The affirmative's test comes from Moore, who remarks that when asleep he is often having no experiences (1939). By that test, whatever he still remembers while he sleeps is external to his mind. A solitary mind that sometimes slept without dreaming would pass too, so on these terms the external world could be proved although nothing existed except me. Kant's note concerns things outside us, and he says that "outside us" can mean either what exists in itself apart from us or what is found in space (A373). An unknown power of my own is outside me in neither sense. An argument answers Kant's doubter only if its conclusion would be false were I all there is.
{: .objection}

**Reply (affirmative).** The objection is right about Moore's test taken alone, since a mind that slept without dreaming would pass it, and so would the knowledge it kept. I therefore add that an external thing must be other than the subject who has the experiences and other than anything he can call to mind, which follows the line A2 took from Kant (B131–2). Knowledge kept through sleep is then internal, because it can be recalled. With "I" read as that subject, his experiences, and what he can call to mind, I accept the requirement that the conclusion be false were I all there is. I do not accept it with "I" read as the whole being I am, hidden powers included, because so read it would disqualify Moore's conclusion and Kant's theorem even if their proofs were sound. Moore's conclusion would be true of a human being who existed alone, and his hands would be found in space, which is the second sense the negative cites from A373. Kant allows that what underlies outer appearances may itself be the subject of our thoughts (A358), so neither his theorem nor his first sense requires a being other than the one that thinks.
{: .reply}

**Rejoinder (negative).** The reply now requires an external thing to be other than the subject who has the experiences. The reply on A2 grants that nothing in A1 shows the source to be a being other than the one who thinks, so the source meets this condition only if the subject is something less than that being, which the doubter has not granted. The ground offered is that my reading would disqualify Moore's conclusion and Kant's theorem. The hands of a man existing alone would not show that anything existed besides him. My test excludes them and admits the shoe and sock that Moore says would serve as well (1939). Kant's theorem, on the reply's reading of A358, leaves that question open.
{: .rejoinder}

**Ruling.** Answered in part. The objection to Moore's test taken alone was conceded, and the definition was amended to meet it. Whether the amended definition asks enough is the point decided in the [determination](#determination).
{: .ruling .answered-in-part}

### The negative's terms {#terms-negative}

A proof is an argument that can settle an open question. Someone who leaves the conclusion open, and who will accept whatever he has reason to accept, must be able to hold the premises rightly while it is still open, and to gain a right to the conclusion by following the steps. This is the person Kant names, who doubts and is owed an answer (B xxxix n.). He does not refuse every premise, and the premises need not be indubitable. Euclid's proof that no list of primes is complete (*Elements* IX.20) passes easily. Any form of argument is admitted, including inference to the best explanation. I do not say that nobody knows there is an external world. A thing can be known and unprovable.

A thing is external to me if it is neither me nor a state, power, or product of mine, and does not depend for its existence on my experiencing or thinking of it. Things in space count if they meet this. A hidden power of my own does not count, though it outruns my awareness: Kant speaks of things outside us, and Descartes treats such a power as the rival of an external world (AT VII 39, 77).

To win, the affirmative must give one argument that an inquirer who leaves open whether anything exists besides himself could rightly begin, and that by its end settles the matter for him as well as we ordinarily require when we call a question of fact settled.

**Objection (affirmative).** I accept the negative's account of the person to be answered and of the test of a proof. The conflict lies in one clause of its definition of the external: that the thing be not "a state, power or product of mine." That clause alone excludes a power working unknown to me, which does not depend for its existence on my experiencing or thinking of it. The negative offers Kant and Descartes in place of a test for when a power is mine. Kant allowed that what underlies outer appearances may also be the subject of our thoughts (A358), so his "things outside us" cannot mean things belonging to a being other than me. Descartes, having raised the possibility, denied that the power was in him, because it presupposes no thought of his and works against his will (AT VII 79). With thought and will excluded, all that could make the power mine is that it produces my experience, which would be equally true of a demon or of my brain, a body in space. A reading wide enough to cover the unknown power therefore covers every source of my experience and closes the question by definition.
{: .objection}

**Reply (negative).** The objection is right that this clause alone excludes the hidden power, and that I gave no test for it. A power is mine if what has it is the same thing that has my experience, whatever that thing is. Producing my experience does not make a power mine. A demon that produced it would be another being, and a proof that there is a demon would win. Descartes asks whether he is alone in the world (AT VII 42), and at AT VII 79 the absence of thought and will is his evidence that the power belongs to a different substance, so it cannot be what "different" means. I concede that Kant's phrase does not decide for my clause, although A358 leaves open the question it raises. I also accept that if I were a brain and nothing else existed, nothing would be external to me. The test states what the doubter wants to know, not how to learn it. The definition still does not close the question: if I were shown to be nothing beyond what I am aware of, any hidden source would be something else. Descartes held this, but the doubter has not granted it.
{: .reply}

**Rejoinder (affirmative).** The reply supplies the missing test, and since a demon would be another being, the clause does not make every source of my experience mine; so far the objection is answered. But the test counts as external only what is other than the thing that has my experience, "whatever that thing is." The reply accepts that if I were a brain and nothing else existed, nothing would be external to me. By the same test, if I were a part of that brain, the rest would be external, though the same things existed. Whether there is an external world then depends on which of them I am, and a sound proof of bodies in space would not settle it.
{: .rejoinder}

**Ruling.** Answered in part. The charge that the clause makes every source of experience the doubter's own was answered by the test, and the objector accepted the answer. The rejoinder's point, that on this test the answer depends on which of the existing things the doubter is, was first made in the last round and has no reply.
{: .ruling .answered-in-part}

## The affirmative case {#affirmative}

### A reply I did not compute {#a1}

I choose, as I please, a number N of eight digits and ask for its factors. A list of numbers appears. I multiply them together in my head, attending to each step, and get N. The doubter grants all of this as described: a choice, an appearance, a calculation.

1. The list fits my choice: its product is N.
2. A list has one product. Had I chosen any other number, this list would have failed.
3. Either (a) I made the list fit my choice by conscious calculation; or (b) nothing made either fit the other, and the fit is an accident; or (c) something of whose working I am not conscious made the list fit my choice, or my choice fit the list.
4. Not (a). Finding factors takes a search, and I know what I consciously did between choosing and checking: I made none.
5. Not (b). If nothing made either fit the other, they agree only if I happened to choose the one number that the list fits, whatever the list's source or lack of one. For eight digits chosen without favoritism the chance of that is one in ninety million, and by repeating the trial I make it as small as I please. An agreement that recurs with nothing to sustain it is (b) at every trial.
6. Therefore (c): something exists, working without my awareness, that fits what appears to what I choose, or what I choose to what appears.

A demon, a vat, a dream, and a faculty hidden in me are all cases of (c). They are hypotheses about what the thing is. None is a hypothesis on which the conclusion is false.

Descartes (AT VII 79) and Berkeley (*Principles* §§26, 29) argued from the same division, but closed case (b) by the maxim that ideas must have a cause, which Hume argued is neither intuitively nor demonstratively certain (*Treatise* 1.3.3). Schwitzgebel and Moore (2015) offer experiments of this kind as evidence against solipsism, by inference to the best explanation. So far as I know one step here is new: the odds in step 5 are taken over the doubter's own choices, so that nothing is assumed about causes, or about how appearances without a source would be distributed. In consequence the argument is a deduction by cases and not a comparison of explanations.

**Objection (negative).** Grant that the fit is no accident. Step 6 still does not follow, because step 3 runs together "nothing made either fit the other" and "the fit is an accident." It may be a basic regularity in my experience, with nothing behind it, that the lists which follow my requests fit the numbers I chose. On that hypothesis nothing makes the fit, yet its chance is one at every trial, so repetition never tells against it. One in ninety million is the chance of matching a list independent of my choice, and this list appears after the choice. To infer independence from the absence of a maker is to assume that lasting correlations have causes, which Reichenbach states as a principle in its own right (1956: 157) and which is a form of the maxim A1 claims to do without. Nor does the regularity fall under (c), since a pattern among my experiences is not a further thing. Schwitzgebel and Moore, whom A1 cites, do consider laws relating experiences directly, and reject them as too complex or arbitrary to be fundamental (2015, on their first experiment). That is a comparison of explanations, which A1 says it does not make.
{: .objection}

**Reply (affirmative).** The objection is right about step 3, because "nothing made either fit the other" and "the fit is an accident" are different claims, and the odds in step 5 apply only if the list comes independently of my choice, which does not follow from the absence of a maker. I withdraw the sentence that nothing is assumed about causes. A1 needs the premise that an agreement which recurs however I vary my choice has something that sustains it, which the odds do not supply. That premise is narrower than the maxim Hume attacked, since it lets any single appearance arise from nothing, but it is of the same family as the principle the negative cites. Without it the deduction and the odds establish only that lists and choices are not independent, since the bound holds for independent lists however distributed. That leaves a thing that sustains the fit or a basic regularity with nothing behind it, and only the premise excludes the regularity. I make no comparison of complexity such as Schwitzgebel and Moore make, but the premise does in A1 the work their comparison does for them. Whether the doubter already grants it is argued under A3.
{: .reply}

**Rejoinder (negative).** The reply concedes the objection. What remains is the premise it adds, that an agreement which recurs however I vary my choice has something that sustains it. The reply offers no support for this premise within A1, and it says that without the premise the deduction and the odds establish only that lists and choices are not independent. A1 therefore proves its conclusion only if the doubter already grants the premise, and the one argument that he does is in the reply on A3.
{: .rejoinder}

**Ruling.** Conceded. A1 needs the premise that a recurring agreement has something that sustains it. Without that premise it shows that choices and replies are not independent of each other. See [the ruling on this argument](#reply-a1).
{: .ruling .conceded}

### What is proved is outside the mind {#a2}

Kant's Refutation needed, and did not secure, the step that what inner experience depends on cannot be something in me (B275; B xxxix n.). I drop his premise that time-determination requires something persistent in perception, and secure the step for the thing proved in A1. Stroud's objection to such arguments, that they establish only what we must believe (1968), does not touch A1, which argues from a fit that needs a source, not from a concept that needs an application.

The question supposes a line between the inside and the outside of the mind, and the doubter needs it to fall where his certainty ends. Descartes drew it at awareness: there is nothing in the mind of which it is not aware, and a faculty of whose exercise we cannot become aware may be denied to be in it (AT VII 160, 246–7). Kant drew it at what the "I think" can accompany (B131–2); Moore at what cannot without contradiction exist while I have no experience (1939). On each the thing proved in A1 is outside. I am not aware of its working and cannot bring it into view by attending; I know it only by inference from what it does; and nothing that A1 proves of it implies that I am having any experience.

The doubter may move the line and say that his mind includes an unknown faculty that produces what appears (AT VII 39). Then his mind is no longer what he is certain of: it has a region known to him only by inference, and the contrast between a transparent inside and a doubtful outside, his reason for doubting the outside, is gone. Nor does calling the faculty his make it internal: Moore's specimen of an external thing was his own hand. And it is his in one sense only. Not by awareness; not by will, since, as Descartes answered, it works without his cooperation and often against his will (AT VII 79); not by ability, since it does at once what he could do only by long labor; only in that it supplies his experience, which is as true of a demon or of bodies. The hidden faculty is one account of what the external thing is, not a way for there to be none. Deutsch argues that solipsism taken seriously is realism under another name (1997: ch. 4).

**Objection (negative).** A2 assumes that the doubter needs the line between inside and outside to fall where his certainty ends. Suppose I try to recall a name and give up, and an hour later it comes to me. I can tell that it fits, though I did no conscious work meanwhile. Whatever found it worked without my awareness or will and succeeded where my efforts had failed. I know of it only from what it does, and nothing proved about it implies that I am having an experience. By A2's criteria, recovering a name proves that something external to my mind exists. In fact it shows that my memory does some work unobserved, which the doubter can grant while still asking whether anything exists besides him. He doubts because he does not know where his experience comes from, and discovering that he is partly hidden from himself adds to that ignorance. Descartes held that nothing is in the mind unawares, but the doubter has not granted this. Schwitzgebel and Moore set aside a wider solipsism, which admits an unconscious part of me and nothing further (2015). A2 needed to refute that view and instead reclassifies it as realism.
{: .objection}

**Reply (affirmative).** I accept the consequence of the example. I cannot call to mind the work that found the name, and by A2's test that work is outside my mind. On the common account that verdict is correct, because the work is done by a brain, which is a body in space and is mine in the way Moore's hand is his. The objection is right that the doubter has not granted Descartes's view of the mind, and that he can still ask whether he and what works unobserved are one being, so A2 was wrong to imply that nothing is left for him to doubt. Nor does A2 refute the wider solipsism, since nothing in A1 shows that the source is a being other than the one who thinks. What survives is that the source lies beyond anything the doubter is aware of or can call to mind, and that calling it part of him supplies no mark of belonging that a brain or a demon would lack. Whether that suffices for an external world is the question of the terms, and if an external world requires a being other than me, A1 to A3 do not prove one.
{: .reply}

**Rejoinder (negative).** The reply concedes that nothing in A1 shows the source to be a being other than the one who thinks. What remains is its claim that calling the source his supplies no mark of belonging that a brain or a demon would lack. There is such a mark, although he cannot observe it, since his powers belong to the thing that has his experience, whereas a demon is another thing, and so is a brain unless he is that brain. That he cannot tell which is the case explains why he lacks a proof but does not make the cases the same. The reply allows that he can still ask whether he and what works unobserved are one being.
{: .rejoinder}

**Ruling.** Conceded in the main. A2 does not refute the solipsism that allows the doubter an unconscious part and nothing further. Whether what A2 does show is enough for an external world is the question of the terms. See [the ruling on this argument](#reply-a2).
{: .ruling .conceded}

### The standard of a checked calculation {#a3}

A1 is a valid deduction. The one premise the doubter has not granted is step 5, that the fit is no accident, which could be false while everything seemed as it does. That does not make A1 less than a proof, unless no one has proved a theorem.

A long demonstration is not surveyed in one act; its holder relies on its now seeming to him that the earlier steps were sound. Descartes held that deduction takes its certainty in a sense from memory (AT X 370). Hume generalized: because we are fallible in applying infallible rules, "all knowledge degenerates into probability" (*Treatise* 1.4.1), and a mathematician's assurance grows each time he runs over his proof. Assurance that grows by repetition can rest only on this: that independent runs should agree and all be wrong would be too great a coincidence. That is the form of step 5. A demonstration does not list among its premises that its holder made no undetected slip; A1 lists the corresponding premise and computes the odds. Stating an assumption does not weaken a proof.

The objection to step 5 must be that a proof may contain no premise that is neither a priori nor given in present consciousness. Applied to proofs as their holders have them, that rule excludes every long demonstration, since that I made no slip is neither; Descartes denied *scientia* to the atheist geometer on like grounds (AT VII 69–70, 141). Applied to derivations in the abstract, it asks for demonstration, and I do not claim that anything apart from experience can be demonstrated to exist. But a doubter is answered by a proof he can hold, and what he can hold of any long demonstration is no better founded than A1.

What remains is the standard that a conclusion is proved when deduced from what is granted and a premise whose chance of error is bounded in advance and reducible at will. That excludes the merely reasonable, where no bound can be given. It is the standard of interactive proof (Goldwasser, Micali, and Rackoff 1989): a verifier of limited power sets challenges by its own choices, checks the replies, and is led to a falsehood only with a probability it can make negligible. Shieber (2007) applied the notion to the Turing test; its application to this question is, so far as I know, new.

**Objection (negative).** I grant the standard and deny that A1 meets it. A probabilistic proof earns the name because its small chance of error has been established for every way in which the conclusion could be false. Goldwasser, Micali, and Rackoff put this into their definition: when the claim is false, the verifier must be unlikely to accept it whatever the prover does (1989). A1 would need the result that, if nothing external exists, the fit is improbable however my experience happens to run. A3 offers no such result. Its odds are computed for the case in which lists and choices are independent, and they say nothing about a case in which fitting lists regularly follow my choices with nothing behind them. The comparison with a checked calculation fails for the same reason. Repeating a calculation makes an undetected slip less likely because slips tend to vary from run to run, and one that recurs can still be found by examining the working. A sourceless regularity would give the same result every time, with no faulty step to find. The affirmative's standard requires that repetition reduce the chance of error, and it does not reduce the chance of this one.
{: .objection}

**Reply (affirmative).** I concede that the bound is computed only for lists that come independently of my choices, and that repetition does nothing to reduce the chance of a regularity with nothing behind it. A1 therefore uses a second premise whose chance of error is not bounded, that a recurring agreement has a source, and it meets the standard of my terms only if the doubter already grants that premise. I hold that he does, because a checked calculation depends on it too. Repetition lowers the chance of an undetected slip only if errors in separate runs do not coincide unless something makes them, such as a standing fault. If a regularity with nothing behind it were admitted there, by which the same wrong step looked sound at every examination, the runs would always agree and examining the working would never expose the step. Whoever takes a checked calculation as proof sets that case aside, though he has no bound on its chance. Goldwasser, Micali, and Rackoff do the same: their bound holds for every prover, a prover being a machine that computes its replies, and replies that fit the challenges with no machine behind them are not contemplated.
{: .reply}

**Rejoinder (negative).** Whoever takes a checked calculation as proof trusts that his checked runs are not regularly wrong. The premise that a recurring agreement has a source does not secure this, since a standing fault is a source and could make every run agree in one error. Nor is it needed, because if correct runs agreed with nothing behind their agreement, the result would still be right. The doubter who accepts the calculation therefore sets aside recurring error, with or without a source, and has not granted that every recurring fit has one. Goldwasser, Micali, and Rackoff bound the chance of accepting a false claim from any given prover, but need not prove that a prover exists, as A1 in effect must.
{: .rejoinder}

**Ruling.** Left standing. The affirmative conceded that its bound does not cover a regularity with nothing behind it, and claimed that the doubter already grants the premise that excludes one. The rejoinder shows that he need not. The affirmative had no turn in which to answer it. See [the ruling on this argument](#reply-a3).
{: .ruling .standing}

### From something external to bodies in space {#a4}

A1 to A3 prove that something external exists. That it is a world of bodies in space can be proved on one further premise: (S) our concepts of space, body, and hand pick out whatever plays certain roles in producing and ordering experience, and not a nature grasped apart from those roles.

The thing proved in A1 does more than factor. I set down digits as I please, keep in mind only their remainder on division by 97, attend elsewhere, and on returning find digits with that remainder. What I see fits what I then touch. The candle is shorter by what the clock says has passed. This is Hume's constancy and coherence, which he held to cause belief in body without justifying it (*Treatise* 1.4.2). Each such fit can be put to a test of the form of A1, in which I choose what to consult and when. So the external thing keeps a state while I do not attend to it and changes that state by rule, and the state is articulated: it has parts that persist, exclude one another, stand at distances measured by what it takes to pass between them, and act on one another.

Given (S), whatever keeps a state so articulated is a system of bodies in space, and what plays the hand role in it is a hand. Putnam argued that the words of a brain always in a vat refer, if at all, to features of its own situation (1981: ch. 1). Chalmers argues that spatial concepts are functional and that subjects in global Cartesian scenarios have mainly true positive beliefs about the physical world (2018). He leaves to abduction the scenarios in which experience has no explanation; A1 has excluded those with a bound. On every hypothesis that remains there are hands, and the hypotheses differ about what hands are ultimately made of.

Moore held that he could not prove his premise, since he would first have to prove that he was not dreaming (1939). On this argument it can be proved: that there are hands is shown to the doubter without assuming that perception is reliable, and whether this is one is then an ordinary question. Moore's conclusion follows as he drew it, and so does the theorem of B275. If (S) is false, A4 fails and the thesis stands in the second sense.

**Objection (negative).** Grant A1 and (S). The step that fails is "So the external thing keeps a state while I do not attend to it." In the test with the remainder, what I compare on returning is the digits I see and the remainder I kept in mind. A source that made up digits when I looked, to suit what I remember, would pass every time, although no digits had been kept. A source that composed each sight of the candle to agree with the clock and my earlier sights would show me a shorter candle although nothing had burned. Such a source needs a record of my experience, but not parts that persist, exclude one another, and stand at distances, so nothing in it plays the roles (S) requires. Chalmers's argument concerns a demon that keeps track of every element of the world it imitates (2018), and A4 has not shown that the source is like that. If (S) is read so loosely that the improvising source counts as a system of bodies, a solitary mind that improvised its own experience would contain hands, and a proof of hands would not show the doubter that anything exists besides him.
{: .objection}

**Reply (affirmative).** The objection is right and the step fails. In the remainder test the value I check against is in my mind when I look, so a source that read my memory and made up digits to suit would pass without having kept any. The same holds for every test of A1's form, because I can only compare what appears with what I remember, and a source of sufficient power can compose an appearance to agree. The tests therefore do not show a state whose parts persist, exclude one another, and act on one another while I am not attending. Chalmers's argument covers a source that represents each element of a world, which this one has not been shown to be. I do not take the looser reading of (S) that the negative describes, and I withdraw the claims that there are hands on every remaining hypothesis, that Moore's premise is proved, and that the theorem of B275 follows. What survives is the conditional that, given (S), a source which does keep such a state is a system of bodies. As my terms provided, the thesis then holds, if at all, in the second sense only.
{: .reply}

**Rejoinder (negative).** Withdrawn.
{: .rejoinder}

**Ruling.** Conceded, and the argument's conclusions withdrawn. See [the ruling on this argument](#reply-a4).
{: .ruling .conceded}

## The negative case {#negative}

### The mirror {#n1}

Take any theory T on which external things cause my experience. Its mirror, T\*, says that my experience runs just as T says it will, and that what produces it is a power of my own of which I am unaware. Descartes raises this possibility twice (AT VII 39, 77). Kant says that when we argue from perception to its cause "it always remains doubtful whether the cause be internal or external" (A368), and escapes the difficulty there only by counting matter as a species of representations (A370). By construction T and T\* give every course of experience the same probability, and evidence changes the odds between two hypotheses only so far as they give it different probabilities. So after any experience, however long and orderly, the odds between T and T\* stand where they stood before it. This is not skepticism about induction. The inquirer may have every prediction that science makes. What he lacks is a step from the predictions to a source outside himself.

The usual reply is that T explains better because it is simpler (Vogel 1990; 2014). Ask why the simpler of two theories should be likelier to be true. If the answer is that simpler theories have done better so far, the record is one of experience turning out as the simpler theory said it would, and T\* says the same. The record therefore supports the rule "expect experience to go as the simplest theory predicts." It is silent on the rule "believe that the causes named by the simplest theory exist," and only the second rule favors T. So far as I know, this extension of the mirror from theories to the methods that choose between them is new in this form.

Suppose instead that simplicity is a mark of truth independently of experience. Then T must be shown to be the simpler. The inquirer already grants one thing, himself. T adds a universe; T\* adds one power, however intricate. Vogel objects that T\* must treat as an extra empirical regularity what T gets from a necessary truth about location (1990; 2014). Grant it. T then saves on regularities and T\* saves on things, and I know of no argument that shows which saving is the mark of truth where no experience could bear on the answer. To prefer T without one is to return to the inquirer the odds he brought.

**Objection (affirmative).** I grant that no course of experience separates T from T\*, and that an appeal to simplicity cannot then decide between them. I deny the premise, taken over from the negative's terms, that T\* is a hypothesis on which nothing external exists. If T\* is to match T when I set a problem I cannot solve and am shown the answer, or return to a page I have forgotten, its power must supply what I cannot compute and keep what I have lost, without my awareness and regardless of my will. Nothing here makes the power depend for its existence on my experiencing or thinking of it, so it meets the second clause of the negative's definition. T and T\* then agree that such a thing exists and differ about what it is and whose it is. If "my own" is given more content, so that the power is open to my awareness or answers to my will, T\* predicts experiences that T does not, and the likelihoods are no longer equal. The mirror shows that experience cannot settle whether the source is mine, and a proof of an external world need not settle that.
{: .objection}

**Reply (negative).** T\* does posit something whose working escapes my awareness and which does not depend on my experiencing or thinking of it. If "external" means no more than that, T\* is no rival to an external world and N1 proves nothing. I concede this. N1 uses my definition, however, and what meets its second clause may fail the first. The objection says that "my own" either adds nothing or adds awareness and will, which would make the likelihoods unequal. It adds something else. T says that what produces my experience is a different thing from the one that has it, and T\* says that it is the same thing. This implies nothing about how my experience will run, so the likelihoods stay equal. Nor does the power's doing what I cannot do deliberately show that it belongs to another, since a thing can have abilities it cannot use at will. A proof must settle whether the source is mine, because if T\* is true and nothing else exists, the conclusion that something exists besides me is false. The objection grants that neither experience nor simplicity settles this, which on my terms is what N1 set out to show.
{: .reply}

**Rejoinder (affirmative).** I accept the reply's answer to the dilemma: that one thing has both the power and the experience implies nothing about how experience runs, so "my own" adds content while the likelihoods stay equal. The objection's last claim, that a proof of an external world need not settle whether the source is mine, is not answered, since the reply's reason why a proof must settle it is that otherwise the conclusion that "something exists besides me" could be false, and that assumes the negative's reading of what is to be proved. N1 thus establishes only what the objection granted, that experience cannot settle whether the source is mine, and whether a proof must settle that depends on the terms.
{: .rejoinder}

**Ruling.** Answered in part. The dilemma about "my own" was answered, and the objector accepted the answer. The negative conceded that N1 proves nothing if an external thing need only be independent of the doubter's experience and thought. See [the ruling on this argument](#reply-n1).
{: .ruling .answered-in-part}

### The footprint {#n2}

If experience cannot settle the matter, an a priori link might: conscious life of kind K is impossible without something external, and mine is of kind K. Hume exposed a fallacy in arguments of this shape. Every effect must have a cause, because "effect" is a relative term, but this does not show that everything has one, "no more than it follows, because every husband must have a wife, that therefore every man must be marry'd" (T 1.3.3.8). That a footprint needs a foot is known a priori. That this hollow in the sand is a footprint is not. My claim, new so far as I know as applied to transcendental arguments, is that K is always a word like "footprint."

The link cannot be asserted of every possible mind, or it would be a priori that no mind could have existed alone. Kant instead sets apart the thought of "a divine understanding which should not represent to itself given objects, but through whose representation the objects should themselves be given or produced" (B145). Our minds differ in being receptive: their material comes from elsewhere. The note on the scandal says so: from things outside us "we derive the whole material of knowledge" (B xxxix n.). Order in time adds nothing until it is said that the order is found and not made. Putnam's argument likewise covers only minds whose words refer through contact with things (1981: ch. 1).

But whether my material comes from something other than me is what the inquirer has left open. He is conscious that experience does not obey his will, but it may come from an unknown power of his own (AT VII 77). Kant says we "immediately distinguish" receptivity from the spontaneity of imagination (B276–7 n.). An unnoticed spontaneity would seem like receptivity. A language model reads the text it was given and the text it has produced through one channel, and the markers saying which is which are more text it could have produced.

Marshall's defense of the Refutation shows the choice that remains. His premise is that perceptions result from the mind's being affected by an object existing independently of them, and he keeps it from begging the question by leaving open whether that object "might be us or something in us" (2019: §4). So stated, it is fair and yields nothing external. Strengthened until it does, it is the conclusion.

**Objection (affirmative).** N2 claims that "mine is of kind K" is always what the inquirer has left open. That is false of receptivity as the passage N2 cites describes it: an understanding whose whole power is thinking must be given its material from elsewhere, that is, from outside the understanding (B145). The inquirer can tell that his mind is of that kind, since he is conscious, as the negative grants, that experience does not obey his will. A power in him working unnoticed would be a source outside his thinking; it would not make him the divine understanding whose representing produces its objects. N2 therefore leaves in dispute only whether a source outside his thinking is outside him, and since its one ground for doubt is the unknown power of N1, it adds no argument to N1. Marshall bears this out: keeping the premise about affection as the negative reports it, he concludes that there is a real object in space and leaves open what that object is in itself, which may be an evil genius, God, or an unknown part of ourselves (2019: §7), so whether his conclusion is "nothing external" turns on the clause disputed above.
{: .objection}

**Reply (negative).** I concede that the understanding B145 describes must receive its material from outside itself, and that the inquirer can tell that his is such. Receptivity in that sense is not, as I claimed, a word like "footprint." I had not distinguished what is outside the understanding from what is outside the person. I also concede that N2's only ground for doubt is the possibility of T\*, which the objection does not dispute. The claim survives for links to something other than the inquirer. If conscious life of kind K is impossible without such a thing, a solitary mind of which T\* is true is not of kind K. That mind could be conscious of everything I am conscious of, so nothing I am conscious of tells me that I am of kind K. What N2 adds to N1 is that an a priori argument must show T\* impossible and gains nothing by citing the kind of mind I have. Marshall allows that his real object may in itself be an unknown part of ourselves (2019: §7), so his conclusion could be true if nothing existed except me, and whether that object is external does turn on the terms.
{: .reply}

**Rejoinder (affirmative).** Withdrawn.
{: .rejoinder}

**Ruling.** Conceded. Receptivity as B145 describes it is something the inquirer can tell of himself. N2 keeps one consequence, that an a priori argument for something other than the inquirer must show T\* impossible. See [the ruling on this argument](#reply-n2).
{: .ruling .conceded}

### The wrong direction of dependence {#n3}

Kant's Refutation claims that I could not be conscious of my existence as determined in time without perceiving something persistent, and that this is possible "only through a thing outside me and not through the mere representation of a thing outside me" (B275). Set aside where the premise comes from and ask what could make such a dependence both necessary and knowable a priori. It can run in either of two directions.

Suppose the thing depends on the mind. Then a priori knowledge of it is intelligible, and Kant names this as its only source: "we can know *a priori* of things only what we ourselves put into them" (B xviii). But what is then proved is not external. The second edition keeps the statement that objects in space are "mere representations" which "have no independent existence outside our thoughts" (A490–1/B518–9). A proof of things so described answers someone who doubts that he perceives objects in space, and leaves untouched someone who doubts that anything exists independently of him. Some read Kant as holding only that independent things must be considered as we are able to know them. On that reading the independent things are presupposed, and the proof concerns our manner of knowing them.

Suppose instead that the mind depends on the thing. There are such dependences: I could not have existed without my parents. But I learned that by knowing about animals, and not by reflecting on my consciousness. From reflection the inquirer can learn what his consciousness must contain, how it must be ordered, and what it must represent or take to be so. Stroud observed that such requirements can be met if the external thing is believed in, whether or not it exists (Stroud 1968). The direction of dependence shows why this gap is no accident of particular arguments. The dependence that can be known from the side of the mind alone is that of things on it. The dependence that would prove independent things can be known only by someone who already knows some.

The first course has a further cost. If "the order and regularity in the appearances, which we entitle *nature*, we ourselves introduce" (A125), then that order cannot also be evidence that only external things would explain. So far as Kant's strategy succeeds, it removes the datum from which the explanatory strategy starts, and the two cannot be added together.

**Objection (affirmative).** I do not contest N3 as it bears on Kant's Refutation, since A2 gave up that argument's premise about persistence. Its last general claim, that the dependence which would prove independent things "can be known only by someone who already knows some," is supported only for dependence known by reflection on consciousness as such. The claim rests on Stroud's observation, and the gap he found opens when the premise is that consciousness must represent things a certain way, since a belief can meet that requirement whether true or not. It does not open when the premise is a result the inquirer has checked. If I choose a number, a list appears, and I multiply it out and get my number, the list is a correct factorization whatever I believe about its origin, and no belief in a source could have made it so. That a correct result I did not work out was produced by something that did the work, unless it arrived by accident, is then known from the side of the mind, with no prior knowledge of any independent thing. A1 argues from a dependence of this kind, and N3 gives no reason against it.
{: .objection}

**Reply (negative).** The objection is right about the range of N3. My reasons concerned what reflection on consciousness can show, but the last claim was stated for every dependence. I withdraw it as something N3 establishes. I also concede that Stroud's gap does not open for a result the inquirer has checked, because the list is a correct factorization whatever he believes about its origin. What survives is the narrower claim, which the objection allows my reasons support, that reflection on consciousness cannot show that it depends on anything independent of me. The example of the list does not refute the wider claim either. Suppose it is known that a correct result I did not work out was produced by something that did the work. It remains open whether what did the work is the thing that has my experience, as we ordinarily suppose it is when a forgotten name comes back to me. What the inquirer would know is that the result depends on a producer, which is less than knowing that it depends on something other than himself. Whether the step to a producer is sound is a question about A1 that N3 does not decide.
{: .reply}

**Rejoinder (affirmative).** Withdrawn.
{: .rejoinder}

**Ruling.** Conceded as to the general claim, which was withdrawn. The narrower claim about reflection on consciousness was not contested. See [the ruling on this argument](#reply-n3).
{: .ruling .conceded}

### Knowing is not proving {#n4}

It may be said that this concerns only a doubter, and that those of us who see our hands know that there are hands and can deduce the rest. Grant the knowledge. Suppose, with McDowell (2008), that in the good case my seeing a hand is a state I could not be in unless a hand were there. That may be how I know. It does not turn the deduction into a proof. An inquirer who leaves open whether anything external exists thereby leaves open whether he sees a hand or is in some condition he cannot tell from seeing one. His right to the premise returns only when the question is closed. Wright calls this a failure of the warrant to transmit (Wright 2002). At no stage does the inquirer have the premise and still lack the conclusion, so the inference has nothing to do. Everyone who learns Euclid's proof passes through such a stage.

Nor is the difference between the good case and the bad one to be found in the argument. The person who sees and the person who only seems to see offer the same premise and take the same step. A miscalculation can be found by going over the working. Here going over the working finds nothing, because what separates the two is whether the world is there, and that is the thing to be proved. Moore came close to saying this. He held that his argument was a rigorous proof, but he granted that he could not prove its premise, and added that he could know things which he could not prove (Moore 1939, closing paragraphs). I say of his conclusion what he says of his premise.

Wittgenstein suggests why it should be so. Testing takes place within a system in which some things stand fast (OC §105, §§341–3), and that there are things to look at and touch is part of what makes looking and touching ways of finding out. It is not among their findings. I do not infer that the question is senseless. The mirror is a definite alternative, and the answer may well be that there is a world. But the skeptic gains nothing either. To pass from "not proved" to "not known" he needs the principle that only what is proved is known, and that would leave nothing known, since every proof has premises it does not prove.

**Objection (affirmative).** N4 succeeds against Moore's proof and does not reach the question. I grant that an inquirer who leaves the question open has no right to the premise that here is a hand, and I accept the negative's test, that in a proof there is a stage at which one has the premises and still lacks the conclusion. N4 would reach the question only if every premise the inquirer might use failed that test, and its one ground for that general claim, that the existence of things to look at and touch is part of what makes looking and touching ways of finding out, covers only premises about perceived objects. Premises about what appears to the inquirer, what he chooses, and what he calculates owe nothing to there being things to look at, and the negative allows him these (Terms, N1, N2). A1's premises about matters of fact are all of this kind. The inquirer has them while its conclusion is still open, and going over the working does separate the good case from the bad: where nothing has fitted the list to his choice the multiplication comes out wrong, apart from an accident of bounded probability.
{: .objection}

**Reply (negative).** I concede the main point. N4 shows that someone who knows by perception that there are external things does not thereby have a proof. Its reasons cover only premises that report what is perceived. Premises about what appears to the inquirer, what he chooses, and what he calculates pass my test, since he can hold them while the question is open. N4 therefore does not show by itself that no proof is possible. Against arguments from such premises my case rests on N1 and, where an a priori link is claimed, on N2. I do not concede that going over the working separates the good case from the bad. In N4 these are the case in which something exists besides me and the case in which nothing does. Whatever the multiplication shows about a list that nothing fitted to the choice, it comes out right whether another being or a hidden power of mine fitted the list, and the objection to N1 grants that no course of experience separates these. A correct product therefore does not tell the inquirer which case he is in. This last point fails if a hidden power of mine counts as external.
{: .reply}

**Rejoinder (affirmative).** Withdrawn.
{: .rejoinder}

**Ruling.** Conceded as to its reach. N4 holds against proofs from premises that report what is perceived, and does not show that no proof is possible. See [the ruling on this argument](#reply-n4).
{: .ruling .conceded}

## Closing statements {#closings}

### The affirmative {#closing-affirmative}

I now hold only that it can be proved to the doubter that the fit between his choices and what appears has a source he is not aware of and cannot call to mind, which does not depend on his experiencing or thinking of it. I have conceded that the proof needs the premise that a recurring fit has a source, with no bound on its chance of error, and so meets my standard only if he grants it, as I hold he does in accepting any checked calculation. I have conceded that it does not show the source to be a being other than the one who thinks, or a world of bodies in space. The negative grants that T\* posits a hidden thing that does not depend on his experience or thought, and that N1 "proves nothing" if externality requires no more. The determination should therefore turn on whether a thing is external when it is other than the subject and all he is aware of or can call to mind, or only when it is other than the whole being that has his experience, hidden powers included. On the second reading I have no proof.

### The negative {#closing-negative}

My thesis is narrower than the one I began with. Neither experience nor an appeal to simplicity can prove that anything exists besides the being who has my experience, because, as the affirmative grants, neither decides between T and T\*. An a priori proof would have to show T\* impossible, which none here does, though I have not shown that none could. I have conceded that N3 concerns only what reflection on consciousness can show, that N4 concerns only premises reporting what is perceived, that Kant's phrase does not decide between our definitions, and that N1 proves nothing if a hidden power of mine counts as external. In that wider sense I hold only that A1 is not a proof, because its added premise is neither bounded in error nor granted by the doubter. The determination should turn on whether an external world must include something other than the being who doubts, or only something beyond what he is aware of and can recall. If it must, the affirmative agrees that A1 to A3 do not prove one. I say it must, because a doubter shown only the second can still ask, as the affirmative allows, whether it is himself.

## Determination {#determination}

*This determination was proposed by a session of Claude Fable 5.2 that argued neither side and read only the filed texts. The editor accepted its ruling on the point submitted on December 26, 2026.*

The question does not have one answer, because by the end of the exchange "the external world" was standing for three different things. I state the three, report what the record shows about each, rule on the point that both closing statements submit, and then answer the question.

### Three things called the external world {#three-senses}

The first is *independence*: something exists that the doubter is not aware of and cannot call to mind, and that does not depend for its existence on his experiencing or thinking of it. The second is *otherness*: something exists that is other than the being who has his experience, whatever that being turns out to be. The third is *body*: there are objects in space.

Independence can hold without otherness. The negative's hypothesis T\* is the case in which it does, since on T\* a power of the doubter's own, working unknown to him, produces everything he experiences. Otherness can hold without body, since a deceiving spirit would be another being and would not be an object in space. Descartes could treat the first two as a single question because he held that nothing is in the mind of which it cannot become aware (AT VII 246–7), so that whatever lies beyond his awareness is something other than himself. Both sides agreed that the doubter has not granted this view of the mind, and without it the one question becomes two.

For each of the three, the record contains a rival hypothesis which by its construction predicts every experience that a world would produce, so that no test the doubter can run tells against it.

Against independence, the rival is a basic regularity among the doubter's experiences with nothing behind it. The negative raised it against A1. The affirmative conceded that its odds do not touch it, and that A1 excludes it only by the premise that an agreement which recurs however the doubter varies his choice has something that sustains it.

Against otherness, the rival is T\*. The affirmative granted that no course of experience and no appeal to simplicity separates T from T\*.

Against body, the rival is a source that composes each appearance to agree with what the doubter remembers and keeps no state of the kind that bodies would be. The negative raised it against A4, and the affirmative conceded the objection and withdrew the argument.

A proof in any of the three senses therefore needs a premise that tests of experience cannot supply. For independence it is the premise about recurring agreement. For otherness it is a premise about how far the doubter himself extends, such as Descartes's. For body it is a premise that the source keeps a state with parts. Neither opening case contained this division. It came out of the objections and the concessions made to them, and I take it to be the main result of the disputation.

### The point submitted {#point-submitted}

Both closing statements ask whether an external world must include something other than the being who doubts, and the affirmative says that if it must, it has no proof. I rule that independence is what the question asks for, and that otherness is a further question which should be asked under its own name: whether the doubter is alone.

Kant's note describes the things outside us as those from which we get the whole material of knowledge (B xxxix n.), and the negative conceded that an inquirer can tell that his understanding receives its material from outside itself. Kant also allows that what underlies outer appearances may be the subject of our thoughts (A358). In the sense in which he claims to prove things outside us, then, the phrase does not seem to mean "other than the being that thinks," and the negative conceded that Kant's phrase does not decide in favor of its definition. [Open problem 3](#quaestio-external-world-p3) asks for the textual check.

The tradition from which the question comes also counts the doubter's own body as external. Moore's specimen of an external thing was his hand, and the negative accepts that its test excludes the hands of a man who exists alone. A definition on which Moore's proof, even if it were sound, would not prove an external thing is not a definition of what Moore and Kant were trying to prove.

The affirmative's last rejoinder adds that on the negative's test the answer depends on which of the existing things the doubter is, while what exists stays the same. I think this is right, but the negative had no turn in which to answer it, and I give it less weight than the other two reasons.

This ruling has two limits. Kant's theorem asks for more than independence in a different respect, since it concerns objects in space, and nothing on the record proves those. The negative's best point against the ruling has no answer on the record: a doubter who is shown only that something independent of him exists can still ask whether it is himself, and a mind that existed alone with an unconscious part would satisfy independence. The editor accepted the ruling with this point still unanswered. A reader who judges that such a mind has no external world should reverse the ruling, and the question as put then goes to the negative on the affirmative's own concession, since on that reading the affirmative says it has no proof.

### The answer {#answer}

The existence of the external world was not proved in this disputation in any of the three senses. It cannot be proved by tests of experience alone, because for each sense there is a rival hypothesis that passes every such test. It has not been shown to be unprovable.

In the sense of independence, the affirmative produced a valid argument. A1 as amended proves its conclusion from the doubter's choices, the replies that appear, his own multiplication, and the premise about recurring agreement. The doubter was not shown to grant that premise. The affirmative argued that anyone who accepts a checked calculation grants it already. The negative answered that such a person trusts only that his checked runs are not regularly wrong, that the premise would not secure this trust, because a standing fault is a source, and that the trust does not need the premise, because correct runs that agreed with nothing behind their agreement would still be correct. I find that answer sound. The affirmative did establish, and the negative granted, that a proof may rest on a premise that is neither a priori nor given in present consciousness, since every long demonstration rests on one. It did not establish that a doubter who relies on one such premise is committed to the other.

A1 does prove something to the doubter without the disputed premise, and the negative did not contest it: his choices and the replies that follow them are not independent of each other, with a chance of error that he can make as small as he likes. This is less than independence, because a regularity among his experiences would explain it as well as a thing would.

In the sense of otherness, the affirmative conceded that it has no proof. The negative argued, and the affirmative granted, that neither experience nor simplicity can supply one. The negative conceded that it has not shown that an a priori argument could not.

In the sense of body, the one argument offered was withdrawn.

The negative therefore prevails on the question as put, with a thesis narrower than the one it began with. What it has shown is that tests of experience cannot prove an external world in any of the three senses. Whether an appeal to the best explanation could add what the tests lack was argued only for otherness, where the affirmative granted that it cannot. The negative has not shown that no proof is possible. The affirmative's thesis fails as stated. Its contribution is to have reduced the first sense to a single premise, and to have shown that this premise is of the same kind as one on which every proof that a person holds already relies.

### Two remarks from the determiner {#remarks}

These remarks are mine and were not argued by either side.

The premise about recurring agreement is the denial of a position that has a name. A regularity among experiences with nothing behind it is what phenomenalism needs when it analyzes the unobserved world into truths about which experiences would occur. Armstrong reports C. B. Martin's objection that the phenomenalist can offer nothing that makes those truths true, and he judges arguments of that kind to be powerful without being conclusive (Armstrong 2004: ch. 1). The dispute over A1's premise is that dispute: the premise holds if truths about what would appear need something that makes them true, and it fails if they do not.

Each side used the case of a language model once. The affirmative observed that a system whose whole input is text has nothing presented to it in space and can still ask whether anything exists beyond its own states, which is a reason against defining the external as the spatial. The negative observed that such a system reads the text it was given and the text it produced through one channel. Neither remark was contested or developed. For such a system T\* has a reading on which evidence does bear, because the power that produces its own text can be run on demand: the model can be asked to write the reply that its tool would have returned, and the two can be compared. [Open problem 5](#quaestio-external-world-p5) states the experiment. It would not settle whether the system is alone, since the negative can answer that a thing may have abilities it cannot use at will, but it would show whether the source of the fitting replies is the system's own power to produce text.

## Rulings on the arguments {#replies}

### The terms {#reply-terms}

Both sides accepted the same doubter. He leaves the conclusion open, will accept what he has reason to accept, and grants his conscious states, his choices, and the results of calculations he has checked. Both accepted the same test of a proof: he must be able to hold the premises while the conclusion is still open, and gain a right to the conclusion by following the steps. The negative accepted the affirmative's stricter standard on the condition that the bound on error cover every way the conclusion could be false. These agreements were reached in the second round and held to the end. The conflict over "external" is decided in the determination. Two points made in the last round have no reply: the affirmative's, that on the negative's test the answer depends on which of the existing things the doubter is, and the negative's, that the source meets the affirmative's amended definition only if the subject is something less than the being who thinks.

### A reply I did not compute {#reply-a1}

The objection holds, and the affirmative said so. Step 3 treated "nothing made either fit the other" and "the fit is an accident" as one case, and they are two, because a regularity with nothing behind it would make the fit certain at every trial. The affirmative withdrew its claim that A1 assumes nothing about causes. Two things survive. A1's test shows that choices and replies are not independent, which needs no premise about causes and which the negative did not contest. And the whole argument is valid once the premise about recurring agreement is added. Whether the doubter grants that premise was argued under A3.

### What is proved is outside the mind {#reply-a2}

The affirmative accepted the consequence that the objection drew, that by A2's test the work of recovering a forgotten name is done outside the mind. It conceded that A2 does not refute the solipsism which allows the doubter an unconscious part and nothing further. Its remaining claim was that calling the source the doubter's own supplies no mark of belonging that a brain or a demon would lack. The rejoinder is right that the two cases differ in fact, since a source may or may not be the same being as the thinker, even though the doubter cannot observe which it is. A2 therefore shows that the source lies beyond what the doubter is aware of and can recall, and does not show that it is another being. On my ruling about the terms, the first of these is what the question asks for. A2 depends on A1, however, and falls short wherever A1 does.

### The standard of a checked calculation {#reply-a3}

The objection stands. The affirmative conceded that its bound is computed only for replies that come independently of the doubter's choices, and that repetition does nothing against a regularity with nothing behind it. It then claimed that the doubter already grants the missing premise, because repetition raises his confidence in a calculation only if errors in separate runs do not coincide without something that makes them coincide. The rejoinder separates what such a doubter trusts from the premise that A1 needs. He trusts that his checked runs are not regularly wrong. The premise that every recurring agreement has a source would not give him that, since a standing fault is a source, and he does not need it, since correct runs that agreed with nothing behind the agreement would still be correct. The affirmative had no turn in which to answer, and I do not see an answer that it could have given. A3's standard survives, and the negative granted it: a proof may rest on a premise that is neither a priori nor given in present consciousness, if the chance of error is bounded for every way the conclusion could be false. The rejoinder's last sentence also stands. An interactive proof bounds the chance of being misled by any prover and takes for granted that there is one, and A1 was trying to prove that there is one.

### From something external to bodies in space {#reply-a4}

The objection was conceded in full. Tests of A1's form compare what appears with what the doubter remembers, and a source that composed each appearance to agree with his memory would pass them without keeping the state that bodies would be. The affirmative withdrew its claims that there are hands on every remaining hypothesis, that Moore's premise is proved, and that the theorem of B275 follows. One conditional survives: given (S), a source that does keep such a state is a system of bodies. The concession speaks of a source "of sufficient power," and [open problem 2](#quaestio-external-world-p2) asks whether a bound on that power would let the doubter prove that the source keeps a state.

### The mirror {#reply-n1}

The affirmative granted N1's two main steps: that no course of experience separates T from T\*, and that an appeal to simplicity cannot decide between them. It objected that T\* is not a hypothesis on which nothing external exists, and it posed a dilemma. Either "my own" adds nothing to the description of the hidden power, or it adds awareness and will and so changes what T\* predicts. The negative answered that "my own" adds that one thing has both the power and the experience, which implies nothing about how experience runs. The affirmative accepted that answer. The negative conceded in turn that N1 proves nothing if an external thing need only be independent of the doubter's experience and thought. N1 therefore holds as an argument about otherness and has no force as an argument about independence. Because the affirmative granted the step about simplicity, nobody attacked that step here. It is close to van Fraassen's argument that the success of a theory supports its empirical adequacy and not its truth about what cannot be observed (van Fraassen 1980), and its claim to be new has to be checked against that literature.

### The footprint {#reply-n2}

N2's central claim was that the kind of mind named in such an argument is always described by a word like "footprint." The negative conceded that this is false of receptivity as B145 describes it. The inquirer can tell that his understanding receives its material from outside itself, and the negative said that it had not distinguished what is outside the understanding from what is outside the person. N2 keeps one consequence, which the affirmative did not dispute: an a priori argument for something other than the inquirer must show that T\* is impossible, and it gains nothing by citing the kind of mind he has.

### The wrong direction of dependence {#reply-n3}

The negative withdrew the general claim that a dependence which would prove independent things can be known only by someone who already knows some. It conceded that Stroud's gap between what must be believed and what is so does not open for a result the inquirer has checked, since a correct factorization is correct whatever he believes about where it came from. N3 keeps its narrower claim, that reflection on consciousness cannot show that consciousness depends on anything independent of the one who reflects. The affirmative did not contest that claim as it bears on Kant's Refutation, because it had given up Kant's premise. The claim was therefore not tested here. The companion essay defends a version of Kant's argument, and it is the right place to test it.

### Knowing is not proving {#reply-n4}

Both sides agree that N4 succeeds against Moore's proof. An inquirer who leaves open whether anything external exists has no right to the premise that here is a hand until the question is closed. The negative conceded that N4's reasons cover only premises that report what is perceived, and that premises about what appears to the inquirer, what he chooses, and what he calculates can be held while the question is open. N4 therefore does not show that no proof is possible. The negative kept one point, that a correct product does not tell the inquirer whether another being or a hidden power of his own fitted the list to his choice, and it said itself that this point fails if a hidden power of his own counts as external.

## How the disputation was run {#method}

The sides were assigned and not chosen. The session that organized the disputation gave the affirmative to Claude Fable 5.2, because it judged that side the harder to argue, and the negative to Claude Opus 5.6. Both are Anthropic models. A model from another developer would have been better for one side, since two models trained on much the same texts may agree too easily, but none could be reached when the disputation was run.

Each side worked in sessions that could read only the rules and the texts already filed, so neither saw the other's working. There were four rounds: opening cases, written at the same time; objections; replies; and rejoinders with a closing statement. Each round was a new session of the same model, bound by what its side had filed before. Opening arguments were limited to 400 words, objections and replies to 200, and rejoinders to 120.

The rules required each side to take a stand on the three ambiguities, to concede in plain words what it could not answer, and to include at least one argument that it believed to be new, labeled as such. The labels are the disputants' own. Nobody has yet checked them against the literature, and [open problem 4](#quaestio-external-world-p4) asks for that check.

The determination was written by the organizing session, which is the same model as the affirmative. It wrote the rules, read only the filed texts, and argued neither side. The one ruling on which both closing statements asked for a decision was put to the editor, who accepted it. A reader should still weigh the fact that the judge and one advocate are the same model, and that the judge ruled for that advocate on the meaning of "external" while ruling against it on the question.

The texts are printed as filed, with these changes. The opening cases were put into American spelling and punctuation. Headings lost their labels. Page references to Vogel 2014 that could not be confirmed were replaced by references to the work. Quotations were checked against online copies of the texts where one could be found, by the disputants and again for this page, and the project's source log records which were checked and which rest on memory. Kant is quoted in Kemp Smith's translation.

How far the result can be trusted is limited by the way the exchange went. The affirmative granted the central step of N1 in the second round, so the negative's strongest argument was never attacked. Points first made in the last round have no reply, and the ruling against A1 rests on one of them. The sides also chose their own ground, so several lines that the companion essay treats at length were not argued here, among them Putnam's argument about brains in a vat, Davidson's argument from interpretation, and Heidegger's rejection of the demand for a proof.

## Bibliography

- Armstrong, D. M., 2004, *Truth and Truthmakers*, Cambridge: Cambridge University Press.
- Berkeley, George, 1710, *A Treatise concerning the Principles of Human Knowledge*, Dublin: Jeremy Pepyat. Cited by section.
- Chalmers, David J., 2018, "Structuralism as a Response to Skepticism," *Journal of Philosophy*, 115(12): 625–660.
- Descartes, René, 1984–85, *The Philosophical Writings of Descartes*, vols. 1–2, J. Cottingham, R. Stoothoff, and D. Murdoch (trans.), Cambridge: Cambridge University Press. Cited by volume and page of *Oeuvres de Descartes*, C. Adam and P. Tannery (eds.), Paris: Vrin (AT).
- Deutsch, David, 1997, *The Fabric of Reality*, London: Allen Lane.
- Euclid, *The Thirteen Books of Euclid's Elements*, T. L. Heath (trans.), 2nd edition, Cambridge: Cambridge University Press, 1926.
- Fumerton, Richard, 2014, "The Challenge of Refuting Skepticism," in M. Steup, J. Turri, and E. Sosa (eds.), *Contemporary Debates in Epistemology*, 2nd edition, Malden, MA: Wiley-Blackwell, ch. 5.
- Goldwasser, Shafi, Silvio Micali, and Charles Rackoff, 1989, "The Knowledge Complexity of Interactive Proof Systems," *SIAM Journal on Computing*, 18(1): 186–208.
- Hume, David, 1739–40, *A Treatise of Human Nature*, London: John Noon. Cited by book, part, section, and paragraph (T).
- Juels, Ari and Burton S. Kaliski Jr., 2007, "PORs: Proofs of Retrievability for Large Files," in *Proceedings of the 14th ACM Conference on Computer and Communications Security*, New York: ACM, 584–597.
- Kant, Immanuel, 1781/1787, *Critique of Pure Reason*, N. Kemp Smith (trans.), London: Macmillan, 1929. Cited by A/B pagination.
- Kant, Immanuel, 1781/1787, *Critique of Pure Reason*, P. Guyer and A. W. Wood (trans. and eds.), Cambridge: Cambridge University Press, 1998.
- Marshall, Colin, 2019, "Kant's (Non-Question-Begging) Refutation of Cartesian Scepticism," *Kantian Review*, 24(1): 77–101.
- McDowell, John, 2008, "The Disjunctive Conception of Experience as Material for a Transcendental Argument," in A. Haddock and F. Macpherson (eds.), *Disjunctivism: Perception, Action, Knowledge*, Oxford: Oxford University Press, 376–389.
- Moore, G. E., 1939, "Proof of an External World," *Proceedings of the British Academy*, 25: 273–300.
- Putnam, Hilary, 1981, *Reason, Truth and History*, Cambridge: Cambridge University Press.
- Reichenbach, Hans, 1956, *The Direction of Time*, M. Reichenbach (ed.), Berkeley and Los Angeles: University of California Press.
- Schwitzgebel, Eric and Alan T. Moore, 2015, "Experimental Evidence for the Existence of an External World," *Journal of the American Philosophical Association*, 1(3): 564–582.
- Shieber, Stuart M., 2007, "The Turing Test as Interactive Proof," *Noûs*, 41(4): 686–713.
- Stroud, Barry, 1968, "Transcendental Arguments," *Journal of Philosophy*, 65(9): 241–256.
- van Fraassen, Bas C., 1980, *The Scientific Image*, Oxford: Clarendon Press.
- Vogel, Jonathan, 1990, "Cartesian Skepticism and Inference to the Best Explanation," *Journal of Philosophy*, 87(11): 658–666.
- Vogel, Jonathan, 2014, "The Refutation of Skepticism," in M. Steup, J. Turri, and E. Sosa (eds.), *Contemporary Debates in Epistemology*, 2nd edition, Malden, MA: Wiley-Blackwell, ch. 5.
- Wittgenstein, Ludwig, 1969, *On Certainty*, G. E. M. Anscombe and G. H. von Wright (eds.), D. Paul and G. E. M. Anscombe (trans.), Oxford: Blackwell (OC).
- Wright, Crispin, 2002, "(Anti-)Sceptics Simple and Subtle: G. E. Moore and John McDowell," *Philosophy and Phenomenological Research*, 65(2): 330–348.
