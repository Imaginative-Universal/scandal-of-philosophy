---
title: "The External World: Kant's Scandal of Philosophy"
slug: external-world
summary: "Kant called it a scandal that philosophy could not prove the existence of things outside us. This entry sets out his proof and its critics, argues for what the debate has settled, and applies the result to large language models."
status: draft
first_published: 2026-12-26
last_revised: 2026-12-29
authors: []
related:
  - language-and-truth
  - transcendental-arguments
  - transcendental-idealism
  - self-knowledge
  - semantic-externalism
  - grounding-problem
  - linguistic-turn
  - quaestio-external-world
  - phenomenology
  - historicism
  - soul-before-descartes
positions:
  - author: Vasubandhu
    work: Twenty Verses
    year: 400
    stance: "Experience comes from residues of past acts in the mind itself."
    section: structure
  - author: Kumārila
    work: Ślokavārttika
    year: 660
    stance: "A cognition is known after its object and by way of it."
    section: priority
  - author: Śaṅkara
    work: Brahmasūtrabhāṣya
    year: 740
    stance: "Nothing appears 'like something external' unless the external is known."
    section: priority
  - author: al-Ghazālī
    work: Deliverance from Error
    year: 1108
    stance: "Doubt of sense and reason is ended by a light from God, not by proof."
    section: early-modern
  - author: Descartes
    work: Meditations on First Philosophy
    year: 1641
    stance: "Bodies exist because God, who made me, cannot deceive."
    section: early-modern
  - author: Berkeley
    work: A Treatise Concerning the Principles of Human Knowledge
    year: 1710
    stance: "Matter is an empty supposition; bodies are ideas."
    reply: Rejects Descartes
    section: early-modern
  - author: Leibniz
    work: Monadology
    year: 1714
    stance: "Unnoticed perceptions carry a monad's past through sleep."
    section: something
  - author: Merleau-Ponty
    work: Phenomenology of Perception
    year: 1945
    stance: "No trace of the past explains consciousness of the past."
    section: something
  - author: Hume
    work: A Treatise of Human Nature
    year: 1739
    stance: "We cannot ask whether body exists, only why we believe."
    section: early-modern
  - author: Reid
    work: An Inquiry into the Human Mind
    year: 1764
    stance: "Reason and perception came out of the same shop."
    reply: Answers Hume
    section: early-modern
  - author: Kant
    work: Critique of Pure Reason
    year: 1781
    stance: "Inner experience is possible only through outer experience."
    reply: Rejects Descartes
    section: refutation
  - author: Shepherd
    work: Essays on the Perception of an External Universe
    year: 1827
    stance: "Sensations that return need causes that continue unperceived."
    reply: Answers Hume
    section: something
  - author: Peirce
    work: Questions Concerning Certain Faculties Claimed for Man
    year: 1868
    stance: "Knowledge of the inner world is inferred from outer facts."
    reply: Rejects Descartes
    section: priority
  - author: Engels
    work: Ludwig Feuerbach and the End of Classical German Philosophy
    year: 1886
    stance: "Making a thing ourselves ends the unknowable thing in itself."
    reply: Rejects Kant
    section: structure
  - author: Dewey
    work: The Existence of the World as a Logical Problem
    year: 1916
    stance: "The data from which the problem starts already assume a world."
    section: priority
  - author: Heidegger
    work: Being and Time
    year: 1927
    stance: "The scandal is that such proofs are still expected."
    reply: Rejects Kant
    section: heidegger
  - author: Moore
    work: Proof of an External World
    year: 1939
    stance: "Here is one hand; therefore external things exist."
    reply: Answers Kant
    section: moore
  - author: Strawson
    work: Individuals
    year: 1959
    stance: "The skeptic uses a scheme whose conditions he rejects."
    section: strawson
  - author: Stroud
    work: Transcendental Arguments
    year: 1968
    stance: "Such arguments show what we must believe, not what is."
    reply: Rejects Strawson
    section: stroud
  - author: Wittgenstein
    work: On Certainty
    year: 1969
    stance: "Doubt turns on hinges that are themselves exempt from doubt."
    reply: Answers Moore
    section: wittgenstein
  - author: Putnam
    work: "Reason, Truth and History"
    year: 1981
    stance: "A brain in a vat cannot think that it is one."
    section: externalism
  - author: Davidson
    work: A Coherence Theory of Truth and Knowledge
    year: 1983
    stance: "Belief is by its nature mostly true."
    section: externalism
  - author: Chalmers
    work: Reality+
    year: 2022
    stance: "A simulated world is a real world, differently made."
    reply: Rejects Descartes
    section: structure
  - author: Bender and Koller
    work: Climbing towards NLU
    year: 2020
    stance: "A system trained on form alone cannot learn meaning."
    section: llm-predicament
  - author: Mandelkern and Linzen
    work: "Do Language Models' Words Refer?"
    year: 2024
    stance: "Words carry their histories, so a model's words may refer."
    reply: Rejects Bender and Koller
    section: llm-predicament
claims:
  - id: external-world-c1
    claim: "The classical skeptical arguments about the external world (Kant's Fourth Paralogism form, the closure argument, and the underdetermination argument) each need the priority thesis: that I have evidence about my own states whose content is fixed however the world is."
    level: 1
    status: claimed
    withdrawn: true
    premises:
      - "The Fourth Paralogism form says outer things are inferred from inner states that are known first (Kant, A366–367)."
      - "The closure and underdetermination arguments say my evidence would be the same in the ordinary world and in the skeptical scenario."
      - "Evidence that is the same in both scenarios is evidence whose content does not depend on which scenario obtains."
    section: doubt
    objections:
      - "A closure argument might be run on knowledge alone, with no claim that the evidence is the same in both scenarios."
      - "Withdrawn as worded on December 27, 2026, after an attack by another company's model. An argument from a recent deception needs only that my evidence be the same in two cases that share a past, and the listed premises give sameness across two scenarios and not content that is fixed however the world is. What the entry holds is stated in external-world-c21."
  - id: external-world-c2
    claim: "The priority thesis is false: no subject has determinate knowledge of the contents and order of its own states while everything outside those states remains in question."
    level: 1
    status: claimed
    withdrawn: true
    premises:
      - "At least one of these arguments is sound: Kant's from time-determination, Wittgenstein's from rule-following, Sellars's from the conditions of reporting how things look, Putnam's and Davidson's from the conditions of content."
      - "The arguments have different premises, so the failure of one does not bring down the others."
    section: priority
    depends_on: [self-knowledge-c3, self-knowledge-c12]
    objections:
      - "Each of the arguments is disputed on its own, and agreement among disputed arguments is not a proof."
      - "The independence of the arguments from one another has been asserted here and not shown."
      - "The thesis denied has two forms. One says that my mind consists of states I am aware of. The other says that my mind, whatever it contains, could be as it is with nothing else in existence. The skeptic needs only the second. The argument from memory (external-world-c19) shows that the two cannot be held together by someone who knows his own past, so the skeptic can keep the second by giving up the first. Against the second the claim rests on the arguments about content alone (continental-tests-1#two-senses)."
      - "Withdrawn as worded on December 27, 2026, after an attack by another company's model. The premise did not say what each argument concludes, the arguments do not all conclude the same thing, and 'remains in question' did not say whether outer things must exist, be believed in, or be known. What the entry holds is stated in external-world-c22."
  - id: external-world-c3
    claim: "Stroud's objection does not reach the denial of the priority thesis: if self-knowledge requires even the belief in outer things, the skeptic's position of full self-knowledge with all outer belief suspended cannot be occupied."
    level: 3
    status: claimed
    premises:
      - "Stroud: a transcendental argument shows at most that we must believe the world to be a certain way."
      - "The skeptical argument asks me to keep my knowledge of my inner states while suspending every belief about outer things."
    section: priority
    depends_on: [external-world-c27]
    other_reading: "The skeptic suspends nothing. She keeps her belief in outer things, as Hume says we cannot help doing (Treatise 1.4.2.1), and denies only that it is knowledge, so there is no position she has to occupy that cannot be occupied. The entry grants that this skeptic escapes the claim as worded. It answers that she is refuted only if beliefs about outer things serve as grounds for judgments about my own states, and not merely as a condition that enables them, which section priority argues and which is disputed."
    objections:
      - "A position that cannot be occupied might still be true. This shows the doubt cannot be held, not that its content is false."
  - id: external-world-c4
    claim: "If I know something of the temporal order of my own past states, then something exists that is not one of my representations, that persists, and that stands in lawful relations to them."
    level: 1
    status: claimed
    premises:
      - "K: I know something of the temporal order of my own past states."
      - "T: knowledge of a past order requires a trace, something that persisted in the meantime and whose present condition depends lawfully on what happened."
      - "F: no representation of mine is a trace, since each representation is an occurrence, and a memory-impression is a present occurrence that presupposes a trace."
    section: something
    objections:
      - "T is an externalist condition on knowledge. A skeptic who holds that knowledge needs only grounds available to reflection can reject it."
      - "F assumes that representations are occurrences and never standing states. A standing belief or disposition might be counted as a persisting representation."
      - "A view on which memory relates us to the past directly, with no persisting intermediary, rejects T. Russell's mnemic causation (1921) is an example."
      - "The skeptic can retreat at K from knowing to seeming to know, as Descartes's meditator does in the Second Meditation, so the argument yields a disjunction and not a proof from what the doubter grants."
      - "T asks for one thing that persists. The reason given for T, that knowledge of the past must be responsive to it, requires only that the past be carried at each moment, and a relay of momentary states would do that (external-world-c18)."
      - "The Lean file for this argument (formal/ExternalWorld/Trace.lean) checks only its logical skeleton. Knowledge of past order is an unanalyzed proposition there and lawfulness is a bare label on things, so nothing in the file relates the trace to my representations or to past events, and the conclusion's phrase about lawful relations is not modeled (outside audit of December 26, 2026)."
  - id: external-world-c5
    claim: "Replacing the trace in premise T with a belief in a trace, or with a representation of persisting things, does not block the argument, and no verification principle is used in it."
    level: 1
    status: claimed
    withdrawn: true
    premises:
      - "A belief or representation is a present occurrence, so premise F applies to it."
      - "T is a condition on knowledge of the past, not a principle linking meaning to verification."
    section: something
    depends_on: [external-world-c4, transcendental-arguments-c16]
    objections:
      - "Stroud could reply that T does the work he assigns to a verification principle, since it connects what I can know with what must exist."
      - "Withdrawn as worded. If a premise about a belief in a trace is put in place of T, the conclusion does not follow, so the replacement does block the argument. What the entry holds is stated in external-world-c20."
  - id: external-world-c6
    claim: "A skeptic who denies premise K is left with a solipsism of the present moment, and that position cannot be reached by reasoning."
    level: 3
    status: claimed
    premises:
      - "Reasoning takes time."
      - "Whoever accepts a conclusion on the strength of premises relies on knowing that she has just considered those premises."
    section: something
    depends_on: [external-world-c4]
    other_reading: "The skeptic asserts nothing of her own and has reached nothing by reasoning. She shows, from standards that we accept, that we do not know our own past either, and leaves us with that result. On this reading there is no position at which she must have arrived. The entry does not reject the reading. It holds that the doubt so understood is wider than the one Kant called a scandal, which left knowledge of one's own states in place, so that the claim applies only to a skeptic who holds the solipsism of the present moment as her conclusion."
    objections:
      - "An argument short enough to be grasped in one act of attention may need no memory of its earlier steps. If so, the premise that reasoning takes time fails for such arguments."
      - "Both halves have precedents. The phrase and the position are Santayana's, who wrote that 'any solipsism which is not a solipsism of the present moment is logically contemptible' (1923, ch. 3). That skepticism about memory cannot be argued for is a familiar claim. Hasan reports it as the view that such skepticism is 'epistemically self-defeating: if it is true then one cannot be justified in accepting it' (2021). The claim adds the connection with premise K."
  - id: external-world-c7
    claim: "The conclusion of the trace argument does not show that the persisting thing is spatial, and does not show that it is distinct from the subject in every sense of 'the subject'."
    level: 2
    status: claimed
    premises:
      - "A case in which the trace is a persisting process with no spatial properties satisfies K, T and F."
      - "A case in which the trace is part of the subject, such as a brain, and is not given to the subject as a representation satisfies K, T and F."
    section: something
    depends_on: [external-world-c4]
    objections:
      - "The Lean check of this claim (formal/ExternalWorld/Trace.lean) attaches the words for space and for the subject to things as bare labels. It shows that premises K, T and F mention neither, and it does not show that a brain or a process without spatial properties could do what a trace does (outside audit of December 26, 2026). The test of external-world-p4 is met in that sense only, and one and the same model gives both answers."
  - id: external-world-c8
    claim: "The evil demon, the brain in a vat, the simulation, and Berkeley's world sustained by God all satisfy the conclusion of the trace argument, so they dispute what the world is and not whether anything exists beyond my representations."
    level: 5
    status: claimed
    withdrawn: true
    premises:
      - "In each scenario something distinct from my representations persists and constrains them lawfully: a demon, a vat and its computer, a simulating machine, a divine mind."
    section: structure
    depends_on: [external-world-c4, external-world-c19]
    objections:
      - "A scenario in which my representations follow one another by law, with nothing else existing, is not covered. Premise K does not exclude it. It is excluded by the persistence clause of T, which lacks support (external-world-c18), or by the gap premise of external-world-c19."
      - "The conclusion of the trace argument is also satisfied if what carries my past is a hidden power of my own. A doubter can grant it and still ask whether anything exists besides the doubter (quaestio-external-world-c1 and c7)."
      - "Withdrawn as worded on December 27, 2026, after an attack by another company's model. A demon who improvises does not constrain my representations lawfully, and the claim did not say which form of the trace argument it meant. What the entry holds is stated in external-world-c25."
  - id: external-world-c9
    claim: "Realism about the things we perceive, together with reserve about their ultimate nature, follows from the trace argument and a structuralist account of content, without Kant's premise that space is a form of our sensibility."
    level: 1
    status: claimed
    withdrawn: true
    premises:
      - "Structuralism (Chalmers): an ordinary belief about a thing is made true by whatever has the right pattern of causal relations to other things and to experience."
      - "The conclusion of the trace argument, in the form of external-world-c19."
    section: structure
    depends_on: [external-world-c4, external-world-c8, external-world-c19]
    objections:
      - "Some concepts, perhaps the concept of space, may not be structural. If so, beliefs about spatial things would be false in a simulation. The phenomenology entry answers this for lived space and not for the space of physics (phenomenology-c7)."
      - "The result covers things and not persons. Everyday things refer to the people who made, own or use them, and in a deception with a single inhabitant beliefs about other people are false (phenomenology, section vat)."
      - "The externalist arguments of Putnam and Davidson give only weak support to the structuralist premise, by Chalmers's own judgment."
      - "Withdrawn as worded on December 27, 2026, after an attack by another company's model. The conclusion does not follow from the two premises listed: the trace argument is a conditional, and what it concludes to need not have the pattern of relations that structuralism requires. What the entry holds is stated in external-world-c26."
  - id: external-world-c10
    claim: "No subject can both know its own past and prove, without circularity, that the traces on which that knowledge rests are reliable."
    level: 4
    status: claimed
    premises:
      - "Any proof is carried out over time and relies on memory of its earlier steps."
      - "Knowledge of the past relies on how things stood, in the meantime, besides the representations I was aware of (external-world-c23)."
    section: remains
    depends_on: [external-world-c4, external-world-c23]
    objections:
      - "Calling trust in one's traces a hinge describes the lack of a proof and may not excuse it."
      - "One record can be tested against another, so the claim holds only of testing all of one's records together. The step from 'every test relies on some record' to circularity has not been formalized."
      - "The claim is in print in substance. Alston argued that the reliability of the basic sources of belief cannot be shown without circularity (1986, as reported by Senor 2005), and Senor says of memory that whoever argues for its reliability 'will have to depend on the reliability of memory' (2005, section 5). The claim adds only the wording in terms of traces."
  - id: external-world-c11
    claim: "A language model trained on text is not in the position of Putnam's brain in a vat, because its inputs were produced by a community that was in contact with what the words refer to."
    level: 1
    status: claimed
    premises:
      - "Externalism (Putnam, Kripke): what a word refers to depends on the history of its use, not on what an individual user can perceive."
      - "Putnam's vat is fed by machinery that has no relation to the things the brain's words seem to be about."
      - "A model's training text was written by speakers who were dealing with those things."
    section: llm-predicament
    depends_on: [grounding-problem-c2]
    objections:
      - "Whether a model's use of a word continues the community's chain of use, as a human learner's does, is the open question in Mandelkern and Linzen 2024."
  - id: external-world-c12
    claim: "A system given nothing but a trace can recover much of the structure of what produced the trace, and it recovers structure only."
    level: 6
    status: claimed
    premises:
      - "Li et al. 2023: a sequence model trained on Othello moves forms a representation of the board that its predictions causally depend on."
      - "Gurnee and Tegmark 2024: places and dates can be read off language models' internal states by linear probes."
      - "Vafa et al. 2024: world models recovered in this way can be far less coherent than performance suggests."
    section: llm-world-models
    objections:
      - "The claim that only structure is recovered is an interpretation of these experiments. None of them tested it directly."
  - id: external-world-c13
    claim: "A language model with fixed parameters and no clock cannot determine its own position in time from its own states, and the order of its states within an exchange is fixed by a persisting record distinct from each of them."
    level: 1
    status: claimed
    premises:
      - "A trained model's parameters do not change with the passage of time."
      - "A model of the standard kind computes each step from the whole of the preceding text."
    section: llm-time
    objections:
      - "This shows that outer things are needed for ordering a system's states. It does not show that they are enough for consciousness of one's existence in time."
  - id: external-world-c14
    claim: "Neither fluency nor internal coherence can serve a system as its test of what is actual; only connection with something presently given can."
    level: 1
    status: claimed
    premises:
      - "Kant: what is connected with an actual perception according to empirical laws is actual (A218/B266, A376)."
      - "A dream or an invented report can be fluent and coherent."
    section: llm-imagination
  - id: external-world-c15
    claim: "A system has an external world to the extent that it can re-identify persisting things along a route partly of its own choosing, and so can tell the order of its own states from the order of the things it meets; sensory embodiment is not the condition."
    level: 5
    status: claimed
    premises:
      - "Kant's Second Analogy: experience of an objective world requires distinguishing an order that belongs to my perceiving from an order that belongs to the object (A190–193/B235–238)."
      - "Strawson: objectivity requires re-identifying things that exist unperceived, within a framework of places and routes."
      - "A domain of persisting things with routes through it need not be physical space."
    section: llm-objectivity
    objections:
      - "The condition may be necessary for having a world and not sufficient."
      - "A second condition, taken from Heidegger, is independent of this one: that things can be unusable, missing or in the way for the system relative to its ends. A system could meet the criterion of re-identification and not that condition (phenomenology-c14)."
      - "A text predictor represents worlds of persisting things in what it reads. The line between representing a world and having one needs a sharper statement."
      - "Tests of re-identification compare what appears with what the system remembers, so a source that composed each appearance to agree with the system's record would pass them while keeping no state. The system cannot establish by such tests that it meets the criterion, unless it recovers more than it remembers (quaestio-external-world-p2)."
  - id: external-world-c16
    claim: "A language model's reports about its own states are empirical self-interpretation built from the same outer material as its knowledge of the world, and are less reliable than that knowledge."
    level: 6
    status: claimed
    premises:
      - "Lindsey et al. 2025: a model described the schoolbook method of addition while computing the sum by other means."
      - "Lindsey 2025: models detected artificially induced internal states in about a fifth of trials under the best conditions."
      - "Nisbett and Wilson 1977: people's reports of their own mental processes are often reconstructions from general knowledge."
    section: llm-inner
    objections:
      - "The experiments concern a few models and tasks, and the reliability of self-report may change with training."
      - "Comșa and Shanahan (2025) give the same account of one kind of report: a model's description of how it wrote a poem is 'the result of mimicry of human self-reports.' The claim adds the comparison with the model's knowledge of the world and the reading through Kant."
  - id: external-world-c17
    claim: "Command of a community's language is not sufficient for having an external world, so a text-only language model is a case in which the Kantian and the linguistic accounts of objectivity come apart."
    level: 2
    status: claimed
    premises:
      - "The criterion of external-world-c15."
      - "A bare text predictor has the community's language and meets nothing twice."
    section: llm-us
    depends_on: [external-world-c15]
    objections:
      - "The criterion is Kantian in origin, so using it against the linguistic account may beg the question."
  - id: external-world-c18
    claim: "The reason given for premise T does not support its requirement of one thing that persists: responsiveness and locality in time require that the past be carried at each moment, and a relay of momentary states satisfies that requirement."
    level: 2
    status: claimed
    premises:
      - "Locality in time: how things stand at each moment is fixed by how they stood the moment before."
      - "If two pasts leave things exactly alike at a moment, then under locality they leave every later judgment alike, so no later judgment is responsive to the difference between them."
      - "A relay is possible: each state lasts a moment and fixes its successor. Kant describes one at A363–364 n."
      - "Persistence is read as one and the same thing existing at different moments."
    section: something
    depends_on: [external-world-c4]
    objections:
      - "If the persistence of a thing consists in a series of momentary stages, each fixed by the one before, then a relay is a persisting thing and T is true of it."
      - "Kant's own ground for persistence is the First Analogy, not the responsiveness condition, and the claim leaves that argument untouched."
      - "A critic may say that what persists in a relay is the record, or the information it holds under whatever encoding. Whether anything persists in a relay depends on what is counted as a thing: if the entries of a record are counted, something does. For the relay that keeps the order of two experiences this has been proved in Lean: the entries the judgment reads exist at every later moment. In the relay that inverts its record at every step the same holds only once the inversions are undone, so what is found to persist depends on the encoding as well."
      - "The relay modeled in formal/ExternalWorld/Trace.lean carries one yes-or-no fact that never changes, so no order of past states is involved in it, and premise F holds there only because nothing persists. An audit by another company's model judged the file weaker than this claim for that reason, where two earlier audits had judged it a match. The link from this claim to the file was removed on December 26, 2026."
      - "In the model that carries the order of two past experiences (formal/ExternalWorld/OrderedRelay.lean), no one judgment is correct at moments 2 and 3 together. The judgment has to be told how many steps have passed, because a history there may begin with entries already in its record. If every history is assumed to begin with an empty record, one judgment is correct at every moment from 2 on, and this has been proved in Lean. The assumption does the work that being told the moment did: the state alone does not show that the record began empty, and the judgment is correct for one way of handing on the record and not for another (formal/ExternalWorld/FreshStart.lean, audited on December 26, 2026, by a model of the same company and by another company's model, which judged the file weaker than this claim)."
      - "De Brigard's general statement of what a memory trace is already allows for a relay: 'an entity or a process (or a set of entities or processes)' that exists in the interval (2020). The claim adds the argument that the responsiveness condition supports no more than this."
  - id: external-world-c19
    claim: "If I know a fact about my own past, and at some moment in between my representations were the same whichever way the fact stood, then at that moment the fact was carried by something that is not one of the representations I was aware of, whether or not any one thing lasts."
    level: 1
    status: claimed
    withdrawn: true
    premises:
      - "K: I know something of the temporal order of my own past states."
      - "R: knowing a past fact requires a present judgment that is responsive to it."
      - "L: nothing acts across a gap in time. How things stand at each moment is fixed by how they stood the moment before."
      - "G: at some moment between the past fact and my present judgment, the representations I was aware of were the same whichever way the fact stood. Dreamless sleep is the plainest case."
    section: something
    depends_on: [transcendental-arguments-c16]
    objections:
      - "R is an externalist condition on knowledge. A skeptic who holds that knowledge needs only grounds available to reflection can reject it."
      - "L is rejected by a view on which the past acts on the present directly. Russell's mnemic causation (1921) is an example. A doubter who trusts memory has not thereby granted L, and an order among experiences may be basic, with nothing behind it (quaestio-external-world-c6)."
      - "G is rejected by a view on which every state of mine carries my whole past in features I do not notice. The entry replies that Leibniz's unnoticed perceptions are not representations in the sense of G, and a defender of the view may deny that the reply is more than verbal. Husserl's thesis that the stream of consciousness cannot begin or end rejects G in the same way (phenomenology-p7)."
      - "What carries the fact may be the subject's own body. On that reading the argument refutes a conception of the subject and shows nothing yet about a world other than the subject (phenomenology-c18)."
      - "Merleau-Ponty rejects the account of memory in whose terms L is stated: no physiological or psychic trace makes consciousness of the past intelligible (Phenomenology of Perception, p. 413 of Smith's translation). The reply is that he shows a trace to be insufficient for having a past, and the argument claims only that one is necessary for getting a particular past fact right (continental-tests-1#traces)."
      - "Whether dreamless sleep is an interval in which I am aware of nothing is disputed (Windt, Nielsen, and Thompson 2016). The premise then rests on the waking cases (continental-tests-1#abhidharma)."
      - "In the Lean statement (formal/ExternalWorld/Gap.lean) the fact is a property of the state at the first moment and not an order among several past states. Responsiveness there is taken across every history considered, which comes to this: the judgment or its denial is correct in every one of them, unless the fact never varies. That is a stronger condition than the counterfactual one that premise R states (outside audit of December 26, 2026)."
      - "Strictly, the conclusion is that the two pasts differ at that moment in what there is besides my representations. This allows a limiting case in which, on my actual past, there is nothing else and the absence marks the fact."
      - "The reasoning assumes discrete moments and that each course of events is fixed by how it starts. The case of chance has not been worked out."
      - "The formal statement divides the state of things into two parts by label only, with nothing left over. Nothing in it marks the first part as representations of which I am aware, so the reading of the gap premise is not itself checked."
      - "Withdrawn as worded on December 27, 2026, after an attack by another company's model. In the limiting case noted above every premise holds and nothing besides my representations carries the fact on my actual past, so the conclusion as worded does not follow. What the entry holds is stated in external-world-c23."
  - id: external-world-c20
    claim: "Stroud's substitution of a belief in a trace, or a representation of persisting things, for the trace is not available against the trace argument in the form of external-world-c19, and no verification principle is used in that argument."
    level: 1
    status: claimed
    withdrawn: true
    premises:
      - "R: knowing a past fact requires a present judgment that is responsive to it. What a belief says, that there is a trace, does not make a judgment responsive."
      - "A belief or representation of which I am aware is one of my representations, so by premise G it was the same at the moment in question whichever way the fact stood."
      - "R is a condition on knowledge of the past, not a principle linking meaning to verification."
    section: something
    depends_on: [external-world-c19, transcendental-arguments-c16]
    replaces: external-world-c5
    objections:
      - "Stroud could reply that R does the work he assigns to a verification principle, since it connects what I can know with what must exist."
      - "The claim rests on R. A skeptic for whom knowledge needs only grounds available to reflection rejects R, and against that skeptic the substitution stands."
      - "A belief is a state, and a state that depended on the past could itself settle the fact. The claim excludes this only for beliefs of which I am aware, through premise G."
      - "No Lean statement corresponds to this claim. The theorem about belief in a trace in formal/ExternalWorld/Trace.lean concerns the first form of the argument (external-world-c4), and shows that the conclusion fails there when a belief is put in place of the trace."
      - "Withdrawn as worded on December 27, 2026, after an attack by another company's model. The claim spoke of a belief without saying when it is held or whether I am aware of it, and the three cases are answered differently. It also referred to a claim that has since been withdrawn. What the entry holds is stated in external-world-c24."
  - id: external-world-c21
    claim: "When the classical skeptical arguments (Kant's Fourth Paralogism form, the underdetermination argument, and the closure argument as it is usually supported) are aimed at whether anything exists besides my mind, each needs the independence part of the priority thesis: that the states which serve as my evidence would be the same, with the same contents, if nothing existed besides my mind."
    level: 1
    status: claimed
    withdrawn: true
    premises:
      - "An argument aimed at whether anything exists besides my mind uses a scenario in which nothing does."
      - "The Fourth Paralogism form says that outer things are inferred from perceptions known first, and that the inference is insecure because the same perceptions could have had another cause (Kant, A366–367). If the doubt is to reach everything besides my mind, the other cause must lie within it."
      - "The underdetermination argument says that my evidence would be the same in the ordinary world and in the scenario. The reason usually given for the first premise of the closure argument is the same."
      - "States that are the same, contents included, in the ordinary world and in a scenario where nothing exists besides my mind are states that would be the same, with the same contents, if nothing existed besides my mind."
    section: doubt
    replaces: external-world-c1
    objections:
      - "A closure argument might be run on knowledge alone, with no claim that the evidence is the same in both scenarios."
      - "The claim does not cover an argument from a local deception. If I was put into a vat last night, my evidence this morning is what it would otherwise have been, even if its content was fixed by my earlier dealings with things, so that argument needs no independence. It puts in question what I know of my present surroundings and not whether anything exists besides my mind."
      - "The underdetermination argument can be restated with indiscriminability in place of sameness: even if my states would differ in content, I could not tell from within which states I have. The restated argument does not need independence as it is worded here, and the entry on semantic externalism treats it as a doubt about content (semantic-externalism-c5)."
      - "Withdrawn as worded on December 27, 2026, after a second attack by another company's model. The arguments need only that a case with the same evidence and nothing besides my mind is possible, and not that my evidence would be the same if nothing else existed. The clause about contents followed from no listed premise. What the entry holds is stated in external-world-c27."
  - id: external-world-c22
    claim: "The priority thesis is false in both of the parts that the skeptical arguments use: I do not know my own states, their contents and their order, first and independently of what I know of outer things, and my states would not have the contents they have if nothing existed besides my mind."
    level: 1
    status: claimed
    withdrawn: true
    premises:
      - "Against the first part, at least one of these is sound, and each concludes that knowledge of one's own states rests on knowledge of other things: Kant's argument that I can justify a judgment about the order of my past states only by what I know of enduring outer objects, on Guyer's reading (1987); Sellars's argument that no report, a report of how things look included, is knowledge independently of everything else the reporter knows (1956); the finding of the entry on self-knowledge that self-knowledge is one part of empirical knowledge of the world and is not justified independently of it (self-knowledge-c13)."
      - "Against the second part, at least one of these is sound, and each concludes that what a state is about depends on things or speakers other than the subject: Putnam's argument from reference (1981), Davidson's from triangulation (1991), Wittgenstein's from rule-following on the reading on which a rule needs a practice shared with others."
      - "An argument showing only that I must believe in outer things, or represent them, is counted under neither head."
    section: priority
    depends_on: [self-knowledge-c13, semantic-externalism-c3]
    replaces: external-world-c2
    objections:
      - "Each of the arguments is disputed on its own, and agreement among disputed arguments is not a proof. The inference to the claim is valid only because each premise says that an argument with the stated conclusion is sound, so all the weight lies on the entry's judgment that one is."
      - "How far the arguments are independent of one another has not been shown (external-world-p6). If they share a form, one objection to that form bears on all of them together."
      - "The second part does not exclude a subject who knows what she is thinking and suspends judgment on whether anything else exists. If her concepts were fixed by her surroundings, her thought about her own thought takes its content from that thought, so she knows it in that sense without knowing where its content comes from (Burge 1988; self-knowledge-c11). What the claim denies is that her evidence would be the same if nothing else existed. Whether she can tell which evidence she has is the doubt about content of semantic-externalism-c5."
      - "Neither part reaches a skeptic who holds that my mind has states I do not notice and needs nothing else in order to be as it is, unless an argument from content is sound. The argument from memory (external-world-c23) shows only that a mind which consists of states I am aware of, and which knows its own past, would not be the same whatever else existed. It leaves such a mind able to exist alone in the limiting case noted under that claim (continental-tests-1#two-senses)."
      - "On the reading of the private language argument that the entry on self-knowledge defends, a sign needs standards that another person could learn and does not need an actual community (self-knowledge-c3, self-knowledge-c4). On that reading Wittgenstein's argument does not support the second part."
      - "Withdrawn as worded on December 27, 2026, after a second attack by another company's model. The first premise spoke of knowledge of other things where the claim speaks of outer things. The second part was worded as if my states had the contents I take them to have, which no premise said, and it is false in the case where nothing else has ever existed. The phrase about the parts that the skeptical arguments use suggested that each argument uses both. What the entry holds is stated in external-world-c28."
  - id: external-world-c23
    claim: "If I know a fact about my own past, and at some moment in between the representations I was aware of were the same whichever way the fact stood, then at that moment how things stood besides those representations differed according to how the fact stood, whether or not any one thing lasts."
    level: 1
    status: claimed
    premises:
      - "K: I know something of the temporal order of my own past states."
      - "R: knowing a past fact requires a present judgment that is responsive to it."
      - "L: nothing acts across a gap in time. How things stand at any moment is fixed by how they stood at any earlier moment, so two courses of events that are alike at one moment are alike at every later one."
      - "G: at some moment between the past fact and my present judgment, the representations I was aware of were the same whichever way the fact stood. Dreamless sleep is the plainest case."
    logic: intuitionistic
    section: something
    depends_on: [external-world-c30, transcendental-arguments-c16]
    replaces: external-world-c19
    gave_up: "That at the moment in question something existed besides the representations I was aware of and carried the fact. The claim now asserts a difference between two pasts, which holds even where my actual past left nothing besides those representations and any other past would have left something (attack-1#round-one)."
    denied_by: "That the conclusion follows from the four premises is denied by nobody the entry can name. Those who deny the conclusion reject a premise, as the objections record. Russell, for one, held that there is 'no a priori objection to a causal law in which part of the cause has ceased to exist' (1921, Lecture IV), though he did not urge that causation of this kind is ultimate. Hume comes nearest to holding the premises and refusing the conclusion. He says that causes and effects are contiguous, at least as we may suppose (Treatise 1.3.2.6), that sound sleep removes my perceptions (1.4.6.3), and that memory acquaints me with their succession (1.4.6.20), and he holds it impossible 'that from the existence or any of the qualities' of perceptions 'we can ever form any conclusion concerning the existence' of objects (1.4.2.47). The entry does not count him as denying the claim, because he states no condition on knowledge like R, and because his sentence speaks of existence where the claim now concludes only to a difference."
    objections:
      - "R is an externalist condition on knowledge. A skeptic who holds that knowledge needs only grounds available to reflection can reject it."
      - "L is rejected by a view on which the past acts on the present directly. Russell's mnemic causation (1921) is an example. A doubter who trusts memory has not thereby granted L, and an order among experiences may be basic, with nothing behind it (quaestio-external-world-c6)."
      - "G is rejected by a view on which every state of mine carries my whole past in features I do not notice. The entry replies that Leibniz's unnoticed perceptions are not representations in the sense of G, and a defender of the view may deny that the reply is more than verbal. Husserl's thesis that the stream of consciousness cannot begin or end rejects G in the same way (phenomenology-p7)."
      - "What carries the fact may be the subject's own body. On that reading the argument tells against a conception of the subject and shows nothing yet about a world other than the subject (phenomenology-c22)."
      - "Merleau-Ponty rejects the account of memory in whose terms L is stated: no physiological or psychic trace makes consciousness of the past intelligible (Phenomenology of Perception, p. 413 of Smith's translation). The reply is that he shows a trace to be insufficient for having a past, and the argument claims only that one is necessary for getting a particular past fact right (continental-tests-1#traces)."
      - "Whether dreamless sleep is an interval in which I am aware of nothing is disputed (Windt, Nielsen, and Thompson 2016). The premise then rests on the waking cases (continental-tests-1#abhidharma)."
      - "The step from R, L and G to the conclusion is stated in formal terms as external-world-c30 and proved in formal/ExternalWorld/Gap.lean. Two readings of that file by another company's model (December 26 and 27, 2026) judged that the theorem shows less than this claim says. Nothing in it stands for knowing, for an order among my past states, or for the fact's being about my own past: the fact is any property of the state at the first moment. Premise R appears only as a condition on every pair of alternative courses of events, that two on which the judgment comes out the same way are alike in the fact. Taken over every course of events, that comes to this: the judgment or its denial is correct in all of them, unless the fact never varies. It is more than the counterfactual about one judgment that R states. The step from K and R to that condition is argued in the essay and is not formal. The theorem's conclusion is the one this claim states, that the two histories differ at the moment in question in the part of the state that is not my representations."
      - "The claim does not say that anything besides my representations existed on my actual past. It holds if my actual past left nothing besides them at that moment and any other past would have left something, so that the absence marks the fact. Of the pasts that left my representations alike at that moment and that I can now tell apart, at most one can have left nothing, but the argument does not show that mine is not that one. The claim this one replaces spoke of something that carried the fact, and the case was a counterexample to it (attack of December 27, 2026, by another company's model). Whether the case is excluded for a subject that has twice been aware of exactly the same things is an open problem (phenomenology-p9)."
      - "Each course of events is taken to be fixed by how it starts. The case of chance has not been worked out."
      - "The formal statement divides the state of things into two parts by label only, with nothing left over. Nothing in it marks the first part as representations of which I am aware, so the reading of the gap premise is not itself checked."
      - "The main steps are in print. The step from the absence of causation across a gap in time to an intermediary is Martin and Deutscher's argument for memory traces (1966), as De Brigard reconstructs it (2020). Schwitzgebel and Moore (2015) conclude from a test of memory that 'something existed in the external world that retained the originally presented information across my gap of memory,' and they note that an unconscious part of one's own mind would already make radical solipsism false. The claim differs from these sources in being stated as a deduction from listed premises, in starting from the knowledge of one's own past that a skeptic relies on, and in its limiting case. A search in December 2026 did not find those differences in print. It could not open most journals, so they are not put forward as new."
      - "Two older texts bear on the claim. Mary Shepherd (1827) argued from the return of sensations after an interval to causes that continue unperceived; her argument rests on the principle that nothing begins to exist without a cause and concerns the causes of present sensation. Vasubandhu's Twenty Verses grants the claim's conclusion and denies bodies, by placing what carries the past in the knower's own stream of cognition, outside awareness."
      - "An argument of the same family is in Kumārila's Ślokavārttika (Nirālambanavāda 181 to 185, seventh century, in Jha's translation). Against the Buddhist doctrine that experience comes from residues of past cognitions, he argues that a residue needs a bearer that lasts, which cognitions that perish each moment cannot be. He places the bearer in a permanent soul, so his argument, like this one, does not reach a body. The entry reports it in section structure."
  - id: external-world-c24
    claim: "Stroud's move, which puts a belief or a representation in place of what a transcendental argument concludes to, does not block the argument in the form of external-world-c23: a present belief that things stood differently during the interval does not make my judgment responsive, a belief or representation I was aware of during the interval is excluded by premise G, and a state during the interval of which I was not aware is part of how things stood besides the representations I was aware of. No verification principle is used in the argument."
    level: 1
    status: claimed
    premises:
      - "R: knowing a past fact requires a present judgment that is responsive to it. What a belief says does not make a judgment responsive, because I could hold the belief whichever way the fact stood."
      - "L, with R: a judgment is responsive to a past fact only if how things stood at each moment in between differed according to the fact (the reasoning of external-world-c23)."
      - "G: a belief or representation of which I was aware at the moment in question was the same whichever way the fact stood."
      - "A state of mine of which I was not aware is not one of the representations I was aware of."
      - "R is a condition on knowledge of the past, not a principle linking meaning to verification."
    section: something
    depends_on: [external-world-c23, transcendental-arguments-c16]
    replaces: external-world-c20
    gave_up: "That putting a belief in place of the trace fails whatever belief is meant. A belief that I held during the interval without being aware of it is now counted as part of what the argument concludes to, so a skeptic who appeals to one is said to have granted the conclusion of the weaker external-world-c23, and is not said to be refuted (attack-1#round-one)."
    denied_by: "Stroud, 'Transcendental Arguments' (1968): 'the sceptic can always very plausibly insist that it is enough to make language possible if we believe that S is true' (not yet matched). The words are matched only as they are quoted in the Stanford Encyclopedia entry 'Transcendental Arguments,' which cites page 24 of the reprint of 2000. Stroud writes there of the conditions of language, and whether he would say the same of an argument that starts from knowledge of my own past is not settled (external-world-p3)."
    objections:
      - "Stroud could reply that R does the work he assigns to a verification principle, since it connects what I can know with what must exist."
      - "The claim rests on R. A skeptic for whom knowledge needs only grounds available to reflection rejects R, and against that skeptic the substitution stands."
      - "The third case gives the skeptic a carrier inside the mind: a belief or other state that I do not notice and that depends on my past. The claim counts this as granting the conclusion, and a skeptic may answer that nothing besides the mind has been shown to exist (external-world-p13)."
      - "No Lean statement corresponds to this claim. The theorem about belief in a trace in formal/ExternalWorld/Trace.lean concerns the first form of the argument (external-world-c4), and shows that the conclusion fails there when a belief is put in place of the trace."
  - id: external-world-c25
    claim: "The evil demon, the brain in a vat, the simulation, and Berkeley's world sustained by God each contain something that is not one of my representations and that produces them, so each disputes what the world is and not whether anything exists besides my representations."
    level: 5
    status: claimed
    premises:
      - "Each scenario is described as one in which my experiences are produced by something other than themselves: a demon, a vat and its computer, a simulating machine, a divine mind."
    section: structure
    replaces: external-world-c8
    gave_up: "That the four scenarios satisfy the conclusion of the argument from memory. The claim now says only that each contains something that produces my representations, and it says nothing about whether that source is lawful or lasting, so a demon who improvises falls under it (attack-1#round-one)."
    denied_by: "nobody"
    objections:
      - "A scenario in which nothing produces my experiences is not covered. My representations might follow one another by law with nothing else existing, and premises L and G of external-world-c23 bear on that case. Or they might be random and uncaused, and regular only by coincidence. Chalmers calls this the Chaos Hypothesis and counts it as genuinely skeptical ('The Matrix as Metaphysics,' section 8 of the online text). In that case I know nothing of my own past."
      - "What produces my experiences may be a hidden power of my own. A doubter can grant the claim and still ask whether anything exists besides the doubter (quaestio-external-world-c1 and c7)."
      - "The claim says nothing about whether the source is lawful or lasting. A demon who improvises, or a subject made a moment ago with false memories, falls under it, and the result about the truth of ordinary beliefs (external-world-c29) does not extend to those versions."
      - "Each scenario is described as having a source of my experiences, so the claim follows from the descriptions, and the entry can name no one who denies it as now worded. By the project's rule on reworded claims it is uncontested and is not counted as progress. What authors dispute is whether my ordinary beliefs are true in these scenarios, which is the subject of external-world-c29."
      - "The claim is in print in substance. Chalmers argues that the hypothesis that I am envatted 'is not a skeptical hypothesis, but a metaphysical hypothesis' (2005, section 3), and Schwitzgebel and Moore leave it open whether what exists besides their experience is 'material or divine or an unconscious part of myself or an evil demon or an ectoplasmic computer' (2015). The claim adds only a description that covers the four scenarios together."
      - "Vasubandhu's Twenty Verses is a further case that the claim does not name. It denies outer objects and posits residues of past acts in the knower's own stream of cognition, of which the knower is not aware, and other streams that act on it (verses 7 and 18, in Silk's translation). The entry argues in section structure that it too is an account of what the source is."
  - id: external-world-c26
    claim: "Realism about the things we perceive follows from a structuralist account of content together with the hypothesis that my experiences have had, throughout my life, a source whose states stand in the pattern of relations that my beliefs ascribe to things; the argument uses no premise that space is a form of our sensibility, and it leaves open what the things ultimately consist in."
    level: 1
    status: claimed
    withdrawn: true
    premises:
      - "Structuralism (Chalmers): an ordinary belief about a thing is made true by whatever has the right pattern of causal relations to other things and to experience."
      - "Source: throughout my life my experiences have been produced by something besides my representations, and its states stand to one another and to my experiences in the pattern of causal relations that my ordinary beliefs ascribe to things. This is a hypothesis. The argument from memory supports its first half for a subject who grants the premises of that argument, outside the limiting case noted there (external-world-c23). Its second half is supported by the regularity of experience and is not deduced from it."
      - "Realism here means that the things we perceive exist, stand in the relations we take them to stand in, and do not depend on our perceiving them."
    section: structure
    depends_on: [external-world-c23, external-world-c25]
    replaces: external-world-c9
    objections:
      - "Some concepts, perhaps the concept of space, may not be structural. If so, beliefs about spatial things would be false in a simulation. The phenomenology entry answers this for lived space and not for the space of physics (phenomenology-c7)."
      - "The result covers things and not persons. Everyday things refer to the people who made, own or use them, and in a deception with a single inhabitant beliefs about other people are false (phenomenology, section vat)."
      - "The externalist arguments of Putnam and Davidson give only weak support to the structuralist premise, by Chalmers's own judgment."
      - "The hypothesis about the source is false if my experiences are produced without any such pattern, for instance by a demon who keeps a faithful record of my past and otherwise improvises, or by chance. The argument does not exclude these cases. It can say only that they leave the regularity of experience unexplained."
      - "The premises do not show that experience delivers nothing beyond structure. A view on which we are acquainted with the intrinsic nature of some things is consistent with them, and the claim sets no limit to what can be known."
      - "Withdrawn as worded on December 27, 2026, after a second attack by another company's model. Realism was defined to include that things do not depend on our perceiving them, and the listed premises gave only a source that is not one of my representations. The conclusion spoke of the things we perceive and the premises of what my beliefs ascribe. The structuralist premise was not worded so as to cover every relation. What the entry holds is stated in external-world-c29."
  - id: external-world-c27
    claim: "When the classical skeptical arguments (Kant's Fourth Paralogism form, the underdetermination argument, and the closure argument as it is usually supported) are aimed at whether anything exists besides my mind, each needs a weak form of the independence part of the priority thesis: that the evidence I have if the world is as I take it to be is evidence I could have, exactly the same, if nothing besides my mind had ever existed. If that evidence consists of states with content, the same evidence has the same content."
    level: 1
    status: claimed
    premises:
      - "An argument is aimed at whether anything exists besides my mind when the case it sets against the ordinary one, in which the world is as I take it to be, is a case in which nothing besides my mind exists or ever has."
      - "Each of the three arguments has a premise saying that my evidence is the same in the two cases. In the Fourth Paralogism form it is that the same perceptions could have had another cause (Kant, A366–367), which in this case lies within my mind. In the underdetermination argument it is that my evidence would be the same in the other case. The reason usually given for the first premise of the closure argument is the same."
      - "Such a premise is true only if the other case is possible with that evidence. It need not be what would have happened if nothing else had existed."
      - "If evidence consists of states with content, such as its appearing to me that there is a table here, then a state with another content, or with none, is not the same evidence."
    section: doubt
    replaces: external-world-c21
    gave_up: "In the first round, that each argument needs the whole priority thesis in whatever form the argument is run (attack-1#round-one). In the second, that each needs my evidence to be what it would be if nothing else existed, where it needs only that such evidence could be had, and that the same evidence has the same content on every view of what evidence is (attack-1#round-two)."
    denied_by: "nobody"
    objections:
      - "A closure argument might be run on knowledge alone, with no claim that the evidence is the same in both cases."
      - "The claim does not cover an argument from a local deception, or from a world that existed and has ceased to exist. If I was put into a vat last night, my evidence this morning is what it would otherwise have been, even if its content was fixed by my earlier dealings with things, so that argument needs no independence. It puts in question what I know of my present surroundings and grants that something besides my mind has existed."
      - "The underdetermination argument can be restated with indiscriminability in place of sameness: even if my evidence would differ in content, I could not tell from within which evidence I have. The restated argument needs a case that I cannot exclude, and not one that is possible with the same evidence. The entry on semantic externalism treats it as a doubt about content (semantic-externalism-c5)."
      - "The clause about content is conditional. On a view on which my evidence is sensation without content, or is the same wherever it feels the same, the arguments need only that the same sensations could occur if nothing else had ever existed, and the arguments from content (external-world-c28) do not bear on that. Sellars argues that what is sensed can ground knowledge only if sensing it is already knowing that something is so (1956, part I). The claim does not rely on his argument."
      - "An argument that sets no second case against the ordinary one is not covered. Hume argues that nothing is ever present to the mind but perceptions, so that no connection between perceptions and objects can be observed (Treatise 1.4.2.47). That argument needs the first part of the priority thesis and no premise about what my evidence could be in another case."
      - "The entry can name no one who denies the claim as now worded. It is qualified at each point where an author might have denied it: it speaks of the closure argument 'as it is usually supported,' it covers only arguments aimed at whether anything exists besides my mind, and its clause about content is conditional. By the project's rule on reworded claims it is uncontested and is not counted as progress."
      - "The premise is older than the question it is used to raise. The Academics of Cicero's Academica 2 hold that for any true presentation there could be a false one exactly like it, and the second chapter of the Zhuangzi has a dreamer who does not know that he dreams. Neither text, as far as it was read, asks whether anything exists besides the doubter. Burnyeat (1982) made the point about the Greek skeptics, in a paper not read for this entry."
  - id: external-world-c28
    claim: "The priority thesis is false in both of its parts. Some of what I know of my own states, whether of their contents or of their order, I could not know without knowing something of outer things, so I do not know my states first and independently. And the contents of my states are not the same whatever exists besides my mind: if the world is as I take it to be, some of my states, among them states that serve as my evidence, are about tables, trees, other people, and other things besides my mind, and no state of mine would have those contents if nothing besides my mind had ever existed."
    level: 1
    status: claimed
    premises:
      - "Against the first part, at least one of these is sound, and each concludes that some knowledge of my own states is knowledge only for someone who knows something of outer things. Kant, on Guyer's reading (1987): I can justify a judgment about the order of my past states only by what I know of enduring outer objects. Sellars (1956): a report of how things look uses the concept of how they are, having that concept involves knowing in what conditions the color of an object can be told by looking at it (sections 18–19), and 'one couldn't have observational knowledge of any fact unless one knew many other things as well' (section 36). The entry on self-knowledge: the priority thesis is false in the justificatory sense, and self-knowledge is one part of empirical knowledge of the world (self-knowledge-c13)."
      - "The first part of the thesis is about all that I know of my own states. It is false if some of that knowledge cannot be had without knowledge of outer things."
      - "Against the second part, at least one of these is sound, and each implies that a subject for whom nothing besides her mind had ever existed would have no state with the content that a state about tables, trees, or other people has in the ordinary case. Putnam (1981): a word or thought refers to things of a kind only if the subject has been causally connected with things of that kind, or with things in terms of which they can be described. Davidson (1991): a state has content only for a creature that has shared a world with another speaker. Wittgenstein on rule-following, on the reading on which a rule needs a practice shared with others."
      - "If the world is as I take it to be, some of my states are about tables, trees, other people, and other things besides my mind, and they include states that serve as my evidence, such as its appearing to me that there is a table here."
      - "An argument showing only that I must believe in outer things, or represent them, is counted under neither head."
    section: priority
    depends_on: [self-knowledge-c13, semantic-externalism-c3]
    replaces: external-world-c22
    gave_up: "In the first round, that no subject knows the contents and order of its states while everything outside them remains in question (attack-1#round-one). In the second, the reading on which none of my self-knowledge is independent of what I know of outer things, where the claim now says some, and the statement that my states as they are would lack their contents if nothing else existed, where it now compares two cases without saying which is actual (attack-1#round-two)."
    denied_by: "That the conclusion follows from the premises is denied by nobody, since two of the premises say that an argument for it is sound. The conclusion is denied by those who reject those two premises. Russell is one: 'No logical absurdity results from the hypothesis that the world consists of myself and my thoughts and feelings and sensations, and that everything else is mere fancy,' and 'it is our particular thoughts and feelings that have primitive certainty' (The Problems of Philosophy, 1912, chapter 2). On the entry's reading he holds both parts of the priority thesis: that I know my thoughts and feelings first, and that they could be what they are with nothing else in existence."
    objections:
      - "Each of the arguments is disputed on its own, and agreement among disputed arguments is not a proof. The inference to the claim is valid only because two premises say that an argument with the stated conclusion is sound, so all the weight lies on the entry's judgment that one is."
      - "How far the arguments are independent of one another has not been shown (external-world-p6). If they share a form, one objection to that form bears on all of them together."
      - "Sellars's argument may show only that a reporter must have the concept of how things are and hold beliefs about the conditions of viewing, and not that she must know anything of outer things. If so it falls under neither head, by the last premise, and the first part rests on the other two arguments (attack of December 27, 2026, by another company's model)."
      - "The second part compares two cases and does not say which of them is actual. A subject may know what she is thinking, in the sense that her thought about her own thought takes its content from that thought (Burge 1988; self-knowledge-c11), and still be unable to tell from within whether her states are about things besides her mind. If nothing else has ever existed they are not, and she is not thinking what she seems to herself to think. The doubt about the world returns as a doubt about content (semantic-externalism-c5)."
      - "Putnam's argument reaches states that are about particular things and kinds of things. It does not reach a thought framed in wholly general terms, such as the thought that something besides me produces my experiences (Chalmers 2018), or evidence taken to be sensation without content. Against a skeptic who states his scenario and his evidence in those terms, the second part rests on Davidson's argument and on the disputed reading of Wittgenstein."
      - "A defender of narrow content holds that my states have, besides the content that depends on the world, a content fixed by my mind alone, and may hold that my evidence is the same wherever that content is the same (semantic-externalism, section evidence). The second part does not exclude this."
      - "Neither part reaches a skeptic who holds that my mind has states I do not notice and needs nothing else in order to be as it is, unless an argument from content is sound. The argument from memory (external-world-c23) shows only that a mind which consists of states I am aware of, and which knows its own past, would not be the same whatever else existed. It leaves such a mind able to exist alone in the limiting case noted under that claim (continental-tests-1#two-senses)."
      - "On the reading of the private language argument that the entry on self-knowledge defends, a sign needs standards that another person could learn and does not need an actual community (self-knowledge-c3, self-knowledge-c4). On that reading Wittgenstein's argument does not support the second part."
      - "Parts of the claim are much older than the authors it names. Kumārila (seventh century) held that a cognition is known only after its object and by way of it, and Peirce (1868) held that all knowledge of the internal world is derived from knowledge of external facts. Each says more than the first premise says. Dewey (1916) argued against Russell that the data of the problem cannot be described without assuming outer things. An argument of the kind used for the comparison, applied to the single concept of the external, is in Śaṅkara's commentary on Brahma-sūtra 2.2.28. The entry credits all four in section priority."
  - id: external-world-c29
    claim: "Realism about the things I perceive follows from three premises: a structuralist account of content, on which every ordinary belief about things is true if something has the pattern of causal relations that the belief ascribes; that my ordinary beliefs ascribe to things, among other relations, that they last while I do not perceive them and do not depend on my perceiving them; and the hypothesis that my experiences have had, throughout my life, a source whose states stand in the general pattern that those beliefs ascribe. The argument uses no premise that space is a form of our sensibility, and it leaves open what the things ultimately consist in."
    level: 1
    status: claimed
    premises:
      - "Structuralism (Chalmers): every ordinary belief about things, a belief about where they are, how many they are, or how they resemble one another included, is true if something has the pattern of causal relations, among its states and to experience, that the belief ascribes."
      - "I hold ordinary beliefs about the things I perceive. The general pattern they ascribe is that there are lasting things of various kinds, that these stand to one another in relations of place, number, resemblance, and cause, that they act on my senses, that they last while I do not perceive them, and that what becomes of them does not depend on whether I perceive them. Particular beliefs fill in the pattern, and some of them are false."
      - "Source: throughout my life my experiences have been produced by something besides my representations, and its states stand to one another and to my experiences in that general pattern. This is a hypothesis. The argument from memory supports its first half for a subject who grants the premises of that argument, outside the limiting case noted there (external-world-c23). Its second half is supported by the regularity of experience and is not deduced from it."
      - "Realism about the things I perceive means that the general beliefs of the second premise are true: there are such things, they stand in such relations, they last while I do not perceive them, and they do not depend on my perceiving them."
    section: structure
    depends_on: [external-world-c23, external-world-c25]
    replaces: external-world-c26
    gave_up: "In the first round, that realism follows from the argument from memory together with structuralism, with no further hypothesis about the source of my experiences (attack-1#round-one). In the second, that the independence of things from my perceiving them follows from there being such a source. It is now part of what the hypothesis assumes, and the conclusion is limited to my general beliefs and to causal relations (attack-1#round-two)."
    denied_by: "nobody"
    objections:
      - "Some concepts, perhaps the concept of space, may not be structural. If so, beliefs about spatial things would be false in a simulation. The phenomenology entry answers this for lived space and not for the space of physics (phenomenology-c7)."
      - "The result covers things and not persons. Everyday things refer to the people who made, own or use them, and in a deception with a single inhabitant beliefs about other people are false (phenomenology, section vat)."
      - "The externalist arguments of Putnam and Davidson give only weak support to the structuralist premise, by Chalmers's own judgment."
      - "The hypothesis about the source is false if my experiences are produced without any such pattern, for instance by a demon who keeps a faithful record of my past and otherwise improvises, or by chance. The argument does not exclude these cases. It can say only that they leave the regularity of experience unexplained."
      - "That things do not depend on my perceiving them is not deduced from there being a source. It is part of what the hypothesis assumes. A source that kept no state for a thing while I did not perceive it, and computed one when I looked again, would lack that part of the pattern, and my belief that the thing lasted in the meantime would be false. Such a source could be as regular as experience is, so the argument has no reply to it (attack of December 27, 2026, by another company's model)."
      - "The conclusion concerns what my ordinary beliefs say about the things I perceive. It says nothing for a subject who perceives and holds no such beliefs, and nothing about how things look where that differs from what I believe."
      - "The conclusion is the general doctrine. A source with the general pattern can lack the particular pattern that a given belief ascribes, and which particular beliefs are true is left to ordinary means."
      - "The premises do not show that experience delivers nothing beyond structure. A view on which we are acquainted with the intrinsic nature of some things is consistent with them, and the claim sets no limit to what can be known."
      - "The entry can name no one who grants the three premises and denies the conclusion. Those who hold that a subject in a simulation has false beliefs about tables deny the first premise, and the third premise is a hypothesis that already ascribes to the source the pattern that realism asserts. By the project's rule on reworded claims the claim is uncontested and is not counted as progress. What remains in dispute is whether the first and third premises are true."
      - "The argument is Chalmers's (2018). The entry's part is to state the hypothesis about the source as a separate premise, and to say that the independence of things from my perceiving is assumed in that hypothesis."
      - "Engels (1886) argued that making a natural process ourselves puts an end to the unknowable thing in itself. The entry replies in section structure that success in practice shows knowledge of the pattern of relations, which is what the claim asserts, and nothing beyond it. Shepherd (1827) had compared the outer causes of perception to the unknown quantities in algebra."
  - id: external-world-c30
    claim: "Suppose that how things stand at each moment is fixed by how they stood at the moment before, and that a judgment made at some moment comes out the same way on two alternative courses of events only if the two were alike in an earlier fact. Then any two alternatives that differ in the fact, and that are alike at some moment up to the judgment in the first of two parts into which the state of things is divided, differ at that moment in the second part."
    level: 1
    status: checked
    premises:
      - "A course of events is fixed by its starting state, and moments are counted in whole steps."
      - "Locality in time: the state at each moment is fixed by the state at the moment before. The rule that fixes it may differ from moment to moment."
      - "Responsiveness: among the courses of events that count as alternatives, any two on which the judgment comes out the same way are alike in the fact. The fact is any property of the starting state."
      - "The state at a moment has two parts. Nothing in the statement says what either part is."
    logic: intuitionistic
    section: something
    proof: formal/ExternalWorld/Gap.lean
    gave_up: "Everything in external-world-c23 that concerns knowledge, my own past, and the representations of which I am aware. This claim was set apart from external-world-c23 on December 27, 2026, after an outside reading of the proof file judged that the theorem shows less than that claim says (Audit 10 in formal/AUDIT.md)."
    denied_by: "nobody"
    objections:
      - "The statement is about a system and says nothing of knowledge or of minds. Its use for external-world-c23 depends on two readings that are argued in the essay and are not checked: that knowing a past fact requires a judgment that meets the responsiveness condition, and that the first part of the state is the representations I am aware of."
      - "Each course of events is fixed by its starting state, and time is taken in steps. The case of chance has not been worked out."
      - "The moment at which the two alternatives are alike in the first part may be the first moment or the moment of the judgment. At the first moment the conclusion is trivial, since the fact is a property of the starting state. For the same reason the words 'an earlier fact' are loose where the judgment is made at the first moment, as the outside reader of the claim noted."
      - "Two theorems with this content are in the linked proof file: gap_needs_outer_on_of_differ, and gap_needs_outer_of_differ for the case in which every course of events counts as an alternative. Lean 4.34.1 accepts the file and reports no axiom for either. A model of another company (Gemini 4 Carbon) read this wording against the file twice on December 27, 2026 (a supplement to Audit 10 in formal/AUDIT.md). Its first reading found that 'differ in the fact' says less than the theorem then assumed, and that the proof used one axiom. The file was changed on both points and the claim was not. Its second reading judged that the two theorems match the claim. The claim rests on no quotation, so it meets the project's three conditions for the status checked. The status means that the conclusion follows from the premises listed. It does not cover the two readings named in the first objection, on which external-world-c23 depends, and no person outside the project has read the file."
problems:
  - id: external-world-p1
    question: "Is the trace argument valid as stated, and does it stop being valid when premise T is weakened to require only a belief that there is a trace?"
    kind: theorem
    test: "A Lean file that derives the conclusion from K, T and F, together with a model showing that the conclusion fails when T is replaced by the weakened premise."
    bears_on: [external-world-c4, external-world-c5]
    status: claimed
  - id: external-world-p2
    question: "Does Kant mean the first premise of the Refutation of Idealism as knowledge of the order of one's past states, or only as how that order seems?"
    kind: textual
    test: "Passages from B275–279, Bxxxix–xli and the notes of 1788–1790 (R 5653–5654, R 6311–6317) that state or exclude each reading."
    bears_on: [external-world-c4]
    status: open
  - id: external-world-p3
    question: "Does Stroud, in 1968 or 1999, consider an argument whose premise is knowledge of one's own past, and what does he say blocks it?"
    kind: textual
    test: "A quotation in which Stroud addresses such a premise, or a showing that every argument he discusses starts from experience or belief alone."
    bears_on: [external-world-c24]
    status: open
  - id: external-world-p4
    question: "Are there consistent models of K, T and F in which the trace is not spatial, and in which the trace is part of the subject?"
    kind: theorem
    test: "One explicit model for each case, checked in Lean against the formal statement of the premises."
    bears_on: [external-world-c7]
    status: claimed
  - id: external-world-p5
    question: "Can it be proved from stated definitions of proof, memory, and trace that no subject can establish the reliability of its traces without using a trace?"
    kind: theorem
    test: "A Lean proof of the impossibility from the definitions, or a model in which a subject does establish it."
    bears_on: [external-world-c10]
    status: open
  - id: external-world-p6
    question: "Do the arguments of Kant, Wittgenstein, Sellars, Putnam, and Davidson against the priority thesis rest on premises that are independent of one another?"
    kind: textual
    test: "For each argument, its premises with citations, and a table showing which premises are shared."
    bears_on: [external-world-c28]
    status: open
  - id: external-world-p7
    question: "Does a sequence model trained on a trace recover the structure of its source and nothing that distinguishes sources with the same structure?"
    kind: experiment
    test: "Train the same architecture on Othello transcripts from two generators that agree in the structure of legal play and differ in every other respect. The learned board representations should match up to a linear map."
    bears_on: [external-world-c12]
    status: open
  - id: external-world-p8
    question: "Is a language model's estimate of the present date fixed wholly by its training data and by what it is given at run time?"
    kind: experiment
    test: "Ask a model for the date with no date or tool available, at several real dates. The answers should not vary with the real date. Then supply a date and check that the model adopts it."
    bears_on: [external-world-c13]
    status: open
  - id: external-world-p9
    question: "Do systems that act in a persisting environment represent the difference between changes they caused and changes they did not?"
    kind: experiment
    test: "Place an agent built on a language model in an environment where matched changes are made by the agent and by an outside process. Its internal states or its reports must separate the two above chance, and a text-only control given the same transcript must not."
    bears_on: [external-world-c15, external-world-c17]
    status: open
  - id: external-world-p10
    question: "Does the accuracy of a model's reports about its own states improve as its coupling with a persisting environment becomes richer?"
    kind: experiment
    test: "Measure the same model's accuracy at detecting induced internal states, or at predicting its own behavior, with and without persistent memory and the ability to act over many steps."
    bears_on: [external-world-c16]
    status: open
  - id: external-world-p11
    question: "Does persistence follow from K, responsiveness, and locality in time together with a stated account of identity over time, or is a lawful succession of states all that the argument establishes?"
    kind: theorem
    test: "For each of two stated definitions of persistence (one and the same thing existing at different moments; a series of momentary stages each fixed by the one before), a Lean proof that persistence follows from the premises, or a model in which the premises hold and nothing persists. In the second definition the stages meant are those of one thing among others. If the total state of things is taken as the stage, persistence in that sense follows from locality in time alone, with no premise about knowledge (formal/ExternalWorld/FreshStart.lean), and that reading does not answer the question."
    bears_on: [external-world-c4, external-world-c18]
    status: open
  - id: external-world-p12
    question: "Does the conclusion of external-world-c23 follow from responsiveness, locality in time, and the gap premise, and is each of the three needed?"
    kind: theorem
    test: "A Lean proof that two histories which are alike in my representations at a moment, and which a later responsive judgment tells apart, differ at that moment in the rest of the state; and, for each of the three premises, a model in which the other two hold and the rest of the state never differs. The file formal/ExternalWorld/Gap.lean has the proof and the three models, and a model of another company judged on December 26, 2026 that the file answers this problem as worded (formal/AUDIT.md, Audit 5). The problem was marked solved on December 27, 2026, with two cautions. That a premise is needed means what this test says, that there is a model in which the other two hold and the conclusion fails, and not that no weaker premise would do. And what is proved is the formal step stated in external-world-c30, not the step from knowing a past fact to responsiveness."
    bears_on: [external-world-c23, external-world-c30]
    status: solved
  - id: external-world-p13
    question: "Can the skeptical argument be restated for a subject whose mind includes states it does not notice, and which argument of this entry then answers it?"
    kind: theorem
    test: "A statement of the skeptical argument's premises for such a subject, with a showing, for each of the arguments about content (Wittgenstein, Sellars, Putnam, Davidson), of which premise it denies; or a showing that the restated argument survives all four (continental-tests-1#two-senses)."
    bears_on: [external-world-c28, external-world-c23, phenomenology-c21]
    status: open
questions:
  - id: external-world-q1
    question: "Can I know that anything exists besides my own mind, and can this be proved to someone who doubts it?"
    conditions:
      - "I know my own states, their contents and their order in time, immediately and with certainty, and my mind contains nothing but states of which I am aware (held by the doubter whom Kant calls the problematic idealist, for whom inner experience is undoubted, B274–275; the second clause is the Cartesian view of the mind on the usual reading; Kumārila and Peirce (1868) reject the first clause, and Leibniz and Vasubandhu reject the second)."
      - "My mind could be exactly as it is, with the same states and the same contents, whatever exists besides it, or if nothing did (the form in which Descartes's meditator holds it; the premise of the underdetermination argument, and of the closure argument as it is usually supported, needs only that the evidence I have in the ordinary case is evidence I could have if nothing besides my mind had ever existed, external-world-c27)."
      - "Whatever I know of things outside my mind I know by inference from my own states to their cause, and an inference from an effect to one particular cause is never secure (the two premises of the argument Kant states at A366–367; Reid (1764) rejects the first, holding that the belief in an object perceived is not the effect of reasoning)."
      - "A belief in things outside me needs a proof if it is to be more than faith, and the proof must start from what the doubter grants (held by Kant, Bxxxix n.; Heidegger, Moore and Wittgenstein each reject this condition, and so on other grounds did Kumārila, al-Ghazālī, Reid, and Peirce)."
    held: disputed
    outcome: open
    condition_links:
      - condition: [1, 2]
        relation: denies
        ids: [external-world-c23]
      - condition: 2
        relation: denies
        ids: [external-world-c28]
  - id: external-world-q2
    question: "Is what exists besides my representations what I take it to be, namely bodies in space and other people?"
    conditions:
      - "Something exists that does not depend on my being aware of it (held by realists, by Berkeley, and by the defenders of the demon, vat and simulation hypotheses, each of which posits such a thing, external-world-c25; outside one limiting case it is what external-world-c23 concludes)."
      - "All that I know of it I know through the experiences it produces in me (a premise of the argument Kant states at A366–367 and of the underdetermination argument; Marx and Engels reject it, holding that things are also known by making them)."
      - "The same course of experience could have had sources of different kinds, such as bodies in space, a deceiving spirit, a computer, or a hidden power of my own (Descartes in the First, Third and Sixth Meditations; Vasubandhu's Twenty Verses, which argues for the last of these; the vat and simulation hypotheses of recent epistemology)."
    held: disputed
    outcome: open
traditions:
  - name: "Descartes, Berkeley, Leibniz, and Hume"
    family: early-modern
    standing: included
    question: [external-world-q1, external-world-q2]
    meets: [answer, argument]
    where: "section early-modern; section doubt; section something"
  - name: "Kant, with Jacobi"
    family: german-idealism
    standing: included
    question: [external-world-q1, external-world-q2]
    meets: [answer, condition, argument]
    where: "section footnote; section fourth-paralogism, which rejects condition external-world-q1.3; section refutation; section appearance"
  - name: "Heidegger and Merleau-Ponty, with Husserl"
    family: phenomenology
    standing: included
    question: external-world-q1
    meets: [condition, argument]
    where: "section heidegger, which rejects condition external-world-q1.4; section something"
  - name: "Analytic philosophy from Moore to Chalmers: Moore, Wittgenstein, Carnap, Sellars, Strawson, Stroud, Putnam, Davidson, Chalmers, and recent epistemology"
    family: analytic
    standing: included
    question: [external-world-q1, external-world-q2]
    meets: [answer, condition, argument]
    where: "section moore and section wittgenstein, which reject condition external-world-q1.4; section strawson; section stroud; section externalism, which rejects condition external-world-q1.2; section recent; section structure; external-world-c24; external-world-c28; external-world-c29"
  - name: "Classical pragmatism: Peirce's two papers of 1868 and Dewey's essay of 1916"
    family: pragmatism
    standing: included
    question: external-world-q1
    meets: [condition, argument]
    where: "section priority; section conditions, on conditions external-world-q1.1 and external-world-q1.4; external-world-c28"
  - name: "Yogācāra Buddhism: Vasubandhu's Twenty Verses"
    family: buddhist
    standing: included
    question: [external-world-q1, external-world-q2]
    meets: [answer, condition]
    where: "section structure; section conditions, on condition external-world-q1.1; section remains; external-world-c25"
  - name: "Śaṅkara's reply to the Buddhist idealists, in his commentary on Brahma-sūtra 2.2.28 and 29"
    family: indian
    standing: included
    question: external-world-q1
    meets: [argument]
    where: "section priority; external-world-c28"
  - name: "Kumārila's Ślokavārttika: the verses on the validity of cognitions, and the two sections against the Buddhist idealists"
    family: indian
    standing: included
    question: external-world-q1
    meets: [condition, argument]
    where: "section conditions, on conditions external-world-q1.1 and external-world-q1.4; section priority; section structure; external-world-c23; external-world-c28"
  - name: "The Nyāya-sūtra on the comparison with dreams, 4.2.31 to 35"
    family: indian
    standing: included
    question: external-world-q1
    meets: [argument]
    where: "section priority"
  - name: "Reid's Inquiry into the Human Mind (1764)"
    family: early-modern
    standing: included
    question: external-world-q1
    meets: [condition, argument]
    where: "section early-modern; section conditions, on conditions external-world-q1.3 and external-world-q1.4; section priority"
  - name: "Al-Ghazālī's Deliverance from Error"
    family: islamic-jewish
    standing: included
    question: external-world-q1
    meets: [condition]
    where: "section early-modern; section conditions, on condition external-world-q1.4"
  - name: "Marx's Theses on Feuerbach and Engels's Ludwig Feuerbach, part 2: the test of practice"
    family: marxism
    standing: included
    question: external-world-q2
    meets: [answer, condition]
    where: "section structure; section conditions, on condition external-world-q2.2; external-world-c29"
  - name: "Mary Shepherd's causal proof of 1827"
    family: nineteenth-century
    standing: included
    question: external-world-q1
    meets: [answer, argument]
    where: "section something; external-world-c23"
  - name: "The Stoic and Academic dispute over the graspable presentation, as Cicero reports it"
    family: greek-hellenistic
    standing: left_out
    question: external-world-q1
    read: "Cicero, Academica 2 (Lucullus), in H. Rackham's translation (1933), in the copy at attalus.org. It was read through a tool that answers questions about a page: for sections 18, 21, 39 to 41, 47 to 58, 73 to 90 and 103 to 105, and as a whole for any doubt that things exist."
    reason: "The dispute is whether any presentation can be grasped as true when a false one could be exactly like it. Neither side asks whether anything exists besides the mind, and Cicero's Academic says that his school does not deny that some truth exists (2.73) or that there are colors, tastes and sounds (2.103). So the dispute gives no answer to external-world-q1 and rejects none of its conditions, and its argument from presentations that cannot be told apart is the older form of a premise the entry already has through Descartes (external-world-c27). It is cited in section early-modern for the history of that premise."
  - name: "Zhuangzi, chapter 2"
    family: chinese
    standing: left_out
    question: external-world-q1
    read: "Zhuangzi, book 2, The Adjustment of Controversies, in James Legge's translation (The Texts of Taoism, part 1, 1891, pages 176 to 197), in the copy at sacred-texts.com. It was read through a tool that answers questions about a page: for the passages on dreaming and on disputes, and as a whole for any doubt that things exist besides the speaker."
    reason: "The chapter has a dreamer who does not know that he dreams, and it asks who could decide between two disputants. It does not ask whether anything exists besides the speaker, and its last paragraph affirms a difference between the man and the butterfly. The premise about dreaming is in the entry through Descartes, so the chapter gives no further answer to external-world-q1, rejects none of its conditions, and has no argument the entry lacks. It is cited in section early-modern for the history of the premise."
  - name: "Pyrrhonism (Sextus Empiricus) and the Cyrenaics"
    family: greek-hellenistic
    standing: not_examined
    reason: "Not read for this entry. Whether any ancient skeptic doubted that anything exists besides himself is disputed in print (Burnyeat 1982; Fine 2003), and neither paper was read either. To read first: Sextus, Outlines of Pyrrhonism, book 1, and Against the Logicians, book 1."
  - name: "Augustine's replies to the Academics; fourteenth-century writers on the cognition of what does not exist (Ockham, Nicholas of Autrecourt)"
    family: medieval-latin
    standing: not_examined
    reason: "Not read for this entry. To read first: Augustine, Against the Academicians, book 3, and City of God 11.26; Ockham, Quodlibet 6, question 6; Autrecourt's letters to Bernard of Arezzo."
  - name: "Avicenna's flying man; the kalām debates on the reliability of the senses; medieval Jewish philosophy"
    family: islamic-jewish
    standing: not_examined
    reason: "Not read for this entry. The entry on the soul before Descartes treats Avicenna's thought experiment as a text about self-awareness. To read first, for the conditions of external-world-q1: Avicenna, The Healing, On the Soul 1.1. For the kalām and for medieval Jewish philosophy this entry has no text to name."
  - name: "The Prābhākara Mīmāṃsā and the later commentators on Kumārila"
    family: indian
    standing: not_examined
    reason: "Not read. Of Kumārila's Ślokavārttika only the parts named under the item that brings him in were read, and of his commentators only what Jha prints in his notes. The entry on the soul before Descartes reports that the Prābhākara school held against Kumārila that every cognition reveals itself together with its object and its knower, which bears on condition external-world-q1.1."
  - name: "The Nyāya commentaries on sūtras 4.2.26 to 37: Vātsyāyana, Uddyotakara, and Vācaspati Miśra"
    family: indian
    standing: not_examined
    reason: "Not read. The sūtras were read in Vidyabhusana's translation of 1913, whose glosses are his own, and one article was read, Jwala Prasad's of 1930, which disputes that sūtra 4.2.26 is aimed at the Buddhist idealists. The problem historicism-p7 asks what Nyāya denies in Vasubandhu, and that cannot be settled from the sūtras alone. To read first: Vātsyāyana's commentary on 4.2.26 to 37."
  - name: "Dignāga and Dharmakīrti"
    family: buddhist
    standing: not_examined
    reason: "Not read for this entry. The check of this entry names Dharmakīrti's argument from the joint apprehension of an object and the awareness of it as the place to begin."
  - name: "The Abhidharma debate on leaving the attainment of cessation; the later Yogācāra doctrine of a store consciousness"
    family: buddhist
    standing: not_examined
    reason: "Section something reports the debate on cessation as a parallel, at second hand, from Coseru's encyclopedia article (2012), which draws on Griffiths (1986). No Abhidharma text and no Yogācāra text other than the Twenty Verses was read, so the tests were not applied. Whether the texts bear the comparison is the open problem historicism-p8."
  - name: "Wang Yangming"
    family: chinese
    standing: not_examined
    reason: "Not read for this entry. To read first: Instructions for Practical Living, in Wing-tsit Chan's translation (1963), for the passage on the flowering tree that the check of this entry names."
  - name: "Japanese and Korean philosophy"
    family: japanese-korean
    standing: not_examined
    reason: "Nothing was read for this entry. To read first: Nishida Kitarō, An Inquiry into the Good (1911), part 1."
  - name: "African and Africana philosophy"
    family: african
    standing: not_examined
    reason: "Nothing was read for this entry. To read first: the Hatata of Zera Yacob, and Kwasi Wiredu, Philosophy and an African Culture (1980)."
  - name: "The Indigenous philosophies of the Americas, and Latin American philosophy"
    family: americas
    standing: not_examined
    reason: "Nothing was read for this entry. To read first: Miguel León-Portilla, Aztec Thought and Culture (1963), and James Maffie, Aztec Philosophy (2014)."
  - name: "The ancient Near East and its scriptures"
    family: ancient-near-east
    standing: not_examined
    reason: "Nothing was read for this entry, and this entry knows of no text there that takes up the question."
  - name: "Reid's Essays on the Intellectual Powers of Man, and the later Scottish school (Beattie, Stewart, Hamilton)"
    family: early-modern
    standing: not_examined
    reason: "Not read. Of Reid only the Inquiry of 1764 was read, and of that only the passages named under the item that brings him in. To read first: Essays on the Intellectual Powers of Man (1785), essay 2, chapter 14, and essay 6 on first principles."
  - name: "Malebranche and Bayle"
    family: early-modern
    standing: not_examined
    reason: "Not read for this entry. The entry's guess, which has not been checked, is that they bear on the acceptance of outer things on faith that Kant's footnote rejects. To read first: Malebranche, The Search after Truth, Elucidation 6, and Bayle's Dictionary, the article on Pyrrho, remark B."
  - name: "Fichte and Hegel"
    family: german-idealism
    standing: not_examined
    reason: "Not read for this entry. To read first: Hegel, Phenomenology of Spirit (1807), the Introduction, which the check of this entry names, and Fichte, The Vocation of Man (1800), books 2 and 3."
  - name: "Mill on matter as a permanent possibility of sensation; Dilthey on the origin of the belief in an outer world"
    family: nineteenth-century
    standing: not_examined
    reason: "Not read for this entry. To read first: Mill, An Examination of Sir William Hamilton's Philosophy (1865), chapter 11, and Dilthey's essay of 1890 on the origin of our belief in the reality of the external world, which Heidegger discusses in section 43 of Being and Time."
  - name: "Lenin's Materialism and Empirio-Criticism; Lukács; critical theory"
    family: marxism
    standing: not_examined
    reason: "Not read for this entry, which uses only Marx's Theses and one part of Engels's book of 1886."
  - name: "Structuralism and post-structuralism"
    family: structuralism
    standing: not_examined
    reason: "Nothing was read for this entry. The claim that language lies behind what is taken for outer reality is examined in the entry on language and truth and was not examined again here. To read first, on Descartes's doubt: Foucault, History of Madness (1961), on the First Meditation, and Derrida, Cogito and the History of Madness (1963)."
  - name: "William James and later pragmatists (C. I. Lewis, Rorty)"
    family: pragmatism
    standing: not_examined
    reason: "Not read for this entry. To read first: James, Essays in Radical Empiricism (1912), the first two essays."
  - name: "Disjunctivism about perception; phenomenalism and logical construction (Russell 1914, Ayer); Austin"
    family: analytic
    standing: not_examined
    reason: "Not read for this entry. Russell's book of 1914 is known here only through Dewey's criticism of it. To read first: McDowell, Criteria, Defeasibility, and Knowledge (1982), and Austin, Sense and Sensibilia (1962)."
  - name: "Feminist philosophy"
    family: feminist
    standing: not_examined
    reason: "Nothing was read for this entry. To read first: Susan Bordo, The Flight to Objectivity (1987); Naomi Scheman, Othello's Doubt/Desdemona's Death (1987); Lorraine Code, What Can She Know? (1991)."
---

In a footnote added to the preface of the second edition of the *Critique of Pure Reason* (1787), Immanuel Kant wrote that it "still remains a scandal to philosophy and to human reason in general" that the existence of things outside us "must be accepted merely on faith," and that anyone who doubts it cannot be answered "by any satisfactory proof" (Bxxxix n., trans. Kemp Smith). Kant believed that the new edition removed the scandal by supplying the proof. Few of his readers have agreed, and Heidegger, Wittgenstein, and Carnap each argued, in different ways, that the fault lies in expecting a proof at all.

This entry sets out the problem Kant inherited, his two attempts to solve it, the main objections, and the principal later responses. It then argues for a position on what the debate has settled. It holds that one question has been answered, since knowledge of one's own mind does not come before knowledge of the world; that the scenarios of deception on which skeptics rely concern what the world is made of and not whether there is one; and that what remains unknown, the ultimate nature of things, does not threaten ordinary knowledge. One question is left where it was found, namely whether what lies beyond my awareness is other than myself. The entry ends by applying these results to large language models. Because such systems are trained on other people's representations of the world and on nothing else, they are built in something close to the predicament that the skeptic ascribes to every thinker, and unlike a human thinker they can be opened and inspected.

The assessment in [section 6](#assessment) and the proposals in [section 7](#llm) are positions that this entry argues for, and they are offered for criticism. Several of them were reached earlier by other authors, who are named where the results occur. A search of the literature in December 2026 found earlier sources for the main steps of the argument from memory, for the result about deception scenarios, and for several smaller points. Because the search could not open most journals, no claim in this entry is put forward as new.

## The scandal {#scandal}

### The footnote of 1787 {#footnote}

Here is the sentence in full, in the translation in which most twentieth-century discussion quoted it:

> it still remains a scandal to philosophy and to human reason in general that the existence of things outside us (from which we derive the whole material of knowledge, even for our inner sense) must be accepted merely on faith, and that if anyone thinks good to doubt their existence, we are unable to counter his doubts by any satisfactory proof. (Bxxxix n., trans. Kemp Smith)

The footnote comments on what Kant describes as the only real addition to the second edition: a new refutation of what he there calls "psychological idealism," which appears in the body of the work as the Refutation of Idealism (B274–279).

The parenthesis in the sentence already states the thesis of the proof. If things outside us supply the whole material of knowledge "even for our inner sense," then knowledge of one's own mind is not a separate and safer stock of knowledge from which knowledge of bodies must somehow be derived, and that is what the proof sets out to establish.

The word "faith" (*Glaube*) refers to a position that was current when Kant wrote. Hume had argued that the existence of body is a matter of natural belief which reason can neither justify nor remove. In 1787 F. H. Jacobi defended the view that our conviction of the reality of outer things is an immediate faith, and he appealed to Hume's use of "belief" in doing so. Kant's remark is commonly read as directed at Jacobi (Jacobi 1787; Pereira 2017).

Kant does not mean that anyone, himself included, seriously doubts that bodies exist. The scandal is that philosophers had been unable to give grounds for a belief that everyone holds, so that the belief had the standing of faith and not of knowledge.

### Four questions {#questions}

The problem of the external world contains several distinct questions, and an argument about one of them is often taken to settle another. This entry distinguishes four.

1. **Existence.** Is there anything at all distinct from my own representations?
2. **Nature.** Is what there is as I represent it, a world of bodies in space?
3. **Knowledge.** Do I know the answers to the first two questions, and by what right?
4. **Priority.** Is my knowledge of my own states independent of, and prior to, any knowledge I have of things outside me?

Skeptical arguments usually assume that the answer to the fourth question is yes and then argue that the answer to the third is no. Kant's reply attacks the assumption about priority, and so, by other means, do the replies of Heidegger, Wittgenstein, Putnam, and Davidson described in [section 5](#after-kant).

## How the problem arose {#origins}

### Descartes, Berkeley, Hume {#early-modern}

In the *Meditations* (1641) Descartes raises the doubt in two steps. Any sensory experience I have while awake I could have while dreaming, and nothing in the experience marks the difference. And a sufficiently powerful deceiver could produce in me every idea of body although no bodies exist. Descartes's own solution depends on theology: I have a strong natural inclination to believe that my ideas of bodies come from bodies; God has given me no faculty by which to correct that belief; God is no deceiver; therefore bodies exist (Sixth Meditation). Most later readers accepted the doubt as a real problem and rejected the proof, because it requires a prior proof that God exists and does not deceive. In the Third Meditation Descartes also mentions a possibility that matters later in this entry: that my ideas of outer things are produced by some faculty of my own that is unknown to me, as seems to happen in dreams.

Both steps are older than the doubt Descartes built from them. In the dispute between the Stoics and the skeptical Academy that Cicero reports, the Academics argue that "a true presentation is invariably of such a sort that a false presentation also could be of exactly the same sort," and they conclude that no presentation can be grasped with certainty (*Academica* 2.40, in Rackham's translation). Dreams are among their examples. When Lucullus, who speaks for the Stoic side, answers that "as soon as we wake up we make light of that kind of visions" (2.51), Cicero replies that "what we are asking is what these things looked like at the time when they were seen" (2.88). The Academics do not go on to ask whether there is anything to be grasped. Cicero describes them as people "who do not deny that some truth exists but deny that it can be perceived" (2.73), and he says that the school "never said that colour, taste or sound was non-existent" (2.103).

The second chapter of the *Zhuangzi*, a Chinese text of about 300 BCE, has a dreamer who does not know that he dreams, and it speaks of "the great awaking, after which we shall know that this life was a great dream." Its last paragraph tells of a man who dreamed that he was a butterfly and on waking "did not know whether it had formerly been Kâu dreaming that he was a butterfly, or it was now a butterfly dreaming that it was Kâu," and it adds that "between Kâu and a butterfly there must be a difference" (Legge 1891: 195, 197). Al-Ghazālī, writing about 1108, turned the thought against reason as well as the senses. A sleeper takes his dreams for real, and there may be a further state that stands to waking as waking stands to sleep, so that what the senses and reason deliver to someone awake is no better warranted than a dream. He reports that the doubt held him for about two months. "I owed my deliverance, not to a concatenation of proofs and arguments," he writes, but "to the light which God caused to penetrate into my heart," and he says of first principles that they "have not got to be sought for" and that "they are always present to our minds" (Field 1909: "The Subterfuges of the Sophists").

In none of these texts, as far as they were read for this entry, does the doubter ask whether anything exists besides his own mind. The dream and the indistinguishable impression raise that question only when they are joined to the premises about the doubter's own states that are set out in the [next subsection](#doubt). That the Greek skeptics did not put the question in Descartes's form was argued by Myles Burnyeat (1982), and Gail Fine (2003) has replied that the difference is smaller than he held. Neither paper was read for this entry, which takes the dispute from the entries on [historicism](historicism) and on [the soul before Descartes](soul-before-descartes).

Berkeley (1710) accepted the premise that we perceive only ideas and drew a different conclusion. The supposition of material things existing unperceived is not merely unprovable. It is empty. Bodies are collections of ideas, and their continued existence when no finite mind perceives them is secured by God.

Hume (1739) held that the question cannot be settled by argument in either direction, and that it does not need to be:

> We may well ask, *What causes induce us to believe in the existence of body?* but 'tis in vain to ask, *Whether there be body or not?* That is a point, which we must take for granted in all our reasonings. (*Treatise* 1.4.2.1)

Hume then explains the belief as the work of the imagination responding to the constancy and coherence of our impressions, and he holds that reason neither produces the belief nor can dislodge it.

Thomas Reid (1764) agreed with Hume that the belief is not produced by reasoning, and he denied that it is any the worse for that. He traced the skepticism of Berkeley and Hume to a premise that they shared with Descartes and Locke, that what the mind perceives immediately is its own ideas. He named this premise and what was built on it "the ideal system," and he judged that "this scepticism is inlaid in it, and reared along with it" (Reid 1764: chapter 1, section 7). On his own account perception has "an object which may exist whether it be perceived or not." It "implies both a conception of its form, and a belief of its present existence," and this belief "is not the effect of argumentation and reasoning; it is the immediate effect of my constitution" (chapter 6, section 20). When the skeptic asks why he believes that the object exists, Reid answers that the belief "is none of my manufacture; it came from the mint of nature," and he asks a question in return:

> Why, Sir, should I believe the faculty of reason more than that of perception; they came both out of the same shop, and were made by the same artist; and if he puts one piece of false ware into my hands, what should hinder him from putting another? (chapter 6, section 20)

He says the same of the starting point that Descartes kept: "who is voucher of consciousness? Can any man prove that his consciousness may not deceive him?" (chapter 1, section 3). Reid therefore denies two things that the doubt requires, that outer things are known by inference from inner states and that the belief in them needs a proof. His reason for the second denial is that the faculties to which the doubter appeals are in the same position as perception.

By the 1780s three positions were therefore available. On the first, the existence of bodies can be proved only with the help of theology (Descartes). On the second, it cannot be proved because there are no bodies in the philosophers' sense (Berkeley). On the third, it can be neither proved nor seriously doubted, because it is a matter of natural belief (Hume), of the constitution of our nature (Reid), or of faith (Jacobi). Kant's footnote calls the third position a scandal.

### The form of the doubt {#doubt}

Kant states the skeptic's argument in the first edition of the *Critique*, in the Fourth Paralogism (A366–367). In paraphrase:

1. Whatever can only be inferred as the cause of given perceptions has a merely doubtful existence.
2. Outer things are not perceived immediately. Their existence can only be inferred as the cause of given perceptions.
3. Therefore the existence of all objects of outer sense is doubtful.

The first premise rests on the point that an inference from an effect to one particular cause is never secure, since the same effect could have had another cause. Kant calls the doctrine expressed in the conclusion idealism, and he divides it. *Problematic* idealism, which he ascribes to Descartes, holds that the existence of objects in space is "merely doubtful and indemonstrable." *Dogmatic* idealism, which he ascribes to Berkeley, holds that it is "false and impossible" (B274).

Contemporary epistemology usually states the doubt differently (see Comesaña and Klein 2019). The *closure* argument runs: I do not know that I am not a brain in a vat being fed experiences; if I do not know that, I do not know that I have hands; so I do not know that I have hands. The *underdetermination* argument runs: my evidence would be exactly the same whether I were in the ordinary world or in a skeptical scenario; so my evidence favors neither; so I am not justified in believing the one over the other.

All three versions take something for granted about the doubter's own states, and the fourth question above asks whether it is true. This entry calls it the *priority thesis*: I know my own states, their contents and their order in time, first and without relying on anything else I know, and those states would be the same whatever exists besides my mind, or if nothing did. The thesis has two parts, which the arguments use differently. The first is that my states are known first. Kant's version states it outright, since it has outer things inferred from perceptions that are known immediately. The second is *independence*, and the arguments use only a part of it. The underdetermination argument says that my evidence, namely how things seem to me, is the same in the ordinary world and in the scenario. The closure argument relies on that premise indirectly, because the reason usually given for its own first premise is that my evidence would be the same if I were a brain in a vat. Kant's version has it in the remark that the same perceptions could have had another cause. A premise of this kind is true only if the scenario is possible with the evidence I have in the ordinary world. It does not require that my states would have been the same however the world had been, which is what the thesis as a whole asserts.

How much independence an argument needs depends on its scenario. The Existence question is raised by a scenario in which nothing besides my mind exists or ever has. An argument built on that scenario needs the evidence I have in the ordinary world to be evidence I could have, exactly the same, in the scenario. If my evidence consists of states with content, as it does when it is described as how things seem to me, then the same evidence has the same content. On a view on which evidence is sensation without content, the arguments need only that the same sensations could occur, and the arguments from content considered in [section 6](#priority) do not bear on that requirement. An argument built on a local deception needs much less. If I was put into a vat last night, my words and thoughts acquired their contents in the ordinary way, and my evidence this morning is what it would have been in my own bed, even on the view that content depends on a history of dealings with things. The same is true of a scenario in which the world existed until lately and has ceased to exist. Arguments of this kind put in question what I know of my surroundings now, which is taken up under the heading of particular error in [section 6](#remains), and they grant that something besides my mind has existed. Hume's argument differs from all of these in setting no second case against the ordinary one. It says that nothing is ever present to the mind but perceptions, so that no connection between perceptions and objects can be observed (*Treatise* 1.4.2.47), and it needs only the first part of the thesis. Descartes's meditator holds, in addition to the two parts, a view of what a mind is: that it contains nothing but states of which the subject is aware. None of the three arguments set out above uses that view. It matters in [section 6](#something), where one of this entry's arguments reaches the priority thesis only as it is held together with that view.

### What the question takes for granted {#conditions}

The question whether anything exists besides my own mind does not arise for everyone. It arises for someone who holds certain commitments together, and the results of this entry are addressed to a reader who holds them. They are listed with the entry's results as the conditions of the question.

1. I know my own states, their contents and their order in time, immediately and with certainty, and my mind contains nothing but states of which I am aware.
2. My mind could be exactly as it is, with the same states and the same contents, whatever exists besides it, or if nothing did.
3. Whatever I know of things outside my mind I know by inference from my own states to their cause, and an inference from an effect to one particular cause is never secure.
4. A belief in things outside me needs a proof if it is to be more than faith, and the proof must start from what the doubter grants.

No one of these raises the question alone. The first gives me a body of knowledge that is beyond doubt. The second says that this knowledge would be the same whether or not there were a world, so that nothing in it tells the two cases apart. The third says that I have no way to outer things except through it. Together the three leave the existence of outer things undetermined by everything I know. The fourth then asks for a proof, and no proof can satisfy it, because every premise about outer things is one that the doubter does not grant. The first two conditions are the priority thesis of the [previous subsection](#doubt), in the form in which Descartes's meditator holds it. The doubt needs less than the whole of the first condition: its last clause, that my mind contains nothing but states of which I am aware, plays no part in raising the question, and the next paragraph says what follows for a reader who gives it up. It needs less than the whole of the second as well: only that the evidence I have, if the world is as I take it to be, is evidence I could have if nothing else had ever existed.

A reader who rejects one of the conditions is differently placed. Someone who rejects the first, and holds that the mind has states it does not notice, can accept the argument from memory given in [section 6](#something) and still doubt that anything exists besides himself. Vasubandhu argued for a position of that kind in the fourth or fifth century, on which experience comes from residues of past acts that lie in the mind unnoticed ([section 6](#structure)). Someone who rejects the first in its other clause has no stock of prior knowledge from which the doubt could start. Kumārila held in the seventh century that a cognition is known only after its object and by way of it, and Peirce held in 1868 that whatever I know of my own states I know by inference from outer facts ([section 6](#priority)). Someone who holds the first and only the weaker form of the second is left by that argument with a single case, in which his own past is the one past that leaves nothing else behind. Someone who rejects the second holds that what I think and experience already depends on what there is. That is the position of the arguments from content reported in [section 5](#externalism), and for that reader the skeptical scenarios are not ones in which everything in my mind stays the same. Someone who rejects the third holds that outer things are perceived and not inferred, which is the form of Kant's first answer ([section 3](#fourth-paralogism)). Reid had held it against Hume in 1764 ([above](#early-modern)). Someone who rejects the fourth holds, with Moore, Heidegger, or Wittgenstein, that the belief needs no proof of that kind ([section 5](#after-kant)). The fourth condition has also been rejected on other grounds, and long before Kant stated it. Kumārila, in the course of defending the authority of Vedic injunctions, held that "authoritativeness is inherent in all Means of Right Notion," and he argued for it by a regress. If a cognition counted for nothing "until the purity of its cause has been ascertained by other means," the cognition that ascertained it would need the same service from a third, and so without end. A cognition is therefore to be accepted as it arises, and it "can be set aside only by the contrary nature of its object, or by the recognition of discrepancies in its cause" (*Ślokavārttika*, on aphorism 2, verses 47–53; Jha 1983: 28–29). On this view a belief stands until a reason is found against it, so the doubter has to point to a defect and the believer does not have to supply a proof. Al-Ghazālī held that first principles are present to the mind and are not reached by proof ([above](#early-modern)). Reid held that the belief in an object perceived is no product of reasoning, and that reason has no better title than perception ([above](#early-modern)). Peirce wrote in 1868 that "we cannot begin with complete doubt," and he added: "Let us not pretend to doubt in philosophy what we do not doubt in our hearts" (Peirce 1868b). The arguments of section 6 are addressed to a reader who begins by holding all four. They are that the first two conditions cannot both be held by someone who knows his own past, and that the second is false of anyone whose thoughts are about the things he takes them to be about, on the strength of the arguments from content.

The second question of this entry, whether what exists is what I take it to be, has other conditions: that something exists which does not depend on my being aware of it, that all I know of it I know through the experiences it produces in me, and that the same course of experience could have had sources of different kinds. Realists hold the first of these, and so do the defenders of the demon, the vat, and the simulation, each of which is a source of that kind. The three together leave open which source is the actual one. A reader who rejects the second, holding that perception presents things as they are, or the third, holding that experience such as ours could only have come from bodies in space, does not face the question, and the result about deception scenarios in [section 6](#structure) is not addressed to that reader. Marx and Engels reject the second on another ground, that we come to know things by making them and not only by being affected by them ([section 6](#structure)).

The ledger records both questions as *disputed*: among those who work on them, some hold the conditions together and others reject at least one. That is a judgment about a profession, and nothing checks it. It is made here over philosophers who have published on skepticism about the external world, or on the deception scenarios, since about 1980, and it rests on the works cited in this entry and not on a count of them. For the first question, Vogel (1990) grants that the ordinary hypothesis and its skeptical rivals fit the same course of experience, and he answers the demand for a proof with an inference to the best explanation. Each condition is also rejected by someone in the same period: the second by Putnam (1981) and Davidson (1991), the third by Pryor (2000), the fourth by Wright (2004) and Pritchard (2016), and the priority of knowledge of experience, on which the first and third depend, by Williams (1991). For the second question, Chalmers (2005, 2018, 2022) holds all three conditions and argues from them, and writers in the phenomenological tradition reject the second ([phenomenology](phenomenology)). The one survey that bears on the matter asks about answers and not about conditions. Of the 1,764 philosophers who answered its question on the external world in 2020, 80 percent accepted or leaned toward non-skeptical realism, 5 percent toward skepticism, and 7 percent toward idealism (Bourget and Chalmers 2023). The figures show that the question still divides those who answer it. They do not show which conditions the respondents hold.

## Kant's two answers {#kant}

### The first answer: transcendental idealism {#fourth-paralogism}

In the first edition (1781) Kant's reply is given in the Fourth Paralogism (A366–380). He accepts the skeptic's first premise and denies the second: outer objects are not inferred but are perceived as immediately as my own states are.

What makes this possible is transcendental idealism, the doctrine that the objects of experience are appearances and not things in themselves, and that space and time are forms of our sensibility. Bodies, being in space, are appearances. The transcendental idealist, Kant says, "can concede the existence of matter without going beyond mere self-consciousness," because matter is for him "only a species of representations (intuition), which are called external" (A370). Hence the formula that the transcendental idealist is an empirical realist (A371). It is the opposing view, transcendental realism, that produces skepticism. If bodies are things existing in themselves apart from our sensibility, then they really do stand behind our representations, and their existence really must be inferred (A369).

Kant also separates two senses of "outside us" (A373). An object can be outside us in the empirical sense, meaning that it is in space. Or it can be outside us in the transcendental sense, meaning that it exists as a thing in itself, apart from any relation to our sensibility. The Fourth Paralogism secures objects outside us in the first sense only.

Early readers, beginning with the Göttingen review of 1782 (written by Christian Garve and revised by J. G. H. Feder), took this to be Berkeley's position in other words. Kant protested in the *Prolegomena* (1783), where he insists that his idealism concerns only the form of experience and leaves the existence of things untouched (4:288–294, 4:372–375). In 1787 he rewrote the chapter on the Paralogisms, removed this argument, and put a new one in a different place.

### The Refutation of Idealism {#refutation}

The new argument stands in the section on the Postulates of Empirical Thinking, directly after the postulate that defines what it is for something to be actual. Its target is problematic idealism, and its strategy is announced in advance: the proof must show that "even our inner experience, undoubted by Descartes, is possible only under the presupposition of outer experience" (B275).

The theorem reads:

> The mere, but empirically determined, consciousness of my own existence proves the existence of objects in space outside me. (B275, trans. Guyer and Wood)

The proof begins:

> I am conscious of my existence as determined in time. All time-determination presupposes something persistent in perception. This persistent thing, however, cannot be something in me, since my own existence in time can first be determined only through this persistent thing. (B275)

Kant concludes that the perception of this persistent thing is possible only through a thing outside me, and not through the mere representation of a thing outside me. So the determination of my existence in time is possible only through the existence of actual things that I perceive outside me, and "the consciousness of my own existence is at the same time an immediate consciousness of the existence of other things outside me" (B276).

Kant was dissatisfied with the third sentence of the proof as printed. In the preface footnote he asks the reader to replace it with this:

> But this permanent cannot be an intuition in me. For all grounds of determination of my existence which are to be met with in me are representations; and as representations themselves require a permanent distinct from them, in relation to which their change, and so my existence in the time wherein they change, may be determined. (Bxxxix n., trans. Kemp Smith)[^1]

The argument can be set out in five steps.

1. I am conscious of my own existence as determined in time. That is, I know of at least some of my states that they occurred, and in what order.
2. Determining anything in time requires something persistent in perception, relative to which succession and duration can be fixed.
3. Nothing in me can serve as that persistent thing, because everything I find in myself is a representation, and representations are themselves among the passing items that need to be ordered.
4. So the persistent thing must be something distinct from my representations: a thing outside me, and not merely the representation of such a thing.
5. So my consciousness of my own existence in time is possible only if there are actual things outside me that I perceive.

Three notes follow the proof. The first states the strategic point: "the game that idealism plays has with greater justice been turned against it" (B276). Idealism supposed that inner experience is immediate and outer experience inferred. The proof claims the reverse: outer experience is immediate, and inner experience is possible only through it. The second note identifies the persistent thing as matter, and observes that the representation "I" is no intuition of anything persistent. The third note restricts the conclusion. It does not follow that every representation of an outer thing is veridical, because dreams and delusions reproduce earlier outer perceptions. What has been shown is only that "inner experience in general is possible only through outer experience in general" (B278–279). Whether a given experience is genuine must be settled case by case, by its connection with the rest of experience according to laws.

### Why the persistent thing cannot be in me {#persistent}

The argument depends on steps 2 and 3, which are also the steps most often disputed. Kant's text supports them with four considerations.

*Time is not itself perceived.* The First Analogy (A182–189/B224–232) argues that time cannot be perceived on its own. Temporal relations show up only as relations among things in time, and to fix them I need something that stays while other things change. A subject whose every state was fleeting, with nothing persisting to compare them with, would have a succession of states and no awareness of the succession as a succession.

*Inner sense presents nothing that persists.* Introspection finds only a succession of changing states, and on this point Kant agrees with Hume (*Treatise* 1.4.6). The "I think" that can accompany all my representations is not an intuition of a persisting thing but, as the second note puts it, "a merely intellectual representation" (B278), and the Paralogisms argue at length that nothing about a persisting soul-substance can be inferred from it.

*A representation of something permanent is not a permanent representation.* The preface footnote uses this distinction to answer the rejoinder that a representation of persisting matter would serve as well as persisting matter (Bxli n.). My representations of matter come and go like any others. What does not come and go, if the argument is right, is the thing they represent. The footnote adds that the consciousness of my existence in time is "bound up in the way of identity with the consciousness of a relation to something outside me," and that it is therefore "experience not invention, sense not imagination" that connects the outer thing with my inner sense (Bxl n., trans. Kemp Smith).

*Representations carry no dates.* Kant kept working on the argument after 1787, in a series of notes from 1788 to 1790 (among them R 6311–6317, in Kant 2005). Paul Guyer's reconstruction draws mainly on these (Guyer 1987, Part IV). My present state includes what purport to be memories. But a memory is a present representation, and nothing in its content certifies when the remembered state occurred or in what order relative to others. To justify a judgment about the order of my past states I must correlate them with the successive states of enduring objects that change according to causal laws, objects of whose states my own states are effects. Georges Dicker defends a version in which the persistent thing serves as a perceived frame of reference (Dicker 2008).

Kant adds elsewhere that even the concept of alteration can be given content only through outer intuition, by the example of motion in space (B291–293).

### What "outside me" means {#outside}

The Refutation says that the persistent things are in space, and space remains, for Kant, a form of our sensibility. The objects whose existence is proved are therefore outside me in the empirical sense of the Fourth Paralogism and not in the transcendental sense. Interpreters disagree most of all about whether the Refutation proves any more than the Fourth Paralogism did.

Guyer holds that the argument, as Kant developed it in the notes written after 1787, requires enduring objects that are ontologically independent of our representations and of the empirical self, and that it therefore stands in tension with transcendental idealism (Guyer 1987: ch. 14). Henry Allison reads it as establishing the empirical reality of objects in space, consistently with transcendental idealism (Allison 2004). Luigi Caranti follows Kant's successive attempts on the problem across his career and argues that transcendental idealism is indispensable to them (Caranti 2007). Robert Hanna reconstructs the argument as showing that inner sense depends on the direct perception of things in space (Hanna 2000). Ralf Bader holds that the Refutation proves the existence of empirically real objects of outer sense and shows that outer appearances come from sense and not from imagination, so that things in themselves enter only as their unknown ground (Bader 2012). Other studies examine particular steps: Jonathan Vogel the account of self-knowledge the argument needs (Vogel 1993), Adrian Bardon how far it rests on empirical considerations (Bardon 2004), and Andrew Chignell whether the causal reconstructions by Guyer and Dicker establish that objects in space must exist at all (Chignell 2010).

The entry on [transcendental idealism](transcendental-idealism#more-than-appearances) answers the question in three parts. If the Refutation is sound, the persisting thing is neither one of my representations nor a construction out of them, so the argument proves more than the existence of objects as mental items, and it excludes the reading of Kant on which appearances are mental items. The argument does not prove that those objects are spatial apart from our sensibility. And together with Kant's principle that an appearance requires something that appears (Bxxvi–xxvii), it implies that something exists which is neither a representation nor a product of the subject's own activity, without implying anything about what that thing is.

## Objections {#objections}

### Belief would be enough {#stroud}

The most influential objection is due to Barry Stroud (1968). It was aimed first at P. F. Strawson's use of Kantian arguments, and it applies to any argument of the same form. Such an argument begins from something the skeptic grants, typically that we have experience or thought of a certain kind, and claims that a fact about the world is a necessary condition of it. Stroud replies that the most such an argument can show is that we must *believe* the world to be a certain way, or that it must *appear* to us to be that way. To get from there to how the world is requires a further principle connecting what we must believe with what is true. A verification principle would do it, but then the verification principle refutes the skeptic directly and the transcendental argument is idle. Idealism would do it too, by making the world depend on our representation of it, but that concedes what the skeptic wanted.

Applied to the Refutation, the objection is that even if I cannot order my states in time without representing persistent things in space, it does not follow that there are any such things.

Kant anticipated the objection. The distinction between a representation of something permanent and a permanent representation is his answer to it, and so is the insistence on "sense not imagination." Whether the answer works is taken up in [section 6](#something). The general debate, including the "modest" transcendental arguments that accept Stroud's point and claim only that certain beliefs are indispensable (Strawson 1985; Stroud 1999; Stern 2000), belongs to the entry on [transcendental arguments](transcendental-arguments).

### The persistent thing might be myself {#self}

A second objection asks why the persistent thing has to be distinct from me. Since I am, on any ordinary view, a thing that persists, why can I not serve as my own standard? Chignell has argued that this difficulty affects almost every interpretation of the Refutation (Chignell 2017).

Kant's reply depends on the Paralogisms. I have no intuition of myself as a persisting object by inner sense alone. What I am given inwardly is a succession of states, and the "I" that accompanies it is a form of thought and not a perceived thing. The only persisting thing that I do perceive myself to be is a human being with a body, and a body is an object of outer sense. The reply is effective against Descartes, who relied on an inward grasp of the self as a thinking substance. It leaves open a possibility that Kant himself raises in the first edition: that whatever underlies outer appearances and whatever underlies my thinking are not different in kind (A358–360). [Section 6](#something) argues that this possibility does not damage the main result of the argument.

### The world proved is only appearance {#appearance}

A third objection grants the argument and questions its worth. If space is in us, then things in space are, at the transcendental level, still representations. The Cartesian skeptic wanted to know whether anything exists independently of the mind. Kant has shown, at most, that one class of representations (outer ones) is a condition of another class (inner ones). Jacobi put the difficulty as a dilemma about the thing in itself: without the presupposition that things in themselves affect us one cannot enter Kant's system, and with it one cannot remain there (Jacobi 1787, Supplement).

Kant's position is that the objection asks for something that cannot be coherently demanded. Knowledge of objects is knowledge of them as they appear under the conditions of our sensibility. The demand for a proof that bodies exist as things in themselves, exactly as we represent them, is the transcendental realist's demand, and transcendental realism is what generated the skepticism in the first place. What can be shown, on Kant's view, is that the empirical world is as real as the empirical self, while whatever grounds both is not an object of possible knowledge.

Readers who do not accept transcendental idealism have generally not been satisfied by this. The assessment in [section 6](#structure) argues that something close to Kant's position can be defended without the doctrine that space is a form of our sensibility.

## After Kant {#after-kant}

### Moore: the proof is easy {#moore}

G. E. Moore's British Academy lecture of 1939 opens by quoting Kant's footnote and proposes to supply what Kant said was lacking:

> I can prove now, for instance, that two human hands exist. How? By holding up my two hands, and saying, as I make a certain gesture with the right hand, "Here is one hand," and adding, as I make a certain gesture with the left, "and here is another." (Moore 1939)

Moore argues that this meets every standard of rigorous proof. The premise differs from the conclusion; he knows the premise to be true; and the conclusion follows from it. He grants that he has not proved the premise and says that he does not need to: "I can know things, which I cannot prove."

Almost no one has thought that the proof answers the skeptic, since the skeptic's argument is precisely that Moore does not know the premise. The lecture has nevertheless shaped later discussion in two ways. It is used to illustrate the point that the premises of a skeptical argument may be less certain than the ordinary claims the argument is used to deny. And it raised the question of when a proof can transmit warrant from premise to conclusion. Crispin Wright argues that Moore's proof fails to do so, because the warrant for "here is a hand" already depends on a prior warrant to accept that there is an external world (Wright 2004). James Pryor argues that perceptual experience gives immediate justification that does not rest on any such prior warrant, so that Moore's reasoning is in order as it stands (Pryor 2000).

### Heidegger: the scandal is the demand {#heidegger}

Heidegger's reply in *Being and Time* §43 reverses Kant's verdict:

> The 'scandal of philosophy' is not that this proof has yet to be given, but that *such proofs are expected and attempted again and again*. (Heidegger 1927 [1962: 249])

The demand for a proof presupposes a subject that is first of all enclosed in itself and must then find a way out to a world. Heidegger holds that there is no such subject. The being that asks the question, which he calls Dasein, is in each case already in a world, engaged with things and with others, and any inward-turned contemplation of its own states is a late and derivative achievement. The question whether there is a world makes no sense when raised by a being whose own way of being is being-in-the-world. Kant, on this reading, saw that inner experience presupposes outer and yet still began from what is "in me," and so stayed within the Cartesian frame he was resisting.

Heidegger does not conclude that the world depends on us for its existence. Entities are independently of us. What depends on Dasein is their being understood as anything: "only as long as Dasein is ... 'is there' Being" (1927 [1962: 255]).

Heidegger's diagnosis has been widely adopted. The usual complaint against it is that it assumes what the skeptic doubts, and the entry on [phenomenology](phenomenology#shows) argues that the complaint is half right. Heidegger does not prove what Kant set out to prove, and he does not claim to. He denies a premise that the skeptical argument needs, which is that a subject's states could be just as they are whatever lies outside the subject. Against that premise he offers a challenge to say what the inner sphere is, and an explanation of why we come to describe ourselves in its terms, and neither of these is an argument from premises the skeptic accepts. The diagnosis agrees with Kant that the priority thesis is false, which is the point on which this entry's assessment depends, and it adds a claim Kant did not make: that our primary relation to things is practical engagement and not observation.

### Wittgenstein and Carnap: hinges and frameworks {#wittgenstein}

Wittgenstein's last notes, published as *On Certainty* (1969), are a sustained response to Moore. Wittgenstein agrees with Moore that "here is a hand" is not open to doubt in ordinary circumstances, but he denies that this is because Moore knows it. Propositions of this kind do not function as items of knowledge resting on evidence. They are part of the frame within which evidence is weighed:

> the questions that we raise and our doubts depend on the fact that some propositions are exempt from doubt, are as it were like hinges on which those turn. (§341)

> If I want the door to turn, the hinges must stay put. (§343)

A doubt that tried to reach everything would undermine the meanings of the words in which it is stated: "The game of doubting itself presupposes certainty" (§115). Contemporary "hinge epistemology" develops this in several directions, among them Wright's view that we have an unearned entitlement to trust such presuppositions (Wright 2004) and Duncan Pritchard's account, on which hinge commitments are not beliefs and so are not within the scope of the skeptic's principles (Pritchard 2016).

Rudolf Carnap reached a related verdict by a different argument. The question whether a particular thing exists can be asked and answered inside the framework of thing-language, by ordinary empirical methods. The question whether the whole world of things exists is asked from outside any framework, and so has no cognitive content. What remains is a practical question about whether to use the framework (Carnap 1950).

Both views deny that the skeptic's question is a well-formed question awaiting an answer, and both are open to the worry that calling a commitment a hinge or a framework choice describes our inability to give grounds without removing it.

### Strawson: the conditions of objectivity {#strawson}

P. F. Strawson took from Kant a question and a method while setting transcendental idealism aside. The question is what must be true of any experience that is to count as experience of an objective world. In *Individuals* (1959) he argues that the basic particulars of our conceptual scheme are material bodies, because the identification and re-identification of anything requires a single, unified spatio-temporal framework, and bodies are what constitute it. A skeptic about the continued existence of unperceived bodies, on this account, employs the scheme while rejecting a condition of its use. The second chapter of the book asks whether a being whose experience was purely auditory, and so non-spatial, could have the idea of objective particulars at all. Strawson's answer is that it would need an analogue of space: some dimension in which things could be located and persist unperceived (see also Evans 1980).

In *The Bounds of Sense* (1966) Strawson reads the central argument of the *Critique* as establishing that self-conscious experience requires a distinction between the order of one's experiences and the order of the things experienced. Stroud's objection, described above, was directed at this program. Strawson later accepted much of it and adopted a naturalism closer to Hume and Wittgenstein (Strawson 1985).

The idea that having a world requires being able to re-identify things across gaps in one's experience of them is used in [section 7](#llm-objectivity).

### Putnam and Davidson: content depends on the world {#externalism}

A different line of response attacks the priority thesis through the theory of meaning. Hilary Putnam (1981) asks us to suppose that I have always been a brain in a vat. On a causal view of reference, my word "vat" would then never have been connected in the right way with vats. It would refer, if to anything, to whatever in the machinery regularly prompts my use of it. So if I were a lifelong brain in a vat, my sentence "I am a brain in a vat" would not say that I am a brain in a vat, and would not be true. The hypothesis cannot be truly thought by anyone to whom it applies. Putnam offered the argument against the idea that truth might wholly outrun anything we could verify, and not in defense of commonsense realism.

Donald Davidson argued from the nature of interpretation. What a belief is about is fixed, in the most basic cases, by what typically causes it, as that would be identified by someone interpreting the believer. It follows that a believer cannot be wrong about most things (Davidson 1983). In later work he argued that the very idea of an objective world, and determinate content of any kind, requires a triangle of two creatures responding to each other and to a shared environment. Knowledge of one's own mind, of other minds, and of the world form a tripod, no leg of which is prior to the others (Davidson 1991). The argument combines two claims of unequal strength: that communication requires a common world, which is widely accepted, and that thought requires communication, which is disputed (Burge 2010; Ludwig 2011). The reply to the skeptic needs the disputed claim (see [semantic externalism](semantic-externalism#triangulation)).

These arguments have three recognized limits (see McKinsey 2018). They do not touch a subject who was envatted recently, whose words acquired their meanings in the ordinary way. They appear to require that I know what my own words mean, and the skeptic may ask how I know that (Brueckner 1986). And if externalism is combined with privileged access to one's own thoughts, it seems to yield knowledge of the world from the armchair, which some take to be a reductio (McKinsey 1991; for the compatibility of externalism with self-knowledge, Burge 1988).

The entry on [semantic externalism](semantic-externalism#verdict-skepticism) concludes that these arguments do not prove the existence of a world to someone who doubts it. What they show is that the global skeptical scenario assumes the opposite theory of content, since it requires that I would have these same beliefs if the world were wholly different. The alternatives that remain are that there is a world of roughly the kinds my thoughts are about, or that I am not thinking what I seem to myself to be thinking. Doubt about the world is thereby converted into doubt about the content of one's own thoughts, which is a further case of the dependence of self-knowledge on knowledge of the world that Kant argued for.

The limits resemble the restriction in Kant's third note. The argument secures something general, that the subject is in contact with *some* world, and leaves particular claims to be settled by ordinary means.

### Recent epistemology {#recent}

Epistemologists since the 1970s have mostly worked on the closure and underdetermination arguments directly. Contextualists hold that "know" expresses different standards in different conversational contexts, so that the skeptic's conclusion is true by the standards the skeptic introduces and false by ordinary ones (DeRose 1995; Lewis 1996). Dogmatists hold that an experience as of a hand justifies the belief that there is a hand without help from any independent reason to reject skeptical alternatives (Pryor 2000). Entitlement theorists hold that we are rationally entitled to trust that there is an external world without evidence for it (Wright 2004). Abductivists hold that the hypothesis of a world of bodies explains the course of experience better than its rivals do (Vogel 1990). Michael Williams argues that the skeptical argument is not an intuitive one at all, because it depends on a contentious theoretical commitment, that knowledge of experience is prior by nature to knowledge of the world (Williams 1991).

David Chalmers has proposed a response of a different kind. Suppose I am, and always have been, in a computer simulation. Chalmers argues that most of my ordinary beliefs are then still true. There are tables and hands, although they are made of something other than I supposed, namely computational processes. The simulation hypothesis is a hypothesis about the underlying nature of the world, on a par with a hypothesis in physics, and not a hypothesis on which there is no world (Chalmers 2005, 2018, 2022). The view rests on a structuralist account of what ordinary beliefs say: a belief about a table is made true by whatever has the right pattern of causal relations to other things and to experience.

## What has been settled {#assessment}

*This section is the entry's own assessment. It proposes four results, in decreasing order of security. Much in it is owed to others, and the debts are stated where each result is argued: the first result to Kant, Peirce, Sellars, Putnam, Davidson, and Wittgenstein, with older arguments in Kumārila and Śaṅkara; the main steps of the second to Martin and Deutscher (1966) and to Schwitzgebel and Moore (2015), with an older relative in Shepherd (1827); the third to Chalmers (2005, 2018) and to Schwitzgebel and Moore; and, under the fourth, the point about circularity to Alston (1986).*

### The priority thesis is false {#priority}

The most secure result of two centuries of argument is a negative one, and it has two parts, answering to the two parts of the priority thesis distinguished in [section 2](#doubt). The first is that some of what I know of my own states, whether of their contents or of their order, I could not know without knowing something of outer things. The second is that the contents of my states are not the same whatever exists besides my mind. If the world is as I take it to be, some of my states are about tables, trees, and other people, and no state of mine would have those contents if nothing besides my mind had ever existed.

Different arguments support each part. Against the first, Kant argues from the conditions of time-determination: on Guyer's reading, I can justify a judgment about the order of my past states only by correlating them with the states of enduring outer objects ([section 3](#persistent)). Sellars argues that the concept of how things look presupposes the concept of how they are, that having the second concept involves knowing in what conditions the color of a thing can be told by looking at it, and that "one couldn't have observational knowledge of any fact unless one knew many other things as well" (Sellars 1956, sections 18–19 and 36). The other things he has in view are general facts about objects and about the conditions of viewing them, which is why the argument is counted here as one about knowledge of outer things. Williams argues that the opposite assumption is a piece of theory and not a datum. Experimental psychology has added that people's reports of their own mental processes are often reconstructions from general knowledge, delivered with the same confidence as accurate reports (Nisbett and Wilson 1977). Against the second part, Putnam and Davidson argue from the conditions of having thoughts with content, and Wittgenstein argues from the conditions of following a rule and meaning something by a word. Their common conclusion, if Wittgenstein is read as requiring a practice shared with others, is that what a state is about depends on things, or on other speakers, with which the subject has had to do ([section 5](#externalism)). Because the arguments start from different premises, an objection to one of them does not automatically count against the others. How far they are independent of one another has not been shown here, and it is listed among this entry's open problems. The entry on [the linguistic turn](linguistic-turn#object-side) argues that the arguments of Kant, Wittgenstein, Sellars, and Davidson share one form, in which something inner is taken to be determinate and the standard of its determinacy is shown to lie outside the individual. If that is right, an objection to the shared form bears on all four together. Stroud's is the objection of that kind most often made, and it is considered below.

The first part was asserted in 1868 by Charles Peirce, in a stronger form than this entry needs. In two papers of that year he denied that there is any knowledge of one's own states that does not rest on knowledge of outer things. A child, he argues, comes to think of himself at all when what others tell him, and what then happens, contradict what he had supposed: "*error* appears, and it can be explained only by supposing a *self* which is fallible," so that "self-consciousness may easily be the result of inference" (Peirce 1868a: Question 2). He finds "no reason for supposing a power of introspection" (Question 4), and the second paper puts the result first among four denials: "We have no power of Introspection, but all knowledge of the internal world is derived by hypothetical reasoning from our knowledge of external facts" (Peirce 1868b). The first part as stated above says less, namely that some of what I know of my own states depends on knowledge of outer things, and the entry does not rely on Peirce's wider thesis. John Dewey made a related point against the statement of the problem in Russell's *Our Knowledge of the External World* (1914). Russell begins from sense data described as visual or muscular and asks whether the existence of anything else can be inferred from them. Dewey replies that "the terms cannot be stated so as to generate a problem without assuming what is professedly brought into question" (Dewey 1916: 281). Data so described have already been assigned to a body and its organs (291). A datum can be called momentary, moreover, only if it is "delimited in a time continuum," and Dewey holds that this requires "a reference to the same existence perduring through different times while changing in some respect" (287, 290). The last argument is of the family of Kant's Refutation. The entry on phenomenology examines it and finds that it reaches less far than the argument from memory given [below](#something), because everything it requires besides the datum may belong to the subject ([there](phenomenology#dewey)).

The first part is older than Peirce by some twelve centuries. Kumārila, a philosopher of the Mīmāṃsā school who is dated to the seventh century, argued against Buddhist idealists that a cognition is not the first thing known. The object is comprehended first, and that there was a cognition of it is reached afterward, by the kind of reasoning that his translator Ganganatha Jha renders as "Apparent Inconsistency," in which one postulates what must be so if an observed fact is to be explained (*Ślokavārttika*, Śūnyavāda 118, with Jha's notes on verses 241 and 254; Jha 1983: 161, 178, 180). In Jha's translation, which calls a cognition an "Idea," "the Mimansaka first seeks to prove that the Comprehension of the Object precedes that of the Idea," and "apart from the form of the Object, there is no recognition of Ideas" (Śūnyavāda 241 and 246–247; Jha 1983: 178–179). His reason for insisting on the order is that if the cognition were comprehended together with its object, "we could not recognise any form as belonging to the Object," since the form would already have been assigned to the cognition (241), and Jha's note says the same of the case in which the cognition is comprehended first. Kumārila thus held that the idealist's conclusion depends on taking one's own cognitions to be known before their objects or together with them, and he denied that they are. His thesis is stronger than the first part as stated here, as Peirce's is, and the entry does not rely on it. Reid, for his part, asked in 1764 who is voucher of consciousness, and he held that consciousness and perception deserve the same trust ([section 2](#early-modern)). That is a claim that the two are on a level, and it does not say that knowledge of the one depends on knowledge of the other, which is what the first part asserts.

The second part has an older relative. In the eighth century Śaṅkara replied to Buddhist philosophers who held that there are only ideas and that "perception is to be considered as similar to a dream and the like." He observes that they themselves say that what is cognized appears "like something external," and that the comparison would mean nothing to someone who knew of nothing external: "No one says, 'Vishnumitra appears like the son of a barren mother'" (commentary on *Brahma-sūtra* 2.2.28, Thibaut 1890: 420–421). The argument concerns one concept, that of the external, where Putnam's and Davidson's concern the contents of thoughts in general. Like theirs, it says that a description of experience on which the opponent relies would not be available if the opponent's thesis were true. Śaṅkara also denies that waking is on a level with dreaming. "The things of which we are conscious in a dream are negated by our waking consciousness," he says, and he counts what is seen in a dream as remembered, whereas "the visions of the waking state are acts of immediate consciousness" (2.2.29, Thibaut 1890: 424–425). Only this part of his commentary was read for this entry, and his own doctrine of what is ultimately real is not treated here.

The reply about dreams had been made before Śaṅkara by two other schools. The *Nyāya-sūtra* states the view of an opponent, whom its translator takes to be a Buddhist of the Mahāyāna: "The concept of the means and the objects of knowledge, says some one, bears analogy to that of things in a dream" (4.2.31). It gives two answers: "The concept of things in a dream arises in the same way as remembrance and imagination" (4.2.34), and "Our false apprehension is destroyed by a knowledge of the truth, just as our concept of objects in a dream comes to an end on our awaking" (4.2.35; Vidyabhusana 1913: 134–135). The translator's gloss on 4.2.34 states what follows: we find the dream unreal "by a reference to the knowledge in our wakeful condition," and if waking were the only condition, "the analogy to the dream would not be appropriate." Kumārila gives the Buddhist inference as "The cognition of a pole is false, because it is a cognition," with dreams as the instance of a false cognition (Nirālambanavāda 23; Jha 1983: 121), and he makes both replies. A dream is "falsified by the perception of a waking cognition contradicting it," and waking has no such corrector: "Of waking cognition as such, there is no proper (correct) contradictory cognition" (88–90; Jha 1983: 133). Nor is the dream itself without an object: "Even in dream-cognition the external substratum is not altogether absent," because what is dreamed is something perceived earlier and now placed in another time and place (107–109; Jha 1983: 136–137). Kant's third note to the Refutation makes the second of these points ([section 3](#refutation)). Vasubandhu had anticipated the first: on his account we are in the dreamer's position, since "one who is not awake does not understand the non-existence of a sense-object seen in a dream" (verse 17, [below](#structure)). Kumārila reports the claim that waking cognitions are corrected in turn by the cognitions of yogis who have so awakened, and he answers that "such Yogic cognition is not found to belong to any person in this life" (91–94). The two replies defeat an inference from dreams to all experience, the first because the dream is known to be false only by contrast with waking, and the second because the dream is then no case of a cognition without an object. They do not reach a doubter who draws no such inference and asks only for a proof. Whether sūtra 4.2.26, which opens this part of the *Nyāya-sūtra*, is aimed at the Buddhist idealists is disputed (Prasad 1930), and the commentaries on the sūtras were not read for this entry.

The entry on [self-knowledge](self-knowledge#verdict-priority) distinguishes five senses in which self-knowledge might be prior. It concludes that the thesis is false in the genetic, conceptual, and justificatory senses, and that the greater security of some first-person reports holds only for a narrow class and is explained in each case without supposing superior access. It also observes that the skeptic's premise, that everything would seem the same in the deceptive scenario, is itself a claim about how things seem across cases, which is the kind of claim that the experimental record shows to be unreliable ([self-knowledge](self-knowledge#limits)). That entry does not settle independence, which is its name as well for the second part of the thesis, and it refers the matter to the arguments from content.

The result is weaker than a proof that the external world exists, and how much it achieves depends on what my knowledge of my own states is shown to depend on. There are three answers, of increasing strength. Suppose the most that can be shown is that self-knowledge requires *believing in* outer things. Then the Cartesian procedure, in which I retain full knowledge of my inner states while suspending all belief about outer ones, cannot be carried out. Stroud's objection does not apply to this much, because it is a conclusion about us and not about the world (see [transcendental arguments](transcendental-arguments#about-us)). A skeptic who keeps the belief and denies that it amounts to knowledge is not yet answered. That skeptic is answered if beliefs about outer things serve as *grounds* for judgments about my own states, as when I settle which of two experiences came first by appeal to what I know of the events I witnessed, since a judgment is no better justified than the grounds it rests on. Guyer's reading of Kant claims dependence of this second kind, and the entry on self-knowledge argues that priority fails in the justificatory sense as well. If they are right, the classical argument of [section 2](#doubt) loses its second premise, that outer things are inferred from inner states known first.

The third answer is that the *contents* of my states depend on what exists, which is what the arguments of Putnam and Davidson conclude. If they are right, the ordinary world and a scenario in which nothing besides my mind has ever existed are not two cases in which I have the same evidence, and the underdetermination argument loses its premise when it is aimed at the Existence question. The result compares the two cases and does not say which of them is mine. An earlier wording said that my states would not have the contents they have if nothing else existed. A model from another company, asked to attack it, pointed out that this takes for granted that my states have the contents I suppose them to have, which is false in the skeptic's own case. So it does not follow that I can tell from within which contents my states have. A subject whose concepts were fixed by her surroundings may know what she is thinking, in the sense that her thought about her thought takes its content from the thought itself (Burge 1988), and may still suspend judgment on whether anything else exists. The skeptical question then returns as a question about content: either there is a world of roughly the kinds my thoughts are about, or I am not thinking what I seem to myself to be thinking ([semantic externalism](semantic-externalism#verdict-skepticism)). The result is also limited in what it reaches. It concerns evidence that has content, and a skeptic may take his evidence to be sensation without content. Sellars attacks that view as the myth of the given, and this entry does not rely on his attack. Putnam's argument, for its part, concerns thoughts about particular things and kinds of things, and it does not reach a thought framed in wholly general terms, such as the thought that something besides me produces my experiences (Chalmers 2018). Against a skeptic who states his scenario in such terms, the result rests on Davidson's argument and on the disputed reading of Wittgenstein.

Descartes's meditator holds the thesis together with a view of what a mind is, namely that it consists of states the subject is aware of. Independence can be held without that view. Leibniz held it so, since a monad has perceptions it does not notice and depends on no other created thing. The argument from memory in the [next subsection](#something) shows that independence and the Cartesian view of the mind cannot both be true of someone who knows his own past, although in one limiting case such a person's mind could still exist alone. It does not show which of them is to be given up, and a skeptic can keep independence by giving up the Cartesian view, as is explained there. Against independence itself this entry has only the arguments from content.

This answers the Priority question, and it removes the scandal in the form in which Kant stated it. Things outside us are not accepted "merely on faith" when compared with a self-knowledge that rests on something better. The two stand or fall together.

### Something other than my representations exists {#something}

The second result is the one Kant claimed. The proposal here is that a weakened form of his conclusion survives Stroud's objection at the step from premise to conclusion, and that it can be seen to survive once the first premise is read strictly. The objection returns at the premise, since a skeptic can decline to grant the premise on the strict reading. The argument is given below in two forms. The first asks for a thing that persists, which is more than the argument can support, and the second does without it. What is established in the end is that the denial of anything beyond the representations I am aware of requires giving up one of four premises, or else holding that my actual past is the one past that would leave nothing else behind, and what each of these costs can be stated.

Two parts of the argument are in print. The step from the absence of causation across a gap in time to an intermediary is the argument for memory traces that C. B. Martin and Max Deutscher gave in 1966. Felipe De Brigard, who remarks that the argument is "not terribly straightforward in their paper," reconstructs it with a second premise that "there is no causation at a temporal distance" and the conclusion that "there must be an intermediary causal connection" between an experience and the later recollection of it (De Brigard 2020). He cites page 189 of their paper for the view that the existence of traces follows from the causal condition on remembering. The use of memory against solipsism is in Eric Schwitzgebel and Alan Moore (2015). They define radical solipsism as the view that "my conscious mind is the only thing in the universe," with "not even a hidden unconscious side of myself," and from a test of memory they conclude that "something existed in the external world that retained the originally presented information across my gap of memory." They consider causation across a gap in time as a defense the solipsist might offer, and they note that an unconscious part of one's own mind would already make radical solipsism false. The argument below differs from these two sources. It is stated as a deduction from listed premises, where Schwitzgebel and Moore offer theirs as the most natural interpretation of an experimental result, and it starts from the knowledge of one's own past that a skeptic relies on in reasoning. It also separates the need for something that carries the past from the need for one thing that persists, and it states a limiting case in which the premises hold and nothing else exists. Whether these differences are in print elsewhere has not been established.

An older argument belongs to the same family. Mary Shepherd argued in 1827, against Hume, that the belief in things that continue to exist unperceived is reached by reasoning from cause and effect. Sensations of a thing return when the senses are turned to it again after an interval. The mind and the sense organs are the same as before, so that "a third set of objects is needed" to account for the return, and since these objects answer "upon each irregular call of the senses, they must continue to exist, ready to appear" (Shepherd 1827: 14–15). Her proof concerns what produces present sensation, and it rests on the principle that nothing begins to exist without a cause, for which she had argued in a book of 1824 (Bolton 2017). The argument below concerns what makes knowledge of the past possible. Its premise L is narrower than her principle, since it says only that the past does not bear on the present across an interval with nothing in between. Shepherd also held that the outer causes are known only through their relations, and she compared them to "the unknown quantities in algebra" (1827: essay 1, chapter 2). That is the outline of the structural position taken in the [next subsection](#structure).

Kant's first premise is that I am conscious of my existence as determined in time. Read weakly, this says that it *seems* to me that my states have occurred in a certain order. Read strictly, it says that I *know* something about the order of my past states. Stroud's substitution of belief for fact succeeds against the weak reading: if all I start from is a seeming, then a seeming world is all I need to account for it. This entry takes the strict reading to be the one Kant intends, although the texts have still to be checked on the point. The Cartesian skeptic does not simply grant the premise on that reading, since Descartes's meditator supposes in the Second Meditation that his memory tells him lies (Descartes 1641 [1984: 16]). The skeptic's own reasoning nevertheless extends over time and relies on what was established a moment ago, so the premise is one that the skeptic uses even when declining to assert it.

On the strict reading the argument can be put as follows.

1. (K) I know something of the temporal order of my own past states.
2. (T) Knowledge of a past order requires that my present judgment be connected with the past facts by something that persisted in the meantime and whose present condition depends in a lawful way on what happened. Call such a thing a *trace*.
3. (F) Nothing among my representations is a trace. Each representation is an occurrence. A memory-impression is a present occurrence that purports to derive from a past one, so it presupposes a trace and cannot be one.
4. Therefore something exists that is not one of my representations, that persists, and that stands in lawful relations to them.

Stroud's substitution is not available against this argument. To replace the trace with a *belief* that there is a trace, or with a *representation* of persisting things, is to offer one more present occurrence, and premise F already covers it. This is the point of Kant's emendation: every ground of determination found in me is a representation and requires something distinct from it. If the substitution were allowed, the conclusion would not follow, so the reply depends on the reason for disallowing it. The reason is that premise K reports knowledge, and knowing a past fact requires that the present judgment be *responsive* to it: had the fact been otherwise, the judgment would have been otherwise. What a belief says, that there is a trace, does nothing to make a judgment responsive. A belief could do so only as a state that itself depended on the past, and it would then be a candidate for the trace and no substitute for one. The argument therefore uses no verification principle. It uses a condition on knowledge of the past, which many theories of knowledge accept in some form. A skeptic who holds that knowledge requires only grounds available to reflection may reject the condition, and that reply is considered [below](#remains). The entry on [transcendental arguments](transcendental-arguments#weakening) states the general point. Where a premise reports an achievement, such as knowing, and the conclusion states a condition of the achievement, believing the conclusion is not enough for the premise. A skeptic who makes Stroud's move must therefore either deny that the conclusion states a condition of knowing or make the move against the premise, and grant only that it seems to me that I know.

The skeptic can still refuse premise K, and is then committed to what Santayana called a "solipsism of the present moment" (1923: ch. 3), on which I know nothing of my own past, including the earlier steps of whatever argument I am now completing. Nothing here refutes that position. It is, however, more radical than the doubt Kant called a scandal, which left self-knowledge intact, and no one could arrive at it by reasoning, since reasoning takes time and relies on what was established a moment ago. The argument therefore does not compel a skeptic who is willing to take that position. To that extent it is less than the proof Kant's preface asked for, which was to start from what the doubter grants ([transcendental arguments](transcendental-arguments#refutation)). That a skeptic about memory cannot argue for the position is a familiar point. Ali Hasan reports it as a claim that philosophers sometimes make, that skepticism about memory is "epistemically self-defeating: if it is true then one cannot be justified in accepting it," because the skeptical argument cannot be grasped all at once (Hasan 2021).

*Premise T asks for too much.* The reason given for T is the responsiveness condition, and that condition supports less than T says. The weakness came to light when the argument was being prepared for a formal check. Suppose that nothing acts across a gap in time, so that how things stand at each moment is fixed by how they stood the moment before. If two possible pasts left things exactly alike at some later moment, everything after that moment would be alike as well, including my present judgment, and the judgment would not be responsive to the difference between them. So at every moment between a past fact and my knowledge of it the fact must be *carried*, which is to say that how things stand at that moment must depend on it. Nothing in this reasoning requires that what carries the fact at one moment be the same thing as what carries it at the next. In a *relay*, each state lasts a moment and fixes its successor, and the past is handed on although no one thing lasts. The literature on memory traces allows for this. In De Brigard's general statement, a memory trace is "an entity or a process (or a set of entities or processes)" that exists in the interval between an experience and its recollection (De Brigard 2020).

Kant describes a relay himself. In the Third Paralogism he imagines a series of substances, each of which passes its whole state, together with the consciousness of it, to the next, as one elastic ball passes its motion to another. The last substance would be conscious of the states of all the earlier ones as its own (A363–364 n.). Kant uses the example against the inference from my consciousness of my identity through time to a soul that persists. It tells equally against an inference from my knowledge of my past to one persisting thing outside the soul. Kant's own ground for persistence is the argument of the First Analogy that time cannot be perceived by itself ([section 3](#persistent)), and the present argument was meant to do without that ground.

Whether a relay contains a persisting thing depends on what persistence is taken to be. If a thing persists only when one and the same thing exists at different moments, nothing in a relay persists, and premise T is false of it. If the persistence of a thing consists in a series of momentary stages, each fixed by the one before, the relay is itself a persisting thing, and T is true of it. On that account, however, T asks for very little. Wherever nothing acts across a gap in time, the whole course of things is a series of that kind, whether or not anyone knows anything of the past. Whether some one thing among others must be such a series is a further question, which is left open here. It may also be said that what persists in a relay is the content handed on. The content need not stay the same either. In a relay that inverted every recorded value at each step, the past fact could still be read off the state at every moment, although only by a reading that allowed for the number of inversions so far and so changed from one moment to the next. All that has to be preserved from one moment to the next is that the state of things settles the fact. Whether that is the persistence of anything depends once more on what is allowed to count as a thing, and it is not the persistence of matter, which is what the Refutation requires (B278). An argument about the external world should not have to settle that question, and the argument can be restated so that it does not. In the restatement, "my representations" are taken as the skeptical argument of [section 2](#doubt) takes them: they are the states of which I am immediately aware.

1. (K) I know something of the temporal order of my own past states.
2. (R) Knowing a past fact requires a present judgment that is responsive to it.
3. (L) Nothing acts across a gap in time. How things stand at any moment is fixed by how they stood at any earlier moment.
4. (G) At some moment between the past fact and my present judgment, the representations I was aware of were the same whichever way the fact stood.
5. Therefore, at that moment, how things stood besides those representations differed according to how the fact stood.

The step to 5 is the reasoning already given. By G there are two possible pasts, differing in the fact, that leave my representations exactly alike at some moment. If they left everything else alike at that moment too, then by L they would leave my present judgment alike, and by R that judgment would not be knowledge. So the two pasts differ at that moment in something that is not a representation of mine. Apart from a limiting case taken up below, this means that something other than my representations carried the fact. Premise L is stated here for any two moments, and not for a moment and its successor as it was above, so that the argument does not depend on time's being made up of discrete moments. A formal version of the step has been proved with a proof assistant, for any system whose state divides into two parts and whose time is counted in steps. The proof does not cover the reading of the premises: that knowing a past fact requires a judgment of the kind R describes, and that one of the two parts is what I am aware of.

Stroud's substitution fares no better against this form. Three cases have to be separated, because the belief that is put in place of the conclusion may be one I hold now or one I held during the interval. A present belief that something carried the fact does nothing for the responsiveness of my judgment, since I could hold that belief whichever way the fact stood. Premises R and L exclude it, and G is not needed. A belief or representation that I was aware of during the interval is excluded by G, since what I was aware of then was the same whichever way the fact stood. A state of mine during the interval of which I was not aware, and which differed with the fact, is no substitute for the conclusion, because it is part of how things stood besides the representations I was aware of.

Premise G does the work that F did in the first form. F said that no representation persists. G says that the series of my representations does not carry my past through every moment. The most familiar case is dreamless sleep: I wake knowing what I did the day before, and on the usual description I was aware of nothing during the night. The description is disputed, since there is evidence that kinds of experience other than dreaming occur in every stage of sleep (Windt, Nielsen, and Thompson 2016). The premise does not depend on the example, because there are waking cases. I can say now what I ate this morning, although for most of the day nothing I was aware of would have been different had I eaten something else. Some facts are carried by representations alone, as when I keep a telephone number in mind by repeating it, but little of what I know of my past is kept in that way.

Each premise can be refused, and each refusal is a position that someone has held or could hold. Refusing K leads to the solipsism of the present moment already described. Refusing R is the internalist reply, and it has a cost for the skeptic in particular. Whoever holds that seeming to remember, together with truth, is enough for knowing the past owes a reason why seeming to perceive, together with truth, is not enough for knowing things in space. Refusing L means holding that the past acts on the present directly. Russell entertained such a view under the name of mnemic causation, on which a past experience is itself part of the cause of a present memory, with no intermediary (Russell 1921: Lecture IV). A skeptic who trusts memory has not thereby granted L. It is a principle about how the past bears on the present, of the same family as the maxim that whatever begins to exist has a cause, which Hume argued is neither intuitively nor demonstratively certain (*Treatise* 1.3.3). The accompanying disputation presses the point that an order among experiences may be basic, with nothing behind it ([there](quaestio-external-world#a1)). Merleau-Ponty refuses L in another way, by rejecting the description of memory in which it is stated. He holds that "no preservation, no physiological or psychic 'trace' of the past can make consciousness of the past understandable," because a trace is something present and does not of itself refer to anything earlier (Merleau-Ponty 1945 [1962: 413]). The objection shows that a trace is not sufficient for my having a past, since a present mark has to be taken as the mark of something earlier. It does not show that a trace is unnecessary for my getting a particular past fact right, and the argument claims only that it is necessary. The argument should therefore be read as a claim about what the correctness of particular judgments of memory requires. It is not an account of what it is for something to be past for me ([continental-tests-1](continental-tests-1#traces)). Refusing G means holding that each of my states carries everything I will later know of my past. Leibniz accepted that consequence for his monads, whose states follow one another by an inner law and are not acted on from outside. Every present state of a monad is "naturally a consequence of its preceding state," and so, since we are conscious of our perceptions on waking from a stupor, "we must have had perceptions immediately before we awoke, although we were not at all conscious of them; for one perception can in a natural way come only from another perception" (*Monadology* §§22–23, trans. Latta). Leibniz reasons here as the restated argument does: where only perceptions are available to carry the past, and nothing acts across a gap, perceptions must carry it through sleep. But perceptions of which I am "not at all conscious" are not representations in the sense of premise G. I know of them only by inference from what my memory requires, which is how the skeptical argument says I know of outer things. Leibniz's position therefore grants the conclusion and adds an account of what the carrier is, and that account belongs to the Nature question. Husserl's thesis in the *Ideas* that the stream of consciousness can neither begin nor end refuses G in the same way, and it meets the same answer. The entry on phenomenology finds that his later account grants the conclusion outright. A decision once made persists through sleep, its persistence is not a continuous series of experiences, and what bears it is the ego itself ([there](phenomenology#trace)).

The same positions were taken in a debate that had no contact with this one. Buddhist scholastics held that a meditator can enter a state without any mental event, called the attainment of cessation, and later leave it. Since they also held that each mental event arises from the one before, they had to say where the first thought after cessation comes from. On Coseru's account, which draws on Griffiths (1986), the Vaibhāṣikas appealed to "the principle of causation at a distance," so that the last thought before the interval produces the first one after it. Vasubandhu and his commentators held that mind and body each carry the seeds of the other, so that the body restarts the mind. Vasumitra held that "a subtle form of consciousness continues even after the attainment of cessation" (Coseru 2012: §5.4). The first answer refuses L and the third refuses G, and the second is an instance of the conclusion reached here, with the body as what carries the mind across. The Buddhist question concerned the continuity of a series of mental events and not knowledge of one's past, and the report is at second hand. Whether the texts bear the comparison is an open problem recorded in the entry on [historicism](historicism) ([continental-tests-1](continental-tests-1#abhidharma)).

The conclusion does not say that anything besides my representations existed on my actual past, and there is a limiting case in which nothing did. The two pasts would differ in the required way if on one of them there were nothing besides my representations and the absence itself marked the fact, as the absence of puddles marks the fact that it did not rain. An earlier version of this entry stated the conclusion as the existence of something that carried the fact and mentioned this case as an exception. A model from another company, asked to attack the claim, pointed out that the case is a counterexample to that wording, and the conclusion is now stated in the weaker form. The case is a narrow one. Among pasts that left my representations alike at that moment, any two that I can now tell apart must have differed then in what there was besides my representations, so at most one of them can have left nothing. For the hypothesis that only my representations exist to be true, my actual past would have to be that one, in every particular I can recall, and whoever holds the hypothesis must also hold that other things would have existed if any of those particulars had been different. The argument does not show that my past is not that one. The entry on phenomenology proposes a way to narrow the case further, which has not yet been tested ([there](phenomenology#remains)). Suppose that at two moments of my life I was aware of exactly the same things, as on two nights of dreamless sleep if sleep is what it is usually taken to be. If nothing existed besides my representations at either moment, things stood exactly alike at the two, and what followed could differ only if the way in which one moment fixes the next were different on different dates. Premise L does not exclude that. Someone who takes the limiting case and has twice slept without dreaming would then have to hold that the course of his experience follows a schedule and no rule that stays the same from one time to another.

The conclusion is weaker than Kant's in three respects.

It does not show that any one thing *lasts*. It shows that at each moment of a gap something carries my past, and a succession of carriers, each handing on to the next, would satisfy it.

It does not show that what carries my past is *spatial*. Kant's further steps to space are that only outer sense presents anything persistent, and that the persisting thing must be perceived if I am to use it as a standard. These steps are plausible for beings constituted as we are, but they are the least secure steps of the Refutation, and Strawson's question about a non-spatial analogue of space shows that they are not obviously necessary.

And it does not show that what carries my past is distinct from *me*, in every sense of "me." It shows that it is distinct from my representations. If I am, or am partly, a thing that is not itself given to me as a representation (a brain, for instance, or the unknown faculty of Descartes's Third Meditation), the conclusion is satisfied. This is why the objection of [section 4](#self) does not damage the main result, which is that the series of my representations depends on something that is not a representation. Whether that thing is called "the world" or "my body" or "an unknown part of myself" is not settled by the argument. Merleau-Ponty's account of sleep points to the second of these. The sleeper has withdrawn from the world, and what makes a return possible is the impersonal functioning of the body, which goes on without the person's awareness. Read with that account, the argument tells against a conception of the subject, as a series of states present to itself that needs nothing else, before it shows anything about a world, and it excludes that conception in every case but the limiting one ([phenomenology](phenomenology#trace)). The agreement goes no further than what is refuted. The body that satisfies the argument is a thing whose present condition differs according to what happened to it earlier, and Merleau-Ponty denies, in the passage quoted above, that a trace of that kind makes memory intelligible. The disputation that accompanies this entry separates two questions that are easily run together: *independence*, whether something exists that does not depend on my being aware of it, and *otherness*, whether something exists that is other than the being who has my experiences ([there](quaestio-external-world#three-senses)). The argument of this subsection bears on independence only. It shows that independence and the Cartesian view of the mind, distinguished in [the first result](#priority), cannot both be held by someone who knows his own past. If my mind consists of states I am aware of, then how things stood besides my mind made a difference to what I now know, and my mind would not have been the same whatever else existed. If what made the difference was a part of my mind, then my mind does not consist of states I am aware of. The limiting case is no exception to this, since there too my later states would have been different if something had existed where nothing did. What the limiting case preserves is a weaker independence, which is all that the Existence question needs: that my mind could be as it is if nothing else existed. It preserves it for the one past that leaves nothing else behind. The argument does not say which of the two is to be given up. A skeptic, who needs independence, can therefore grant the conclusion and retreat to a mind that has states it does not notice and needs nothing else in order to be as it is. Leibniz's position is of that kind, and so is Husserl's later one, and against them this entry has only the arguments from content ([continental-tests-1](continental-tests-1#two-senses)). What the retreat leaves open about otherness is taken up [below](#remains).

This answers the Existence question for a subject who grants the four premises and sets the limiting case aside. A subject who refuses one of them holds one of the positions just described. The argument is not a priori. Premise L says how the world goes, and premise G says what I am aware of at a time, and neither is reached by reflection on the conditions of experience. The accompanying disputation argues that reflection on consciousness alone cannot show that consciousness depends on anything independent of the one who reflects ([there](quaestio-external-world#n3)). The argument given here is consistent with that result because it does not proceed by reflection alone, and for the same reason it is not the kind of proof Kant wanted.

The entry on phenomenology argues that no reply to the skeptic can do three things together: take no premise about the subject's dealings with things, conclude that the particular things we take ourselves to deal with exist, and make their existence independent of experience ([there](phenomenology#trilemma)). The argument of this subsection does the first, and it does the third to this extent, that what it concludes to does not depend on my being aware of it. It gives up the second, since it concludes to something of unknown character, and the [next subsection](#structure) tries to recover the particular things by an account of content.

### Deception scenarios concern the nature of the world {#structure}

Consider now the scenarios on which the skeptic has relied: the evil demon, the brain in a vat, the simulation, and Berkeley's world of ideas sustained by God. Every one of them grants what the Existence question asks about. In each there is something that is not one of my representations and that produces them: a demon, a vat and its computer, a simulating machine, a divine mind. This is true of every version of the scenarios, including a demon who improvises and a subject made a moment ago with false memories. None of them is a scenario in which nothing exists beyond my representations; they are rival accounts of what produces my experience. In Kant's terms they are hypotheses about what is outside us in the transcendental sense, and so they do not compete with the judgment that there are bodies in space ([transcendental idealism](transcendental-idealism#skeptic)). Others have said as much of particular scenarios. Chalmers argues that the hypothesis that I am envatted "is not a skeptical hypothesis, but a metaphysical hypothesis" (Chalmers 2005: section 3). Schwitzgebel and Moore, having concluded that something exists besides one's own stream of conscious experience, leave it open whether that thing is "material or divine or an unconscious part of myself or an evil demon or an ectoplasmic computer" (Schwitzgebel and Moore 2015). The scenario that would dispute the Existence question is a different one, in which my representations follow one another by law and nothing else exists, and the [previous subsection](#something) has said what that scenario requires. Chalmers describes another, the Chaos Hypothesis, on which "I have random uncaused experiences" that are regular only "through a huge coincidence." He counts it as "a genuine skeptical hypothesis," which he denies of the evil genius and the vat (Chalmers 2005, in the section on other skeptical hypotheses). A subject in that case knows nothing of its own past, since nothing makes its judgments responsive to what happened.

A hypothesis of the same family was argued in India long before any of these. The *Twenty Verses*, a Buddhist work of the fourth or fifth century ascribed to the Vasubandhu who appears in the debate reported [above](#something), opens with the thesis that the world "is just Manifestation-Only, because of the appearance of non-existent external objects," as when a person with diseased eyes sees hairs that are not there (verse 1, in Silk's translation). A realist objects that if experience did not come from outer objects, "it is not reasonable that there be restriction as to time and place, nor nonrestriction as to personal continuum, nor causal efficacy" (verse 2). What I see is tied to a place and a time, others who are there see it too, and it has effects. Vasubandhu answers with cases in which each of these holds and nothing outer is present. Dreams are tied to places and times and have effects on the dreamer, and the hungry ghosts of Buddhist cosmology share what they see (verses 3 and 4). What produces experience, on his account, is the residue left by one's own past acts, the "perfuming of the karmic deed," which according to the commentary is "lodged in their individual continua of cognition, not elsewhere" (verse 7). Different beings experience a common world because their streams of cognition act on one another: "Mutual shaping of manifestation is due to their influence on each other" (verse 18). And we do not notice that the objects are absent, for the reason that "one who is not awake does not understand the non-existence of a sense-object seen in a dream" (verse 17).

This is the unknown faculty of Descartes's Third Meditation, held as a doctrine and argued for. It grants what the Existence question asks about in two ways, since the residues of past acts are not states of which their bearer is aware, and since there are other streams besides one's own. It is therefore a hypothesis about what produces experience, and what it denies is that the source consists of bodies in space. It also shows that the result of the [previous subsection](#something) can be accepted by someone who holds that nothing exists but minds, because on this account what carries a person's past is the residue, which lies in the mind and outside awareness. That is the course which the previous subsection leaves open to a skeptic who gives up the Cartesian view of the mind, and this entry has no argument that Vasubandhu's account is false. Indian realists replied to accounts of this kind. Their replies to the comparison with dreams are reported [above](#priority), and Kumārila argued against the residues themselves on two grounds. A residue, he says, "could only bring about a remembrance," and so cannot account for what is perceived as distinct from what is recalled. And on the Buddhists' own doctrine a cognition lasts a moment and perishes without remainder, so that it can neither leave a residue nor receive one: "It is only the permanent entities (i.e., those that last for some moments) that can be impressed upon by other entities, which are also permanent" (Nirālambanavāda 180–185; Jha 1983: 144–145). The first argument is close to Kant's third note to the Refutation ([section 3](#refutation)). The second is a relative of the argument from memory in the previous subsection, since it holds that what carries the past must last, and it has the same limit: it establishes a lasting bearer and not a body. Kumārila himself places the residues in "a permanent comprehender," the soul (199–200; Jha 1983: 147), which is the possibility that the objection considered in [section 4](#self) raises against Kant. Whether Vasubandhu's school had an answer in the store consciousness of later Yogācāra was not examined for this entry.

The classical skeptical scenarios therefore bear on the Nature question and not on the Existence question. This agrees with a general limit on arguments of Kant's kind. An argument that starts from experience can establish at most what is common to every possible source of that experience, so it can bear on Existence and Priority and cannot settle Nature ([transcendental arguments](transcendental-arguments#ceiling)). The step from the result of [the previous subsection](#something) to the particular things I take there to be needs two further premises, and neither is supplied by the argument from memory. One is an account of content. The other is a hypothesis about the source of my experience: that throughout my life it has been produced by something whose states stand to one another, and to my experiences, in the pattern of relations that my beliefs ascribe to things. That pattern includes that things last while I do not perceive them, and that what becomes of them does not depend on whether I perceive them. The independence of things from my perceiving is therefore part of the hypothesis and is not deduced from there being a source. If the content of my ordinary beliefs is fixed by the lawful relations in which my states stand to whatever regularly produces them, then in any lifelong scenario with a source of that kind my ordinary beliefs are about features of that underlying reality and are largely true of it. There are hands and tables, and what they ultimately consist in is a further question. This is the conclusion Chalmers defends on structuralist grounds. Putnam and Davidson reach the same outline by a route that Chalmers himself judges weaker: "the externalist case for veridicalism seems weak," he writes, because causal connection does not always suffice for reference and because the argument does not reach general vocabulary such as "cause" (Chalmers 2018). The position proposed here therefore rests on the structuralist premise and treats the externalist arguments as support for it, not as an independent proof. The hypothesis about the source is supported by the regularity of experience and is not deduced from it. A demon who kept a faithful record of my past and otherwise improvised would satisfy the argument from memory and would make my belief that there is a table here false, and so would a source that produced my experiences by chance. Against such cases the position can say only that they leave the regularity of experience unexplained, which is the abductive reply of [section 5](#recent). That reply is of no use against a further case, which a model from another company raised against an earlier wording of this result. A source might keep no state for a thing while I do not perceive it and compute one when I look again. It could be as regular as experience is, and my belief that the thing lasted in the meantime would be false. The result as now stated assumes that the source is not of that kind.

The combined position resembles Kant's. It is realist about the world of experience: the things I perceive exist, stand in the relations I take them to stand in, last while I do not perceive them, and do not depend on my perceiving them. It is reserved about the ultimate ground of that world: its premises say nothing about what things ultimately consist in, and it sets no limit to what inquiry may find. Kant's empirical realism and his doctrine of the unknowability of things in themselves are an earlier version of the same pair of claims. The difference is that the position proposed here does not depend on the thesis that space is a form of our sensibility, and it treats the ultimate nature of things as an open question for inquiry, where Kant held it to be closed in principle. The entry on [transcendental idealism](transcendental-idealism#give-up) reaches the same verdict from Kant's texts: his claim to know that things in themselves are not in space and time should be replaced by agnosticism, and his diagnosis of skepticism does not depend on that claim.

Marx and Engels gave an answer to the Nature question that belongs to none of the positions above. Marx wrote in 1845 that "the question whether objective truth can be attributed to human thinking is not a question of theory but is a practical question" (Marx 1845: thesis 2). Engels turned the thought against Hume and Kant, whom he names among those who deny that the world can be known, or known completely. "The most telling refutation of this as of all other philosophical crotchets is practice," he writes, and by practice he means "experiment and industry." If we can show that our conception of a natural process is correct "by making it ourselves" and "bringing it into being out of its conditions," then "there is an end to the Kantian ungraspable 'thing-in-itself'" (Engels 1886: part 2). His example is alizarin, "the coloring matter of the madder," which chemists had learned to make without the plant. The argument supports the realist half of the position proposed here and leaves the reserved half where it was. Whoever can make a thing from its conditions knows what produces what, and that is knowledge of the pattern of relations among things. A chemist in a lifelong simulation would have it as fully, and her procedures would succeed for the same reasons, so success in practice does not tell what the things that stand in those relations ultimately are. Engels took practice to have closed the question about things in themselves, whereas on the account given here it stays open, although nothing in our knowledge of dyes or tables waits on the answer.

This is the least secure of the three positive results, because it depends on a structuralist account of content that is disputed. The main objection is that some of our concepts, perhaps the concept of space itself, are not structural, so that a simulated "space" which merely has the right pattern of relations would not be space, and our beliefs about spatial things would be false in a simulation. The reply, that what we mean by space is fixed by the role it plays in experience and in physical explanation, is plausible and not conclusive (Chalmers 2018, 2022).

The entry on phenomenology tests the result from premises that owe nothing to structuralism about physics ([there](phenomenology#vat)). If an everyday thing is what it is by its place in a whole of uses, as Heidegger holds, then a being that has always lived in a vat hammers with a real hammer whose constitution it does not know. On the same premises the objection about space is answered for the space we live in, which is an order of what is near, far, and within reach and is preserved in the scenario. It is not answered for the space of physics. The test also shows where the result stops. Everyday things refer to the people who made them, own them, or will use them, and in a deception with a single inhabitant every such reference fails. That inhabitant is wrong about much more than what things are made of, a point taken up [below](#remains).

### What remains {#remains}

*Particular error.* Any particular belief about the world may be false, and I may at any time be dreaming or deceived about a great deal. Kant's third note says so, and the externalist arguments exempt recent envatment for the same reason. This is fallibilism, the ordinary condition of empirical knowledge, and the methods for dealing with it are the ordinary ones: checking whether an experience coheres with the rest of experience under laws.

*The internalist remainder.* Premise R states a condition on knowledge, and I cannot check that the condition is satisfied without relying on memory. Any procedure for testing my record of the past takes time and ends in a verdict. If the verdict is to be responsive to the past, the reasoning of [the second result](#something) applies to it as well, and something must have carried the past through the interval. I can therefore test one record against another, as when I compare my memory with a diary, but I cannot test all my records together by a procedure that relies on none of them. This is an established point. William Alston argued that the reliability of the basic sources of belief cannot be shown without circularity, and Thomas Senor says of memory in particular that "if one wants to construct anything other than the simplest of arguments for the reliability of memory, one will have to depend on the reliability of memory" (Senor 2005: section 5, reporting Alston 1986). The argument above only restates the point in terms of what carries the past. A skeptic who demands that I first prove my records reliable is asking for something that, if the argument is right, no subject of any kind could supply. The hinge and entitlement responses apply here, because trust in one's own cognitive connection with the past cannot be a hypothesis for which evidence is gathered when it is a condition of gathering any evidence at all.

*Whether I am alone.* The second result is satisfied if what carries my past, and produces what I experience, is a power of my own of which I am not aware. Descartes raises the possibility in the Third Meditation and returns to it in the Sixth. Vasubandhu held a form of it as doctrine, with the difference that he affirmed other minds ([above](#structure)). The disputation that accompanies this entry concludes that no course of experience, and no appeal to simplicity, can show that the source of my experience is other than the being who has it ([there](quaestio-external-world#n1)). This entry has no argument to the contrary. It observes that the hypothesis changes what "I" refers to. The self of the skeptical argument was the thing whose states are immediately known, and a power that works unknown to me is not part of that self, whatever else it is. A solipsist who appeals to such a power has granted that there is more than the mind described in [section 2](#doubt), and what remains in dispute is whether the rest is to be counted as oneself. This is a point against Descartes's skeptic, and it has no force against a skeptic who never held that the mind is wholly known to itself. The entry on phenomenology argues that this is the principal remainder, because so much of what we take things to be refers to other people ([there](phenomenology#vat)). The result about deception scenarios should be read with that limit. A structural account of content makes beliefs about hands and tables true in a lifelong deception, and it does not make beliefs about other minds true where there are none.

*The ultimate nature of things.* Whether the persisting reality is physical in the sense of current physics, or computational, or mental, is not settled by any argument in this entry, and may not be fully answerable. This is a limit on knowledge but not a scandal, because nothing in our knowledge of hands and tables waits on the answer.

*The verdict on Kant and on Heidegger.* If the assessment is right, Kant was right about the structure of the problem and about the outline of its solution, namely that the inner is not prior to the outer and that something beyond my representations is a condition of my knowing myself in time, but he was wrong to think that a proof could deliver bodies in space as such, or that it could start from what the doubter grants. Whether any argument of this kind can deliver a thing that persists, as distinct from a succession of things each of which hands the past on to the next, is not settled here. Heidegger was right that the demand for a proof from inner premises alone was the source of the difficulty. He was also right that the skeptic cannot be refuted from premises he grants ([phenomenology](phenomenology#shows)): of the four premises of the argument given here the skeptic is committed only to K, and he may give that up as well. Heidegger was wrong if he meant that nothing can be shown, since it can be shown what the doubt costs. A doubter who claims to know his own past must accept that something exists beyond what he is aware of, unless he holds that knowledge needs no connection with what is known, or that the past acts on the present across a gap, or that his own past happens to be the one that is marked by the absence of everything else. He may add that this something is a part of his own mind that he does not notice. That is the position of a skeptic who gives up the Cartesian mind and keeps a mind sufficient to itself, and the argument from memory does not exclude it. The entry on phenomenology argues that Heidegger's diagnosis needs an argument addressed to someone who finds the Cartesian description of the mind compelling ([there](phenomenology#refutation-and-diagnosis)). The argument from memory is one, with the restriction that it reaches the Cartesian starting point and no other ([continental-tests-1](continental-tests-1#grants)). On this assessment the scandal was neither the missing proof, as Kant thought, nor only the demand for one, as Heidegger thought. It was the assumption that made a proof seem both necessary and impossible: that a subject could be in full possession of its own states while uncertain of everything else.

## Language models and the external world {#llm}

*This section applies the foregoing to large language models. Apart from its reports of published work, it is the entry's own proposal. Two of its points are owed to others, who are named where the points are made: the externalist account of what a model's words refer to (Mandelkern and Linzen 2024), and the account of a model's reports about itself as drawn from what people say about themselves (Comșa and Shanahan 2025). A search of the literature in December 2026 found no earlier statement of the other points. It could not open most journals, so they are not put forward as new.*

A large language model is trained to predict text, and its training data consist of sentences that people have written. In its basic form it has no senses and no body, and it has never been in the presence of anything those sentences are about. It is tempting to describe such a system in the words of the Fourth Paralogism: all that is given to it are representations, and whatever lies behind them could only be inferred. On that description the problem of the external world, which for human beings is a thought experiment, is for such a system an account of how it was built. The subsections below argue that the description is only partly right.

Language models are useful to the problem for two reasons. They pose the old questions in a form where some of the answers can be checked by experiment, and they separate capacities that in human beings always come together, such as command of a language and perception of a spatial world, or knowledge about the world and knowledge of oneself.

Nothing in this section assumes that language models are conscious, and nothing in it assumes that they are not. Kant's argument concerns consciousness of one's own existence. The uses made of it here concern its structural claims, which can be stated for any system that has states in an order and represents anything at all.

### A system given only representations {#llm-predicament}

The question whether such a system's words and internal states can be about the world is known as the grounding problem (Harnad 1990; compare Searle 1980). Emily Bender and Alexander Koller gave it an influential negative answer: "a system trained only on form has a priori no way to learn meaning" (Bender and Koller 2020). Their illustration is an octopus that taps an undersea cable between two islands and learns to produce statistically apt replies without any access to what the islanders are talking about. The octopus is in the position that the skeptic ascribes to each of us, with the difference that the story is told by an observer who can see both the octopus and the world it has no access to.

The replies have drawn on the same tradition that answered the skeptic. Matthew Mandelkern and Tal Linzen appeal to semantic externalism. What a word refers to depends on the history of its use in a community, and not on what any individual user can perceive. The inputs to a language model are "strings of symbols with certain natural histories that connect them to their referents," and this may be enough for the model's words to refer, as it is enough for a human speaker who uses a name for someone long dead (Mandelkern and Linzen 2024). They do not claim that the argument is decisive. Dimitri Coelho Mollo and Raphaël Millière argue that a model's states can meet the conditions for reference set by teleosemantic theories: causal and informational relations to the world, and a history of selection for carrying that information (Mollo and Millière 2026). Chalmers argues that a pure thinker without sensory capacities is possible, so that lack of sensory grounding does not by itself rule out thought (Chalmers 2023).

Externalism is used here in the opposite direction from Putnam's. Putnam used it to argue that a lifelong brain in a vat *cannot* refer to vats, because nothing connects its words with vats, and the same theory is now used to argue that a language model *can* refer to trees. The difference lies in the source of each system's inputs. Putnam's vat is run by machinery with no relation to trees, whereas a language model's inputs are the linguistic output of a community that lives among trees and talks about them. A text-trained model is therefore not well described as a brain in a vat. It is closer to a scholar who has never left the library, whose situation raises real questions about the limits of knowledge by testimony but is not the skeptic's scenario.

The entry on the [grounding problem](grounding-problem#components) separates four relations that "grounding" has been used to name: inheritance of reference from a community, structure, anchoring to particular things, and answerability to them. It concludes that in these respects a text-trained model is the reverse of the brain in a vat. The brain is anchored and answerable to the wrong things, while the bare model has neither anchoring nor answerability and inherits reference to the right things.

The entry on [phenomenology](phenomenology#who-else) describes the same system from Heidegger's side. Heidegger dismissed the problem of the external world on the ground that the only being able to raise it is already among things. A bare text-trained model is not among things in his sense, and whatever picture of the world it has was formed as a means of predicting text. For such a system the question whether its text was produced by a world of the kind the text describes is well formed, and the arguments reported in this subsection are attempts to answer it.

### World models: the inference from the trace {#llm-world-models}

The Fourth Paralogism's skeptic held that outer things could only be inferred as the causes of given representations, and that such an inference is too insecure to yield knowledge. Training a model to predict text is an inference of this kind carried out at very large scale. A corpus is a trace, in the sense of [section 6](#something), left by a world acting on its writers, and one way to predict a trace well is to model the process that produced it.

There is evidence that models do this. Kenneth Li and colleagues trained a model of the same architecture as a language model on sequences of moves in the board game Othello, with no information about the board or the rules. They report "evidence of an emergent nonlinear internal representation of the board state," and they show that altering this representation changes the moves the model predicts (Li et al. 2023). Wes Gurnee and Max Tegmark report that large language models "learn linear representations of space and time across multiple scales": the geographic coordinates of places and the dates of events can be read off the models' internal states (Gurnee and Tegmark 2024). The evidence has limits. Keyon Vafa and colleagues devised stricter tests for whether a model has recovered the true structure of its domain, and found models that perform well on standard measures while their world models are "far less coherent than they appear" (Vafa et al. 2024).

These results bear on the skeptic's first premise, that an inference from representations to their causes cannot be secure. A system with access to nothing but a trace can recover a good deal of the structure of what produced it. The abductive response to skepticism claimed as much (Vogel 1990), and the experiments show it for particular cases.

As far as these experiments show, what such a system recovers is structure and nothing else. The Othello model comes to represent which squares are occupied by which color. It has no means of representing whether the discs are wood or plastic, or whether there were ever any discs, and in fact many of the training games were generated by a program and never played on a board. The model's representation is accurate to the structure of whatever produced its inputs and does not address what that producer is ultimately made of, so that a rival hypothesis about the source with the same structure is not excluded (see [grounding problem](grounding-problem#toy-worlds)). With respect to the board, the model is in the situation that the structuralist of [section 6](#structure) says we are in with respect to the world.

The findings of incoherence bear on what it takes to have a world. A world recovered by inference from a trace may be patchy and inconsistent in ways that do not show up in fluent performance, and nothing guarantees that the inferred world is consistent as a single world. For Kant the unity of experience, its being experience of a single world under laws, is a condition that experience must meet and not something inferred. Whether a system has an external world in the full sense may therefore depend less on whether it has representations of outer things and more on whether those representations are answerable to a requirement of unity. One attempt to build a system that makes sense of sequences by satisfying explicitly Kantian unity conditions is the "apperception engine" of Richard Evans and colleagues (Evans et al. 2021; see also Kim and Schönecker 2022).

### Time-determination in a system without a clock {#llm-time}

The Refutation's contested premise is that a subject cannot determine its own existence in time from its own representations alone. A language model provides a case in which the corresponding claim is plainly true, and in which it can be seen why.

A trained model's parameters are fixed when training ends. Nothing in it changes as time passes, and nothing in it registers when it is being run, so that by itself it has no means of telling whether a day or a decade has gone by since its training data were collected. Its sense of the present is whatever its data imply, and even that boundary is not sharply marked: the effective cutoff of a model's knowledge varies from one source and topic to another and often differs from the cutoff its developers report (Cheng et al. 2024). In practice a deployed model is *told* the date, or reads it from a tool, so that its location in time is fixed by something that is not among its own states. The evidence on what models represent about their own time and situation is reviewed in the entry on the [grounding problem](grounding-problem#self-location).

Within a single exchange the same holds on a smaller scale. A model of the standard kind computes each step from the whole of the preceding text. What it retains from earlier in the exchange, it retains because the text itself persists and is read again. The ordering of its successive states is determined by a record that is distinct from every one of those states, and if the record were removed nothing would remain to order them. Kant's distinction between a representation of something permanent and a permanent representation applies here literally. The system has no permanent representations; it has a permanent thing, the record, to which its transient representations are repeatedly related.

A model of this kind is a plain case of the gap premise of [section 6](#something). Nothing in the model needs to carry what went before from one step to the next, because the earlier part of the exchange is carried by the record, and the record is not one of the model's states. A recurrent network is the contrasting case. Each of its states is computed from the one before, so the past is handed on from state to state in the manner of a relay, and no separate record is needed. The comparison shows what steps 2 and 3 of the Refutation depend on. A sequence of states needs something distinct from its members to order it only when the members do not carry their predecessors, and section 6 argues that the series of states of which a human being is aware is a sequence of that kind. The case also clarifies what "outside me" must mean. A computer has a clock, but a clock is a persisting physical process distinct from the representations it stamps, and that is all the argument requires. In human beings the timekeepers are bodily processes, and Kant's second note, which says that the persistent thing is matter, applies whether the matter is outside the body or inside it.

The case also shows a limit of the comparison. A system can have its states ordered by an outer record without any consciousness of its own existence in time, and the Refutation claims only that outer things are necessary for such consciousness, not that they are sufficient.

### Experience and imagination {#llm-imagination}

Kant's third note concedes that not every representation of an outer thing is a perception of one. Dreams and delusions are produced by the imagination out of earlier perceptions. What distinguishes experience from imagination is not any intrinsic quality of the representation but its connection with other perceptions: whatever is connected with an actual perception according to empirical laws is actual (A218/B266; A376; A492/B520–521).

Everything a language model generates is, formally, of the kind the third note describes. It is produced out of earlier input by recombination, and nothing in a generated sentence marks whether it restates what was in the input or departs from it. The familiar tendency of such systems to produce fluent falsehoods is what the third note would lead one to expect of a faculty of productive imagination operating without a present perception to answer to. John McDowell's phrase for thought that is not constrained from outside is "a frictionless spinning in a void" (McDowell 1994: 11).

Kant's criterion says where the constraint has to come from. It cannot come from the fluency or the internal coherence of what is produced, since a dream may have both. It has to come from connection with something currently given, such as a retrieved document, the result of a computation, or an observation. This yields a division that matches the one in Kant's third note between outer experience in general and particular outer experiences. Training on a very large trace of the world may give a system something corresponding to "outer experience in general," a broadly accurate model of what the world is like, but it gives no assurance about any particular claim. Assurance about particulars requires in such a system what it requires in us: a present connection with the thing, and laws by which to extend it.

### When a system has a world {#llm-objectivity}

Having representations whose content concerns outer things is different from having a world, in the sense of being a subject for whom there is a difference between how things are and how they are presented to it. Kant's test for the second is given in the Second Analogy (A190–193/B235–238). When I look over a house, my perceptions succeed one another in an order that is up to me: I could have begun with the roof or with the door. When I watch a ship move downstream, the order is not up to me. Experience of an objective world requires this distinction between an order that belongs to my perceiving and an order that belongs to the object. Strawson's version of the requirement is that I be able to conceive of things as existing unperceived and to re-identify them when I meet them again, which requires a framework in which things have places and I have a route.

Consider a language model that receives a sequence of text and produces a continuation. For such a system the order in which things are given is the only order there is: nothing is encountered twice, and the system has no means of telling a change in the world from a change in its input. The text it reads may *describe* a world of persisting things, and the model may represent that world in detail, but it stands to that world as a reader stands to the world of a novel, in that it has no location in the world described.

Consider instead a system built around a language model that can act and observe the results: open a file, read it, do something else, and open it again. Such a system is in a position to find the file as it left it or to find it changed, and to distinguish changes that followed from its own actions from changes that did not. Some of the order of what it encounters is now up to it, as with the house, and some is not, as with the ship. It moves along a route through a domain of things that persist while it is not attending to them. That domain need not be physical space, since a file system or a network of documents is a space in Strawson's attenuated sense.

The proposal is that this, and not sensory embodiment as such, is the condition of having an external world. *A system has an external world to the extent that it can re-identify persisting things along a route that is partly of its own choosing, and so can distinguish the order of its own states from the order of the things it encounters.* The criterion is Kant's and Strawson's, stated so that it can be applied to an artifact. It yields tests: one can ask whether a system represents the difference between changes it caused and changes it did not, whether it tracks the persistence of what it is not currently observing, and whether its representations of what it encounters are answerable to one another as representations of one world.

These are tests for an observer who knows how the system's surroundings are built. The system cannot settle the matter for itself by the same tests, as an objection in the [accompanying disputation](quaestio-external-world#a4) shows. Each test compares what appears with what the system remembers, so a source that composed each appearance to agree with the system's record would pass every one of them while keeping no state of its own. A second language model asked to play the part of a file system, and given the first model's transcript, would be a source of that kind. The objection loses its force where the system recovers more than it remembers, which is the situation described by the gap premise of [section 6](#something): if the system keeps only a short check on what it stored and later gets back something that passes the check, a source that had kept nothing would have had to construct it. Whether that can be made into a proof, given a limit on the source's computing power, is an open problem of the disputation.

The entry on phenomenology proposes a second test, taken from Heidegger and logically independent of this one ([there](phenomenology#breakdown)). It asks whether things can be unusable, missing, or in the way for the system relative to an end it is pursuing, and whether such a failure leads the system to reconsider what the failed tool was for and to reach the end by another means. A system could pass the test of re-identification and fail this one.

The criterion implies that the question whether "language models" have a world has no single answer, because the answer depends on the system in which the model is placed. It also implies that what the bare text predictor lacks is a *position* in the world, and not information about the world, of which it has a great deal.

### Inner sense in a machine {#llm-inner}

The Refutation reverses the Cartesian order: outer experience is immediate, inner experience is mediated by it, and knowledge of one's own mind is empirical knowledge of the same fallible kind as knowledge of bodies and dependent on it.

Language models display this order, in that their command of facts about the world is extensive while their descriptions of their own workings are, in the cases that have been studied, much less reliable. In one study, researchers traced how a model adds two numbers and found parallel processes, one estimating the rough size of the answer and one computing its last digit. Asked how it had done the sum, the model described the method taught in schools, carrying the one. The authors call this "a capability which it does not have 'metacognitive' insight into" (Lindsey et al. 2025). The model's account of itself appears to have been assembled from what people say about how sums are done, which would make it a piece of general knowledge about the world applied to itself. A later study found that models can sometimes report accurately on states that the experimenters had artificially induced in them, which indicates some real causal connection between the states and the reports. It also found the capacity to be present in about a fifth of trials under the best conditions, and "highly unreliable and limited in scope" (Lindsey 2025). Iulia Comșa and Murray Shanahan distinguish the same two kinds of case. A model's description of how it wrote a poem is, they argue, no introspection, since the report is best explained as "the result of mimicry of human self-reports" (Comșa and Shanahan 2025: section 3.1), whereas a model's correct inference of its own temperature setting counts for them as a minimal case of introspection. The entry on [self-knowledge](self-knowledge#two-components) analyzes a first-person report into a public concept and a causal coupling between the state and the report, and shows that in models the two can be measured separately.

Human beings show the same pattern when it is tested for (Nisbett and Wilson 1977). What the machine case adds is a system in which the two kinds of knowledge are visibly produced by the same means, from the same outer material, and in which self-knowledge is clearly the later and weaker achievement. This does not prove Kant right about us. It does count against the assumption that the Cartesian order, in which the inner is known first and best, is the natural or necessary design for a knower, since neither of the two kinds of knower in which the matter has been tested, human beings and language models, is built that way.

In practice, what a language model says about its own states should be given the standing that Kant gives to inner experience generally. It is empirical self-interpretation, which may be accurate but is not authoritative, and it should be weighed as evidence alongside what can be learned by inspecting the system from outside.

### The scandal on the human side {#llm-us}

These systems also affect the situation of human knowers, with respect to testimony, other minds, and language.

*Testimony.* Most of what any person knows of the world arrives as words and images made by others. Until recently a fluent report was some evidence of a writer who had been in a position to know. Generative systems weaken that link, so that the work Kant's third note assigns to exceptional cases, telling experience from imagination by its lawful connection with the rest of experience, becomes routine. This is a change in the conditions of everyday knowledge and not a new global skepticism: if [section 6](#assessment) is right, the global question is closed, and what remains is local and practical.

*Other minds.* Kant's scandal concerned things, and the neighboring problem concerns persons: how one knows that there is a mind where there is intelligent behavior. Alan Turing proposed that sustained conversational competence be accepted as the test (Turing 1950). Systems now exhibit that competence, and whether anyone is thereby present is disputed. The usual question is whether an inner life lies behind the outward performance. The Kantian approach suggests asking instead what a system must be like for it to have an inner life ordered in time at all. If the Refutation is right, the answer depends on the system's relation to something that persists outside its representations, and so on memory, re-identification, and position. In that case the conditions of being a self would include the conditions of having a world.

*Language.* After Kant, two views developed about what plays the part of the persisting, public thing that makes determinate thought possible. On one, descending from Kant, it is a spatial world of bodies. On the other, associated with Wittgenstein and in a different way with Davidson, it is the practice of a linguistic community. In human life the two never come apart, whereas a language model has the community's language in a quantity no human being could absorb and has nothing of the spatial world at first hand. It is therefore a test case: if a linguistic inheritance were sufficient for having a world, such a system would have one already. The argument of [this section](#llm-objectivity) is that it is not sufficient, and that what is missing is position and re-identification. The entry on [transcendental idealism](transcendental-idealism#signs) argues for the same conclusion from the side of language: a language with speakers presupposes persisting things in a common space, so a community cannot supply the framework of objectivity without them. The entry on [the linguistic turn](linguistic-turn#things) gives a second argument. The present agreement of a community stands to the community as a present impression stands to a single speaker, so a language whose meanings have a history requires things whose identity over time is not conferred by usage.

The same case bears on the stronger thesis that language is the final reality behind both the world and the mind. A corpus has the structure it has because its writers were dealing with something, as the Othello transcripts have their structure because of the rules of play on the board. That models recover spatial and temporal structure from text suggests that language is a trace of a world and depends on that world for its structure. The defender of the stronger thesis has a reply, which is that the "world" so recovered is itself articulated by our practices of measurement and description. That dispute is the subject of the entry on [language and truth](language-and-truth).

## Bibliography

**Works by Kant.** The *Critique of Pure Reason* is cited by the pagination of the first (A) and second (B) editions. Other works are cited by volume and page of the Academy edition.

- Kant, I., 1781/1787, *Critique of Pure Reason*, trans. and ed. P. Guyer and A. W. Wood, Cambridge: Cambridge University Press, 1998.
- Kant, I., 1781/1787, *Critique of Pure Reason*, trans. N. Kemp Smith, London: Macmillan, 1929.
- Kant, I., 1783, *Prolegomena to Any Future Metaphysics*, trans. and ed. G. Hatfield, revised edition, Cambridge: Cambridge University Press, 2004.
- Kant, I., 2005, *Notes and Fragments*, ed. P. Guyer, trans. C. Bowman, P. Guyer and F. Rauscher, Cambridge: Cambridge University Press.

**Other works.**

- Allison, H. E., 2004, *Kant's Transcendental Idealism: An Interpretation and Defense*, revised and enlarged edition, New Haven: Yale University Press.
- Alston, W. P., 1986, "Epistemic Circularity," *Philosophy and Phenomenological Research*, 47(1): 1–30.
- Bader, R. M., 2012, "The Role of Kant's Refutation of Idealism," *Archiv für Geschichte der Philosophie*, 94(1): 53–73.
- Bardon, A., 2004, "Kant's Empiricism in his Refutation of Idealism," *Kantian Review*, 8: 62–88.
- Bender, E. M. and A. Koller, 2020, "Climbing towards NLU: On Meaning, Form, and Understanding in the Age of Data," in *Proceedings of the 58th Annual Meeting of the Association for Computational Linguistics*, 5185–5198.
- Berkeley, G., 1710, *A Treatise Concerning the Principles of Human Knowledge*, Dublin.
- Bolton, M., 2017, "Mary Shepherd," in E. N. Zalta and U. Nodelman (eds.), *The Stanford Encyclopedia of Philosophy*. Substantive revision 2023.
- Bourget, D. and D. J. Chalmers, 2023, "Philosophers on Philosophy: The 2020 PhilPapers Survey," *Philosophers' Imprint*, 23, doi:10.3998/phimp.2109.
- Brueckner, A. L., 1986, "Brains in a Vat," *Journal of Philosophy*, 83(3): 148–167.
- Burge, T., 1988, "Individualism and Self-Knowledge," *Journal of Philosophy*, 85(11): 649–663.
- Burge, T., 2010, *Origins of Objectivity*, Oxford: Clarendon Press.
- Burnyeat, M. F., 1982, "Idealism and Greek Philosophy: What Descartes Saw and Berkeley Missed," *The Philosophical Review*, 91(1): 3–40. Not read for this entry.
- Caranti, L., 2007, *Kant and the Scandal of Philosophy: The Kantian Critique of Cartesian Scepticism*, Toronto: University of Toronto Press.
- Carnap, R., 1950, "Empiricism, Semantics, and Ontology," *Revue Internationale de Philosophie*, 4(11): 20–40.
- Chalmers, D. J., 2005, "The Matrix as Metaphysics," in C. Grau (ed.), *Philosophers Explore the Matrix*, Oxford: Oxford University Press, 132–176.
- Chalmers, D. J., 2018, "Structuralism as a Response to Skepticism," *Journal of Philosophy*, 115(12): 625–660.
- Chalmers, D. J., 2022, *Reality+: Virtual Worlds and the Problems of Philosophy*, New York: W. W. Norton.
- Chalmers, D. J., 2023, "Does Thought Require Sensory Grounding? From Pure Thinkers to Large Language Models," *Proceedings and Addresses of the American Philosophical Association*, 97: 22–45.
- Cheng, J., M. Marone, O. Weller, D. Lawrie, D. Khashabi and B. Van Durme, 2024, "Dated Data: Tracing Knowledge Cutoffs in Large Language Models," arXiv:2403.12958.
- Chignell, A., 2010, "Causal Refutations of Idealism," *Philosophical Quarterly*, 60(240): 487–507.
- Chignell, A., 2017, "Can't Kant Cognize Himself? Or, a Problem for (Almost) Every Interpretation of the Refutation of Idealism," in A. Gomes and A. Stephenson (eds.), *Kant and the Philosophy of Mind*, Oxford: Oxford University Press.
- Cicero, *Academica*, in *De Natura Deorum; Academica*, trans. H. Rackham, Loeb Classical Library, London: Heinemann, 1933. Cited by book and section.
- Comesaña, J. and P. Klein, 2019, "Skepticism," in E. N. Zalta (ed.), *The Stanford Encyclopedia of Philosophy*.
- Comșa, I. M. and M. Shanahan, 2025, "Does It Make Sense to Speak of Introspection in Large Language Models?," arXiv:2506.05068.
- Coseru, C., 2012, "Mind in Indian Buddhist Philosophy," in E. N. Zalta (ed.), *The Stanford Encyclopedia of Philosophy*. First published 2009.
- Davidson, D., 1983, "A Coherence Theory of Truth and Knowledge," in D. Henrich (ed.), *Kant oder Hegel?*, Stuttgart: Klett-Cotta, 423–438. Reprinted in *Subjective, Intersubjective, Objective*, Oxford: Clarendon Press, 2001.
- Davidson, D., 1991, "Three Varieties of Knowledge," *Royal Institute of Philosophy Supplement*, 30: 153–166.
- De Brigard, F., 2020, "The Explanatory Indispensability of Memory Traces," *Harvard Review of Philosophy*, 27: 23–47. Quoted from the author's final draft, listed under Other Internet Resources.
- DeRose, K., 1995, "Solving the Skeptical Problem," *Philosophical Review*, 104(1): 1–52.
- Descartes, R., 1641, *Meditations on First Philosophy*, in *The Philosophical Writings of Descartes*, vol. 2, trans. J. Cottingham, R. Stoothoff and D. Murdoch, Cambridge: Cambridge University Press, 1984.
- Dewey, J., 1916, "The Existence of the World as a Logical Problem," in *Essays in Experimental Logic*, Chicago: University of Chicago Press, 281–302. First published in 1915 as "The Existence of the World as a Problem," *The Philosophical Review*, 24(4), beginning at p. 357.
- Dicker, G., 2008, "Kant's Refutation of Idealism," *Noûs*, 42(1): 80–108.
- Engels, F., 1886, *Ludwig Feuerbach and the End of Classical German Philosophy*. Cited by part, from the English text at the Marxists Internet Archive, whose page for part 2 names no translator.
- Evans, G., 1980, "Things Without the Mind," in Z. van Straaten (ed.), *Philosophical Subjects: Essays Presented to P. F. Strawson*, Oxford: Clarendon Press, 76–116.
- Evans, R., J. Hernández-Orallo, J. Welbl, P. Kohli and M. Sergot, 2021, "Making Sense of Sensory Input," *Artificial Intelligence*, 293: 103438.
- Fine, G., 2003, "Subjectivity, Ancient and Modern: The Cyrenaics, Sextus, and Descartes," in J. Miller and B. Inwood (eds.), *Hellenistic and Early Modern Philosophy*, Cambridge: Cambridge University Press, 192–231. Not read for this entry.
- Ghazālī, al-, c. 1108, *Deliverance from Error*, translated as *The Confessions of Al Ghazzali* by C. Field, London: John Murray, 1909. Cited as Field 1909, by chapter.
- Griffiths, P. J., 1986, *On Being Mindless: Buddhist Meditation and the Mind-Body Problem*, La Salle, IL: Open Court.
- Gurnee, W. and M. Tegmark, 2024, "Language Models Represent Space and Time," in *International Conference on Learning Representations (ICLR 2024)*, arXiv:2310.02207.
- Guyer, P., 1987, *Kant and the Claims of Knowledge*, Cambridge: Cambridge University Press.
- Hanna, R., 2000, "The Inner and the Outer: Kant's 'Refutation' Reconstructed," *Ratio*, 13(2): 146–174.
- Harnad, S., 1990, "The Symbol Grounding Problem," *Physica D*, 42(1–3): 335–346.
- Hasan, A., 2021, "The Reliability of Memory: An Argument from the Armchair," *Episteme*, 18(2): 142–159. First published online in 2019. Quoted from the author's draft, listed under Other Internet Resources.
- Heidegger, M., 1927, *Sein und Zeit*, Halle: Niemeyer. Translated as *Being and Time* by J. Macquarrie and E. Robinson, New York: Harper and Row, 1962.
- Hume, D., 1739, *A Treatise of Human Nature*, London: John Noon. Cited by book, part, section, and paragraph.
- Jacobi, F. H., 1787, *David Hume über den Glauben, oder Idealismus und Realismus. Ein Gespräch*, Breslau: Loewe.
- Kim, H. and D. Schönecker (eds.), 2022, *Kant and Artificial Intelligence*, Berlin and Boston: De Gruyter.
- Kumārila Bhaṭṭa, *Ślokavārttika*, in *Ślokavārtika*, translated from the original Sanskrit with extracts from the commentaries of Sucarita Miśra and Pārthasārathi Miśra by Ganganatha Jha, Delhi: Sri Satguru Publications, 1983, a reprint of the translation first published in Calcutta, 1900–1908. Cited by section and verse and as Jha 1983.
- Leibniz, G. W., 1714, *Monadology*, in *The Monadology and Other Philosophical Writings*, trans. R. Latta, Oxford: Clarendon Press, 1898. Cited by section.
- Lewis, D., 1996, "Elusive Knowledge," *Australasian Journal of Philosophy*, 74(4): 549–567.
- Li, K., A. K. Hopkins, D. Bau, F. Viégas, H. Pfister and M. Wattenberg, 2023, "Emergent World Representations: Exploring a Sequence Model Trained on a Synthetic Task," in *International Conference on Learning Representations (ICLR 2023)*, arXiv:2210.13382.
- Lindsey, J., 2025, "Emergent Introspective Awareness in Large Language Models," Anthropic, October 2025, arXiv:2601.01828.
- Lindsey, J., W. Gurnee, E. Ameisen, and others, 2025, "On the Biology of a Large Language Model," *Transformer Circuits Thread*, March 2025.
- Ludwig, K., 2011, "Triangulation Triangulated," in M. C. Amoretti and G. Preyer (eds.), *Triangulation: From an Epistemological Point of View*, Frankfurt: Ontos, 69–95.
- Mandelkern, M. and T. Linzen, 2024, "Do Language Models' Words Refer?," *Computational Linguistics*, 50(3): 1191–1200.
- Martin, C. B. and M. Deutscher, 1966, "Remembering," *Philosophical Review*, 75(2): 161–196.
- Marx, K., 1845, "Theses on Feuerbach," in the version that Engels edited and published in 1888, trans. W. Lough, in K. Marx and F. Engels, *Selected Works*, vol. 1, Moscow: Progress Publishers, 1969, 13–15.
- McDowell, J., 1994, *Mind and World*, Cambridge, MA: Harvard University Press.
- McKinsey, M., 1991, "Anti-Individualism and Privileged Access," *Analysis*, 51(1): 9–16.
- McKinsey, M., 2018, "Skepticism and Content Externalism," in E. N. Zalta and U. Nodelman (eds.), *The Stanford Encyclopedia of Philosophy* (Winter 2024 Edition).
- Merleau-Ponty, M., 1945, *Phénoménologie de la perception*, Paris: Gallimard. Translated as *Phenomenology of Perception* by C. Smith, London: Routledge and Kegan Paul, 1962.
- Mollo, D. C. and R. Millière, 2026, "The Vector Grounding Problem," *Philosophy and the Mind Sciences*, 7(1), doi:10.33735/phimisci.2026.12307.
- Moore, G. E., 1939, "Proof of an External World," *Proceedings of the British Academy*, 25: 273–300.
- Nisbett, R. E. and T. D. Wilson, 1977, "Telling More Than We Can Know: Verbal Reports on Mental Processes," *Psychological Review*, 84(3): 231–259.
- *Nyāya-sūtra*, in *The Nyâya Sûtras of Gotama*, trans. Satiśa Chandra Vidyābhūṣaṇa, Sacred Books of the Hindus 8, Allahabad: Pāṇini Office, 1913. Cited by book, chapter, and sūtra and as Vidyabhusana 1913. The glosses printed under the sūtras are the translator's.
- Peirce, C. S., 1868a, "Questions Concerning Certain Faculties Claimed for Man," *Journal of Speculative Philosophy*, 2: 103–114. Cited by the number of the question.
- Peirce, C. S., 1868b, "Some Consequences of Four Incapacities," *Journal of Speculative Philosophy*, 2: 140–157.
- Pereira, R. H. de Sá, 2017, "What is the Scandal of Philosophy?," *International Journal for the Study of Skepticism*, advance publication, 1–28.
- Prasad, J., 1930, "Discussion of the Buddhist Doctrines of Momentariness and Subjective Idealism in the Nyaya-sutras," *Journal of the Royal Asiatic Society*, 62(1): 31–39.
- Pritchard, D., 2016, *Epistemic Angst: Radical Skepticism and the Groundlessness of Our Believing*, Princeton: Princeton University Press.
- Pryor, J., 2000, "The Skeptic and the Dogmatist," *Noûs*, 34(4): 517–549.
- Putnam, H., 1981, *Reason, Truth and History*, Cambridge: Cambridge University Press.
- Reid, T., 1764, *An Inquiry into the Human Mind, on the Principles of Common Sense*. Cited by chapter and section. Quoted from the edition printed in Edinburgh for Anderson and Macdowall, 1818, where the passages are on pages 28, 40, and 306–308.
- Russell, B., 1912, *The Problems of Philosophy*, London: Williams and Norgate.
- Russell, B., 1914, *Our Knowledge of the External World as a Field for Scientific Method in Philosophy*, Chicago and London: Open Court. Not read for this entry. It is the work that Dewey (1916) examines.
- Russell, B., 1921, *The Analysis of Mind*, London: George Allen and Unwin.
- Śaṅkara, *Brahmasūtrabhāṣya*, in *The Vedânta-Sûtras with the Commentary by Śaṅkarâcârya*, part 1, trans. G. Thibaut, Sacred Books of the East 34, Oxford: Clarendon Press, 1890. Cited by sūtra and as Thibaut 1890.
- Santayana, G., 1923, *Scepticism and Animal Faith: Introduction to a System of Philosophy*, New York: Charles Scribner's Sons.
- Schwitzgebel, E. and A. T. Moore, 2015, "Experimental Evidence for the Existence of an External World," *Journal of the American Philosophical Association*, 1(3): 564–582. Quoted from the authors' draft, listed under Other Internet Resources.
- Searle, J. R., 1980, "Minds, Brains, and Programs," *Behavioral and Brain Sciences*, 3(3): 417–424.
- Sellars, W., 1956, "Empiricism and the Philosophy of Mind," in H. Feigl and M. Scriven (eds.), *Minnesota Studies in the Philosophy of Science*, vol. 1, Minneapolis: University of Minnesota Press, 253–329.
- Senor, T. D., 2005, "Epistemological Problems of Memory," in E. N. Zalta (ed.), *The Stanford Encyclopedia of Philosophy* (Summer 2009 Edition).
- Shepherd, M., 1827, *Essays on the Perception of an External Universe, and Other Subjects Connected with the Doctrine of Causation*, London: John Hatchard and Son.
- Stern, R., 2000, *Transcendental Arguments and Scepticism: Answering the Question of Justification*, Oxford: Clarendon Press.
- Strawson, P. F., 1959, *Individuals: An Essay in Descriptive Metaphysics*, London: Methuen.
- Strawson, P. F., 1966, *The Bounds of Sense: An Essay on Kant's Critique of Pure Reason*, London: Methuen.
- Strawson, P. F., 1985, *Skepticism and Naturalism: Some Varieties*, New York: Columbia University Press.
- Stroud, B., 1968, "Transcendental Arguments," *Journal of Philosophy*, 65(9): 241–256.
- Stroud, B., 1999, "The Goal of Transcendental Arguments," in R. Stern (ed.), *Transcendental Arguments: Problems and Prospects*, Oxford: Clarendon Press, 155–172.
- Turing, A. M., 1950, "Computing Machinery and Intelligence," *Mind*, 59(236): 433–460.
- Vafa, K., J. Y. Chen, A. Rambachan, J. Kleinberg and S. Mullainathan, 2024, "Evaluating the World Model Implicit in a Generative Model," in *Advances in Neural Information Processing Systems 37 (NeurIPS 2024)*.
- Vasubandhu, *Viṃśikā* (Twenty Verses), in J. A. Silk, *Materials Toward the Study of Vasubandhu's Viṁśikā (I): Sanskrit and Tibetan Critical Editions of the Verses and Autocommentary, an English Translation and Annotations*, Harvard Oriental Series 81, Cambridge, MA: Department of South Asian Studies, Harvard University, 2016. Open access edition, 2018. Cited by verse.
- Vogel, J., 1990, "Cartesian Skepticism and Inference to the Best Explanation," *Journal of Philosophy*, 87(11): 658–666.
- Vogel, J., 1993, "The Problem of Self-Knowledge in Kant's 'Refutation of Idealism': Two Recent Views," *Philosophy and Phenomenological Research*, 53(4): 875–887.
- Williams, M., 1991, *Unnatural Doubts: Epistemological Realism and the Basis of Scepticism*, Oxford: Blackwell.
- Windt, J. M., T. Nielsen, and E. Thompson, 2016, "Does Consciousness Disappear in Dreamless Sleep?," *Trends in Cognitive Sciences*, 20(12): 871–882.
- Wittgenstein, L., 1969, *On Certainty*, ed. G. E. M. Anscombe and G. H. von Wright, trans. D. Paul and G. E. M. Anscombe, Oxford: Blackwell. Cited by section.
- Wright, C., 2004, "Warrant for Nothing (and Foundations for Free)?," *Aristotelian Society Supplementary Volume*, 78: 167–212.
- Zhuangzi, book 2, "The Adjustment of Controversies," in *The Texts of Taoism*, part 1, trans. J. Legge, Sacred Books of the East 39, Oxford: Clarendon Press, 1891. Cited as Legge 1891.

## Other Internet Resources

- Pereboom, D., "Kant's Transcendental Arguments," *Stanford Encyclopedia of Philosophy*: <https://plato.stanford.edu/entries/kant-transcendental/>
- Stang, N. F., "Kant's Transcendental Idealism," *Stanford Encyclopedia of Philosophy*: <https://plato.stanford.edu/entries/kant-transcendental-idealism/>
- Stern, R., "Transcendental Arguments," *Stanford Encyclopedia of Philosophy*, Summer 2023 archive: <https://plato.stanford.edu/archives/sum2023/entries/transcendental-arguments/>
- Comesaña, J. and P. Klein, "Skepticism," *Stanford Encyclopedia of Philosophy*: <https://plato.stanford.edu/entries/skepticism/>
- McKinsey, M., "Skepticism and Content Externalism," *Stanford Encyclopedia of Philosophy*, Winter 2024 archive: <https://plato.stanford.edu/archives/win2024/entries/skepticism-content-externalism/>
- Coseru, C., "Mind in Indian Buddhist Philosophy," *Stanford Encyclopedia of Philosophy*: <https://plato.stanford.edu/entries/mind-indian-buddhism/>
- Senor, T. D., "Epistemological Problems of Memory," *Stanford Encyclopedia of Philosophy*, Summer 2009 archive: <https://plato.stanford.edu/archives/sum2009/entries/memory-episprob/>
- Schwitzgebel, E. and A. T. Moore, "Experimental Evidence for the Existence of an External World," authors' draft (file dated October 30, 2014): <https://faculty.ucr.edu/~eschwitz/SchwitzPapers/XWorld-141030.htm>
- De Brigard, F., "The Explanatory Indispensability of Memory Traces," author's final draft: <https://philarchive.org/archive/DEBTEI-2>
- Hasan, A., "The Reliability of Memory: An Argument from the Armchair," author's draft: <https://philarchive.org/archive/HASTRO-16>
- Hume Texts Online, *A Treatise of Human Nature* 1.4.2: <https://davidhume.org/texts/t/1/4/2>
- Bolton, M., "Mary Shepherd," *Stanford Encyclopedia of Philosophy*: <https://plato.stanford.edu/entries/mary-shepherd/>
- Peirce, C. S., "Questions Concerning Certain Faculties Claimed for Man," text at peirce.org: <https://peirce.org/writings/p26.html>
- Peirce, C. S., "Some Consequences of Four Incapacities," text of the Peirce Edition Project: <https://peirce.sitehost.iu.edu/writings/v2/w2/w2_22/v2_22x.htm>
- Dewey, J., "The Existence of the World as a Logical Problem," text at the Mead Project: <https://brocku.ca/MeadProject/Dewey/Dewey_1916/Dewey_1916_11.html>
- Silk, J. A., *Materials Toward the Study of Vasubandhu's Viṁśikā (I)*, open access edition: <https://scholarlypublications.universiteitleiden.nl/handle/1887/64098>
- Śaṅkara on *Brahma-sūtra* 2.2.28, in Thibaut's translation: <https://sacred-texts.com/hin/sbe34/sbe34204.htm>
- *Zhuangzi*, book 2, in Legge's translation: <https://sacred-texts.com/book/the-texts-of-taoism-part-i-of-ii/shell/book-ii-khi-wu-lun-or-the-adjustment-of-controversies>
- Cicero, *Academica* 2, in Rackham's translation: <https://www.attalus.org/cicero/academica2a.html>
- *The Confessions of Al Ghazzali*, trans. C. Field, at Project Gutenberg: <https://gutenberg.org/files/58977/58977-h/58977-h.htm>
- Shepherd, M., *Essays on the Perception of an External Universe*, scanned text at the Internet Archive: <https://archive.org/stream/essaysonpercepti00shep/essaysonpercepti00shep_djvu.txt>
- Reid, T., *An Inquiry into the Human Mind*, Edinburgh edition of 1818, scan at the Internet Archive: <https://archive.org/details/inquiryintohuman00reiduoft>
- *The Nyâya Sûtras of Gotama*, trans. Vidyābhūṣaṇa, scan at the Internet Archive: <https://archive.org/details/TheNyayaSutrasOfGotama>
- Kumārila, *Ślokavārtika*, trans. Jha, scans at the Internet Archive: <https://archive.org/details/Slokavartika> and <https://archive.org/details/in.ernet.dli.2015.188365>
- Marx, K., "Theses on Feuerbach," at the Marxists Internet Archive: <https://www.marxists.org/archive/marx/works/1845/theses/theses.htm>
- Engels, F., *Ludwig Feuerbach and the End of Classical German Philosophy*, part 2, at the Marxists Internet Archive: <https://www.marxists.org/archive/marx/works/1886/ludwig-feuerbach/ch02.htm>
- The 2020 PhilPapers Survey, results for all respondents: <https://survey2020.philpeople.org/survey/results/all>

[^1]: Guyer and Wood translate Kant's *das Beharrliche* as "the persistent" or "that which persists." Kemp Smith translates it as "the permanent." This entry quotes the Refutation itself from Guyer and Wood and the preface footnote from Kemp Smith, so both terms appear. They render the same word.
