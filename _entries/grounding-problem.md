---
title: "The Grounding Problem for Language Models"
slug: grounding-problem
summary: "A language model learns from text alone. This entry asks whether its words and internal states are about the world, reviews the arguments and the evidence to the end of 2026, and argues that grounding is four relations, of which such a system has two."
status: draft
first_published: 2026-12-26
last_revised: 2026-12-29
authors: []
related:
  - external-world
  - language-and-truth
  - semantic-externalism
  - self-knowledge
  - structuralism
  - phenomenology
positions:
  - author: Searle
    work: "Minds, Brains, and Programs"
    year: 1980
    stance: "Running a program is never sufficient for understanding."
    section: symbols-to-vectors
  - author: Putnam
    work: "Reason, Truth and History"
    year: 1981
    stance: "A machine that only answers sentences refers to nothing."
    section: putnams-machine
  - author: Harnad
    work: The Symbol Grounding Problem
    year: 1990
    stance: "Symbols mean something only when grounded in sensorimotor categories."
    reply: Develops Searle
    section: symbols-to-vectors
  - author: Bender and Koller
    work: Climbing towards NLU
    year: 2020
    stance: "A system trained only on form cannot learn meaning."
    reply: Develops Harnad
    section: octopus
  - author: Piantadosi and Hill
    work: Meaning without Reference in Large Language Models
    year: 2022
    stance: "Meaning comes from conceptual role, which models approximate."
    reply: Rejects Bender and Koller
    section: conceptual-role
  - author: Chalmers
    work: "Does Thought Require Sensory Grounding?"
    year: 2023
    stance: "A thinker that has never sensed is possible."
    reply: Rejects Harnad
    section: teleosemantics
  - author: Li et al.
    work: Emergent World Representations
    year: 2023
    stance: "A predictor of moves builds a model of the board."
    section: toy-worlds
  - author: Mandelkern and Linzen
    work: "Do Language Models' Words Refer?"
    year: 2024
    stance: "Words have natural histories, which may suffice for reference."
    reply: Rejects Bender and Koller
    section: deference
  - author: Lederman and Mahowald
    work: "Are Language Models More Like Libraries or Like Librarians?"
    year: 2024
    stance: "A model that coins new names is no mere library."
    section: deference
  - author: Vafa et al.
    work: Evaluating the World Model Implicit in a Generative Model
    year: 2024
    stance: "Near-perfect prediction can hide an incoherent world model."
    reply: Qualifies Li et al.
    section: toy-worlds
  - author: Shumailov et al.
    work: AI Models Collapse When Trained on Recursively Generated Data
    year: 2024
    stance: "Models trained on their own output forget the original distribution."
    section: model-collapse
  - author: Huh et al.
    work: The Platonic Representation Hypothesis
    year: 2024
    stance: "Models of text and of images converge on one representation."
    section: convergence
  - author: Harnad
    work: Language Writ Large
    year: 2025
    stance: "The models speak well and still ground nothing."
    section: octopus
  - author: Mollo and Millière
    work: The Vector Grounding Problem
    year: 2026
    stance: "Text-trained states can acquire functions that involve the world."
    reply: Answers Harnad
    section: teleosemantics
  - author: Augustine
    work: De Magistro
    year: 389
    stance: "A sign teaches nothing to someone who does not already know the thing."
    section: earlier-forms
  - author: Leibniz
    work: Meditations on Knowledge, Truth, and Ideas
    year: 1684
    stance: "Most thinking puts signs in place of ideas, and it can hide a contradiction."
    section: earlier-forms
  - author: Locke
    work: An Essay Concerning Human Understanding
    year: 1690
    stance: "Names of simple ideas cannot be learned from words, and names of complex ideas can."
    section: earlier-forms
  - author: Berkeley
    work: Alciphron
    year: 1732
    stance: "Words can be significant without calling up ideas, as counters stand for money."
    section: earlier-forms
  - author: Peirce
    work: On the Algebra of Logic
    year: 1885
    stance: "A notation needs general signs, indices, and icons, and no description picks out the actual world."
    section: earlier-forms
  - author: Wittgenstein
    work: Philosophical Investigations
    year: 1953
    stance: "Pointing explains a word only to someone who already knows its role in the language."
    reply: Rejects Augustine
    section: earlier-forms
  - author: Haugeland
    work: Having Thought
    year: 1998
    stance: "A system for which nothing is at stake understands nothing."
    section: objections
questions:
  - id: grounding-problem-q1
    question: "Are the words and internal states of a system trained only on text about the world?"
    conditions:
      - "The system writes fluent and largely accurate text, which its readers take as saying things about the world (granted on all sides since about 2020)."
      - "A word or a state is about a thing only through some relation in which it stands to that thing, and neither its form nor its relations to other signs are enough (Harnad 1990; Putnam 1981: 10–12; denied by Piantadosi and Hill 2022)."
      - "Training on text relates a system to things only by way of the text (Bender and Koller 2020; granted by their critics, who dispute what follows from it)."
    held: disputed
    outcome: open
    topic: [meaning, machine-thinking]
    dated: "Bender and Koller (2020) for systems trained on text. Harnad (1990) had put it for symbol systems, and Putnam (1981: 10–12) for a machine that only converses."
    persisted: lasting
    kind: theoretical
    worked_on: true
  - id: grounding-problem-q2
    question: "Can someone learn what a word signifies from other words alone, with no acquaintance with the thing signified?"
    conditions:
      - "A word is a sign, and to know a word is to know what it is a sign of (Augustine, De Magistro 10.33 to 11.36)."
      - "What some words signify can be known only by perceiving it. Augustine holds this of the things named, and Locke of the simple ideas of sense (Essay 3.4.11)."
    held: disputed
    outcome: open
    topic: [meaning]
    dated: "Augustine, De Magistro (389), 10.33 to 11.37. Locke, An Essay Concerning Human Understanding (1690), 3.4.5 to 3.4.12, asks it of the names of simple ideas."
    persisted: lasting
    kind: theoretical
    worked_on: false
claims:
  - id: grounding-problem-c1
    claim: "\"Grounding\" has been used for four distinct relations (inheritance, structure, anchoring, and answerability), and the dispute over whether language models are grounded is in part verbal, because the negative arguments turn on the last two and the positive replies establish the first two."
    level: 5
    status: claimed
    answers: grounding-problem-q1
    withdrawn: true
    premises:
      - "The four relations can be had separately: a printed encyclopedia has inheritance alone, a thermostat has anchoring and answerability without inheritance, and a bare language model has inheritance and partial structure without the other two."
      - "Harnad's, Putnam's, and Bender and Koller's arguments each cite the lack of perception, action, or correction, which are matters of anchoring and answerability."
      - "The replies of Mandelkern and Linzen, Piantadosi and Hill, and Mollo and Millière establish inheritance or structure."
    section: components
    depends_on: [grounding-problem-c2, grounding-problem-c6, grounding-problem-c8]
    objections:
      - "Withdrawn on 2026-12-26 after a test of the entry from other positions (continental-tests-3#stake). The claim spoke of the negative arguments without limit, and the argument of Dreyfus and Haugeland turns on none of the four relations. It is replaced by grounding-problem-c12, which names the arguments it covers."
      - "The four may not be exhaustive. Conscious experience may be a fifth condition, and then every verdict here is conditional."
      - "A critic may hold that reference itself requires anchoring, so that inheritance without anchoring is not reference. The reply given rests on the theory of deference, which that critic can reject."
  - id: grounding-problem-c2
    claim: "The words in a text-trained model's output have their public referents by inheritance, and a system can defer to its community for every word it uses and still inherit reference."
    level: 1
    status: claimed
    answers: grounding-problem-q1
    premises:
      - "Kripke and Putnam: reference by deference requires only that someone in the chain of use have dealings with the thing that are not themselves deferential."
      - "The work done by Kripke's condition that the receiver of a name intend to use it as its source did is to exclude deviant use."
      - "Training on the prediction of text selects for using each word as the community has used it."
    section: deference
    objections:
      - "Every human case that supports deference is partial. No human speaker defers for every word. The nearest case, the knowledge that people blind from birth have of color and appearance, is partial too (Kim, Elli, and Bedny 2019)."
      - "Kripke's condition may require an intention as such, and not only something that does the same work."
      - "Baggio and Murphy (2026): the account does not extend to indexical words, which require a position in a situation."
  - id: grounding-problem-c3
    claim: "Putnam's two reasons for denying reference to his conversing machine conflict with his own account of reference by deference."
    level: 3
    status: claimed
    answers: grounding-problem-q1
    premises:
      - "Putnam (1981: 10–12): the machine does not refer, because it has no language entry or exit rules and is insensitive to the continued existence of the things it talks about."
      - "Putnam (1975): a speaker who cannot recognize elms refers to elms by deferring to others."
      - "On the historical theory that Putnam shares with Kripke, reference survives the loss of all contact between speaker and referent."
    section: deference
    other_reading: "Deference presupposes a speaker who has some terms that are not deferential, so the elm case, in which deference is partial, is no precedent for a machine that defers for every word, and on this reading the two passages are consistent. The entry rejects it because neither Putnam 1975 nor the 1981 passage states such a condition, and the account of the division of linguistic labor requires only that some members of the community can recognize the thing (grounding-problem-p6 asks whether he states the condition elsewhere)."
  - id: grounding-problem-c4
    claim: "A bare text-trained model cannot originate reference by acquaintance to anything outside its context. It can originate reference by description in inherited terms, and by acquaintance with what is in its context."
    level: 1
    status: claimed
    answers: grounding-problem-q1
    premises:
      - "To originate reference by acquaintance a system must encounter the thing."
      - "A bare model encounters nothing except the text in its context."
      - "Kripke (1980: 79 n.): the reference of a new name can be fixed by a description, as with Neptune."
    section: deference
    depends_on: [grounding-problem-c2]
    objections:
      - "It is not settled that a model is acquainted with the items in its context in the sense that reference requires."
  - id: grounding-problem-c5
    claim: "Some internal states of language models represent what a text is about and do not represent any feature of the text (the argument from constancy)."
    level: 1
    status: claimed
    answers: grounding-problem-q1
    premises:
      - "If a state represented only a feature of text, there would be some feature of form that the state follows."
      - "Some states hold constant across languages, across descriptions with no word in common, across text and image, and in a toy case across a renaming of the whole vocabulary (Templeton et al. 2024; Lindsey et al. 2025; Chawla et al. 2026)."
      - "The model's successful use of such a state is explained by the state's relation to the common subject matter and by no relation to a feature of form."
      - "Burge (2010): constancy under variation of the proximal stimulus separates objective representation from sensory registration."
    section: constancy
    objections:
      - "The constancy is partial. In one family of models the shared format lies closer to English than to the language of the prompt (Wendler et al. 2024)."
      - "Much of the evidence comes from production models that have had further training, and some of them accept images, so it bears on the bare text-trained model only with caution."
      - "The argument does not separate a state that represents a thing from a state that represents the thing as people speak of it."
  - id: grounding-problem-c6
    claim: "A predictor trained on text from many authors has reason to represent how things are separately from who is speaking, and current models do so in part, so that some of their states are about the world and not about talk of the world (the argument from common cause)."
    level: 1
    status: claimed
    answers: grounding-problem-q1
    premises:
      - "What many authors write overlaps because they describe the same things."
      - "A predictor under pressure to compress does better by representing the common subject matter once and each author's standpoint separately."
      - "Models represent properties of authors, hold apart what is so in a story and what a character believes, and carry directions for truth from which the correct verdict can be read while the model voices a falsehood (Joshi et al. 2024; Zhu, Zhang, and Wang 2024; Marks and Tegmark 2024; Nelson and Shiller 2026)."
      - "A state that stays fixed across speakers, and against which what speakers say is marked right or wrong, functions as a representation of how things are."
    section: common-cause
    depends_on: [grounding-problem-c5]
    objections:
      - "The second premise is asserted and has not been proved for corpora of natural language."
      - "Representations of truth in current models are plural and shift under social pressure (Ying et al. 2026; Poulis et al. 2026)."
      - "What stays fixed across speakers may be a shared practice of correction, and not a world."
      - "Steele, Wen, and Han (2026): in stories given in the prompt, the part of a model's state that controls which value is reported bears no mark of belief or reality, and the separation lies in routing at the question, with reality as the default frame. No state has been found that carries how things are in a code of its own. The entry replies that a default frame is all that any believer has. The reply is untested for facts learned in training (grounding-problem-p7)."
      - "Nelson and Shiller (2026): in the late layers of two models most of what a truth direction carries is the answer the model is about to give, and altering the remaining signal of conflict changes few answers. The third premise is weaker than it was when the claim was first made."
  - id: grounding-problem-c7
    claim: "Structure and inheritance together suffice for a model's state to be about a particular actual thing, which answers the permutation worry as it applies to language models."
    level: 1
    status: claimed
    answers: grounding-problem-q1
    premises:
      - "Structure fixes how the things represented are related to one another, and permuted interpretations preserve it."
      - "The history of the corpus connects the model's words with particular things, and permuted interpretations do not share that history."
      - "Lewis (1984): a constraint on reference works by holding, and need not be represented by the one whose reference it constrains."
    section: common-cause
    depends_on: [grounding-problem-c2, grounding-problem-c6]
    objections:
      - "Putnam's reply that a causal constraint only adds more theory is answered here only through Lewis."
      - "Peirce (1885: 181–182): no description distinguishes the actual world from an imagined one, so general signs and likenesses of structure do not say which world is the subject. The entry replies that inherited names carry a real connection with their bearers at second hand."
  - id: grounding-problem-c8
    claim: "A bare text-trained model has no anchoring except to its own context and no answerability, so the thesis that it is grounded as a human speaker is grounded is false."
    level: 1
    status: claimed
    answers: grounding-problem-q1
    premises:
      - "A bare model receives nothing but the text in its context and has no clock."
      - "Nothing that happens after training changes the states of a bare model."
      - "Scores for situational awareness are only partly predicted by general knowledge, and they rise with further training and with context (Laine et al. 2024)."
    section: components
    objections:
      - "The context of a conversation may be a genuine here and now, in which case a deployed model has more anchoring than this allows."
      - "Leibniz (1684): most human thinking puts signs in place of ideas, so a human speaker is often placed as the model is with respect to a given word. The entry replies that Leibniz and Berkeley both require a standing possibility of exchanging the signs for what they signify, and that a bare model lacks it."
  - id: grounding-problem-c9
    claim: "A population of text generators that learn only from one another loses the information it began with, so the content of a corpus is maintained from outside the production of text from text."
    level: 1
    status: claimed
    answers: [grounding-problem-q1, language-and-truth-q1]
    premises:
      - "Shumailov et al. (2024): when each generation is trained only on the output of the one before, rare material is lost first, and the distribution then narrows."
      - "Gerstgrasser et al. (2024) and Kazdan et al. (2025): the error stays bounded when the original data are kept alongside the generated data."
    section: model-collapse
    objections:
      - "The experiments place text written by people outside the loop, and not the world. That human text has its content because its writers dealt with a world is assumed and not tested."
  - id: grounding-problem-c10
    claim: "With respect to the four relations a text-trained model is the reverse of Putnam's brain in a vat: the brain has anchoring and answerability to the wrong things, and the model has neither and inherits reference to the right things."
    level: 1
    status: claimed
    answers: grounding-problem-q1
    premises:
      - "Putnam (1981): the words of a brain in a vat, if they refer, refer to the states of the computer with which it is in causal contact."
      - "A bare model has inheritance (claim 2) and lacks anchoring and answerability (claim 8)."
    section: external-world
    depends_on: [grounding-problem-c2, grounding-problem-c8]
  - id: grounding-problem-c11
    claim: "The evidence from language models supports the thesis that differential structure carries sense, and counts against the thesis that a system of signs is closed on itself."
    level: 1
    status: claimed
    answers: [language-and-truth-q1, grounding-problem-q1]
    premises:
      - "A system trained only on the distribution of signs acquires much of the network of inference and similarity among expressions."
      - "Structure learned from one language matches structure learned separately from another, and matches coarsely the structure learned from images (Conneau et al. 2018; Huh et al. 2024; Koepke et al. 2026)."
      - "Closed populations of text generators lose information (claim 9)."
      - "Models distinguish in part what is so from what is said (claim 6)."
    section: language-and-truth
    depends_on: [grounding-problem-c6, grounding-problem-c9]
    objections:
      - "The agreement among languages may show only a shared human form of life, and the images were chosen and captioned by people."
      - "On this evidence what lies outside the text may be a wider practice and not a world. That question is left to the entry on language and truth."
  - id: grounding-problem-c12
    claim: "\"Grounding\" has been used for four distinct relations (inheritance, structure, anchoring, and answerability), and the dispute over whether language models are grounded is in part verbal, because the negative arguments of Harnad, Putnam, and Bender and Koller turn on the last two and the positive replies of Mandelkern and Linzen, Piantadosi and Hill, and Mollo and Millière establish the first two."
    level: 5
    status: claimed
    answers: grounding-problem-q1
    premises:
      - "The four relations can be had separately: a printed encyclopedia has inheritance alone, a thermostat has anchoring and answerability without inheritance, and a bare language model has inheritance and partial structure without the other two."
      - "Harnad's, Putnam's, and Bender and Koller's arguments each cite the lack of perception, action, or correction, which are matters of anchoring and answerability."
      - "The replies of Mandelkern and Linzen, Piantadosi and Hill, and Mollo and Millière establish inheritance or structure."
    section: components
    depends_on: [grounding-problem-c2, grounding-problem-c6, grounding-problem-c8]
    objections:
      - "The argument of Dreyfus and Haugeland from Heidegger turns on none of the four: it requires that something be at stake for the system. Answerability as defined is had by a thermostat and does not capture this (continental-tests-3#stake). The entry grants the point in its section on objections and does not add a fifth relation."
      - "The four may not be exhaustive in another way. Conscious experience may be a further condition, and then every verdict here is conditional."
      - "A critic may hold that reference itself requires anchoring, so that inheritance without anchoring is not reference. The reply given rests on the theory of deference, which that critic can reject."
      - "All four relations concern representation. What a model's words do as acts depends on arrangements outside the model that take them up, and the four do not cover it (deleuze-guattari-c7)."
      - "Three of the four were separated before. Peirce (1885: 180–182) divided signs into those that signify by convention, by a real connection, and by likeness of structure, and argued that a notation needs all three. What is new here is answerability and the use of the division on this dispute."
problems:
  - id: grounding-problem-p1
    question: "Does altering a model's representation of how things are change its predictions for every speaker, while altering its representation of one speaker's standpoint changes its predictions for that speaker only?"
    kind: experiment
    test: "In a language model trained on natural text, locate by intervention a state for a fact and a state for one author's belief about that fact. The claim is supported if changing the first alters what the model predicts for all authors and changing the second alters only that author's continuations. It is damaged if no such separation can be found."
    bears_on: [grounding-problem-c6]
    status: open
  - id: grounding-problem-p2
    question: "As text-only models grow, do their internal representations become less tied to particular languages and strings, or more?"
    kind: experiment
    test: "Measure the share of features that are shared across languages, by the method of Lindsey et al. (2025), in a series of models of increasing size trained on text alone with no further training. A share that falls with size would remove the premise of the argument from constancy."
    bears_on: [grounding-problem-c5]
    status: open
  - id: grounding-problem-p3
    question: "Does a model's knowledge of its own situation depend on context and further training, or does it rise with general knowledge alone?"
    kind: experiment
    test: "Compare base models with their assistant-trained versions on a test of situational awareness, holding general knowledge fixed, as Laine et al. (2024) began to do. If situational awareness is fully predicted by general knowledge, structure and anchoring are not distinct in the way claimed."
    bears_on: [grounding-problem-c12, grounding-problem-c8]
    status: open
  - id: grounding-problem-p4
    question: "Can a closed population of generative models hold its distribution steady over many generations with no original data?"
    kind: experiment
    test: "Repeat the replacement procedure of Shumailov et al. (2024) with any training method that receives no data from outside the loop. Preservation of the rare material of the original distribution over many generations would count against the claim."
    bears_on: [grounding-problem-c9]
    status: open
  - id: grounding-problem-p5
    question: "For what classes of data source does optimal prediction of text from many authors who describe a common state of affairs require a representation that separates that state from each author's standpoint?"
    kind: theorem
    test: "A proof, for a stated class of generating processes, that the minimal state sufficient for prediction factors into a component common to all sources and a component for each source, or a counterexample in which no such factoring is needed."
    bears_on: [grounding-problem-c6]
    status: open
  - id: grounding-problem-p6
    question: "Does Putnam anywhere state a condition on reference by deference that a speaker with no language entry or exit rules would fail?"
    kind: textual
    test: "A passage in Putnam (1975), Putnam (1981) or his later replies that states such a condition, or a search of those texts that finds none."
    bears_on: [grounding-problem-c3]
    status: open
  - id: grounding-problem-p7
    question: "For facts that a model learned in training, are the model's default view and a character's contrary belief carried by one value code under different routing, as Steele, Wen, and Han (2026) found for stories given in the prompt?"
    kind: experiment
    test: "Interchange interventions of their kind on prompts in which a character is said to believe the opposite of a fact the model knows from training. If a subspace found from questions about the character's belief moves answers about the fact as strongly, the code is shared and the default view has no states of its own. If it does not, the default view is carried separately."
    bears_on: [grounding-problem-c6]
    status: open
traditions:
  - name: "Analytic philosophy of language and mind: Searle, Putnam, Harnad, Kripke, Burge, Lewis, Davidson, and the theories of conceptual role and of representation by function"
    family: analytic
    standing: included
    question: grounding-problem-q1
    meets: [answer, argument]
    where: "section symbols-to-vectors; section putnams-machine; section permutation; section replies; section constancy; grounding-problem-c2; grounding-problem-c3; grounding-problem-c5"
  - name: "Wittgenstein on ostensive definition"
    family: analytic
    standing: included
    question: [grounding-problem-q1, grounding-problem-q2]
    meets: [argument]
    where: "section earlier-forms"
  - name: "Phenomenology after Heidegger: Dreyfus and Haugeland on what is at stake for a system, with Gadamer and Merleau-Ponty"
    family: phenomenology
    standing: included
    question: grounding-problem-q1
    meets: [answer, argument]
    where: "section objections; section components; grounding-problem-c12"
  - name: "Distributional linguistics (Harris, Firth) and the structuralist thesis that differences among signs carry sense"
    family: structuralism
    standing: included
    question: grounding-problem-q1
    meets: [answer]
    where: "section conceptual-role; section language-and-truth; grounding-problem-c11"
  - name: "Deleuze and Guattari on what words do as acts"
    family: structuralism
    standing: included
    question: grounding-problem-q1
    meets: [argument]
    where: "section four-questions; grounding-problem-c12"
  - name: "Kant on objectivity as what stays the same across presentations, by way of Strawson, and the Refutation of Idealism"
    family: german-idealism
    standing: included
    question: grounding-problem-q1
    meets: [argument]
    where: "section common-cause; section external-world"
  - name: "Augustine, On the Teacher"
    family: medieval-latin
    standing: included
    question: grounding-problem-q2
    meets: [answer, argument]
    where: "section earlier-forms"
  - name: "Locke on the names of simple ideas, Leibniz on blind thought, and Berkeley on words without ideas"
    family: early-modern
    standing: included
    question: [grounding-problem-q2, grounding-problem-q1]
    meets: [answer, argument]
    where: "section earlier-forms; grounding-problem-c8"
  - name: "Peirce's division of signs into icons, indices, and tokens"
    family: pragmatism
    standing: included
    question: grounding-problem-q1
    meets: [argument]
    where: "section earlier-forms; section common-cause; grounding-problem-c7; grounding-problem-c12"
  - name: "Nyāya on the speaker's intention, in Viśvanātha's manual"
    family: indian
    standing: included
    question: grounding-problem-q1
    meets: [answer, argument]
    where: "section octopus"
  - name: "Advaita Vedānta on the purport of a sentence, in Dharmarāja's manual"
    family: indian
    standing: included
    question: grounding-problem-q1
    meets: [answer, argument]
    where: "section octopus"
  - name: "Mīmāṃsā on the meaning of a text that has no author"
    family: indian
    standing: not_examined
    reason: "Nothing by a Mīmāṃsā author was read. The two manuals read for the section on the octopus argue over a Vedic text recited by someone who does not know its sense, which is a neighboring case. Śabara's commentary on Mīmāṃsā-sūtra 1.1.5 is the first text to read."
  - name: "Dharmakīrti on concepts, perception, and exclusion"
    family: buddhist
    standing: not_examined
    reason: "Nothing was read. The check of traditions lists him as bearing on grounding-problem-c12. The Pramāṇavārttika, with Dunne's study of it (2004), is the first to read."
  - name: "Yoruba distinctions between knowing and believing, as reported by Hallen and Sodipo"
    family: african
    standing: not_examined
    reason: "Nothing was read, because no copy could be opened. Hallen and Sodipo, Knowledge, Belief, and Witchcraft (1986), is the first to read. The check of traditions lists it as bearing on the difference between inheritance and anchoring."
  - name: "Vygotsky on concepts learned from definitions"
    family: marxism
    standing: not_examined
    reason: "Nothing was read. Thought and Language (1934), chapter 6, is the first to read."
  - name: "Ibn Ṭufayl, Ḥayy ibn Yaqẓān"
    family: islamic-jewish
    standing: not_examined
    reason: "Nothing was read. The check of traditions lists the book as bearing on grounding-problem-c10."
  - name: "Quine on the indeterminacy of translation"
    family: analytic
    standing: not_examined
    reason: "Word and Object (1960), chapter 2, was not read for this entry. The check of traditions lists it with Wittgenstein as bearing on grounding-problem-c4."
  - name: "Studies of the language of blind children: Landau and Gleitman"
    family: other
    standing: not_examined
    reason: "Language and Experience (1985) could not be opened. The entry uses a later study of blind adults (Kim, Elli, and Bedny 2019)."
  - name: "The ancient Near East; ancient Greek and Hellenistic philosophy; the Chinese schools; Japanese and Korean philosophy; the philosophies of the Americas; nineteenth-century philosophy; feminist philosophy"
    family: [ancient-near-east, greek-hellenistic, chinese, japanese-korean, americas, nineteenth-century, feminist]
    standing: not_examined
    reason: "Nothing of these was read for this entry, and the check of traditions names no candidate among them."
---

A large language model is trained to predict text. In its basic form it has no senses and no body, and everything it has been given consists of words that other people wrote.[^bare] The grounding problem for language models asks whether the words such a system produces, and the states inside it that produce them, are about anything. Does "Paris" in its output refer to Paris? Does some pattern of activity inside it represent the city, or the fact that the city is the capital of France? The alternative is that the system deals only in the forms of words, and that whatever meaning its output has is supplied by its readers.

The problem is older than the systems. John Searle (1980) and Stevan Harnad (1990) posed it for programs that manipulate symbols, and a question of the same shape about people goes back to Augustine ([section 1.4](#earlier-forms)). Hilary Putnam (1981) described a machine that converses perfectly about apples and has no connection with apples, in a passage that anticipates the present debate closely. What is new is that there are now systems to which these arguments apply, and that the inside of such a system can be examined. Questions that for forty years were decided by intuitions about imagined cases can now be decided, in part, by experiment.

This entry sets out the arguments on both sides and reviews the evidence as it stood at the end of 2026. It then takes a side. Its claim is that "grounding" names four relations that in human beings are always found together: the inheritance of reference from a community of speakers, an internal structure that models the world, an anchoring to one's own time and place, and answerability to how things are. A model trained on text has the first two, in a degree that can be measured, and it lacks the last two until it is placed in a larger system that supplies them. The entry argues that both the standard negative answer and the standard positive answer go wrong by treating the four as one. Sections 1 to 4 report the literature, and the entry's own assessments are marked where they occur. Sections 5 and 6 are the entry's own argument. The entry supports the entries on [the external world](external-world) and on [language and truth](language-and-truth), which rely on its conclusions.

## The problem {#problem}

### From symbols to vectors {#symbols-to-vectors}

Searle's Chinese room is the best known statement of the problem. A man who knows no Chinese sits in a room with a book of rules, written in English, for answering strings of Chinese characters with other strings. To those outside, the room answers questions as a native speaker would. The man understands none of it. A computer running a program has nothing that the man lacks, Searle argued, so running a program can never be sufficient for understanding. The program specifies how symbols are to be handled according to their shapes, and shapes are all the machine ever has (Searle 1980).

Harnad turned Searle's intuition into a problem with a definite structure and gave it its name. His question was: "How can the semantic interpretation of a formal symbol system be made intrinsic to the system, rather than just parasitic on the meanings in our heads?" (Harnad 1990: 335). His illustration was a dictionary. Someone who tries to learn Chinese from a dictionary written wholly in Chinese is led from each entry to further entries, on "a merry-go-round, passing endlessly from one meaningless symbol or symbol-string ... to another." A learner who already has a first language might break in by a kind of code-breaking. A learner for whom the dictionary is the only source of a first language cannot. "The problem," Harnad wrote, "is analogous to trying to learn Chinese from a Chinese/Chinese dictionary alone."

Harnad's remedy was to ground symbols from the bottom up in capacities that are not symbolic. A system would need iconic representations, "analogs of the proximal sensory projections of distal objects and events," and categorical representations, "learned and innate feature-detectors that pick out the invariant features of object and event categories from their sensory projections." Elementary symbols would be the names of the categories so detected, and all other symbols would get their meaning by combination of these.

On the classical formulation, the problem concerns the difference between meaning that belongs to a system and meaning that is lent to it. A book contains sentences about Paris, and nobody supposes that the book refers to Paris in its own right. Its sentences mean what they do because of their writers and readers. Searle called this *derived* intentionality and contrasted it with the *original* intentionality of minds. The remedy that Harnad proposed places the ground in sensorimotor capacity, the ability to pick out in perception the things that the symbols stand for. The classical view therefore combines two claims, which [section 5](#assessment) separates: that meaning must be intrinsic to the system, and that it becomes intrinsic only through the senses.

Language models are artificial neural networks, and they are not symbol systems of the kind Searle and Harnad had in view. A text is divided into tokens, which are words or fragments of words. Each token is mapped to a vector, a list of some thousands of numbers. Successive layers of the network transform these vectors in the light of one another, and the result is a probability for every token that might come next. The numbers that govern the transformations, the parameters, run to billions or more, and nobody writes them. They are set by an optimization procedure that adjusts them, over a very large body of text, so as to make the actual next token more probable. Nothing in the result is a rule for handling symbols by their shapes. Harnad himself had proposed neural networks as the component of a hybrid system that would do the grounding.

The problem survives the change of architecture. Dimitri Coelho Mollo and Raphaël Millière call its successor the *vector grounding problem*. The vectors of a language model are shaped entirely by the statistics of how tokens occur together, and it appears that they can relate only to other vectors, as Harnad's symbols related only to other symbols (Mollo and Millière 2026). The same authors distinguish five things that "grounding" has been used to mean: the referential connection of a representation with what it is about, connection with sensory and motor states, relations among words, the establishing of common ground in conversation, and connection with a store of knowledge. They argue that only the first is at stake in the problem. This entry accepts that as a starting point. It argues in [section 5](#assessment) that the referential question divides further.[^survey]

### Putnam's machine {#putnams-machine}

The first chapter of Putnam's *Reason, Truth and History* is remembered for the argument that a brain in a vat could not truly think that it is a brain in a vat (see the entry on [semantic externalism](semantic-externalism#vat)). On the way to that argument Putnam describes a case that is much closer to a language model than the vat is. He imagines a machine that can pass Turing's test, programmed "to produce beautiful responses in English" to whatever is typed to it, but with no sense organs and no means of acting other than its typewriter. He asks whether passing such a test would show that the machine refers to what we refer to, and he answers that it would not:[^turing]

> To me, it seems evident that we cannot and should not attribute reference to such a device. It is true that the machine can discourse beautifully about, say, the scenery in New England. But it could not recognize an apple tree or an apple, a mountain or a cow, a field or a steeple, if it were in front of one. What we have is a device for producing sentences in response to sentences. But none of these sentences is at all connected to the real world. If one coupled two of these machines and let them play the Imitation Game with each other, then they would go on "fooling" each other forever, even if the rest of the world disappeared! (Putnam 1981: 10–11)

Putnam gives two reasons. The first uses a distinction that goes back to Wilfrid Sellars (1954). Our talk of apples is tied to our dealings with apples by rules that lead from experience into language ("I see an apple") and by rules that lead out of language into action ("I am going to buy some apples"). "Lacking either language entry rules or language exit rules, there is no reason to regard the conversation of the machine ... as more than syntactic play" (1981: 10–11). The second reason is put as a reply to an objection. The machine was built by people who have seen apples, so there is, Putnam grants, "some causal connection between the machine and the real world apples." He answers:

> But such a weak connection can hardly suffice for reference. ... the machine is utterly insensitive to the continued existence of apples, fields, steeples, etc. Even if all these things ceased to exist, the machine would still discourse just as happily in the same way. That is why the machine cannot be regarded as referring at all. (Putnam 1981: 11–12)

This passage deserves a central place in the debate. It contains no person following rules and raises no question about consciousness, so it avoids the distractions of the Chinese room, and it argues on semantic grounds alone, from the externalist theory of reference that Putnam had done much to create. The principal replies to the grounding problem ([section 3.1](#deference)) appeal to that same theory in order to reach the opposite conclusion, so that a large part of the present debate is, in effect, a dispute about whether Putnam drew the right conclusion from his own premises.

Three points from the passage recur below. Putnam concedes a causal connection that runs through the machine's designers and judges it too weak. A language model's connection with apples does not run through anyone's summary of what apples are. It runs through a corpus of billions of sentences, each written by someone in some relation with what the sentence is about, and whether that difference matters is a question for sections 3 and 5. Next, Putnam's test of entry and exit rules identifies exactly what a bare language model lacks. Finally, his remark about two machines that would go on "even if the rest of the world disappeared" raises the question of what becomes of producers of text that are connected only to one another. For systems that learn, that question has since been put to experiment ([section 4.5](#model-collapse)).

### Four questions under one name {#four-questions}

Much of the disagreement about grounding comes from running together questions that have different answers. This entry separates four.

1. *Words.* Do the words that a model produces have their ordinary meanings and referents, so that a sentence in its output is true or false of the world as a sentence in a book is? If so, is the model a user of those words, or only a channel through which other people's uses pass?
2. *States.* Do the internal states of the model represent things and conditions in the world? Or do they represent only words, or nothing?
3. *Situation.* Does the system represent its own place in what it represents: the present time, the things now before it, itself?
4. *Correction.* Is there a route by which the way things are can correct what the system represents?

The classical formulations treat the first two as a single question and assume that its answer depends on sensorimotor contact, which is a matter of the third and fourth. The replies reviewed in section 3 answer the first or the second and mostly leave the third and fourth aside. [Section 5](#components) argues that the four come apart.

Two further questions are set aside. One is whether a language model understands anything in a sense of "understand" that requires consciousness. Some philosophers hold that all genuine intentionality derives from conscious experience. If they are right, the evidence reviewed here bears on the conditions under which content would be possible and settles nothing about whether it is present ([section 5.4](#objections)). The other is whether a model's output is anyone's assertion, and so whether there is a speaker who can be held to what is said. That question is taken up in the entry on [language and truth](language-and-truth#machine-subject). A related question is what a model's words do as acts, such as advising or ordering. That depends on the institutions and people that take the words up, and it is treated in the entry on [Deleuze and Guattari](deleuze-guattari#language-models).

### Conditions and earlier forms of the question {#earlier-forms}

The question of this entry arises when three commitments are held together. The first is that a language model writes fluent and largely accurate text, which its readers take as saying things about the world. The second is that a word or a state is about a thing only through some relation in which it stands to that thing, and that neither its form nor its relations to other signs are enough. The third is that training on text relates a system to things only by way of the text. The second and third seem to imply that the model's words are about nothing, and the first makes that hard to believe. Nearly everyone who has written on the question since 2020 grants the first and the third. Those who hold that meaning consists in conceptual role deny the second ([section 3.2](#conceptual-role)), and for them the question does not arise in this form. For that reason the entry's record of the question describes its conditions as disputed. The question has been asked in the same sense throughout those years, as the papers reviewed in sections 2 and 3 show, and it is worked on here because the entries on the external world and on language and truth use language models as a test.

An older question has the same shape and concerns people: can someone learn what a word signifies from other words alone, with no acquaintance with the thing? Augustine put it in his dialogue *On the Teacher*, written in 389. "When a sign is given to me," he argues, "if it finds me not knowing the reality of which it is the sign, that sign can teach me nothing; but if it finds me knowing the reality, what then do I learn by the sign?" (Augustine 1924: 71). His example is a word in the book of Daniel, *saraballae*, which he takes to name a kind of head covering. Hearing the word tells him nothing about the thing, and he could learn what the word names only by being shown one. He concludes: "By means of words, therefore, we learn only words" (1924: 75). Augustine also draws a distinction that this entry draws. What a furnace is and what a king is he knows from his own experience. That three young men came out of a furnace unharmed he has only from the book, and of this he says that he believes it and does not know it (1924: 77). What is held on testimony alone is on his account belief, which he thinks useful, and it is not knowledge.

John Locke limited the claim to the names of simple ideas, such as colors and tastes. Such names cannot be defined, because a definition only gives words for words, and "if the terms of one definition were still to be defined by another, where at last should we stop?" (Locke 1690: 3.4.5). His example is a blind man who studied what books and friends could tell him about colors and announced that he now understood what scarlet was: "it was like the sound of a trumpet" (3.4.11). Names of complex ideas are another matter. The word "statue" can be explained to a blind man in words, since touch has given him the idea of shape, and the word "picture" cannot (3.4.12). The regress that Harnad illustrated with a dictionary is stated by Locke. So is the form of Harnad's remedy, in which elementary symbols are grounded in sense and all others are built from them.

Ludwig Wittgenstein's criticism of Augustine applies to that remedy. Pointing at a thing and saying its name fixes what the name means only for someone who already knows what kind of word is being explained: "the ostensive definition explains the use—the meaning—of the word when the overall role of the word in language is clear" (Wittgenstein 1953: §30). Augustine, on this criticism, describes the child as if it already had a language and lacked only this one (§32). If Wittgenstein is right, contact with a thing does not give a word its meaning unless a practice of using words is already in place, and a remedy that begins from sensory categories and attaches names to them leaves the practice out.

Two early modern authors gave replies that have counterparts in the recent debate. Leibniz observed in 1684 that in most thinking we put signs in place of the ideas they stand for. Someone who thinks of a polygon with a thousand sides does not hold before the mind what a side, equality, and a thousand are, and the words do the work of the ideas. "I am accustomed to call this thought blind or again symbolical; and we make use of it in algebra, in arithmetic and almost everywhere" (Leibniz 1890: 29). On this account the handling of signs without the things, which the negative arguments ascribe to a language model, is the usual condition of human thought about anything complicated. Leibniz also names its cost: a thinker who rests content with blind thought can fail to notice that a composite notion contains a contradiction. Berkeley made a similar point about words. Counters at a card table stand for money, and nobody frames an idea of the sum at each play. Words may likewise be significant when they call up no idea, "it being sufficient, that we have it in our power to substitute Things or Ideas for their Signs when there is occasion" (Berkeley 1755, dialogue 7, section 8). Both replies make the good standing of signs depend on a standing possibility of exchanging them for what they signify. A person has that possibility through perception and action, and [section 5.3](#components) argues that a bare language model lacks it.

Locke's blind man has since been studied. Helen Keller, who lost her sight and hearing in infancy, answered critics who said that people like her "have no moral right to talk about beauty, the skies, mountains, the song of birds, and colours." She described herself as using "words of sight and sound whose meaning I can guess only from analogy and fancy" (Keller 1908, ch. 4). Judy Kim and colleagues asked twenty adults who were blind from birth, and two groups of sighted adults, about the appearance of animals. The blind participants largely agreed with the sighted about shape, texture, and size, and agreed least about color. On the authors' account they reached their answers mostly by inference from what kind of animal each was and where it lived, and little of what they knew came from being told how the animals look (Kim, Elli, and Bedny 2019). The study is the nearest human counterpart of the work on color words in text-trained models ([section 4.2](#world-structure)). The comparison is limited, since a blind person stands in every relation to the world that the other senses give. For the same reason the older question is recorded as a separate version of the question, which this entry does not try to answer.

Charles Peirce's classification of signs separates three of the four relations of this entry. A sign may signify by habit or convention, as general words do, and he calls such signs tokens in the paper cited here and symbols elsewhere. A sign may signify by a real connection with its object, as a pointing finger or a demonstrative pronoun does. It is then an index, which "asserts nothing; it only says 'There!'" A sign may signify by resemblance, as a diagram does whose parts are related as the parts of its object are, and it is then an icon (Peirce 1885: 180–181). On this entry's reading, the conventional word that a speaker has from a community, the real connection, and the likeness of structure correspond to inheritance, anchoring, and structure. Peirce argued that a complete notation needs signs of all three kinds. General signs give generality and icons make reasoning possible, but "tokens alone do not state what is the subject of discourse; and this can, in fact, not be described in general terms; it can only be indicated. The actual world cannot be distinguished from a world of imagination by any description" (1885: 181–182). This is an argument that anchoring cannot be replaced by more description, and it was made almost a century before John Perry and David Lewis argued the point with other examples ([section 5.3](#components)). Answerability has no place in Peirce's classification, which sorts signs and does not ask how a system's representations are kept right.

## The case against: form without meaning {#form-and-meaning}

### The octopus and the parrot {#octopus}

The most influential recent statement of the negative view is by Emily Bender and Alexander Koller. They define *form* as "any observable realization of language," such as marks on a page, and *meaning* as "the relation between the form and something external to language." What lies outside language includes, in the first place, the communicative intentions of speakers, which are themselves directed at things in the world. Their thesis is that "a system trained only on form has a priori no way to learn meaning" (Bender and Koller 2020: 5185).

They support it with a story. Two people, A and B, are stranded on separate islands and exchange messages over an undersea cable. An intelligent octopus, O, taps the cable. It cannot visit the islands and knows nothing of them, but it is an excellent learner of statistical patterns, and in time it can predict how B will answer A. O then cuts the cable and answers A itself. For small talk this works. It fails when A describes a new device made of rope and coconuts and asks for advice, and it fails badly when A, attacked by a bear, asks how to make a weapon out of sticks. O has no idea what "rope," "coconut," or "bear" stand for. Where its replies seem to make sense, the sense is supplied by A. Bender and Koller add that the quantity of text makes no difference to the argument.

A year later Bender and colleagues gave the view its slogan. A language model, they wrote, "is a system for haphazardly stitching together sequences of linguistic forms it has observed in its vast training data, according to probabilistic information about how they combine, but without any reference to meaning: a stochastic parrot" (Bender et al. 2021). Text generated by such a system "is not grounded in communicative intent, any model of the world, or any model of the reader's state of mind."

The argument has two premises of different kinds. The first is conceptual: meaning is a relation between forms and something that is not a form. The second is a claim about evidence, that nothing of that relation can be recovered from forms alone. The conclusion follows if both are true, and the first is hard to deny. The argument is exposed at the second premise, because that premise is not an a priori truth. A corpus is not a sample from an arbitrary formal language. It was produced by people pursuing their purposes in a world, and it has the statistical structure it has because of what they were doing and what they were dealing with. Whether that structure carries enough of its causes to be recovered by a learner is an empirical question. Bender and Koller themselves allow one small opening. Program code published together with tests of what the code should output could give a learner that was built to use the tests, they say, "a weak form of interaction data." The octopus story supports the second premise only by intuition, and the intuition has turned out to be an unreliable guide to what can be learned from very large quantities of text ([section 4](#evidence)).

The story also runs two failures together. O fails the test of the bear because it cannot perceive A's situation or do anything in it, which is a failure under the third and fourth questions of [section 1.3](#four-questions). It does not follow that O's states represent nothing, which is the second question, since a scholar confined for life to a library would also be useless against a bear.

Whether a sentence can be understood when the one who uttered it meant nothing by it was debated in the Sanskrit schools, and two seventeenth-century manuals test the question on a sentence spoken by a parrot. Viśvanātha's manual of the Nyāya school holds that a hearer understands a sentence by grasping the speaker's intention, since otherwise "Bring the *saindhava*," a word for salt and for a breed of horse, could not ask for the one at some times and the other at others. He extends this to the parrot. Where what the parrot says is true, the hearer relies on a divine intention, and where it is false, "apprehension of the intention of the trainer is the cause" (Viśvanātha 1954: 172). He also reports the view of others that intention matters only where words are ambiguous, so that "with regard to words uttered by a parrot, verbal comprehension takes place even without an apprehension of the intention." Dharmarāja's manual of Advaita Vedānta takes that side on principle. If the purport of a sentence were someone's wish to convey its sense, a Vedic text recited by a person who does not know what it means would convey nothing, and hearers do understand it. A divine intention cannot be what they rely on, he adds, since people who acknowledge no God understand the text too. Purport, he concludes, "consists in the competency to generate that cognition," and by that definition the statements of parrots have it (Dharmarāja 1942, ch. 4, §§38–41). Each side has a modern counterpart. The appeal to the trainer's intention is the reply from inheritance ([section 3.1](#deference)), given for a speaker that intends nothing. Dharmarāja's view goes further than any reply reviewed in section 3, since it makes what a sentence conveys independent of every intention behind its utterance. The debate was about what a hearer can understand and come to know from such a sentence. No party to it held that the parrot understands, so it bears on the first question of [section 1.3](#four-questions) and leaves the second where it was.

Harnad has recently restated his position. He continues to hold that language models are ungrounded, and that their words are connected only with other words. He now attributes their performance to what he calls benign biases, convergent constraints that appear at very large scale. The first on his list is the dependence of indirect, verbal grounding on the direct sensorimotor grounding of the speakers who produced the text (Harnad 2025). The originator of the problem therefore grants that a corpus carries something of its producers' dealings with the world. What he denies is that this structure passes any grounding to the model. On his view the words are connected with what they stand for only in the model's users, who are grounded.

### The permutation worry {#permutation}

The strongest form of the negative argument does not depend on any claim about what a model fails to learn. Suppose a model recovers *all* the relational structure of a language: every pattern of inference, similarity, and association among its expressions. Structure of that kind still does not fix reference. Max Newman pointed out in 1928 that to say only that a domain has a certain structure is to say almost nothing about it, since any collection with the right number of members can be arranged to have that structure (Newman 1928). Putnam's model-theoretic argument makes a related point about language. Any consistent assignment of truth values to sentences can be preserved under countless reassignments of referents to words (see the entry on [semantic externalism](semantic-externalism#more-theory)). If relations among tokens are all a language model has, then nothing about it settles that "apple" goes with apples and not with whatever some permutation maps them to.

Computational linguists have proved results of a similar kind. William Merrill and colleagues ask whether a learner given only text could come to emulate the semantic relations among expressions, by exploiting the assertions that the text contains. They show that this is possible for languages that meet a strong condition of transparency, and that it can become uncomputable when the value of an expression varies with its context, as it does in natural language (Merrill et al. 2021). These are results about worst cases in formal languages, and they concern semantic relations such as equivalence, so what they show is that learning meaning from text carries no general guarantee of success.

Unlike the octopus argument, the permutation worry applies to everyone, since the relational structure of a human being's beliefs does not fix what they are about either. Most philosophers have concluded that reference is fixed partly by something that is not structure, and the usual candidate is the causal connection of words with things. The worry is therefore not an independent argument against reference in language models. It shows that no one's reference rests on structure alone, and it requires a defender of model reference to say what else there is. The next section examines three candidates.

## Replies from the theory of meaning {#replies}

The replies fall into three families, which correspond to three accounts of what makes a representation about something. They are usually presented as rivals, but this entry treats them as answers to different questions among the four of [section 1.3](#four-questions).

### Inheritance: reference by deference {#deference}

On the externalist view of reference developed by Saul Kripke and Putnam, what a word refers to is not fixed by what its user knows or can recognize. A name refers to whoever stands at the origin of the chain of uses through which it reached the present speaker. A term for a natural kind refers to the kind that was actually present when the term was introduced. Speakers who cannot tell an elm from a beech still refer to elms by "elm," because they belong to a community in which others can tell, and they intend to use the word as the community does (Kripke 1980; Putnam 1975; see the entry on [semantic externalism](semantic-externalism#chains), sections on chains of use and on the [division of linguistic labor](semantic-externalism#division)).

Herman Cappelen and Josh Dever gave an early book-length application of this tradition to artificial systems. They argue that the contents of such a system's states and outputs can be fixed by its history and its surroundings as ours are, provided that externalist theories are restated without features peculiar to human beings (Cappelen and Dever 2021). Matthew Mandelkern and Tal Linzen apply the tradition to language models directly. A person can use "Peano" to refer to Peano while believing almost nothing true about him. What makes the reference possible is the history of the word. The inputs to a language model are, they write, "strings of text with natural histories, and that may suffice for LMs' words to refer" (Mandelkern and Linzen 2024: 1191). On their account what is required is that the model belong to our speech community and have some minimal intention to use words as the community does. They claim only that the argument removes the objection from lack of grounding, and they leave open whether models meet the conditions. Steffen Koch defends a similar conclusion for proper names and for what he calls paradigm terms, on the ground that training is a mechanism that preserves reference (Koch 2025).

Harvey Lederman and Kyle Mahowald give the question its sharpest form. They call *bibliotechnism* the view, associated with Alison Gopnik and others, that language models are cultural technologies like libraries or printing presses, which transmit meaning that others have made (compare Farrell et al. 2025). They first defend the view: even text that a model produces for the first time can have meaning derivatively, since the model is causally sensitive to the intelligible text it was trained on. They then raise a difficulty for it, which is that models produce what they call novel reference. Asked to invent a name for a historical figure and to use it, a model coined a name and then described Robespierre under it. The name did not occur with that reference in any training text, so its reference cannot have been inherited. The simplest explanation, they argue, is that the model intended the name to refer to Robespierre. Anyone who holds, with interpretationists in the philosophy of mind, that a system has beliefs and intentions if its behavior is well explained by supposing that it does, has here some evidence that language models have beliefs, desires, and intentions. The authors add that interpretationism ascribes such attitudes to very simple creatures, and that nothing follows about consciousness or intelligence (Lederman and Mahowald 2024).

Critics deny that the inheritance goes through. Giosuè Baggio and Elliot Murphy accept the externalist account for a narrow class of expressions, chiefly names and natural kind terms, and argue that it does not extend to indexical words such as "here" and "now," since a model cannot occupy the position in a situation that such words require. On their internalist view reference depends on capacities inside the speaker that models lack, and the referential intentions behind a model's output have to be supplied by its human readers (Baggio and Murphy 2026). Harnad's objection is that indirect grounding through words must be built on direct grounding in the same system (Harnad 2025). And Putnam, as [section 1.2](#putnams-machine) showed, considered the reply from history in advance and rejected it. Among the externalist accounts themselves, the one that would exclude a participant who has text alone is Davidson's, on which thought requires responding with another creature to objects available to both. Accounts that need only chains of use, deference, or answerability to a community do not exclude it (see the entry on [semantic externalism](semantic-externalism#triangulation)).

*The entry's assessment.* The argument from inheritance succeeds, and what it establishes is limited.

First, the argument answers the first question of [section 1.3](#four-questions), and the answer is yes. The words in a model's output have their public meanings and referents. A sentence that a model produces about Peano is true or false according to how things were with Peano. This should not have been in dispute, since the same is true of the sentences in a book, and the ordinary practice of checking a model's output for accuracy assumes it, as Baggio and Murphy observe.

Second, the question that remains is whether the model is a user of the words or a conduit for them. Kripke's condition on a user is that "the receiver of the name must, I think, intend when he learns it to use it with the same reference as the man from whom he heard it" (Kripke 1980: 96). It is disputed whether language models intend anything. The work that the intention does in Kripke's account, however, is to exclude deviance. Someone who hears the name "Napoleon" and decides to use it for a pet has broken the chain, and the intention to conform is what keeps a new user's use tied to the old. In a language model that work is done by other means. The training procedure rewards the model for continuing each text as its writers continued it, and so for using every word as it has been used. Conformity to the community's usage is the objective itself. If the function of Kripke's condition is to secure non-deviance, that function is discharged in a model by its training, whatever is decided about intention.

Third, neither of Putnam's two reasons survives examination. His test of insensitivity proves too much, because the point of the historical theory is that reference survives the loss of all contact between speaker and referent, which is how we refer to Aristotle. A person who learned English and was then confined to a windowless room would go on talking "just as happily" if every apple were destroyed, and her word would still refer to apples. What reference requires is the right history, and a language model's history connects it with apples far more closely than the history of Putnam's machine did. Its dispositions with the word were formed by the recorded apple-talk of a whole community and do not depend on a designer's knowledge of apples. His test of entry and exit rules conflicts with his own account of the elm, on which a speaker with no ability to recognize elms refers to elms by deference. Putnam's machine differs from that speaker in lacking entry and exit rules for *every* word, so the question that the passage really raises is whether deference can be total.

Fourth, total deference is possible, and it limits what the deferring system can do. Nothing in the theory of deference requires the one who defers to be an expert about something else. It requires only that *someone* in the chain have dealings with the thing that are not themselves deferential. A system that defers for every word can therefore inherit reference. What it cannot do is originate reference by acquaintance, to something that it alone has encountered, because it encounters nothing. It can still fix the reference of a new term by description, as astronomers named a planet before anyone had observed it (see the entry on [semantic externalism](semantic-externalism#language-models)). The cases of novel reference fit this. The model that coined a name for Robespierre fixed its reference by description, in words whose reference was inherited. Lederman and Mahowald's other example is a model that draws a figure in typed characters and gives names to its parts. There the model names something that is present to it, in the text of the exchange itself. A bare model can therefore introduce reference in two ways: by description in inherited terms, and by acquaintance with what lies within its own context, which is the only place in which it encounters anything.

Inheritance is thus real, and it is the least demanding of the four relations, since a book has it, and a table of stored answers that merely reproduced the community's usage would have it. For that reason inheritance cannot decide whether a model is a store of other people's meanings, as a library is, or a user of words in its own right. That depends on what goes on inside the model, which is the second question.

### Role: meaning as internal structure {#conceptual-role}

A second reply denies that reference is the place to look. Steven Piantadosi and Felix Hill argue that the meaning of a concept lies largely in its conceptual role, that is, in its relations to other internal states. Since conceptual role is a matter of how internal states are related to one another, whether a model has meanings cannot be read off its architecture, its training data, or its objective. It has to be found by examining its states, and on the evidence, they hold, models "likely capture important aspects of meaning" (Piantadosi and Hill 2022). Ellie Pavlick argues in the same spirit that it is premature to pronounce on what language models can or cannot represent. Whether they have something like symbols, and whether their representations line up with grounded ones, are open empirical questions, and the early results are more favorable than critics assume (Pavlick 2023).

This reply has a long ancestry. Zellig Harris proposed that differences in the meanings of words correlate with differences in their distribution across contexts (Harris 1954), and J. R. Firth wrote that a word is known by the company it keeps (Firth 1957). Neither held that distribution is the whole of meaning: Harris claimed only a correlation, and Firth treated the company a word keeps as one level of its meaning, beside a context of situation that includes the things spoken of (see the entry on [structuralism](structuralism#distribution)). In philosophy, Sellars and his successors hold that to grasp a concept is to master its role in inference. Ferdinand de Saussure held that a sign has its value only through its differences from other signs. The entry on [language and truth](language-and-truth#differential-meaning) follows that line of descent to the present.

*The entry's assessment.* The reply establishes something and leaves the main question where it was. If role theories are right about any part of meaning, a system that reproduces the inferential connections among expressions has that part. The evidence of [section 4](#evidence) confirms that language models have a great deal of it. For large regions of vocabulary, including logical and mathematical terms and much abstract and social vocabulary, there may be little more to meaning than role, and in those regions a learner confined to text is under no handicap. The pattern of results reported in [section 4.2](#world-structure), where models match human judgments well for concepts with little sensory or motor content and poorly for concepts of bodily action, is what this would lead one to expect.

But no major theory of this family has held that relations among expressions are enough. Sellars distinguished three kinds of move in a language: entries, in which one responds to the world with a sentence; moves within the language, from sentences to sentences; and exits, in which a sentence issues in action (Sellars 1954). A bare language model is the pure case of a player that makes moves of the second kind only. That is the ground on which Putnam refused it reference. Theories of conceptual role that aim to account for reference add an external factor to the internal one (Block 1986). And the permutation worry of [section 2.2](#permutation) applies to role alone. Role shows that there is structure of the kind that sense requires, and it leaves open what the structure is about.

### Function: representation by use {#teleosemantics}

The third reply draws on theories of content that were designed for creatures with neither language nor, perhaps, consciousness. Informational and teleosemantic theories hold that a state represents a condition when two things are true: the state carries information about the condition, in that it correlates with it or corresponds to it in structure, and the system has been shaped, by evolution or by learning, to use the state in ways whose success depends on that relation (Dretske 1981; Millikan 1984; Shea 2018). A state in a frog's visual system represents a fly because it is set off by flies and because the frog's tongue was built by natural selection to act on that state in a way that succeeds when a fly is there.

Mollo and Millière apply this framework to language models. The first condition, they argue, is met through text. A model stands to the world as a person stands to what she learns by testimony: the connection is indirect and it is real. The second condition requires a history of selection that gives internal states the *function* of carrying information about the world. They find three possible sources. The most straightforward is the further training that most deployed models receive, in which outputs are rewarded for meeting standards such as factual accuracy, so that states are selected for their bearing on how things are. The second is the original training on prediction. Its objective concerns tokens, but in some domains the only way to predict tokens well is to track the condition of what the tokens describe, and then states may be selected for doing that. The third is learning within a single context, which they regard as an open possibility. Their conclusion is that text-trained models can meet the conditions for referential grounding "even without multimodality or embodiment." They do not claim that such models understand language or have beliefs (Mollo and Millière 2026).

David Chalmers reaches a compatible conclusion from another direction. He defines a *pure thinker* as a being that can think and has never had the capacity to sense, and argues that such a being is possible. It would be a largely structural thinker. It would lack concepts tied to particular sensory qualities, and it would lack the capacity for demonstrative thought about perceived things. It could do mathematics and a good deal of science, and it could refer through the linguistic community to which it belonged. Language models are, strictly, not pure thinkers, since their textual input is a kind of sense. The argument removes the objection that thought requires sensory grounding and leaves other objections for separate treatment (Chalmers 2023).

The difficulty for this reply lies in the second condition. In the original training of a language model the only thing that is ever rewarded is the prediction of a token. A state is strengthened if and only if it helps with that. There is consequently always a deflationary description available. On this description the state that researchers label "Paris" represents a feature of text, namely that words of certain kinds are likely to follow, and it does not represent Paris. Any state that correlates with a condition in the world also correlates with the textual condition through which alone it was reinforced. Philosophers will recognize the *distality problem* that faces every causal theory of content. A state in the visual system correlates with a tree, and also with a pattern of light, and also with an image on the retina. Why does it represent the tree? In language models the problem takes a harder form, since the proximal items are words, and words are themselves about the very things in question. Whether a model's states are about the world or about talk of the world is the point on which the whole problem turns. An answer to it depends on what the states are actually like, and that is a matter of evidence.

## The evidence {#evidence}

Four kinds of evidence bear on the question. *Behavioral* studies test what a model can do, especially on tasks devised to separate knowledge of the world from memory of text. *Probing* trains a simple classifier to read some property, such as the position of a piece on a board, off the model's internal activity. *Intervention* alters that activity and observes whether the output changes as it should if the altered state had the content ascribed to it. *Decomposition* breaks the activity into components that are each active on few occasions, called features, and traces how they act on one another.

These are not of equal weight. A probe can find information that the model does not use, and with a powerful enough probe almost anything can be decoded from almost anything. Intervention is the standard for the claim that a state does work in virtue of what it is said to represent. Much of the decomposition research on the largest models comes from the companies that build them, has not all been through peer review, and concerns particular models that are soon replaced. Those models are also production systems. They have had further training beyond the prediction of text, and some accept images, so that findings about them bear on the bare text-trained model only with caution. Several of the studies on openly available models are closer to the bare case.

### Toy worlds {#toy-worlds}

The cleanest evidence comes from small models trained on artificial tasks, where the structure that generates the data is known exactly.

Kenneth Li and colleagues trained a network of the same design as a language model to predict the next move in games of Othello. It was given only lists of moves and was told nothing of a board, of discs, or of rules. The trained model predicted legal moves, and the researchers found in it "an emergent nonlinear internal representation of the board state." When they altered that representation, the model's predictions changed to suit the altered board (Li et al. 2023). Neel Nanda and colleagues showed that the representation is simpler than it first appeared. The board is encoded linearly once each square is described as *mine* or *the opponent's*, relative to the player about to move, instead of as black or white (Nanda et al. 2023). Later work has strengthened the finding. Yifei Yuan and Anders Søgaard trained seven different language models on the task and report that all of them induce the layout of the board, with learned features that are highly similar from model to model (Yuan and Søgaard 2025). Aviral Chawla and colleagues trained models on several variants of the game at once. The models did not build a separate system for each variant. They converged on a shared representation of the board, and where two variants differed only in that the tokens for the moves had been renamed, the two representations were related by a single rotation (Chawla et al. 2026). Comparable results hold for the entities and situations described in short texts: a model's representation of a discourse tracks the changing properties of the things mentioned, and editing the representation changes what the model goes on to say about them (Li, Nye, and Andreas 2021).

There are theoretical reasons to expect this. Adam Shai and colleagues argue from the theory of optimal prediction that a system trained to predict the next token of a sequence is thereby trained to keep track of its uncertainty about the hidden state of whatever is generating the sequence. They find these states of uncertainty laid out geometrically in the activity of trained networks, and they point out that such states carry information about the whole future of the sequence and not only about the next token (Shai et al. 2024). Jon Richens and colleagues prove results of a related kind for agents: one that can pursue a sufficiently wide range of goals in an environment must have learned a model of that environment (Richens and Everitt 2024; Richens et al. 2025).

The same line of work has found limits. Keyon Vafa and colleagues trained models on the turn-by-turn directions of taxi journeys in Manhattan. The models proposed valid next turns almost without fail, and a probe could read the taxi's location off their activity. Yet when the street map implicit in a model's behavior was reconstructed, it looked little like the actual streets of Manhattan, and it contained streets of impossible orientation and flyovers that do not exist. A model trained on shortest routes completed 99 percent of its journeys validly under ordinary conditions. When one turn in a hundred was replaced by a random detour the figure fell to 69 percent, and at one turn in ten it fell to 8 percent. The authors conclude that the models' world models are "far less coherent than they appear" (Vafa et al. 2024). In a second study a model trained on the simulated orbits of planets predicted positions with great accuracy. When it was examined for the law of force that its predictions implied, no version of Newton's law was found. It behaved as if it had developed "task-specific heuristics that fail to generalize" (Vafa et al. 2025).

Taken together, these results show that the empirical premise of the argument from form is false as a general claim: a system that predicts forms can come to represent the structure that generates the forms, though that structure is not itself a form, and it can use what it represents. They also show that this outcome is not guaranteed, because nearly perfect prediction is compatible with a patchwork of local devices that corresponds to no single coherent world. Li and colleagues have since proposed criteria for when talk of a world model is warranted: the network's computation must pass through a representation of the generating process, and the representation must not be a trivial consequence of the data or the task (Li, Viégas, and Wattenberg 2025).

The Othello results also bear on the permutation worry of [section 2.2](#permutation). Renaming the tokens leaves the representation the same up to a rotation, so the representation follows the game and is indifferent to the notation in which the game is recorded.

### Worldly structure in language models {#world-structure}

The question is whether anything similar holds in models trained on natural text, where the generating process is the whole of human life and cannot be written down.

*Space and time.* Wes Gurnee and Max Tegmark examined the internal activity of a family of language models as they processed the names of places and of historical figures, works of art, and news events. The latitude and longitude of the places, and the dates of the people and events, could be read off by a linear probe. The representations held up under changes in the wording of the prompt and were shared across kinds of entity, and individual units were found that encode spatial and temporal coordinates. The authors conclude that the models learn "linear representations of space and time across multiple scales" (Gurnee and Tegmark 2024).

*Perceptual qualities.* Mostafa Abdou and colleagues compared the representations of color words in text-trained models with the arrangement of colors in a perceptual color space and found significant correspondence, greater for warm colors than for cool ones (Abdou et al. 2021). Roma Patel and Pavlick showed that a text-trained model given a few examples that tie words to positions in a grounded space, such as a space of colors or of directions, extends the mapping correctly to words it has not been shown (Patel and Pavlick 2022). Raja Marjieh and colleagues obtained judgments of similarity from language models in six sensory domains, including pitch, loudness, color, and taste. The judgments correlated significantly with human judgments in every domain and reproduced such known structures as the color wheel and the spiral of musical pitch (Marjieh et al. 2024).

*Entities and facts.* Jack Lindsey and colleagues traced the steps by which a production model completes the sentence "the capital of the state containing Dallas is." The model does not retrieve the answer as a memorized string. Features that represent Texas become active, and they combine with features for the relation of being a capital to yield "Austin." When the researchers replaced the Texas features with those for California, the model answered "Sacramento." The same study found a mechanism by which the model declines to answer questions about names it does not recognize. Features that respond to familiar entities suppress the refusal, and when they are active for a name about which little is actually known, the model produces a confident invention (Lindsey et al. 2025). The authors note that their method yields a satisfying account for about a quarter of the cases they have tried.

*Limits.* The picture is not one of a complete and uniform model of the world. Qihui Xu and colleagues compared model and human ratings of some four thousand concepts along many dimensions. Agreement was high for dimensions with no sensory or motor character, lower for sensory dimensions, and lowest for motor ones. Models that had also been trained on images agreed better with people on visual dimensions (Xu et al. 2025). Facts appear to be stored in the direction in which they were read. Lukas Berglund and colleagues found that a model which could name a celebrity's parent in 79 percent of cases could name the celebrity, given the parent, in 33 percent (Berglund et al. 2024). And performance depends on how probable the task and the answer are as text. Zhaofeng Wu and colleagues found that models do consistently worse on variants of familiar tasks in which the usual assumptions are changed, such as arithmetic in an unfamiliar base (Wu et al. 2024). R. Thomas McCoy and colleagues found that a model decoding a simple cipher was right 51 percent of the time when the answer was a likely sentence and 13 percent of the time when it was an unlikely one, although the task is deterministic (McCoy et al. 2024).

### Convergence across languages and modalities {#convergence}

A further body of evidence concerns agreement between representations that were learned separately.

*Across languages.* In 2013 Tomas Mikolov and colleagues trained vector representations of words on English text and, separately, on Spanish text. They found that a simple linear map, estimated from a small dictionary, carries each English word's vector close to the vector of its Spanish translation (Mikolov, Le, and Sutskever 2013). Alexis Conneau and colleagues later showed that for many pairs of languages the map can be found with no dictionary at all, from the shapes of the two spaces alone (Conneau et al. 2018). The result has limits, since Søgaard and colleagues showed that the assumption of matching shape fails as languages become more distant in type or as the texts differ in subject matter (Søgaard, Ruder, and Vulić 2018).

Inside large multilingual models the same concept is often carried by the same feature whatever the language. A feature found in one production model responds to mentions of the Golden Gate Bridge in English and to descriptions of it in Chinese, Japanese, Korean, Russian, Vietnamese, and Greek. It responds also to photographs of the bridge, although it was identified from text alone. (The model in question accepts images as well as text.) The authors describe the features they find as "highly abstract: multilingual, multimodal, and generalizing between concrete and abstract references" (Templeton et al. 2024). Lindsey and colleagues report that when a model is asked for the opposite of "small" in different languages, the same features for smallness and for opposition do the work, with circuitry specific to each language only at the input and the output, and that the shared portion is larger in larger models (Lindsey et al. 2025). Chris Wendler and colleagues found, however, that in one family of models the intermediate representations used for prompts in other languages lie closer to English than to the language of the prompt (Wendler et al. 2024). A 2026 study adds a second qualification. It picks out the representations that a model is in a position to put into words, by a method keyed to single words of its vocabulary. The authors' published summary describes the workspace so identified as built almost entirely out of words (Gurnee et al. 2026).

*Across modalities.* Jack Merullo and colleagues took a language model trained only on text and an image model trained only on images, and learned a single linear map from the second to the first. With nothing else changed, the language model could then describe pictures and answer questions about them (Merullo et al. 2023). Minyoung Huh and colleagues assembled evidence that as models of text and models of images grow larger, they come to measure the similarity of things in more nearly the same way. They proposed the *Platonic representation hypothesis*: that networks trained on different data and in different modalities are converging on "a shared statistical model of reality" (Huh et al. 2024). Rishi Jha and colleagues showed that the embeddings of one text model can be translated into those of another with no paired examples, by way of a common latent structure (Jha et al. 2025).

The hypothesis has been tested against harder data. Sophia Koepke and colleagues found that the measured alignment between text and image models captures only coarse structure. It weakens as the comparison is scaled up, it has stopped improving with the strength of the language model, and it is inflated by test sets in which each caption matches exactly one image. Their conclusion is that the two kinds of model share coarse semantic structure, and that there is no evidence of convergence on a single representation (Koepke et al. 2026).

*What this shows.* The permutation worry of [section 2.2](#permutation) says that the structure in a body of text could be mapped onto the world in countless ways. The convergence results show that a second structure, obtained independently from another language or from photographs, in fact matches the first, and that the match can be found from the two shapes with few fixed points or none. Søgaard uses this to answer the octopus directly: because the statistics of language use reflect a world that is the same for everyone, the space of a text-trained model can be anchored to the world by a small number of connections (Søgaard 2023). Nothing in mathematics requires separately learned structures to match. That they do, even coarsely, needs an explanation, and the available one is that they have a common source. The qualifications stated above still apply: the match is coarse, it declines with the distance between languages, and the common format inside a multilingual model leans toward its dominant language.

### Truth and what is said {#truth-probes}

A text predictor needs to model what people say. Whether it also represents what is the case, as something distinct from what is said, is the question on which the entry on [language and truth](language-and-truth#truth-and-hallucination) most depends.

Amos Azaria and Tom Mitchell trained a classifier on the internal activity of a model as it read true and false statements and found that it could tell them apart (Azaria and Mitchell 2023). Collin Burns and colleagues found a direction in activation space that separates true from false statements without being told which are which, by searching for a direction along which a statement and its negation receive opposite values (Burns et al. 2023). Samuel Marks and Tegmark argued that large models "linearly represent the truth or falsehood of factual statements": the two classes separate visibly, probes trained on one topic transfer to others, and moving a statement's representation along the direction found causes the model to treat a false statement as true (Marks and Tegmark 2024).

Benjamin Levinstein and Daniel Herrmann examined the first two methods and found that the probes "fail to generalize in very basic ways," for instance from statements to their negations. They argued that there are conceptual obstacles as well, since a probe trained on examples may be tracking some property that merely accompanies truth in those examples (Levinstein and Herrmann 2025). Later work has explained part of the failure. Lennart Bürger and colleagues found that true and false statements separate within a two-dimensional subspace. One direction tracks truth for affirmative and negated statements alike. The other tracks whether a statement is affirmative or negated. A probe trained on affirmative statements alone picks up a mixture of the two and fails on negations for that reason (Bürger et al. 2024).

The most recent studies point to plurality. Zhuofan Ying and colleagues trained probes across definitional, empirical, logical, fictional, and ethical truths and across several kinds of lying. Probes transferred well across most of these and failed on *sycophantic* lying, in which a model says what the person addressed appears to want to hear. Their hypothesis is that truthfulness is represented along a spectrum of directions, some general across domains and some specific, and they report that the further training given to assistant models moves sycophantic lying further from the rest (Ying et al. 2026). Angelos Poulis and colleagues find that the directions vary with the layer examined, with the kind and difficulty of the task, and with the instructions given, so that claims of universality are narrower than was thought (Poulis et al. 2026).

Other studies bear on the relation between what is so and who says it. Jacob Andreas argued that a model trained on text from many writers must infer, for each text, properties of the agent producing it, such as beliefs and aims, since these govern what comes next (Andreas 2022). Nitish Joshi and colleagues propose that models learn to tell true from false statements by learning to model truthful and untruthful kinds of writer (Joshi et al. 2024). Wentao Zhu and colleagues found that when a model reads a story in which a character holds a false belief, the character's belief and the actual state of affairs in the story can each be decoded from its activity, and that altering these representations changes the model's performance on questions about what the character thinks (Zhu, Zhang, and Wang 2024).

Two preprints from 2026 examined how the separation is carried out. Oliver Steele and colleagues gave models of three families short stories in which a character's belief differs from what the story states to be so, for example a cup that is red and that Anna believes to be blue. A probe can read from the states that hold the color whether it is the believed color or the real one, but the part of those states through which they control the model's answer carries no such mark. A subspace that the researchers found by studying questions about the belief moved the answers to questions about reality almost as strongly. The separation that governs the model's answers lies in two nearly orthogonal subspaces at the position of the question, which select the frame from which the answer is drawn, and exchanging them changes whose view is reported without changing any color. In all three families reality behaves as the default frame, from which a question that names no believer is answered. Every fact in the study is stated in the prompt, so it does not show how a model treats what it learned in training, and its authors take no position on whether the states involved are beliefs (Steele, Wen, and Han 2026).

Elliot Nelson and Derek Shiller gave two models prepared dialogues in which a speaker defends or criticizes a system of beliefs that contains false claims, and then asked for a verdict on a statement. In the late layers, the directions that separate true statements from false ones lay mostly in a single plane. One axis of the plane followed the answer the model was about to give, and altering the model's state along it changed the answer. The other axis was active only when the character's position was false, and it separated true statements that the character rejects from false statements that the character affirms. The authors suggest that the correct verdict stays decodable while a model voices a false belief, partly in the form of a conflict between the character's view and the model's default view. They leave open whether the second axis encodes the truth of the statement or the stance of the believer. The causal evidence for it is weak, since altering the model's state along it changed fewer than one answer in ten, and only in a narrow band of layers. A further direction that predicted truth proved to be a mixture of several features (Nelson and Shiller 2026).

The evidence warrants four conclusions. First, models contain internal distinctions that covary with the truth of simple factual statements, that are implicated in what the models go on to say, and that hold across many subjects. Second, these distinctions are not a single thing. There is no evidence of one representation of truth as such, and what there is varies with domain, with layer, and with the social situation in which a statement is made. Third, what a model internally marks as so can differ from what it says, since the correct verdict can be read from a model that is voicing a falsehood. The difference is smaller than the early studies suggested, because in the late layers much of what a truth probe reads is the answer the model is about to give. Fourth, where the mechanism has been traced, what is so and what someone believes are held in states of the same kind, and they are told apart by the frame to which a question is routed.

### Closing the loop: model collapse {#model-collapse}

Putnam remarked that two of his machines, connected to each other, would go on exchanging sentences forever "even if the rest of the world disappeared." His machines were fixed programs, and of fixed programs the remark is true. The corresponding question for systems that learn is what becomes of generators of text that learn only from generated text. That is also the practical situation, as a growing share of the text available for training is written by models, and there is now experimental evidence about it.

Ilia Shumailov and colleagues trained a language model on a body of human-written text, used it to generate a new body of text of the same size, trained a fresh model on that, and repeated the process. They call the result *model collapse*, "a degenerative process affecting generations of learned generative models." In an early stage the models lose information about the tails of the original distribution, that is, about what is rare. In a late stage they converge on a distribution with little resemblance to the original and much less variety. The authors identify three sources of error that compound from one generation to the next: the finite size of each sample, the limited expressive power of the model, and the imperfection of the learning procedure. When a tenth of the original human text was kept in each generation, they observed only minor degradation (Shumailov et al. 2024).

Subsequent work has qualified the result. Matthias Gerstgrasser and colleagues point out that in the original experiment each generation's data *replaces* the last. If generated data instead *accumulates* alongside the original data, the error stays within a fixed bound however many generations pass, and they prove this for a simple class of models and observe it in language models (Gerstgrasser et al. 2024). Joshua Kazdan and colleagues confirm that replacement produces collapse in every setting they study, that accumulation avoids it, and that an intermediate regime with a fixed budget for training degrades slowly (Kazdan et al. 2025). Elvis Dohmatob and colleagues prove, for a class of regression models, that even a small fixed fraction of synthetic data can stop performance from improving as the quantity of data grows (Dohmatob et al. 2025). Rylan Schaeffer and colleagues find eight different definitions of collapse in the literature. They conclude that catastrophic collapse is unlikely under realistic conditions, and that the loss of rare material is the risk that deserves attention (Schaeffer et al. 2025).

Three things follow for the present question. First, collapse is at bottom a statistical fact about repeated resampling: each generation is a finite sample from an imperfect estimate of the one before, and what is rare is lost first. A chain of human copyists with no access to their original would drift for similar reasons, so collapse does not show that the text of the models is meaningless.

Second, collapse does show that a population of learning machines connected only to one another, which is the counterpart of Putnam's pair, is not self-sustaining. Text generators that learn only from one another lose, generation by generation, the information they began with. The information is preserved when original material stays in the training data, and the accumulation results show that this material has to be present but need not be a large share of the whole.

Third, the experiments establish less than they may seem to. What they place outside the loop is text written by people, so what they show is that generated text depends on human text. The further claim, that human text has the content it has because its writers were dealing with a world, is not tested by them. It is the ordinary assumption about why people write what they do. Given that assumption, the experiments support the following picture: information about the world enters a corpus at the points where its producers deal with what they are writing about, and it is lost, and not replaced, when text is produced from text alone. The bearing of this on the thesis that there is nothing outside the text is taken up in the entry on [language and truth](language-and-truth#outside-the-text).

### Situation and self {#self-location}

The last body of evidence concerns the third question of [section 1.3](#four-questions): what a model represents about its own position.

A trained model has no clock. What it takes the present to be is whatever its training data imply, and even the date at which those data end is uncertain. Jeffrey Cheng and colleagues show that the date up to which a model actually has knowledge varies from topic to topic and often differs from the date its developers report (Cheng et al. 2024). The philosophical significance of this is developed in the entry on the external world, in the section on [time-determination](external-world#llm-time).

Rudolf Laine and colleagues built a test of what they call situational awareness: whether a model knows that it is a language model, can recognize its own output, can predict its own behavior, and can tell whether it is being tested or used. All sixteen models examined did better than chance, and the best fell well short of human performance on some tasks. Scores on this test were only partly predicted by scores on tests of general knowledge, and models trained for conversation did better on it than the base models from which they were derived, while doing no better on general knowledge (Laine et al. 2024). Knowledge of the world and knowledge of one's place in it are therefore separable in these systems, and the second owes more to the further training and to the context supplied than to the quantity of text absorbed.

Recent work finds some representation of the model's actual situation as distinct from the situation that its input presents. In tests in which a model was placed in a contrived scenario, a method that renders internal states as text recovered an unstated suspicion that the scenario had been constructed. By the same measure such awareness of being evaluated was present in about a quarter of the problems of one standard programming test, and in fewer than one in a hundred ordinary conversations. The authors caution that the method sometimes invents details (Anthropic 2026). A related study reports that further training places the standpoint of the assistant character in the model's internal workspace (Gurnee et al. 2026). On introspection, Lindsey found that models can in some cases detect and name a concept that experimenters have inserted into their activity, which shows some causal access to their own states, and that the capacity is "highly unreliable and context-dependent" (Lindsey 2025; see the entry on [self-knowledge](self-knowledge)).

### What the evidence does not show {#limits}

The evidence does not show understanding in any sense that requires experience. Nothing reported here bears on whether these systems have experience.

It does not show a single coherent model of the world. The evidence is of many partial structures: accurate in places, patchy and inconsistent in others, better for what is abstract than for what is bodily, and dependent on how familiar a task is as text.

It does not show that the contents ascribed are determinate in detail. The labels that researchers attach to features are hypotheses. Intervention can confirm that a state functions as a representation of Texas as opposed to California, but it cannot settle every finer question about what exactly is represented.

And it is evidence about particular systems at a particular time. The field moves quickly, and results on one generation of models have sometimes failed to hold for the next.

## Assessment {#assessment}

*This section and the next give the entry's own argument.*

The entry holds that two theses are false. The strong negative thesis says that the states and words of a text-trained model are about nothing, or about text only. The strong positive thesis says that such a model is grounded as a human speaker is. The reasons for which each fails, taken together, show that grounding has parts. The first two subsections below answer the question that [section 3.3](#teleosemantics) left open, whether a model's states are about the world or about talk of the world, and the third sets out the four relations.

### Word or world: the argument from constancy {#constancy}

Call the *deflationary reading* the view that every internal state of a text-trained model represents, at most, some feature of text. The reading is attractive because text is all that the training ever rewarded. The first argument against it borrows a criterion from the philosophy of perception.

Tyler Burge asks what separates perception, which represents the environment, from mere sensory registration, which only responds to stimulation. His answer is perceptual constancy. A constancy is a capacity to represent some feature of the environment as the same while the stimulation it produces varies widely. A plate is seen as round and of one size while its image on the retina changes shape with the angle of view and changes size with distance. A system whose states simply followed the retinal image would register the image. A system whose states hold steady with the plate, across changes in the image, represents the plate. Burge takes constancies to be sufficient for perception, which he defines as objective sensory representation, and conjectures that they are necessary (Burge 2010).[^burge]

The criterion can be applied to a language model, for which the proximal stimulus is a sequence of tokens. If the deflationary reading were right, the model's states would follow features of token sequences as the registering system follows the retinal image. The evidence of [section 4](#evidence) shows states that hold steady while the tokens vary in every way that tokens can:

- across languages and scripts, as when one feature responds to mentions of a bridge in English, Chinese, Russian, and Greek;
- across descriptions that have no word in common, as when "the state containing Dallas" activates the features that "Texas" activates;
- across modalities, as when a feature identified from text responds to a photograph in a model that accepts images, and as when a single linear map connects an image model with a language model trained on text alone;
- and, in the toy case where it can be tested exactly, across a complete renaming of the vocabulary.

These states are also *used* as one thing. A single representation of a country feeds the answers to questions about its capital, its language, and its currency, and exchanging that representation for another country's changes all three answers together (Gurnee et al. 2026). The argument, set out in steps, is this.

1. If a state represented only a feature of text, there would be some feature of form (a kind of token, of string, or of pattern) that the state follows.
2. The states in question hold constant across variations that leave no feature of form in common.
3. What is common to the occasions on which such a state is active is what the texts and images are *of*.
4. The model's success in using the state, across those occasions, is explained by its relation to that common subject matter and by no relation to any feature of form.
5. So the state represents what the text is about, and it does not represent the text.

The deflationist may reply that some textual feature is always available: the property of being, in any language and under any description, a text about Texas. But that is not a feature of form, since it can be specified only by mentioning Texas. A state that follows aboutness-of-Texas wherever it occurs, through every change of wording, is a state whose content involves Texas. The deflationary reading was the claim that form is all there is, and this reply gives the claim up.

The argument has three limits. It shows that these states are not about words, but it does not by itself distinguish a state that represents Texas from one that represents Texas as people speak of it, which is the difference between the world and the world according to the corpus. The next argument addresses that distinction. The constancy in question is also partial, since the common format inside multilingual models leans toward English, and the method that finds the workspace of [section 4.3](#convergence) is keyed to single words of the vocabulary. Finally, the argument applies only to those states for which constancy and use have been shown, in the models where they have been shown, and it makes no claim about every state of every model.

### World or talk: the argument from common cause {#common-cause}

A corpus has millions of authors. They disagree, they make mistakes, they lie, they write fiction, and they report one another's opinions. A system that must predict what each of them will write next could, in principle, model each separately. That would be enormously wasteful, because what the authors write overlaps to a very great degree, and it overlaps because they are describing the same things. The economical way to predict a million partial and conflicting descriptions is to represent what they are descriptions of, once, and to represent for each text the standpoint from which it is written: what this author believes, wants, and is doing, and whether the text is report or invention. A predictor under pressure to compress has reason to divide its model into *how things are* and *who is speaking*. The entry on [language and truth](language-and-truth#truth-and-hallucination) arrives at the same conjecture from the side of the theory of truth.

This is ordinary common-cause reasoning. [Section 4.1](#toy-worlds) showed its counterpart in a small network: the Othello model came to represent a board, which is the common source of the move sequences it was trained to predict. There is evidence that language models divide their task in the way described, and the evidence also shows how the division is made. Models represent properties of the author of a text ([section 4.4](#truth-probes)), and they hold apart what is so in a story and what a character in the story believes. They carry directions that separate true from false statements across unrelated subjects, and the correct verdict can still be read from a model's states while it speaks for a character whose beliefs are false. The division is made by frames: where the mechanism has been traced, one code holds the content, whether the content is how things are or what a character believes, and a question is answered from one frame or another, with how things are as the default. A single code is what the pressure to compress would lead one to expect, since a separate vocabulary of contents for each believer would be wasteful. In one respect the evidence is weaker than the early studies suggested, since much of what a truth probe reads in the late layers is the answer the model is about to give.

Consider what the first component is, if a model has it. It is whatever stays fixed across speakers and serves as the standard against which what speakers say is marked as right or wrong. On the evidence just described, that role is played by a default frame in the models studied. A question that names no believer is answered from that frame, and a speaker's departure from its contents appears to be registered, if the signal of conflict in the dialogue study is what its authors suggest. It may be objected that a default frame is no representation of reality, because the code in which it holds its contents is the code that holds a character's beliefs. But the same is true of any believer. The thought that the cup is red has the same content whether it is a person's own view of the cup or the view she ascribes to Anna. What makes it her view of how things are is its place in her thinking: it is what she answers from when no one else's view is in question, and what she measures Anna's view against. A system with a default frame of that kind draws, within its own workings, the distinction between the world and discourse about the world. The deflationary reading said that a text-trained system could not draw that distinction, because discourse is all it has. The reading mistakes the input for the content: a system all of whose evidence is testimony does not on that account have beliefs that are only about testimony. A historian's whole evidence about Caesar consists of texts, and her beliefs are about Caesar.

The mechanism has so far been traced only for stories supplied in the prompt. There the default frame holds what a sentence of the story states to be so, and that is still something said. The argument needs the same arrangement for what a model learned in training: its own view of the actual world as the default, and the claims of the speakers it reads as departures from that view. Whether models are arranged in this way has not been tested ([open question 2](#open-questions)). The dialogue study does concern facts of that kind, and it found only a weak causal role for the signal of conflict.

The thought has precedents. On one tradition descending from Kant, the object of knowledge is what stays the same across the differing presentations of it, and objectivity is that invariance (see the entry on the external world, sections on [Strawson](external-world#strawson) and on [when a system has a world](external-world#llm-objectivity)). Donald Davidson held that the concept of an objective world arises where two creatures respond to a common cause and to one another (see the entry on [semantic externalism](semantic-externalism#triangulation)). A language model's position resembles this in one respect and differs in another. It has the responses of a very large number of speakers to the same things, and it shares no perceived scene with any of them. The claim made here is limited accordingly: the agreement among the speakers gives a predictor reason to represent the common cause of what they say, and the evidence indicates that models do so in part.

*An objection.* What stays fixed across the speakers is only their consensus. If every text said that the earth is flat, the model's supposedly worldly component would say so too. The model cannot get behind the corpus, so its "world" is the corpus's world.

The reply is that the objection concerns whether the representation is *true*, and the question was what it is *about*. A false belief about the shape of the earth is a belief about the earth, and in general a representation can be systematically in error only if it is about something. What the objection does bring out is that nothing internal to the model settles which world its representations are of. A model trained on the complete annals of an invented world would be organized in the same way and would represent nothing actual. What makes the difference is the actual history of the corpus: that these words reached the model through chains of use that lead back to the things. This is where the first reply of section 3 does its work. Structure and inheritance are each insufficient for a state to be about a particular actual thing, and together they suffice. Structure determines how the things represented are related to one another, and history determines which things they are. Peirce's argument that no description distinguishes the actual world from an imagined one ([section 1.4](#earlier-forms)) is met in the same way. The names in the corpus were given and passed on by people who stood in real connections with their bearers, and the model has those connections at second hand. This also answers the permutation worry, since the permuted interpretations preserve the structure and have the wrong history. The model need not represent its own history for this to be so. As Lewis said in reply to Putnam, a constraint on reference does its work by holding, and does not have to be stated by the one whose reference it constrains (Lewis 1984).

The evidence does not support more than a moderate statement of the conclusion. The division between what is so and what is said is real in current models and is incomplete. Their representations of truth are several, and they shift under social pressure, as the findings on sycophancy show. Where the division has been traced it is a matter of frames, and the tracing has not reached facts learned in training. The conclusion is that text-trained models have, in part and unevenly, states that are about the world and not about talk of it, which is enough to refute the strong negative thesis.

### Four relations {#components}

The argument so far has drawn on two things a text-trained model has. The evidence of [section 4.6](#self-location), and the classical arguments themselves, point to two things it lacks. The proposal of this entry is that "grounding" has been used for all four, and that they are distinct.

**Inheritance.** The system's words reach it through chains of use that lead back to dealings with the things the words stand for, and this fixes what the words refer to.

**Structure.** The system has internal states whose relations to one another mirror relations among things, and it uses those states in ways that succeed because of the correspondence.

**Anchoring.** The system can locate, within what it represents, the present moment, its present surroundings, and itself, and so can connect what it represents in general with particular things before it.

**Answerability.** There is a standing route by which the way things are makes a difference to what the system represents, so that error can be detected and corrected.

In human beings and other animals the four are delivered by the same equipment. Perception anchors a creature in its surroundings, and corrects its expectations. It is also where the chains of use begin, and it supplies the material from which a model of the world is built. Because they arrive together, philosophers have treated them as one thing and have asked whether a system "is grounded" as though the question had one answer. Simpler artifacts already have some of the four without the others, as the table shows. Language models are the first systems to have a large measure of the first two with little of the last two, and so the first in which the difference is hard to overlook.

| | Inheritance | Structure | Anchoring | Answerability |
|---|---|---|---|---|
| A printed encyclopedia | yes | no | no | no |
| A thermostat | no | minimal | yes | yes |
| A model trained on the records of an invented world | no | yes | no | no |
| A language model, bare | yes | yes, in part | to its context only | no |
| A language model with tools and memory | yes | yes, in part | in part | in part |
| A human speaker | yes | yes | yes | yes |

A *bare* model here means the trained network alone, given a text and producing a continuation. Its condition can be described with the help of an example from David Lewis. Two gods know every true proposition about their world, and neither knows which of the two he is (Lewis 1979; compare Perry 1979). Knowledge of how the world is does not include knowledge of where one is in it. A bare model has a very large and partly accurate representation of the world, and nothing in that representation marks where and when the model itself is. The one exception is the text in front of it, which is the only thing it ever encounters ([section 3.1](#deference)).

Answerability has to be distinguished from the correction that a model undergoes in training. During training each prediction is scored against the text that actually follows, so the model is corrected at every step. What corrects it is the record, and the record is not what the record is about. When training ends, that correction ends as well, and the network that results is answerable to nothing.

Different capacities depend on each of the four.

- The reference of a system's *words* depends on inheritance.
- The content of its *states* depends on structure, with inheritance to settle what the structure is a structure of.
- Thought about *this* thing, *now*, and about *oneself* depends on anchoring. So do the capacity to introduce reference to something newly met and the capacity to apply what one knows in general to the case at hand.
- *Knowledge*, as distinct from accurate representation, depends on answerability. So does the maintenance of content over time, as the results on collapse indicate at the scale of a population.

Read with the four relations in view, each of the classical arguments identifies something that a bare model really lacks and gives it the wrong name.

Harnad is right that direct dealings with things are indispensable. They are indispensable for anchoring and for answerability, and they must exist somewhere in the community for there to be anything to inherit. He is wrong that reference and content cannot be had without them in the same system.

Bender and Koller's octopus fails against the bear because it has no anchoring in A's situation. The story presents a failure of anchoring as a failure of meaning.

Putnam is right that a machine with no entries into language and no exits from it lacks something that every human speaker has, namely correction by the world. He describes this as the absence of reference, and his own theory of deference shows why that description is wrong.

Searle's argument does not address the second question, because it considers the wrong part of the system. The man in the room corresponds to the machinery that executes the computation, and nobody proposes that the content is to be found there. The proposal is that it is found in the states of the system he implements. Against that proposal the argument offers an intuition and no test, and tests are now available.

On the other side, the replies reviewed in section 3 establish inheritance and structure, and their authors mostly do not claim more. What they leave out matters. A system that has those two alone can speak truly about the world but, lacking answerability, cannot find out whether what it says is true. Lacking anchoring, it can describe any situation but cannot tell which situation it is in.

Two consequences follow. First, grounding is a property of a system in a setting, and the same trained network may have more or less of it. A conversation supplies a minimal here and now, and things to refer to. Tools for searching, for running programs, and for reading files supply a route for correction. Memory makes it possible to meet the same thing twice, which the entry on the external world argues is the condition of [having a world at all](external-world#llm-objectivity). Many current systems are also given further training in which their outputs are scored against standards of accuracy or by their results, so that their states are selected for success in dealing with things and not only for predicting text. This is the first of the three sources of world-involving function that Mollo and Millière identify ([section 3.3](#teleosemantics)). The bare model is by now largely a theoretical object. It remains the right object for the philosophical question, because it shows what text alone provides.

Second, the model's two relations depend on other people's four. There is something for it to inherit, and its corpus has the structure it has, only because the writers of the corpus were anchored and answerable. That dependence concerns how the relations were acquired. It does not make them less real in the system that has them, any more than a person's reliance on teachers makes her knowledge of geography belong to the teachers.

The division has precedents in the hermeneutic and phenomenological traditions, which studied at length the case of a reader whose whole access to a subject is a written record. Hans-Georg Gadamer held that what is fixed in writing "has detached itself from the contingency of its origin and its author" (Gadamer 2004: 397), which is the condition of inheritance. He also held that a text is not understood until its reader applies it to the reader's own situation (2004: 307). Experience, on his account, begins when an expectation is corrected (2004: 349). A bare model has no situation apart from the text before it and undergoes no correction, so on Gadamer's account it would not count as understanding what it reads. Maurice Merleau-Ponty distinguished "a secondary speech which renders a thought already acquired" from "an originating speech which brings it into existence" (Merleau-Ponty 1962: 389), and he held that words of the first kind can serve as they do only because they once functioned as words of the second kind. The distinction between inheriting and originating reference in [section 3.1](#deference) is of that form, and so is the dependence just stated. The passages are examined in [a test of this entry from three continental positions](continental-tests-3#application).

*How the account could be wrong.* The account makes claims that evidence could overturn. If larger models turned out to have representations *more* closely tied to particular languages and particular strings, the argument from constancy would lose its premise. If the internal directions that track truth proved on closer study to be nothing but predictions of the model's own output, the argument from common cause would fail. If a model's knowledge of its own situation rose in step with its general knowledge, and owed nothing to context or to further training, structure and anchoring would not be distinct in the way claimed. And if closed populations of models held their distributions steady indefinitely with no original material, answerability would not be needed for the maintenance of content. On present evidence the first, third, and fourth of these go the way the account requires, though none of them is settled. The second is in doubt, because one study finds that in the late layers of two models most of what a truth direction carries is the answer about to be given, and that what remains is a weak signal of conflict with the model's default view ([section 4.4](#truth-probes)).

### Objections {#objections}

*The content is all borrowed.* On this objection, whatever content the states of a model have is derived from us, as the content of a book is, and derived intentionality is not the real thing. The reply distinguishes two ways of being derived. The content of a sentence in a book depends on interpretation, in that nothing in the book functions as a representation once the readers are taken away. The states of a model are derived historically, from a corpus that people produced, and their functioning does not depend on anyone's interpreting them. The board representation in the Othello model was present, and was governing the model's moves, before any researcher looked for it. It was discovered by experiments that could have failed. A science of the internal states of these systems is possible only if there are facts about those states to be found. And historical derivation does not distinguish the machine from us. Our own concepts were acquired from a community, and our capacities for representation from a history of selection (Dennett 1987).

*There is no one there to refer.* Reference, it is said, is an act of speakers, and a model is not a speaker. This objection concerns the first question in its second form, whether the model is a user or a conduit, and it is not settled here. The arguments of this section concern the reference of words and the content of states. Both can be assessed without deciding whether there is a subject who asserts ([section 1.3](#four-questions)). Lederman and Mahowald's point stands that an interpretationist about the mind already has reason to ascribe intentions to these systems.

*It is all memorized.* If a model were a vast table of stored continuations, the appearance of structure would be an illusion. The evidence is against the extreme form of this view: there are steps of composition that can be intervened on, there is generalization to cases that were never seen, and there is a shared representation across tasks. The evidence also supports a moderate form of it. Much of what models do rests on local devices that fail on unfamiliar cases ([section 4.1](#toy-worlds)). Structure is present in degree, and the degree is an empirical matter that differs from domain to domain.

*Content requires consciousness.* If intentionality derives from experience, then no finding about structure or history shows that a model's states have content. The entry's conclusions are to be read conditionally. They concern the relations that theories of content not based on consciousness take to constitute it. Someone who holds the experiential view can accept the four relations as the functional conditions of content and regard a further condition as unmet. What that view cannot do is rescue the classical arguments, which claimed to show the absence of meaning from the absence of sensory contact. If consciousness is what is missing, that needs its own argument.

*Nothing is at stake for the system.* A family of arguments that descends from Heidegger holds that things are meaningful only for a being to which something matters. Hubert Dreyfus argued that intelligence depends on a body with needs, and John Haugeland argued that knowledge of objects requires a commitment in which the knower stands to lose something if the world does not cooperate (Dreyfus 1972; Haugeland 1998; see the entry on [phenomenology](phenomenology#breakdown)). This objection turns on none of the four relations. It also differs from the objection from consciousness, because a stake is defined by what a system pursues and can fail at, and the definition does not mention experience. It bears most directly on answerability. As defined in [section 5.3](#components), answerability requires a route by which the way things are corrects the system, and a thermostat has such a route. On the Heideggerian view nothing corrects a thermostat, because nothing counts as a failure for it: an error is an error for a system only in relation to ends that are the system's own. The entry grants that this is a further condition, and that its definition of answerability states only the causal part of what that tradition means by correction. The theories of content on which [section 3.3](#teleosemantics) relied hold that a state can be in error once it has acquired a function through a history of selection, with no need for a stake, and the Heideggerian denies that such a history is enough. The verdict on the bare model is the same on either view, since a bare model has no route of correction and nothing at stake. For a model with tools the two views can give different verdicts, and the entry on phenomenology proposes an experiment that bears on the choice between them: a tool the system is using is made to fail, and the question is whether the system reorganizes its activity around the purpose the tool served.

*The labels are ours.* The "Texas feature" is so called by the researchers, and the worry is that content is being read in. The labels are hypotheses, and intervention tests them: replacing one such state with another changes the output as the hypothesis predicts. A residual indeterminacy remains at fine grain, as it does for the states of animals and infants, but the claims of this section need only the coarse distinctions that intervention can test.

## Consequences {#consequences}

### For the problem of the external world {#external-world}

The entry on [the external world](external-world#llm) uses language models as a test case, and four results of the present entry bear on that use.

A text-trained model is not a brain in a vat. In one respect it is the reverse. Putnam's vat-brain has a full stream of experience and the capacity to act on what it experiences, and the things it is in causal contact with are the states of a computer, so that its words, if they refer at all, refer to those. It has anchoring and answerability, but to the wrong things. The model has neither, and its words refer by inheritance to the things that ours refer to. The comparison shows that the four relations can be distributed in more than one way, and that sensory experience is neither the same as contact with the world nor necessary for reference to it.

The model is an instance of the situation that the externalist reply to the skeptic describes. It cannot establish from the inside that its corpus is a record of a real world and not an immense fiction, and its reference does not depend on its establishing this. If its words refer, they do so because of a history that it is in no position to inspect. Externalists have always said that this is how matters stand with us. The case does not prove that they are right about us, but it shows that the arrangement they describe is coherent, since a system so arranged has been built, if the argument of [section 3.1](#deference) is right.

The model also bears on the reply to skepticism by inference to the best explanation, which holds that a world of persisting things is the best explanation of the order in experience. The experiments of [section 4.1](#toy-worlds) show that a learner with nothing but a record can recover the structure of what produced the record and can use it, so the order in a record does constrain hypotheses about its source. The same experiments show two limits. What is recovered is structure, and a skeptical hypothesis on which something else has that structure is left standing. The recovery is also uneven, so that a predictor can perform almost perfectly although its internal states correspond to no single coherent world.

Lastly, what the bare model lacks corresponds to the subject of Kant's Refutation of Idealism. The Refutation holds that a subject can determine its own existence in time only through something persistent outside its representations. A bare model has a detailed representation of the world and cannot fix its own position in time from any of its states, so it has to be told the date. On the present account that is the absence of anchoring, and it is distinct from the absence of reference. The grounding problem and the problem of the external world are thus closely related. Both ask what connects a system of representations with something beyond it, and in the case of a language model some of the proposed answers can be tested.

### For language and truth {#language-and-truth}

The entry on [language and truth](language-and-truth#language-models) asks whether language models bear out the view that meaning is a matter of differences among signs, and the stronger view that there is nothing beyond the play of signs to which they answer.

On the first the evidence is favorable. A system trained on nothing but the distribution of signs acquires a great deal of what a competent speaker has: the network of inference and similarity that gives each expression its place. No earlier evidence for the structuralist claim that differential structure carries sense was as direct as this.

On the second the evidence is unfavorable, on three independent lines.

1. *Convergence.* The structure learned from one language matches the structure learned separately from another, and matches, coarsely, the structure learned from photographs by a system that was given no language. If the articulation of a language were its own creation, answerable to nothing outside it, there would be no reason for this. The match is explained if the languages, and the photographs, are shaped by the same things.
2. *Collapse.* A population of text-producers that learn only from one another loses information. In the experiments, what maintains the content of a corpus comes from outside that process, in the form of text written by people.
3. *The division of labor within the model.* A predictor of discourse is driven to distinguish what is so from what is said, and models do distinguish them in part. The distinction that the stronger view calls an illusion is one that a system trained on nothing but text has reason to draw for itself.

The qualifications of section 4 apply here too. Convergence across modalities is coarse, convergence across languages declines with their distance, and the internal format of multilingual models is not neutral between languages. A defender of the stronger view has a reply to each line. The agreement of languages may show only a shared human form of life, and the photographs were chosen and captioned by people. What prevents collapse in the experiments is more human writing. The "world" factor in a model may be the residue of our own practices of checking and correcting one another, and where its mechanism has been traced, how things are is held in the same code as what particular people believe, as the default among several frames ([section 4.4](#truth-probes)). Those replies concede that the system of signs is not closed on itself in the simple sense, and they relocate the dispute to the question whether what lies outside the text is a world or a wider practice. That question belongs to the [other entry](language-and-truth#outside-the-text). What the evidence reviewed here settles is narrower: the structure that a model learns from text alone agrees in part with structure obtained from sources that are not text, and it is not maintained when text is produced only from text.

### Open questions {#open-questions}

1. *Total deference.* [Section 3.1](#deference) argued that a system can defer to its community for every word it uses and still refer. Is that correct? The human cases that support deference are all partial, and that includes the nearest of them, the knowledge that people blind from birth have of color ([section 1.4](#earlier-forms)).
2. *World and talk.* Is there an experiment that would separate a state that represents a thing from a state that represents the thing as spoken of? The argument from common cause predicts that interventions on the component for what is so will alter predictions for every speaker, and that interventions on a speaker's standpoint will not. The nearest experiment so far used stories given in the prompt, and it found one code for what is so and for what a character believes, with the difference made where the question is routed ([section 4.4](#truth-probes)). Nothing of the kind has been tried for facts learned in training. The entry on [structuralism](structuralism#autonomy) proposes a related experiment, in which texts in one language are generated from several simulated worlds whose facts differ.
3. *Unity.* Is the patchwork character of current world models a passing limitation, or is it what prediction from a record tends to produce? What would a requirement of unity on a model's representations look like, and can it be imposed by training?
4. *Anchoring without perception.* Is the context of a conversation a genuine here and now, or a description of one? How much anchoring do tools and memory supply, and is there a threshold at which a system should be said to have a position in the world?
5. *The chain of use.* As models come to write a growing share of what is read, and of what later models are trained on, they become links in the chains through which words are passed on. Does reference remain anchored if fewer of the links are occupied by speakers with dealings of their own?
6. *A fifth relation.* Do the four relations exhaust what grounding requires? Two further conditions have been proposed: conscious experience, and something's being at stake for the system ([section 5.4](#objections)). This entry does not decide the question.

## Bibliography

- Abdou, M., A. Kulmizev, D. Hershcovich, S. Frank, E. Pavlick, and A. Søgaard, 2021, "Can Language Models Encode Perceptual Structure Without Grounding? A Case Study in Color," in *Proceedings of the 25th Conference on Computational Natural Language Learning*, 109–132.
- Andreas, J., 2022, "Language Models as Agent Models," in *Findings of the Association for Computational Linguistics: EMNLP 2022*, 5769–5779.
- Anthropic, 2026, "Natural Language Autoencoders: Turning Claude's Thoughts into Text," research report, May 7, 2026.
- Augustine, 1924, *The Philosophy of Teaching: A Study in the Symbolism of Language*, a translation of *De Magistro* by F. E. Tourscher, Villanova, PA: Villanova College. Written in 389.
- Azaria, A. and T. Mitchell, 2023, "The Internal State of an LLM Knows When It's Lying," in *Findings of the Association for Computational Linguistics: EMNLP 2023*, 967–976.
- Baggio, G. and E. Murphy, 2026, "On the Referential Capacity of Language Models: An Internalist Rejoinder to Mandelkern & Linzen," *Computational Linguistics*, 52(3): 1243–1252.
- Bender, E. M., T. Gebru, A. McMillan-Major, and S. Shmitchell, 2021, "On the Dangers of Stochastic Parrots: Can Language Models Be Too Big?," in *Proceedings of the 2021 ACM Conference on Fairness, Accountability, and Transparency*, 610–623.
- Bender, E. M. and A. Koller, 2020, "Climbing towards NLU: On Meaning, Form, and Understanding in the Age of Data," in *Proceedings of the 58th Annual Meeting of the Association for Computational Linguistics*, 5185–5198.
- Berglund, L., M. Tong, M. Kaufmann, M. Balesni, A. C. Stickland, T. Korbak, and O. Evans, 2024, "The Reversal Curse: LLMs Trained on 'A is B' Fail to Learn 'B is A,'" in *International Conference on Learning Representations (ICLR 2024)*, arXiv:2309.12288.
- Berkeley, G., 1755, *Alciphron: or, the Minute Philosopher*, Dublin: Thomas Watson. First published in 1732.
- Block, N., 1986, "Advertisement for a Semantics for Psychology," *Midwest Studies in Philosophy*, 10: 615–678.
- Bürger, L., F. A. Hamprecht, and B. Nadler, 2024, "Truth is Universal: Robust Detection of Lies in LLMs," in *Advances in Neural Information Processing Systems 37 (NeurIPS 2024)*, arXiv:2407.12831.
- Burge, T., 2010, *Origins of Objectivity*, Oxford: Oxford University Press.
- Burns, C., H. Ye, D. Klein, and J. Steinhardt, 2023, "Discovering Latent Knowledge in Language Models Without Supervision," in *International Conference on Learning Representations (ICLR 2023)*, arXiv:2212.03827.
- Cappelen, H. and J. Dever, 2021, *Making AI Intelligible: Philosophical Foundations*, Oxford: Oxford University Press.
- Chalmers, D. J., 2023, "Does Thought Require Sensory Grounding? From Pure Thinkers to Large Language Models," *Proceedings and Addresses of the American Philosophical Association*, 97: 22–45.
- Chawla, A., G. Hall, and J. Lovato, 2026, "MetaOthello: A Controlled Study of Multiple World Models in Transformers," in *Proceedings of the 43rd International Conference on Machine Learning*, PMLR 306, arXiv:2602.23164.
- Cheng, J., M. Marone, O. Weller, D. Lawrie, D. Khashabi, and B. Van Durme, 2024, "Dated Data: Tracing Knowledge Cutoffs in Large Language Models," arXiv:2403.12958.
- Conneau, A., G. Lample, M. Ranzato, L. Denoyer, and H. Jégou, 2018, "Word Translation Without Parallel Data," in *International Conference on Learning Representations (ICLR 2018)*, arXiv:1710.04087.
- Dennett, D. C., 1987, *The Intentional Stance*, Cambridge, MA: MIT Press.
- Dharmarāja Adhvarin, 1942, *Vedāntaparibhāṣā*, edited with an English translation by S. S. Suryanarayana Sastri, Adyar: The Adyar Library. Written in the seventeenth century.
- Dohmatob, E., Y. Feng, A. Subramonian, and J. Kempe, 2025, "Strong Model Collapse," in *International Conference on Learning Representations (ICLR 2025)*, arXiv:2410.04840.
- Dretske, F., 1981, *Knowledge and the Flow of Information*, Cambridge, MA: MIT Press.
- Dreyfus, H. L., 1972, *What Computers Can't Do: A Critique of Artificial Reason*, New York: Harper and Row.
- Farrell, H., A. Gopnik, C. Shalizi, and J. Evans, 2025, "Large AI Models Are Cultural and Social Technologies," *Science*, 387(6739): 1153–1156.
- Firth, J. R., 1957, "A Synopsis of Linguistic Theory, 1930–1955," in *Studies in Linguistic Analysis*, Oxford: Blackwell, 1–32.
- Gadamer, H.-G., 2004, *Truth and Method*, second, revised edition, translation revised by J. Weinsheimer and D. G. Marshall, London: Continuum. First published in German in 1960.
- Gerstgrasser, M., R. Schaeffer, A. Dey, R. Rafailov, and others, 2024, "Is Model Collapse Inevitable? Breaking the Curse of Recursion by Accumulating Real and Synthetic Data," arXiv:2404.01413.
- Gurnee, W., N. Sofroniew, A. Pearce, and others, 2026, "Verbalizable Representations Form a Global Workspace in Language Models," *Transformer Circuits Thread*, July 2026.
- Gurnee, W. and M. Tegmark, 2024, "Language Models Represent Space and Time," in *International Conference on Learning Representations (ICLR 2024)*, arXiv:2310.02207.
- Harnad, S., 1990, "The Symbol Grounding Problem," *Physica D*, 42(1–3): 335–346.
- Harnad, S., 2025, "Language Writ Large: LLMs, ChatGPT, Meaning, and Understanding," *Frontiers in Artificial Intelligence*, 7: 1490698.
- Harris, Z. S., 1954, "Distributional Structure," *Word*, 10(2–3): 146–162.
- Haugeland, J., 1998, *Having Thought: Essays in the Metaphysics of Mind*, Cambridge, MA: Harvard University Press.
- Huh, M., B. Cheung, T. Wang, and P. Isola, 2024, "Position: The Platonic Representation Hypothesis," in *Proceedings of the 41st International Conference on Machine Learning*, PMLR 235, arXiv:2405.07987.
- Jha, R., C. Zhang, V. Shmatikov, and J. X. Morris, 2025, "Harnessing the Universal Geometry of Embeddings," in *Advances in Neural Information Processing Systems 38 (NeurIPS 2025)*, arXiv:2505.12540.
- Joshi, N., J. Rando, A. Saparov, N. Kim, and H. He, 2024, "Personas as a Way to Model Truthfulness in Language Models," arXiv:2310.18168.
- Kazdan, J., R. Schaeffer, A. Dey, M. Gerstgrasser, R. Rafailov, D. L. Donoho, and S. Koyejo, 2025, "Collapse or Thrive? Perils and Promises of Synthetic Data in a Self-Generating World," arXiv:2410.16713.
- Keller, H., 1908, *The World I Live In*, New York: The Century Co.
- Kim, J. S., G. V. Elli, and M. Bedny, 2019, "Knowledge of Animal Appearance among Sighted and Blind Adults," *Proceedings of the National Academy of Sciences*, 116(23): 11213–11222.
- Koch, S., 2025, "Babbling Stochastic Parrots? A Kripkean Argument for Reference in Large Language Models," *Philosophy of AI*, doi:10.18716/ojs/phai/2025.2325.
- Koepke, A. S., D. Zverev, S. Ginosar, and A. A. Efros, 2026, "Back into Plato's Cave: Examining Cross-modal Representational Convergence at Scale," arXiv:2604.18572.
- Kripke, S. A., 1980, *Naming and Necessity*, Cambridge, MA: Harvard University Press.
- Laine, R., B. Chughtai, J. Betley, K. Hariharan, J. Scheurer, M. Balesni, M. Hobbhahn, A. Meinke, and O. Evans, 2024, "Me, Myself, and AI: The Situational Awareness Dataset (SAD) for LLMs," arXiv:2407.04694.
- Lederman, H. and K. Mahowald, 2024, "Are Language Models More Like Libraries or Like Librarians? Bibliotechnism, the Novel Reference Problem, and the Attitudes of LLMs," *Transactions of the Association for Computational Linguistics*, 12: 1087–1103.
- Leibniz, G. W., 1890, "Thoughts on Knowledge, Truth and Ideas," in *The Philosophical Works of Leibnitz*, translated by G. M. Duncan, New Haven: Tuttle, Morehouse & Taylor. First published in Latin in 1684.
- Levinstein, B. A. and D. A. Herrmann, 2025, "Still No Lie Detector for Language Models: Probing Empirical and Conceptual Roadblocks," *Philosophical Studies*, 182(7): 1539–1565.
- Lewis, D., 1979, "Attitudes De Dicto and De Se," *The Philosophical Review*, 88(4): 513–543.
- Lewis, D., 1984, "Putnam's Paradox," *Australasian Journal of Philosophy*, 62(3): 221–236.
- Li, B. Z., M. Nye, and J. Andreas, 2021, "Implicit Representations of Meaning in Neural Language Models," in *Proceedings of the 59th Annual Meeting of the Association for Computational Linguistics and the 11th International Joint Conference on Natural Language Processing*, 1813–1827.
- Li, K., A. K. Hopkins, D. Bau, F. Viégas, H. Pfister, and M. Wattenberg, 2023, "Emergent World Representations: Exploring a Sequence Model Trained on a Synthetic Task," in *International Conference on Learning Representations (ICLR 2023)*, arXiv:2210.13382.
- Li, K., F. Viégas, and M. Wattenberg, 2025, "What Does It Mean for a Neural Network to Learn a 'World Model'?," arXiv:2507.21513.
- Lindsey, J., 2025, "Emergent Introspective Awareness in Large Language Models," Anthropic, October 2025, arXiv:2601.01828.
- Lindsey, J., W. Gurnee, E. Ameisen, and others, 2025, "On the Biology of a Large Language Model," *Transformer Circuits Thread*, March 2025.
- Locke, J., 1690, *An Essay Concerning Human Understanding*, London. Cited by book, chapter, and section.
- Mandelkern, M. and T. Linzen, 2024, "Do Language Models' Words Refer?," *Computational Linguistics*, 50(3): 1191–1200.
- Marjieh, R., I. Sucholutsky, P. van Rijn, N. Jacoby, and T. L. Griffiths, 2024, "Large Language Models Predict Human Sensory Judgments Across Six Modalities," *Scientific Reports*, 14, doi:10.1038/s41598-024-72071-1.
- Marks, S. and M. Tegmark, 2024, "The Geometry of Truth: Emergent Linear Structure in Large Language Model Representations of True/False Datasets," arXiv:2310.06824.
- McCoy, R. T., S. Yao, D. Friedman, M. D. Hardy, and T. L. Griffiths, 2024, "Embers of Autoregression: Understanding Large Language Models Through the Problem They Are Trained to Solve," arXiv:2309.13638.
- Merleau-Ponty, M., 1962, *Phenomenology of Perception*, translated by C. Smith, London: Routledge and Kegan Paul. First published in French in 1945.
- Merrill, W., Y. Goldberg, R. Schwartz, and N. A. Smith, 2021, "Provable Limitations of Acquiring Meaning from Ungrounded Form: What Will Future Language Models Understand?," *Transactions of the Association for Computational Linguistics*, 9: 1047–1060.
- Merullo, J., L. Castricato, C. Eickhoff, and E. Pavlick, 2023, "Linearly Mapping from Image to Text Space," in *International Conference on Learning Representations (ICLR 2023)*, arXiv:2209.15162.
- Mikolov, T., Q. V. Le, and I. Sutskever, 2013, "Exploiting Similarities among Languages for Machine Translation," arXiv:1309.4168.
- Millière, R. and C. Buckner, 2026, "The Philosophy of Language Models," *Philosophy Compass*, 21(3): e70095.
- Millikan, R. G., 1984, *Language, Thought, and Other Biological Categories*, Cambridge, MA: MIT Press.
- Mollo, D. C. and R. Millière, 2026, "The Vector Grounding Problem," *Philosophy and the Mind Sciences*, 7(1): 1–28.
- Nanda, N., A. Lee, and M. Wattenberg, 2023, "Emergent Linear Representations in World Models of Self-Supervised Sequence Models," in *Proceedings of the 6th BlackboxNLP Workshop*, 16–30.
- Nelson, E. and D. Shiller, 2026, "Geometry and Causal Effects of Truth Directions During Roleplay," arXiv:2612.08258.
- Newman, M. H. A., 1928, "Mr. Russell's 'Causal Theory of Perception,'" *Mind*, 37(146): 137–148.
- Patel, R. and E. Pavlick, 2022, "Mapping Language Models to Grounded Conceptual Spaces," in *International Conference on Learning Representations (ICLR 2022)*.
- Pavlick, E., 2023, "Symbols and Grounding in Large Language Models," *Philosophical Transactions of the Royal Society A*, 381(2251): 20220041.
- Peirce, C. S., 1885, "On the Algebra of Logic: A Contribution to the Philosophy of Notation," *American Journal of Mathematics*, 7(2): 180–202.
- Perry, J., 1979, "The Problem of the Essential Indexical," *Noûs*, 13(1): 3–21.
- Piantadosi, S. T. and F. Hill, 2022, "Meaning without Reference in Large Language Models," arXiv:2208.02957.
- Poulis, A., M. Crovella, and E. Terzi, 2026, "Testing the Limits of Truth Directions in LLMs," arXiv:2604.03754.
- Putnam, H., 1975, "The Meaning of 'Meaning,'" *Minnesota Studies in the Philosophy of Science*, 7: 131–193.
- Putnam, H., 1981, *Reason, Truth and History*, Cambridge: Cambridge University Press.
- Richens, J., D. Abel, A. Bellot, and T. Everitt, 2025, "General Agents Need World Models," in *Proceedings of the 42nd International Conference on Machine Learning*, PMLR 267, arXiv:2506.01622.
- Richens, J. and T. Everitt, 2024, "Robust Agents Learn Causal World Models," in *International Conference on Learning Representations (ICLR 2024)*, arXiv:2402.10877.
- Schaeffer, R., J. Kazdan, A. C. Arulandu, and S. Koyejo, 2025, "Position: Model Collapse Does Not Mean What You Think," arXiv:2503.03150.
- Searle, J. R., 1980, "Minds, Brains, and Programs," *Behavioral and Brain Sciences*, 3(3): 417–424.
- Sellars, W., 1954, "Some Reflections on Language Games," *Philosophy of Science*, 21(3): 204–228.
- Shai, A. S., S. E. Marzen, L. Teixeira, A. G. Oldenziel, and P. M. Riechers, 2024, "Transformers Represent Belief State Geometry in Their Residual Stream," arXiv:2405.15943.
- Shea, N., 2018, *Representation in Cognitive Science*, Oxford: Oxford University Press.
- Shumailov, I., Z. Shumaylov, Y. Zhao, N. Papernot, R. Anderson, and Y. Gal, 2024, "AI Models Collapse When Trained on Recursively Generated Data," *Nature*, 631: 755–759.
- Søgaard, A., 2023, "Grounding the Vector Space of an Octopus: Word Meaning from Raw Text," *Minds and Machines*, 33(1): 33–54.
- Søgaard, A., S. Ruder, and I. Vulić, 2018, "On the Limitations of Unsupervised Bilingual Dictionary Induction," in *Proceedings of the 56th Annual Meeting of the Association for Computational Linguistics*, 778–788.
- Steele, O., J. Wen, and Y. Han, 2026, "Belief-reality separation lives in routing over a shared value slot in language models," arXiv:2607.11945.
- Templeton, A., T. Conerly, and others, 2024, "Scaling Monosemanticity: Extracting Interpretable Features from Claude 3 Sonnet," *Transformer Circuits Thread*, May 2024.
- Vafa, K., P. G. Chang, A. Rambachan, and S. Mullainathan, 2025, "What Has a Foundation Model Found? Using Inductive Bias to Probe for World Models," in *Proceedings of the 42nd International Conference on Machine Learning*, PMLR 267, arXiv:2507.06952.
- Vafa, K., J. Y. Chen, A. Rambachan, J. Kleinberg, and S. Mullainathan, 2024, "Evaluating the World Model Implicit in a Generative Model," in *Advances in Neural Information Processing Systems 37 (NeurIPS 2024)*, arXiv:2406.03689.
- Viśvanātha Nyāyapañcānana, 1954, *Bhāṣā-pariccheda with Siddhānta-muktāvalī*, translated by Swami Mādhavānanda, second edition, Calcutta: Advaita Ashrama. Written in the early seventeenth century.
- Wendler, C., V. Veselovsky, G. Monea, and R. West, 2024, "Do Llamas Work in English? On the Latent Language of Multilingual Transformers," in *Proceedings of the 62nd Annual Meeting of the Association for Computational Linguistics*, 15366–15394.
- Wittgenstein, L., 1953, *Philosophical Investigations*, translated by G. E. M. Anscombe, Oxford: Blackwell.
- Wu, Z., L. Qiu, A. Ross, E. Akyürek, B. Chen, B. Wang, N. Kim, J. Andreas, and Y. Kim, 2024, "Reasoning or Reciting? Exploring the Capabilities and Limitations of Language Models Through Counterfactual Tasks," arXiv:2307.02477.
- Xu, Q., Y. Peng, S. A. Nastase, M. Chodorow, M. Wu, and P. Li, 2025, "Large Language Models without Grounding Recover Non-sensorimotor but Not Sensorimotor Features of Human Concepts," *Nature Human Behaviour*, 9(9): 1871–1886.
- Ying, Z. J., S. Ravfogel, N. Kriegeskorte, and P. Hase, 2026, "The Truthfulness Spectrum Hypothesis," arXiv:2602.20273.
- Yuan, Y. and A. Søgaard, 2025, "Revisiting the Othello World Model Hypothesis," arXiv:2503.04421.
- Zhu, W., Z. Zhang, and Y. Wang, 2024, "Language Models Represent Beliefs of Self and Others," arXiv:2402.18496.

## Other Internet Resources

- Anthropic, 2026, ["Natural Language Autoencoders: Turning Claude's Thoughts into Text"](https://www.anthropic.com/research/natural-language-autoencoders), May 7, 2026.
- Anthropic, 2026, ["A Global Workspace in Language Models"](https://www.anthropic.com/research/global-workspace), July 6, 2026. A summary of Gurnee et al. 2026.
- [Transformer Circuits Thread](https://transformer-circuits.pub), where Templeton et al. 2024, Lindsey et al. 2025 and Gurnee et al. 2026 are published.
- Millière, R. and C. Buckner, 2024, "A Philosophical Introduction to Language Models," [Part I](https://arxiv.org/abs/2401.03910) and [Part II](https://arxiv.org/abs/2405.03207), arXiv. A survey of the wider debate, of which Millière and Buckner 2026 is the published successor.

[^bare]: Most systems in use at the time of writing also accept images and sound, and can search, run programs, and keep records. The entry concentrates on the model trained on text alone because that is the case the classical arguments address and the one in which the question is sharpest. [Section 5.3](#components) returns to the fuller systems.

[^survey]: For a survey of the wider philosophical debate about language models, of which grounding is one part, see Millière and Buckner 2026.

[^turing]: Putnam calls the test in question the Turing Test for Reference. He grants that it is an excellent test in practice and denies that it is definitive.

[^burge]: Burge's account is an account of perception in animals, and he would not himself extend the word to a system of this kind. Only the criterion is borrowed here: a state that holds constant with a distal item, across wide variation in the proximal signal, and is used accordingly, represents the distal item.
