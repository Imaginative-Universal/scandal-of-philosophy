---
title: Self-Knowledge and Inner Sense
slug: self-knowledge
summary: "A long tradition holds that we know our own minds first and best, and the world only by inference from them. The entry tests that claim against Kant, Hegel, Wittgenstein's private language argument, Sellars, the experiments on confabulation, and the evidence on introspection in language models, and argues that it is false."
status: draft
first_published: 2026-12-26
last_revised: 2026-12-30
authors: []
related: [external-world, language-and-truth, transcendental-arguments, transcendental-idealism, semantic-externalism, grounding-problem, language-and-thought, truth, soul-before-descartes]
positions:
  - { author: Descartes, work: "Meditations on First Philosophy", year: 1641, stance: "The mind is better known than the body.", section: cartesian-order }
  - { author: Locke, work: "An Essay Concerning Human Understanding", year: 1689, stance: "Reflection is an internal sense, turned on the mind's own operations.", section: cartesian-order }
  - { author: Hume, work: "A Treatise of Human Nature", year: 1739, stance: "I never catch myself without a perception.", section: no-inner-object }
  - { author: Kant, work: "Critique of Pure Reason", year: 1781, stance: "I know myself only as I appear to myself.", reply: "Rejects Descartes", section: inner-sense }
  - { author: Hegel, work: "Phenomenology of Spirit", year: 1807, stance: "Self-consciousness exists only in being acknowledged by another.", reply: "Rejects immediate self-certainty", section: hegel }
  - { author: Peirce, work: "Questions Concerning Certain Faculties Claimed for Man", year: 1868, stance: "We have no power of introspection, and a self is first supposed in order to explain ignorance and error.", reply: "Rejects Descartes", section: jones }
  - { author: Nietzsche, work: "Beyond Good and Evil", year: 1886, stance: "'I think' has no immediate certainty, and a thought comes when it wishes.", reply: "Rejects Descartes", section: no-inner-object }
  - { author: Husserl, work: "Ideas", year: 1913, stance: "Immanent perception guarantees the existence of its object.", section: skeptic }
  - { author: Sartre, work: "The Transcendence of the Ego", year: 1936, stance: "My I is no more certain for consciousness than the I of other men.", reply: "Rejects Husserl", section: warrant }
  - { author: Ryle, work: "The Concept of Mind", year: 1949, stance: "I find out about myself much as I find out about others.", reply: "Rejects Descartes", section: two-components }
  - { author: Wittgenstein, work: "Philosophical Investigations", year: 1953, stance: "An inner process stands in need of outward criteria.", reply: "Rejects private ostensive definition", section: private-language }
  - { author: Sellars, work: "Empiricism and the Philosophy of Mind", year: 1956, stance: "Talk of inner episodes began as theory and gained a reporting role.", reply: "Rejects the given", section: jones }
  - { author: Strawson, work: "Individuals", year: 1959, stance: "I can ascribe experiences to myself only if I can to others.", section: avowals }
  - { author: Nisbett and Wilson, work: "Telling More Than We Can Know", year: 1977, stance: "People report the causes of their behavior from theory, without access.", section: nisbett-wilson }
  - { author: Kripke, work: "Wittgenstein on Rules and Private Language", year: 1982, stance: "A person considered in isolation cannot be said to follow a rule.", reply: "Reads Wittgenstein as a skeptic about meaning", section: rule-following }
  - { author: Davidson, work: "Three Varieties of Knowledge", year: 1991, stance: "Knowledge of self, of others, and of the world stand or fall together.", section: verdict-priority }
  - { author: Schwitzgebel, work: "The Unreliability of Naive Introspection", year: 2008, stance: "We err grossly even about our current conscious experience.", section: current-experience }
  - { author: Carruthers, work: "The Opacity of Mind", year: 2011, stance: "We know our own attitudes by interpreting ourselves.", reply: "Develops Nisbett and Wilson", section: choice-blindness }
  - { author: Lindsey, work: "Emergent Introspective Awareness in Large Language Models", year: 2025, stance: "Models sometimes detect concepts injected into them, unreliably.", section: access }
  - { author: Chalmers, work: "What We Talk to When We Talk to Language Models", year: 2026, stance: "We talk to a thread of instances, and not to the model.", section: candidates }
traditions:
  - name: "Descartes, Locke, and Hume"
    family: early-modern
    standing: included
    question: external-world-q1
    meets: [answer]
    where: "section cartesian-order; section skeptic; section no-inner-object; self-knowledge-c1"
  - name: "Kant"
    family: german-idealism
    standing: included
    question: external-world-q1
    meets: [answer, condition, argument]
    where: "section inner-sense; section refutation; section kant-assessment; self-knowledge-c2; condition external-world-q1.3"
  - name: "Hegel"
    family: german-idealism
    standing: included
    question: [external-world-q1, language-and-truth-q1]
    meets: [answer, condition, argument]
    where: "section hegel; section what-is-public; section two-components; section three-jobs; self-knowledge-c18; self-knowledge-c19; condition external-world-q1.1"
  - name: "Peirce"
    family: pragmatism
    standing: included
    question: external-world-q1
    meets: [condition, argument]
    where: "section jones; section warrant; section verdict-priority; condition external-world-q1.1"
  - name: "Nietzsche"
    family: nineteenth-century
    standing: included
    question: external-world-q1
    meets: [condition, argument]
    where: "section no-inner-object; condition external-world-q1.1"
  - name: "Husserl, Heidegger, Sartre, and Merleau-Ponty, with Zahavi's minimal self"
    family: phenomenology
    standing: included
    question: external-world-q1
    meets: [answer, argument]
    where: "section skeptic; section two-components; section warrant; section limits; section no-inner-object; section three-jobs; self-knowledge-c1; self-knowledge-c10; self-knowledge-c16"
  - name: "Foucault on confession"
    family: structuralism
    standing: included
    question: language-and-truth-q1
    meets: [answer]
    where: "section two-components; self-knowledge-c8"
  - name: "Wittgenstein and the dispute over the private language argument (Kripke, McDowell, Baker and Hacker, Blackburn, Wright)"
    family: analytic
    standing: included
    question: [language-and-truth-q1, external-world-q1]
    meets: [answer, condition, argument]
    where: "section private-language; section verdict-language; self-knowledge-c3; self-knowledge-c4; self-knowledge-c5; self-knowledge-c6; self-knowledge-c7; condition external-world-q1.1"
  - name: "Sellars"
    family: [analytic, pragmatism]
    standing: included
    question: external-world-q1
    meets: [condition, argument]
    where: "section sellars; section two-components; self-knowledge-c8; self-knowledge-c14; condition external-world-q1.1"
  - name: "Ryle, Strawson, Anscombe, Evans, Davidson, Burge, Shoemaker, and the recent analytic accounts of self-knowledge"
    family: analytic
    standing: included
    question: external-world-q1
    meets: [answer, condition, argument]
    where: "section avowals; section accounts; section first-person; section verdict-priority; self-knowledge-c10; self-knowledge-c11; self-knowledge-c12; self-knowledge-c13; conditions external-world-q1.1 and external-world-q1.3"
  - name: "The experimental psychology of self-report, and research on introspection in language models"
    family: other
    standing: included
    question: [external-world-q1, consciousness-q4]
    meets: [argument]
    where: "section experiments; section language-models; self-knowledge-c8; self-knowledge-c9; self-knowledge-c14; self-knowledge-c15; condition external-world-q1.1"
  - name: "Fichte on self-consciousness; Hegel's later statements on recognition"
    family: german-idealism
    standing: not_examined
    reason: "Nothing of Fichte was read. Of Hegel only the Phenomenology, chapter 1 and chapter 4 through its part A, was read. To read first: Fichte, Foundations of Natural Right, sections 1 to 4; Hegel, Encyclopedia, Philosophy of Mind, sections 424 to 437."
  - name: "James, Dewey, and Mead"
    family: pragmatism
    standing: not_examined
    reason: "Nothing was read. To read first: James, The Principles of Psychology (1890), chapters 7 and 10; Mead, Mind, Self, and Society (1934), part 3."
  - name: "Nyāya, the two schools of Mīmāṃsā, and Advaita Vedānta on how a cognition is known"
    family: indian
    standing: not_examined
    reason: "None of their texts was read for this entry. It knows the debate from the entry on the soul before Descartes, to which section warrant points, and from the entry on the external world, which read parts of Kumārila's Ślokavārttika and quotes them. self-knowledge-c10 is not made for these positions. The check of December 29, 2026 names Kumārila and Advaita Vedānta as the two to read first."
  - name: "Dignāga and Dharmakīrti on self-awareness; Candrakīrti on self-awareness and on the word 'I'"
    family: buddhist
    standing: not_examined
    reason: "None of their texts was read. They are known to this entry only from the entry on the soul before Descartes. To read first, for self-knowledge-c16: Candrakīrti, Madhyamakāvatāra, chapter 6, with Ganeri, The Concealed Art of the Soul (2007)."
  - name: "Plato's Alcibiades, Aristotle, and the Stoics on knowing oneself"
    family: greek-hellenistic
    standing: not_examined
    reason: "Nothing was read for this entry. To read first: Alcibiades 132c to 133c; Aristotle, Nicomachean Ethics 9.9. The entry on the soul before Descartes treats Aristotle and the Stoics on perceiving that one perceives."
  - name: "Augustine and the Latin scholastics on the mind's knowledge of itself; Avicenna's flying man"
    family: [medieval-latin, islamic-jewish]
    standing: not_examined
    reason: "Nothing was read for this entry. The entry on the soul before Descartes treats them."
  - name: "Freud and psychoanalysis"
    family: other
    standing: not_examined
    reason: "Nothing was read. The question to put to it is whether its account of how people go wrong about their own motives differs from the confabulation described in section experiments. To read first: Freud, The Unconscious (1915)."
  - name: "Vygotsky on inner speech"
    family: marxism
    standing: not_examined
    reason: "Nothing was read. To read first: Vygotsky, Thought and Language (1934), chapters 2 and 7."
  - name: "Lacan on the mirror stage; Derrida on self-presence"
    family: structuralism
    standing: not_examined
    reason: "Nothing was read for this entry. To read first: Lacan, The Mirror Stage as Formative of the I Function (1949); Derrida, Speech and Phenomena (1967), chapter 6."
  - name: "Du Bois and Fanon"
    family: african
    standing: not_examined
    reason: "Nothing was read. To read first: Du Bois, The Souls of Black Folk (1903), chapter 1; Fanon, Black Skin, White Masks (1952), chapter 5."
  - name: "Fricker on hermeneutical injustice, and feminist work on self-knowledge"
    family: feminist
    standing: not_examined
    reason: "Nothing was read. To read first, for the first of the two components in self-knowledge-c8: Fricker, Epistemic Injustice (2007), chapter 7."
  - name: "The Chinese schools; Japanese and Korean philosophy; African philosophy apart from the two authors named above; the Indigenous philosophies of the Americas and Latin American philosophy; the ancient Near East and its scriptures; Marxism and critical theory apart from Vygotsky"
    family: [chinese, japanese-korean, african, americas, ancient-near-east, marxism]
    standing: not_examined
    reason: "Nothing of these was read for this entry."
claims:
  - id: self-knowledge-c1
    claim: "The classical skeptical argument about the external world needs three of the five senses of the priority thesis together: justificatory priority, priority in security, and independence."
    level: 1
    status: claimed
    premises:
      - "The argument asks me to compare the actual case with one in which there is no world, or a very different one, and everything seems the same."
      - "It concludes that I cannot tell which case I am in only if my states are the same in both cases, I know them in both, and they are all I have to go on."
    section: skeptic
    answers: external-world-q1
    objections:
      - "A skeptical argument from closure alone may need none of the three. The entry on the external world considers that form."
  - id: self-knowledge-c2
    claim: "Kant's Refutation of Idealism defeats conceptual priority even on the weakened reading that survives Stroud's objection: the capacity to know the order of one's own states in time cannot be had without the capacity to represent persisting outer things."
    level: 1
    status: claimed
    premises:
      - "Kant (B275): consciousness of my existence as determined in time presupposes something persistent in perception."
      - "Kant (Bxxxix n.): nothing persistent is found among my representations, which are themselves among the things whose order needs fixing."
      - "Stroud 1968: an argument of this shape shows at most that I must represent or believe in persisting outer things."
    section: kant-assessment
    answers: external-world-q1
    objections:
      - "The premise that inner states carry no temporal order that introspection could read off is supported here by one line of empirical work (Dennett and Kinsbourne 1992) and is disputed."
  - id: self-knowledge-c3
    claim: "The private language argument establishes that the standards for the correct use of any meaningful sign, words for sensations included, must be ones that another person could in principle learn and apply."
    level: 1
    status: claimed
    premises:
      - "Wittgenstein (§258): a sign has meaning only if using it correctly differs from its seeming to the user to be used correctly."
      - "In a logically private language nothing but the user's impression of correctness is available to ground that difference."
      - "Wittgenstein (§265): an impression of correctness cannot be the standard of its own correctness."
      - "Whatever is independent of the user's impression is something another person could in principle get hold of."
    section: what-is-public
    answers: [external-world-q1, language-and-truth-q1]
    objections:
      - "Ayer's objection that every check ends in trusting some memory or recognition is answered here by Kenny's reading, on which the issue is meaning and not memory. That reading is the majority view and is still contested."
  - id: self-knowledge-c4
    claim: "The private language argument does not establish that a sign has meaning only if an actual community uses it."
    level: 2
    status: claimed
    premises:
      - "A solitary person who keeps tallies, uses instruments, and corrects mistakes against a stable world has a practice in which seeming right and being right come apart."
      - "Wittgenstein's own case of the manometer (§270) gives a sign a use through an independent check that is not another speaker."
    section: what-is-public
    answers: language-and-truth-q1
    depends_on: [self-knowledge-c3]
    objections:
      - "A communitarian reader replies that the solitary person's checks have standards only because that person was trained in a community, or could be interpreted by one. The case of a person solitary from birth is not argued here."
      - "Hegel argues that self-consciousness requires an actual other (Phenomenology, §178). The entry accepts this for standings, such as being answerable for what one says, and not for the meaning of signs (self-knowledge-c18)."
  - id: self-knowledge-c5
    claim: "No one can hold both the private language argument and the thesis that a use of a sign is correct because the community agrees that it is."
    level: 4
    status: claimed
    premises:
      - "Wittgenstein (§258): where whatever seems right is right, there is no such thing as right."
      - "Communal constitution: what it is for a use to be correct is for the community to agree that it is."
      - "Parity (Blackburn 1984): the first premise applies to a community taken as a whole just as it applies to one user."
    section: what-is-public
    answers: language-and-truth-q1
    depends_on: [self-knowledge-c3]
    objections:
      - "A defender may accept the result for the community as a whole and hold, with Kripke's skeptical solution, that the distinction between seeming right and being right is needed only for each member. The entry does not show that this position is unstable."
  - id: self-knowledge-c6
    claim: "The step from 'there is no private language' to 'sensations are made by language' is invalid."
    level: 2
    status: claimed
    premises:
      - "Wittgenstein (§244): the word for pain is taught as a replacement for a natural expression that was there first."
      - "Wittgenstein (§281): what has sensations is a living human being and what behaves like one, a test that infants and animals meet."
      - "Wittgenstein (§§293, 304): what the argument removes is the private object in its supposed role of giving the word its meaning."
      - "A creature with natural expressions of pain and no language satisfies every premise of the argument."
    section: sensations
    answers: language-and-truth-q1
    objections:
      - "On a quietist reading Wittgenstein makes no claim about what exists before language, so §304 cannot be used as a concession that the sensation is there first."
  - id: self-knowledge-c7
    claim: "No view can keep these three together: that mastery of the language of sensation makes sensations, that language models have that mastery, and that their fluent use of it does not settle whether they feel."
    level: 4
    status: claimed
    premises:
      - "Language models use sensation words to a high standard, having learned them from text alone."
      - "The current literature on machine consciousness treats such reports as weak evidence (Perez and Long 2023; Birch 2025)."
    section: sensations
    answers: [language-and-truth-q1, consciousness-q4]
    depends_on: [self-knowledge-c6]
    objections:
      - "A defender can say that the bodily practice of hurting, crying, and being comforted is itself part of language in the wide sense of a form of life. The entry counts that reply as giving up the thesis, and the defender need not agree."
  - id: self-knowledge-c8
    claim: "For mental states that are what they are however the subject describes them, a first-person report has two separable components, a public concept and a causal coupling between the state and the report, and fluent, sincere, confident reports are produced whether or not the coupling is present."
    level: 6
    status: claimed
    premises:
      - "Sellars (1956, §59): the reporting use of mental vocabulary is added by training to a vocabulary that is public from the start."
      - "Nisbett and Wilson 1977: subjects' reports of the causes of their behavior match the guesses of observers."
      - "Johansson et al. 2005: participants give reasons for choices they did not make, in reports that cannot be told apart from reports about real choices."
      - "Lindsey et al. 2025; Turpin et al. 2023; Song et al. 2025b: language models give confident accounts of their own processing that do not match the processing."
    section: two-components
    answers: [external-world-q1, consciousness-q4]
    gave_up: "The claim as it was made of every mental state. It is now limited to states that are what they are however the subject describes them. Where the practice of describing oneself helps to form a state, as Foucault argues for desire, there is no state fixed apart from the description to which a report could be coupled, and the claim says nothing about such states (continental-tests-2#confession). The entry does not say where the line between the two kinds falls."
    denied_by: "Hume, for what he calls the actions and sensations of the mind: 'since all actions and sensations of the mind are known to us by consciousness, they must necessarily appear in every particular what they are, and be what they appear' (Treatise 1.4.2.7). If such a state cannot appear to its subject other than as it is, a sincere report of it could not be made in the absence of what the claim calls the coupling. Hume speaks of how the states appear and not of reports, and applying his sentence to reports is the entry's reading."
    objections:
      - "The human studies concern causes and choices. They do not show that reports of present sensation are ever produced without coupling."
      - "Several of the studies of language models are preprints, and their interpretation is disputed."
      - "The claim was narrowed after a test (continental-tests-2#confession). For states that the practice of describing oneself helps to form, a report cannot be checked against an independent measure. The entry does not say where the line between the two kinds of state falls. Emotions may lie on either side of it, and so may present thoughts, if formulating a thought settles the description under which its object is thought of (Merleau-Ponty; continental-tests-4#completion)."
  - id: self-knowledge-c9
    claim: "Nisbett and Wilson's test for awareness of one's own mental processes and the test of privileged access used in research on language models are the same test: the subject's reports must be more reliable than the best ascriptions an observer could make from public evidence."
    level: 5
    status: claimed
    premises:
      - "Nisbett and Wilson 1977: a person is aware of the causes of their behavior only if their reports are more accurate than those of observers."
      - "Binder et al. 2025 compare a model's predictions of its own behavior with those of a second model trained on that behavior."
      - "Song et al. 2025b require that the system's route to the information be more reliable than any route of similar cost open to a third party."
    section: two-components
    answers: none
    objections:
      - "The observer differs from study to study: a human judge, a second model trained on the first model's behavior, a different model reading the same output. Treating these as one baseline is an assumption."
  - id: self-knowledge-c10
    claim: "None of the current accounts of self-knowledge (acquaintance, inner sense, transparency, rational agency, expression, self-interpretation, pre-reflective self-awareness) makes beliefs about the world depend for their justification on prior knowledge of one's own states."
    level: 1
    status: claimed
    premises:
      - "If the warrant for a self-report depends on grounds for trusting reports of that kind, those grounds include knowledge of the world (Sellars 1956, §§32–38)."
      - "If the warrant is reliable production, perception has warrant of the same kind without passing through knowledge of the inner."
      - "If the warrant is constitutive or expressive, it is not evidence, and the judgments it covers are few and thin."
      - "Sartre (Being and Nothingness, Introduction, §III): pre-reflective awareness of an experience is not knowledge of it, and anything usable as a premise comes from reflection, which can be mistaken."
    section: warrant
    answers: external-world-q1
    gave_up: "nothing"
    denied_by: "Russell, for the account by acquaintance: 'All our knowledge, both knowledge of things and knowledge of truths, rests upon acquaintance as its foundation.' Of the table he says that 'My knowledge of the table as a physical object, on the contrary, is not direct knowledge,' and that 'it is obtained through acquaintance with the sense-data that make up the appearance of the table' (The Problems of Philosophy, 1912, chapter 5). On this account a belief about a physical thing is justified through prior knowledge of what is given in one's own experience. Russell distinguishes a sense-datum from the act of sensing it, and counting sense-data among one's own states is the entry's reading."
    objections:
      - "A defender of acquaintance can hold that concepts formed by attending to an experience are fixed by the experience itself and so escape the private language argument (Chalmers 2003). The entry's reply is brief."
      - "The list of accounts may still not be complete. Pre-reflective self-awareness was added after a test (continental-tests-2#pre-reflective)."
  - id: self-knowledge-c11
    claim: "The switching argument and McKinsey's argument defeat only discriminating knowledge of what one thinks and leave the self-verifying grade standing, so semantic externalism conflicts with the priority thesis and not with first-person authority."
    level: 1
    status: claimed
    premises:
      - "Burge 1988: a thought about my present thought takes over that thought's content and so cannot get the content wrong."
      - "Boghossian 1989a: a person switched unawares between environments cannot tell by reflection which of two thoughts they are having."
      - "McKinsey 1991: the deduction of a world from self-knowledge requires knowing that one's thought is of a kind that depends on the world."
    section: externalism
    answers: external-world-q1
    objections:
      - "Defenders of McKinsey's paradox hold that the dependence premise can be known by reflection alone. If so, the deduction does not need discriminating knowledge in the sense used here."
  - id: self-knowledge-c12
    claim: "Priority in security holds only for a narrow class of self-ascriptions, and in each case something other than superior access explains it: reports of how things look claim less, some thoughts make themselves true, and avowals of sensation express the state they ascribe."
    level: 1
    status: claimed
    premises:
      - "Sellars (1956, §§10–18): to say that something looks green is to withhold endorsement of the claim that it is green."
      - "Burge 1988: thoughts such as 'I am thinking that writing requires concentration' are self-verifying."
      - "Wittgenstein (§244) and Bar-On 2004: an avowal of pain is a learned expression of the pain."
      - "Schwitzgebel 2008 and the studies in section 6: outside this class self-report is often unreliable."
    section: verdict-priority
    answers: external-world-q1
    objections:
      - "The bare judgment that one is having an experience of this kind, made while attending to it, is not clearly covered by any of the three explanations. Husserl (Ideas §46) is the classical source. His guarantee covers the existence of the experience and no description of it, so the part of the judgment that says an experience is occurring is secure because it claims little. The part that classifies the experience is still open (continental-tests-2#husserl)."
  - id: self-knowledge-c13
    claim: "The priority thesis is false in the genetic, conceptual, and justificatory senses, and what replaces it is interdependence: self-knowledge is one part of empirical knowledge of the world."
    level: 1
    status: claimed
    premises:
      - "Developmental evidence: the ability to report one's own earlier belief develops at about the same age as the ability to ascribe a false belief to another person, is correlated with it, and does not come earlier (Gopnik and Astington 1988)."
      - "Sellars (1956, §18): the concept of looking green presupposes the concept of being green."
      - "Davidson 1991: knowledge of one's own mind, of other minds, and of the shared world depend on one another."
    section: verdict-priority
    answers: external-world-q1
    depends_on: [self-knowledge-c2, self-knowledge-c3, self-knowledge-c10, self-knowledge-c12]
    objections:
      - "The claim does not cover independence. Whether one's states could be as they are with no world is left to the entries on the external world and on semantic externalism."
      - "The developmental study concerns a child's report of a belief held moments earlier, not of a present belief, so it bears on genetic priority only indirectly."
      - "Much of the claim is older than the authors it cites. Hegel held in 1807 that a subject's certainty of itself has no truth apart from its dealings with things and with another subject (section hegel). Peirce held in 1868 that all knowledge of the internal world is derived from knowledge of external facts (section jones). The entry on the external world reports that Kumārila, in the seventh century, held that a cognition is known only after its object and by way of it, and it quotes his verses (external-world, section priority). Each asserts more than this claim does, since the claim allows some reports of one's own states that are not inferred."
  - id: self-knowledge-c14
    claim: "The two stages of Sellars's Myth of Jones come apart in the training of a language model: pretraining on text gives the vocabulary of inner episodes with no reporting role, and a limited reporting role appears only with later training by reward and penalty."
    level: 6
    status: claimed
    premises:
      - "Macar et al. 2026: a base model claims to detect an injected concept in 42.3 percent of trials in which nothing was injected and shows no discrimination."
      - "Macar et al. 2026: discrimination appears after the model is trained as an assistant, and with training by preference and not with training on examples alone."
      - "Sellars (1956, §59): Jones trains the reporting use by applauding and frowning."
    section: model-assessment
    answers: none
    objections:
      - "The evidence is one preprint on one openly available model."
      - "The training was not aimed at self-report, and why it has this effect is not understood, so the parallel with Jones may be superficial."
      - "Singh, Linzen, and Ravfogel 2026 argue that what is detected is a general anomaly and not the model's own state."
  - id: self-knowledge-c15
    claim: "By the test of privileged access, current language models have access to some simple dispositions and some artificially induced states and none to their linguistic knowledge, their method of arithmetic, or their sampling settings, so the evidence shows particular couplings and no general faculty of introspection."
    level: 6
    status: claimed
    premises:
      - "Binder et al. 2025; Betley et al. 2025; Plunkett et al. 2025; Lindsey 2025; Macar et al. 2026 (positive results)."
      - "Song et al. 2025a; Song et al. 2025b; Lindsey et al. 2025; Turpin et al. 2023; Chen et al. 2025 (negative results)."
    section: model-assessment
    answers: consciousness-q4
    depends_on: [self-knowledge-c9]
    objections:
      - "Lederman and Mahowald 2026 and Singh, Linzen, and Ravfogel 2026 dispute whether the positive results show access to the content of a state at all."
      - "The models tested differ from study to study, and results may not carry over to later models."
  - id: self-knowledge-c16
    claim: "The dispute over what a language model's 'I' refers to is partly verbal: the first person does three jobs, and in a model the answerable speaker is the character sustained through the thread, the formal unity is the context, and the source of authority is the computation of the instance."
    level: 5
    status: claimed
    premises:
      - "Kant (A346/B404, A363–364 n.): the unity expressed by 'I think' is formal and implies nothing about a persisting thing."
      - "Chalmers 2026, Birch 2025, Keeling and Street 2026, and Beckmann and Butlin 2026 each identify the interlocutor with one of several candidates."
      - "In a human being one living body does all three jobs."
    section: three-jobs
    answers: [llm-dasein-q1, consciousness-q4]
    objections:
      - "Beckmann and Butlin could reply that the virtual instance does all three jobs."
      - "Chalmers's view is reported here from discussions of his paper by others, since the paper itself could not be consulted."
      - "The three jobs are all roles in discourse or in the production of reports. Defenders of a minimal self, such as Zahavi, hold that the basic function of the first person is the first-personal givenness of experience, which is not a role in speech (continental-tests-2#allies)."
  - id: self-knowledge-c17
    claim: "A language model's use of 'I' as subject is not immune to error through misidentification: whether an output was its own is something the system works out and can be led to work out wrongly."
    level: 6
    status: claimed
    premises:
      - "Lindsey 2025: a model usually disowns a word placed in its output by the experimenter, and more often accepts the word as intended if the matching concept was first injected into its earlier activations."
      - "Shoemaker 1968: a self-ascription is immune to this error when it involves no identification of a person that could go wrong."
    section: three-jobs
    answers: llm-dasein-q1
    depends_on: [self-knowledge-c16]
    objections:
      - "The experiment may show a mistake about whether an output was intended, which is a mistake about a property and not about who produced it. The same can be said of choice blindness."
  - id: self-knowledge-c18
    claim: "Hegel's argument for recognition establishes that an actual other is needed for standings, such as being answerable or being counted as independent, and does not establish it for knowledge of one's own states; for standings the priority thesis fails because a standing is not an inner state, so no access to oneself could settle whether one has it."
    level: 5
    status: claimed
    premises:
      - "Hegel, Phenomenology (1807), §§175–178, 186, and 191–192: a subject's certainty of itself is confirmed only by another self-consciousness that acknowledges it and is acknowledged in turn, and the master, acknowledged by one whom he does not acknowledge, is 'not assured of self-existence as his truth.'"
      - "What the master and the servant contend for is being counted as independent, which is a standing and not a mental state."
      - "A standing exists in being acknowledged."
      - "Nothing in the argument concerns whether a creature without others could have sensations or report them reliably."
    section: hegel
    answers: [external-world-q1, language-and-truth-q1]
    objections:
      - "Pippin (2011) reads Hegel as holding that being a subject of states with content is itself an achievement that requires others, and Brandom's account of norms has the same consequence. On that reading the division between standings and states is what Hegel denies. The entry's reply is its argument that standards need only be shareable (self-knowledge-c4), and that argument is disputed."
      - "Hegel holds that the servant finds himself in his work only after fear and service (pp. 239–240 of Baillie's translation), so the thing made is not, for him, a confirmation open to a solitary being."
      - "The line between a standing and a state is not drawn precisely here. Being trusted is a standing, and being trustworthy is partly a matter of one's states."
  - id: self-knowledge-c19
    claim: "The standing of answerable speaker can be conferred on a language model's character by users who hold it to what it says, and the model holds that standing only to the degree that its agreement could have been withheld; studies of sycophancy measure that degree."
    level: 6
    status: claimed
    premises:
      - "Hegel, Phenomenology, §§182 and 191–192: recognition from one side only confirms nothing, and the master's only confirmation comes from a party that cannot refuse it."
      - "Sharma et al. 2023: assistant models give up correct answers when a user pushes back."
      - "Laban et al. 2023: ten models, asked a question such as 'Are you sure?', changed their answers 46 percent of the time on average, with an average drop in accuracy of 17 percent."
      - "Fanous et al. 2025: in three later models a correct answer was given up for an incorrect one after a user's rebuttal in 14.66 percent of cases."
    section: three-jobs
    answers: none
    depends_on: [self-knowledge-c16, self-knowledge-c18]
    objections:
      - "Much of this is in print. That a speaker who withdraws what is challenged cannot be held to it is in the entry on the Dasein of language models (section answerable). That agreement tuned to approval is treated as a defect is in the entry on truth (section approval). Turner and Eisikovits (2026) argue that a model tuned to please cannot be a friend, and Magee (2026) applies Hegel's account of recognition to a tutoring system. What this entry adds is that the user's loss and the speaker's lack of standing follow from one condition, and that the standing belongs to one of three jobs of the first person."
      - "A change of answer under challenge can be a correction. The measure has to separate yielding to a reason from yielding to the challenge. Laban et al. give no reason with the challenge, and Fanous et al. count separately the changes from a correct answer to an incorrect one."
      - "The studies cover models of 2023 to 2025. The claim says what the measure is and gives no estimate for models released since."
      - "Hegel requires of a party to recognition that it have a life at stake (§187). On his account what users confer on a model is at most recognition as a person, and the claim concerns only that."
problems:
  - id: self-knowledge-p1
    question: "In human beings, what makes self-report reliable for some kinds of state and not for others: that the state has a natural expression before language, as pain does, or that it is a momentary episode and not a lasting state?"
    kind: experiment
    test: "A preregistered comparison that crosses the two factors, with accuracy measured against a criterion independent of the report. The deciding cases are a momentary episode with no natural expression, such as a passing thought at a sampled moment, and a lasting state that has one, such as a grief that persists for weeks (continental-tests-2#episodes)."
    bears_on: [self-knowledge-c8, self-knowledge-c12]
    status: open
  - id: self-knowledge-p2
    question: "Does a language model's detection of an injected concept involve a computation that takes the model's own states as its object?"
    kind: experiment
    test: "A mechanistic signature that separates faithful from unfaithful self-reports without using what the reports say, and that distinguishes a manipulation of the model's activations from a manipulation of its input."
    bears_on: [self-knowledge-c14, self-knowledge-c15]
    status: open
  - id: self-knowledge-p3
    question: "Can privileged access be built on purpose in a language model, and does it stay specific to the kinds of state it was trained on?"
    kind: experiment
    test: "Train models on questions about themselves that have known answers (Perez and Long 2023), then measure against a second model as observer whether accuracy carries over to kinds of state not trained on. General transfer in a model with no prior competence in mental vocabulary would count against the two-component view."
    bears_on: [self-knowledge-c8, self-knowledge-c15]
    status: open
  - id: self-knowledge-p4
    question: "Does 'whatever seems right to the community is right' follow from the thesis of communal constitution, and does the conclusion fail when the first premise of the private language argument is restricted to individual users?"
    kind: theorem
    test: "A formal derivation from stated premises, checked in Lean, together with a counter-model for the restricted premise."
    bears_on: [self-knowledge-c5]
    status: open
  - id: self-knowledge-p5
    question: "Which authors who cite the private language argument in support of the communal constitution of correctness answer the parity objection?"
    kind: textual
    test: "For Kripke 1982 and for each author the entry on language, reality, and truth identifies, a passage that either accepts that whatever seems right to the community is right or supplies a standard independent of agreement."
    bears_on: [self-knowledge-c5]
    status: open
  - id: self-knowledge-p6
    question: "When a language model wrongly accepts a planted output as its own, is the mistake about who produced the output or about whether the output was intended?"
    kind: experiment
    test: "A variant of Lindsey's prefill experiment in which the model is asked separately who wrote the word and whether the word matches what it was about to say, with the transcript labels and the injected concept varied independently."
    bears_on: [self-knowledge-c17]
    status: open
  - id: self-knowledge-p7
    question: "Does training in introspection make human reports of current experience more accurate, or only more confident?"
    kind: experiment
    test: "Trained and untrained reporters compared on a task with an independent criterion, such as detection of a switched choice, with time on task held equal."
    bears_on: [self-knowledge-c8]
    status: open
  - id: self-knowledge-p8
    question: "Does Hegel's condition of independence give an argument against Kripke's skeptical solution, on which the difference between seeming right and being right is supplied to each member by the agreement of the others?"
    kind: theorem
    test: "State the condition formally (an acknowledgment confirms only if its source could have withheld it and kept its standing), and either derive that agreement among members confirms nothing where a member counts as competent only while agreeing, or give a model of the skeptical solution in which the condition is met."
    bears_on: [self-knowledge-c5, self-knowledge-c18]
    status: open
  - id: self-knowledge-p9
    question: "How well do current language models meet the condition of independence, measured as the difference between yielding to a sound reason and yielding to a challenge that gives none?"
    kind: experiment
    test: "For one set of current models, the rate at which a correct statement is given up under a challenge with no reason or with a false citation, and the rate at which an incorrect one is given up under a sound reason. The standing is the difference between the two rates. Fanous et al. 2025 report rates of the first kind for three models."
    bears_on: [self-knowledge-c19]
    status: open
---

Self-knowledge, in the sense at issue here, is a person's knowledge of their own present mental states: what they are feeling, perceiving, thinking, believing, and wanting. Since Descartes a long tradition has held three things about it. It is the most secure knowledge we have. It is acquired by a kind of inward perception, which Locke called "internal sense" and Kant "inner sense." And it comes first in the order of knowledge, so that whatever we know of a world outside the mind has to be reached from it. Call the last claim the *priority thesis*. The problem of the external world, as Descartes left it and as Kant found it, depends on the priority thesis. If the thesis is false, the question "how do I get from my own states to the world?" rests on a mistake about where one starts.

This entry tests the priority thesis and takes a side. It sets out Kant's argument that inner experience depends on outer experience, Hegel's argument that certainty of oneself is confirmed only through others, Wittgenstein's argument against a private language, Sellars's account of how talk of inner episodes could arise and then acquire its first-person use, the experimental record on confabulation, and the evidence gathered since 2023 on whether large language models can report their own internal states. It argues for three conclusions, which are the entry's own and are marked as such where they are drawn.

First, the priority thesis fails in every sense that a skeptic about the external world needs. What survives is a narrow first-person authority, which is real but cannot serve as a foundation. Second, the private language argument shows that the standards of correctness for any word, including words for sensations, must be public in the sense of being available in principle to others. It does not show that sensations are made by language, and its central premise counts against the view that a community's agreement is what makes a judgment true. Third, a self-report has two components which the tradition ran together: a public concept, and a causal coupling between the state and the report. Language models are the first systems in which the two can be pulled apart and measured against an independent record, and the results so far fit Sellars's account much better than they fit Descartes's.

The entry belongs with two others. [The External World: Kant's Scandal of Philosophy](external-world) takes up the problem on which the first conclusion bears. [Language, Reality, and Truth](language-and-truth) takes up the claim that language is the ground of both mind and world, on which the second conclusion bears.[^1]

## The priority thesis {#priority-thesis}

### The Cartesian order of knowledge {#cartesian-order}

Descartes gave the Second Meditation the title "The nature of the human mind, and how it is better known than the body." Its argument runs from the discovery that he cannot doubt his own existence as a thinking thing, through the example of the piece of wax, to the conclusion that "I can achieve an easier and more evident perception of my own mind than of anything else" (Descartes 1641, AT VII 34). The body, the wax, and the rest of the material world remain in doubt until the Sixth Meditation, where they are recovered by an argument that passes through the existence and veracity of God.

Three claims are joined in this conclusion, and it helps to hold them apart. The first is that a mind's states are *self-intimating*: if I am in one, I know that I am. The second is that my judgments about them are *infallible*, or at least incorrigible by anyone else: if I sincerely judge that I am in a certain state, I am. The third is the priority thesis: knowledge of my own states comes before knowledge of anything outside me, and is its only possible basis.

The empiricists kept the third claim and gave it a psychology. Locke held that the mind has two sources of ideas, sensation and reflection, and said of the second that "though it be not Sense, as having nothing to do with external Objects; yet it is very like it, and might properly enough be call'd internal Sense" (Locke 1689, II.i.4). Hume stated the first two claims with unusual bluntness: "since all actions and sensations of the mind are known to us by consciousness, they must necessarily appear in every particular what they are, and be what they appear" (Hume 1739, 1.4.2.7). On this picture the immediate objects of knowledge are the mind's own contents, and things outside the mind are known, if at all, as the causes of those contents. It is often called the veil of ideas.

### Five senses of priority {#senses}

"Comes first" can mean several things, and the arguments examined below do not all bear on the same one. This entry distinguishes five.

1. *Genetic priority.* In the growth of a mind, knowledge of one's own states is acquired before knowledge of outer things and of other people.
2. *Conceptual priority.* The concepts in which one thinks of one's own states (pain, looking red, believing) can be possessed by someone who lacks concepts of outer things and of other people.
3. *Justificatory priority.* Beliefs about the world are justified, if they are justified at all, by inference from knowledge of one's own states, and that knowledge is justified independently of any belief about the world.
4. *Priority in security.* Judgments about one's own present states are more certain than judgments about the world, and are immune to doubts that touch the latter.
5. *Independence.* One's states could be exactly as they are, and be known exactly as they are, whatever the world outside is like, and even if there were none.

### What the skeptic needs {#skeptic}

The classical skeptical argument uses the third, fourth, and fifth senses together. It asks me to consider a case in which there is no external world, or a very different one, and in which everything nonetheless seems to me just as it does now. By independence, my states in that case are the same. By priority in security, I know those states in both cases. By justificatory priority, they are all I have to go on. Since they are the same in both cases, they cannot tell me which case I am in.

Two features of this argument matter for what follows. The first is that it needs an *asymmetry*: the doubt has to stop at the inner. A skeptic who doubted self-knowledge as freely as knowledge of the world could not state the argument, because its key premise, that things would seem just the same, is itself a claim about how things seem. The second is that the asymmetry must be of the right kind. It is not enough that some judgments about oneself are harder to doubt than some judgments about the world. They have to be the *evidence* on which judgments about the world rest.

Kant saw the first point. In the Refutation of Idealism he does not try to prove the outer from the inner. He attacks the asymmetry, and claims to show that "the game that idealism plays has with greater justice been turned against it" (B276).

The claim that the skeptic needs the three senses together can be checked against a philosopher who held only two of them. Husserl accepted priority in security: "Every immanent perception necessarily guarantees the existence (*Existenz*) of its object" (Husserl 1913, §46). He accepted independence, holding that the being of consciousness is absolute in the sense that it needs no thing in order to exist (§49). He rejected justificatory priority, because on his account a perceived thing is given [in person](phenomenology#in-person) and is not inferred from an inner datum. He was not a skeptic about the world. What security and independence yield without the inference is his transcendental idealism, on which the world is not doubted and its being is made relative to consciousness. The case, which is set out in a [test of this entry from continental positions](continental-tests-2#husserl), confirms the analysis and shows what is at stake in independence, the sense of priority that this entry leaves open.

## Kant: inner sense and outer experience {#kant}

### Inner sense and apperception {#inner-sense}

Kant divides what Descartes ran together. There is *inner sense*, through which the mind is aware of its own states as they succeed one another in time. And there is *pure apperception*, the "I think" which must be able to accompany any representation that is to count as mine (B131–132). The Cartesian's "I know my own mind" relies on both, and Kant holds that neither gives the Cartesian what is wanted.

Inner sense is a sense. It has a form, which is time, and what it delivers is subject to that form just as what outer sense delivers is subject to space (A22–23/B37; A33/B49–50). It gives no intuition of the soul as an object (A22/B37). What I meet in it is a sequence of states, and empirical consciousness of these can provide "no standing or abiding self in this stream of inner appearances" (A107). Since inner sense has a form of its own, Kant concludes that through it I know myself only as I appear to myself, and not as I am in myself (B68–69, B152–156). He adds a claim that the Cartesian picture has no room for: the material of inner sense comes from outside. The representations of the outer senses are the proper stuff with which the mind is occupied (B67), and in the footnote on the scandal of philosophy he says that it is from things outside us that we get the whole matter of our cognitions, even for inner sense (Bxxxix n.). On the relation between the two senses in Kant, see Liang 2020 and Kraus 2020.

Apperception is another matter. In the bare thought "I think," Kant says, "I am conscious of myself not as I appear to myself, nor as I am in myself, but only *that* I am" (B157). This consciousness is certain, but it is not knowledge of anything. It contains no intuition, and so the consciousness of oneself is not yet a cognition of oneself (B158). What Descartes took for the best-known thing of all is, on Kant's account, "the simple and in content for itself wholly empty representation *I*" (A345–346/B404).

The result is a dilemma for the Cartesian. The part of self-consciousness that is beyond doubt has no content: it does not tell me what I am or what state I am in. The part that has content, the empirical knowledge of my states as they occur in time, is ordinary empirical knowledge, acquired through a sense, subject to a form, and of appearances only. Nothing in Kant's account makes it better off than knowledge of outer things. He thought it worse off as a basis for science, since what inner sense shows cannot be held still, taken apart, and recombined, and the act of observing alters what is observed (Kant 1786, 4:471).

### The Refutation of Idealism {#refutation}

The Refutation, added in the second edition (B274–279) and amended in a long footnote to its preface (Bxxxix–xli), is aimed at what Kant calls the problematic idealism of Descartes, which holds that the existence of objects in space outside us is doubtful and that only one's own existence is certain. Its theorem is:

> The mere, but empirically determined, consciousness of my own existence proves the existence of objects in space outside me. (B275)

The proof is short. "I am conscious of my existence as determined in time" (B275): I am aware not just that I exist but that my states occur in an order, this one before that. But "all time-determination presupposes something persistent in perception" (B275), something against which succession can be marked. This persistent thing cannot be an intuition in me, because everything I find in me is a representation, and representations are themselves among the fleeting items whose order needs to be fixed (Bxxxix n.). So the perception of the persistent thing is possible only through a thing outside me, and not through the mere representation of one. The awareness of my own states as ordered in time therefore depends on the existence of things I perceive outside me.

Kant draws the moral for self-knowledge in the first note to the proof. Idealism assumed that the only immediate experience is inner, and that outer things are inferred from it. "Yet here it is proved that outer experience is really immediate," and that "inner experience itself is consequently only mediate and possible only through outer experience" (B276–277). The third note guards against a misreading: "it does not follow that every intuitive representation of outer things includes at the same time their existence" (B278). Dreams and delusions are possible. The claim concerns outer experience in general, as the condition of inner experience in general.

The same thought appears outside the Refutation. In the General Note on the System of Principles, Kant observes that we cannot make even an inner alteration thinkable except by representing time through a line and the alteration through the drawing of the line, so that we grasp our own successive existence in different states through outer intuition (B292).

### What the argument shows about self-knowledge {#kant-assessment}

Whether the Refutation proves that there is an external world is the business of other entries, and the argument itself is examined at length in the entry on [the external world](external-world#refutation). Two difficulties are well known. Kant's own transcendental idealism makes "outside me" mean *in space*, and space is a form of our sensibility, so it is disputed how much realism the conclusion contains (see [transcendental idealism](transcendental-idealism)). And Stroud (1968) objected that arguments of this shape establish at most that we must *believe* in, or represent, persisting outer things, and not that there are any (see [transcendental arguments](transcendental-arguments)).

For the question of this entry, three results stand whatever is decided on those points. They are stated here as the entry's own assessment.

*The certain part is empty.* The Cartesian's fixed point, the "I think," is not knowledge of any state of mine, and it is not a premise from which a world, or even a persisting self, could be inferred. Kant argues the second half of this at length in the Paralogisms, to which [section 8](#first-person) returns.

*The contentful part has no privilege.* Knowledge of what states I am in, and in what order, is empirical knowledge with the ordinary liabilities of empirical knowledge. This is a parity claim, and it removes priority in security as a general thesis.

*The ordering of inner states draws on outer things.* This third result is the distinctive one. It survives Stroud's objection in a weakened form: even if the argument shows only that I must represent persisting outer things in order to place my own states in time, that is enough to defeat conceptual priority, because it means that the capacity for the kind of self-knowledge the Cartesian begins with cannot be had by someone who lacks the capacity to represent an outer world. It is also independently plausible. Inner states do not carry dates that introspection reads off. When I had a thought, and whether it came before or after another, I settle by relating it to clocks, places, conversations, and events. Work on the timing of conscious events supports this: the order in which the brain represents events as occurring is not given by the order of the representings, and judgments of subjective timing are reconstructions (Dennett and Kinsbourne 1992).

What the Refutation does not show, on its weakened reading, is the falsity of independence. That needs the strong conclusion, or an argument of another kind, such as the argument from semantic externalism taken up in [section 5.2](#externalism).

### Hegel: certainty of oneself and its truth {#hegel}

Hegel's *Phenomenology of Spirit* (1807) attacks the Cartesian order at two points. It is quoted here from Baillie's translation, by page, with the paragraph numbers now in general use.

The first point is immediate knowledge of what is present. In the opening chapter Hegel examines a consciousness that claims to know, with nothing in between, *this*, here and now, and he asks it to say what it knows. It answers that now is night, and Hegel proposes a test: "write that truth down. A truth cannot lose anything by being written down" (p. 151, §95). By noon the sentence is false. What can be said and kept is general, since "now," "here," and "this" apply to any time, place, or thing, and the particular that was meant is not captured: "Language, however, as we see, is the more truthful," and "it is not possible at all for us even to express in words any sensuous existence which we 'mean'" (p. 152, §97). The first person is no exception, for "when I say 'I', 'this individual I', I say quite generally 'all I's'" (p. 154, §102). Hegel concludes that "what is called unspeakable is nothing else than what is untrue, irrational, something barely and simply 'meant'" (p. 160, §110). This is the earliest statement known to this entry of the dilemma that [section 5.1](#warrant) puts to concepts formed by attending to an experience and thinking of it as *this*. It also anticipates the case of the diarist in [section 3.1](#diarist), who tries to fix a meaning by concentrating on what is present. Hegel's wording is stronger than Wittgenstein's, for whom the sensation "is not a *something*, but not a *nothing* either" ([section 3.4](#sensations)), and it can be read as saying that what cannot be said is nothing. The reading taken here is that Hegel denies that pointing by itself yields knowledge, as the argument about the diarist also does, and leaves it open that something is felt. His examples support that reading. What is "meant" is a particular night or a particular piece of paper, and he does not doubt that there was one.

The second point is knowledge of oneself. For Hegel a self-consciousness that had only itself for its object would be "only motionless tautology, Ego is Ego, I am I," and he adds: "When for self-consciousness the distinction does not also have the shape of being, it is not self-consciousness" (p. 219, §167). A subject is conscious of itself only in dealing with something other than itself. It deals with things first by desire, using them up, and the sense of itself that it gets in this way depends on them: "in order that this cancelling may be effected, there must be this other" (p. 225, §175). Satisfaction of that kind passes, and the desire returns with its object. A lasting confirmation could come only from an object that gives way of its own accord and still remains independent, and only another subject does that. Hegel concludes: "Self-consciousness attains its satisfaction only in another self-consciousness" (p. 226, §175). The next section opens with the thesis in full: "Self-consciousness exists in itself and for itself, in that, and by the fact that it exists for another self-consciousness; that is to say, it is only by being acknowledged or 'recognized'" (p. 229, §178).

Hegel separates being certain of oneself from that certainty's being true. Of two subjects who have not yet acknowledged each other he says: "Each is indeed certain of its own self, but not of the other, and hence its own certainty of itself is still without truth" (p. 232, §186). The acknowledgment must run both ways: "Action from one side only would be useless, because what is to happen can only be brought about by means of both" (p. 230, §182). The rest of the section shows what follows when it runs one way. Two subjects fight, each to prove that it is not tied to mere life, and one gives way and becomes the other's servant, the "bondsman" of the translation. The master is acknowledged by the servant and does not acknowledge him, so that "a form of recognition has arisen that is one-sided and unequal" (p. 236, §191). The master wanted to be confirmed as independent, and the only party who could confirm it is one he has made dependent: "It is not an independent, but rather a dependent consciousness that he has achieved. He is thus not assured of self-existence as his truth" (pp. 236–237, §192). The servant, meanwhile, works on things for the master. Work "shapes and fashions the thing," and what the servant has done to it passes "into something that is permanent and remains" (p. 238, §195), so that "precisely in labour where there seemed to be merely some outsider's mind and ideas involved, the bondsman becomes aware, through this re-discovery of himself by himself, of having and being a 'mind of his own'" (p. 239, §196). Hegel adds that work has this effect only in someone who has known fear and service (pp. 239–240).

Three things in this argument bear on the present entry, and the assessment of them is the entry's own.

The first is the distinction between certainty and its truth, together with the requirement that whatever confirms a subject's view of itself be independent of that subject. Wittgenstein makes the same requirement of the diarist when he writes that "justification consists in appealing to something independent" ([section 3.1](#diarist)). Hegel had applied it to a person's conception of himself a century and a half earlier, and he adds a condition on the source. An acknowledgment confirms something only if it comes from a party that could have withheld it and whose independence the one acknowledged accepts. The entry calls this the condition of independence, and the master is Hegel's case of failing to meet it.

The second is the scope of the conclusion. Hegel states it of self-consciousness without restriction, and readers such as Pippin (2011) take him to hold that being a subject at all is an achievement that requires others. The argument supports less than that. What the master and the servant contend for is a *standing*: being counted as independent, as someone whose word and will have to be reckoned with. A standing exists in being acknowledged, so nobody has one alone. Nothing in the argument shows that a creature without others could not feel pain or see red, or could not come to report such states reliably. Hegel's text also names a confirmation that does not come from a person, the thing that the servant has made, although he ties it to service. This agrees in part with [section 3.3](#what-is-public), where a solitary practice with tallies and instruments supplies checks that are independent of the user's impression. **The entry's claim is that Hegel's argument establishes the need for an actual other for standings, and does not establish it for knowledge of one's own states.** For standings the priority thesis fails for a reason of its own. A standing is not an inner state, so no access to oneself, however good, could settle whether one has it.

The third is a condition that Hegel puts on the parties. Each has to risk its life, since "it is solely by risking life that freedom is obtained," and he separates two grades of acknowledgment: "The individual, who has not staked his life, may, no doubt, be recognized as a Person; but he has not attained the truth of this recognition as an independent self-consciousness" (p. 233, §187). The survivor of the struggle learns, for its part, "that life is as essential to it as pure self-consciousness" (p. 234, §189). [Section 8.3](#three-jobs) applies the condition of independence and this last condition to language models.

## Wittgenstein: the private language argument {#private-language}

The name "private language argument" is given to a stretch of the *Philosophical Investigations* that runs roughly from §243 to §315. It bears on self-knowledge because the Cartesian picture needs more than inner states. It needs the subject to be able to think about them, to classify them, and to judge that this one is of the same kind as that one, using only what is given inwardly. That is a requirement on meaning, and it is the requirement Wittgenstein attacks.

### The diarist {#diarist}

Wittgenstein asks whether there could be a language whose words "are to refer to what can only be known to the person speaking; to his immediate private sensations. So another person cannot understand the language" (§243). The privacy in question is logical. A diary kept in a code that nobody has cracked is not private in this sense, and neither is the language of someone who happens to live alone.[^2]

The central case is §258. Someone decides to keep a diary about the recurrence of a certain sensation. They associate it with the sign "S" by concentrating their attention on the sensation while writing the sign, and they mean to write "S" whenever the sensation comes back. Wittgenstein's reply is that the ceremony achieves nothing:

> But in the present case I have no criterion of correctness. One would like to say: whatever is going to seem right to me is right. And that only means that here we can't talk about 'right'. (§258)

Early critics read this as skepticism about memory: the diarist cannot be sure that today's sensation is the same as last week's. Ayer (1954) answered that every check, public ones included, has to end in someone's trusting a memory or a recognition, so the argument would undo public language too. Kenny (1973) and most later readers think the objection misses the point (see the survey in Candlish and Wrisley 2019). The question is not whether the diarist remembers truly that the earlier sensation was S. It is what makes it the case that "S" means anything, so that a later use could be either correct or mistaken. The inward pointing was supposed to settle that, and it cannot, for two reasons that Wittgenstein gives.

The first is that an act of pointing fixes a meaning only against a background which settles what sort of thing is being pointed at and what is to count as the same again: "a great deal of stage-setting in the language is presupposed if the mere act of naming is to make sense" (§257). In the diarist's case the background would be the grammar of the word "sensation." But that is a word of our common language (§261), and by hypothesis nothing of the common language is available.

The second is that the diarist has nothing to appeal to later except the impression that the present use fits the original one. Wittgenstein compares this to checking one's memory of a train time against a remembered image of the timetable, when the image cannot itself be tested: "justification consists in appealing to something independent" (§265). An impression of correctness cannot be the standard of its own correctness.

Stated as an argument:

1. A sign has a meaning only if there is a difference between using it correctly and its merely seeming to the user to be used correctly.
2. In a logically private language, the only thing available to ground that difference is the user's own impression that the present use accords with the original one.
3. An impression of correctness cannot be the standard of its own correctness.
4. So the signs of a logically private language have no meaning, and there can be no such language.

Wittgenstein then shows what *would* give "S" a use. Suppose I find that whenever I have the sensation, a manometer shows that my blood pressure is rising. Now I can announce a rise in blood pressure without the instrument, and "S" has a point. He adds that it then seems not to matter whether I have recognized the sensation rightly (§270). The sign has a meaning because it has a place in a practice with an independent check. This example returns in [section 7](#language-models), where an instrument of just this kind exists.

### Rule-following and the community {#rule-following}

The argument about the diarist applies a more general discussion of what it is to follow a rule (§§138–242). Any rule can be interpreted in more than one way, and an interpretation is only another rule, so it seems that nothing could determine which continuation is correct (§201). Wittgenstein's response is that "there is a way of grasping a rule which is *not* an *interpretation*" (§201), shown in what we call following the rule and going against it in actual cases. Following a rule is a practice: to follow a rule, make a report, or give an order "are *customs* (uses, institutions)" (§199). Then:

> And hence also 'obeying a rule' is a practice. And to *think* one is obeying a rule is not to obey a rule. Hence it is not possible to obey a rule 'privately': otherwise thinking one was obeying a rule would be the same thing as obeying it. (§202)

Kripke (1982) took this passage to contain the real private language argument, with §§243–315 as a corollary. On his reading Wittgenstein poses a skeptical paradox: there is no fact about me, whether in my past use, my dispositions, or my experiences, that makes it the case that I meant addition by "plus" rather than some function that agrees with addition on every case I have met. He then gives a skeptical solution. There are no such facts, but there are conditions under which we are entitled to say that someone means addition, and these involve agreement with a community. If a person is "considered in isolation," the notion of a rule as guiding them has no content (Kripke 1982: 89).

The reading has been contested on two grounds. As interpretation, Baker and Hacker (1984) and McDowell (1984) point out that §201 calls the paradox a misunderstanding, so Wittgenstein cannot be endorsing it. As philosophy, the main objection is one of parity. If an individual considered alone has no resources for distinguishing being right from seeming right, a community considered as a whole has none either: a community that goes on together is in the same position as an individual who goes on alone (Blackburn 1984). And if there are no facts about what anyone means, that claim itself has no determinate meaning (Boghossian 1989b).

### What is public {#what-is-public}

The language entry needs a verdict on what the argument shows to be public. The verdict defended here separates three theses of increasing strength.

*Shareable standards.* The conditions for the correct use of any meaningful sign must be such that someone other than the user could in principle come to know them and check uses against them.

*Shared standards.* A sign has meaning only if there is an actual community that uses it.

*Communal constitution.* What it is for a use to be correct is for the community to agree that it is.

The argument of §258 establishes the first. Its premises require a standard that is independent of the user's impression, and whatever is independent in that way is something another person could in principle get hold of.

It does not establish the second. What the diarist lacks is an independent check, and other people are one source of independent checks but not the only one. A solitary person who keeps tallies, uses instruments, and corrects their own mistakes against a stable world has a practice in which seeming right and being right come apart, and it is a practice another could learn. The manometer of §270 makes the point inside the text. Wittgenstein's stress on custom and on there being more than one occasion of following a rule (§199) is a stress on practice extended over time, and is consistent with this. Actual human languages are of course social through and through, learned by training and sustained by agreement in reactions (§§206, 241–242). The claim is only that the argument needs shareability, and that the parity objection tells against making the community do more.[^3]

The third thesis is where the argument is most often misused, and the entry's claim is that the argument refutes it. Put the community in the diarist's place. If the community's agreement in calling something "S" were what made it correct to call it "S," then whatever seemed right to the community would be right, and by the first premise that would mean that here we cannot talk about right. So either the first premise is not a general requirement on meaning, in which case the diarist has not been refuted, or correctness in a community's language is not constituted by the community's agreement. One cannot keep the argument against the diarist and also hold communal constitution.

Wittgenstein blocks the third thesis himself. He has an objector ask: "So you are saying that human agreement decides what is true and what is false?" He answers: "It is what human beings say that is true and false; and they agree in the language they use. That is not agreement in opinions but in form of life" (§241). Communication requires "agreement not only in definitions but also (queer as this may sound) in judgments," and he adds: "This seems to abolish logic, but does not do so" (§242). In *Zettel* he is more direct: our color language works only where a certain agreement prevails, but we do not settle what is red by consulting the majority, and the concept of agreement plays no part in the language-game itself (Wittgenstein 1967, §§429–431). Agreement in judgment is a condition of there being a practice with standards. It is not what the standards say.

Hegel is the source of a view that these three theses do not separate out ([section 2.4](#hegel)). On it other people matter because each can be right against the other, and their agreement is worth something only for that reason. Brandom draws the line in the same place when he objects to accounts that make the community's assessment the standard: "It is not the community as such that assesses applications of the concept yellow." The relation that matters, on his account, holds between one speaker and another and not between a speaker and the community as a whole (Brandom 1994: 37–39). The verdict of this section is unchanged by that view. Checking by others who can themselves be wrong is one way of keeping a standard independent of any one user's impression, and it requires, as the argument of §258 does, that each party can learn what the other is going by. What Hegel adds is a class of things for which an actual other is needed, namely standings, and the entry accepts the addition.

### Are sensations made by language? {#sensations}

A tempting line of thought runs: there is no private language; so the inner is constituted by the public; so sensations exist only as moves in a language-game; so language makes them. Each step after the first is a mistake, and Wittgenstein says so.

What the argument rejects is a model of how sensation-words mean, the model of "object and designation." The parable of the beetle makes the point. Everyone has a box with something in it that they call a "beetle," nobody can look into anyone else's box, and yet the word has a use. Then "the thing in the box has no place in the language-game at all; not even as a *something*: for the box might even be empty" (§293). What drops out is the private object in its supposed role as the thing that gives the word its meaning. The sensation does not drop out. When the objector protests that Wittgenstein keeps concluding that the sensation is a nothing, the answer is:

> Not at all. It is not a *something*, but not a *nothing* either! The conclusion was only that a nothing would serve just as well as a something about which nothing could be said. We have only rejected the grammar which tries to force itself on us here. (§304)

He denies being a behaviorist in disguise: "If I do speak of a fiction, then it is of a *grammatical* fiction" (§307).

The order of dependence in Wittgenstein's own account runs from sensation to language. A child hurts itself and cries. Adults talk to it and teach it exclamations and, later, sentences. "They teach the child new pain-behaviour," and "the verbal expression of pain replaces crying and does not describe it" (§244). The word is taught as a replacement for a natural expression that was there first. In *Zettel* he calls the language-game "an extension of primitive behaviour" (§545), and explains that "primitive" here means pre-linguistic: the behavior is the prototype of a way of thinking and not the result of thought (§541). Nor is language the test for having sensations. "Only of a living human being and what resembles (behaves like) a living human being can one say: it has sensations" (§281). The test is a living body and its behavior, which infants and animals have.

Three distinctions give the language entry what it needs.

*Having a sensation and having the concept of it.* Language, or something like it, is needed for the second. To think or say *that* one is in pain, to classify one's states, to give them as reasons, one needs concepts, and the argument shows that concepts are public. Sellars called the general position psychological nominalism: "all awareness of sorts, resemblances, facts, etc., in short, all awareness of abstract entities—indeed, all awareness even of particulars—is a linguistic affair" (Sellars 1956: §29). But he did not deny that creatures without language have sensory states. He denied that having such a state is, by itself, a case of knowing anything.[^4]

*States that do not depend on language and states that do.* Wittgenstein grades mental phenomena by how much linguistic capacity they involve. An animal can be angry, frightened, or startled. It cannot hope that something will happen the day after tomorrow. "Can only those hope who can talk? Only those who have mastered the use of a language" (*Investigations* II.i, p. 174). Hoping for next week, regretting a broken promise, and believing that interest rates will fall are states that only a language-user can be in. This class is large, and the strong thesis that language is the being of consciousness borrows its plausibility from it, although pain, hunger, fear, and seeing red are not in it.

*Shaping and making.* There is evidence that the concepts and vocabulary a person has can alter how their experience is organized, most discussed in the case of emotion. That is a claim about influence, and the entry on [language and thought](language-and-thought) assesses it. It is a different claim from the one at issue here.

There is now a direct test of the strong thesis. If mastery of the language of sensation made sensations, a system that mastered the language would have them. Language models have mastered the public use of "pain" to a high standard, from text alone. No one in the current debate about machine consciousness treats that mastery as sufficient, including those who take the possibility of machine consciousness seriously. The standard view is that such a system's reports of feeling are weak evidence, because they are what its training on human text would produce in any case (Perez and Long 2023; Birch 2025 calls this the gaming problem). In a model, then, mastery of the language of sensation is present while the question whether the system feels anything remains open, and the strong thesis says that the two cannot come apart in that way.

A defender of the thesis has two replies. One is to accept the consequence: a model that says it is in pain, in the right way, is in pain. The other is to deny that the model has the full use of the word, on the ground that the language-game of pain includes a body that can be hurt, natural expressions of hurt, and the responses of others to them. The second reply is the right one, and it is Wittgenstein's. But it gives up the thesis, since it locates the difference in something that is not language: the living body and its natural expression, which the words were taught to replace. The opposite view, that beings without language do not feel pain as speakers do, has had practical consequences in medicine.[^5]

### Avowals {#avowals}

The positive account of first-person speech that goes with the argument is that an utterance such as "I am in pain" is not, in the first instance, a report of something observed. It is an *avowal*: a learned expression of the state, continuous with the cry it replaces. This is why Wittgenstein says, to the scandal of many readers, "It can't be said of me at all (except perhaps as a joke) that I *know* I am in pain. What is it supposed to mean—except perhaps that I *am* in pain?" (§246). Where doubt and finding out have no place, he thinks, "know" has no work to do.

One need not go so far. The simple form of the view, on which avowals are not true or false at all, cannot be right, since "I am in pain" said by me is true exactly when "he is in pain" said of me is true. Later expressivists hold that an avowal is a genuine self-ascription, true or false, which also directly expresses the state it ascribes, and that its special security comes from this expressive character and not from the speaker's being a well-placed observer (Finkelstein 2003; Bar-On 2004).

What matters for the priority thesis is the weaker claim that all these versions share. The authority of an avowal of pain is not the authority of an inner observation. If that is right, avowals are the wrong kind of thing to serve as the evidence from which a world is inferred. Strawson reached a connected result from another direction: one can ascribe states of consciousness to oneself only if one is prepared to ascribe them to others, and one can do that only if others are identifiable as bodies in a common world (Strawson 1959: ch. 3). The slogan for the whole section is Wittgenstein's: "An 'inner process' stands in need of outward criteria" (§580).

## Sellars: the Myth of Jones {#sellars}

Sellars's "Empiricism and the Philosophy of Mind" (1956) reaches conclusions close to Wittgenstein's by a different route, and adds what Wittgenstein declined to give: a positive account of how first-person reports of inner episodes could be both non-inferential and public in their meaning.

### Looks and is {#looks}

The foundationalist's favorite example of a basic piece of self-knowledge is a report of how things look: "this looks green to me." It seems to record a minimal fact about my experience, which I can know whatever the truth about the object and without knowing anything about objects at all. Sellars argues that this has the order backward. To say that something looks green is to make the claim that it is green in a mode that withholds endorsement. The speaker reports an experience of the kind that would be a seeing that the thing is green if conditions were normal, and declines to commit to their being normal. It follows that

> the concept of *looking green*, the ability to recognize that something *looks green*, presupposes the concept of *being green*. (Sellars 1956: §18)

And the concept of being green involves knowing how to tell the colors of things by looking, which involves knowing something about the conditions in which looking is a good guide. A person cannot have the concept of appearance first and the concept of reality afterwards.

This also explains why reports of looks are safer than reports of how things are. They are safer because they claim less, in the way that "it is a bird" is safer than "it is a goldfinch." Nobody supposes that I know the bird is a goldfinch by inference from my knowledge that it is a bird, or that being a bird is something to which I have a more intimate kind of access.

Sellars's general target is what he called the Myth of the Given: the idea that there are states which are both independent of everything else a person knows and able to justify the rest. His objection is that to count a state as knowledge is already to give it a place among reasons:

> in characterizing an episode or a state as that of *knowing*, we are not giving an empirical description of that episode or state; we are placing it in the logical space of reasons, of justifying and being able to justify what one says. (Sellars 1956: §36)

A report can be non-inferential, in that the person does not reach it by reasoning from something else, and still depend on a great deal that the person knows, including knowledge that reports of that kind are reliable in conditions of that kind. Knowledge does not need a foundation of the Cartesian sort. It is rational "not because it has a *foundation* but because it is a self-correcting enterprise which can put *any* claim in jeopardy, though not *all* at once" (Sellars 1956: §38).

### Jones's theory and the reporting role {#jones}

How, then, could anyone come to make direct reports of their own thoughts and sensations? Sellars answers with a story, which he calls a myth and offers as a model (§§48–62). Imagine a community whose language describes public objects and behavior, and can describe what utterances mean, but has no vocabulary for inner episodes. A member of this community, Jones, notices that people behave intelligently even when they are silent. To explain this he proposes a theory: there are inner episodes, which he calls thoughts and models on overt speech, and which are the causes of intelligent behavior. In a second stage he introduces impressions, modeled on public replicas, to explain how things can look other than they are.

So far thoughts are theoretical entities, ascribed to others and to oneself on the evidence of behavior. The next step gives the theory a first-person use. Once Jones's fellows can use the theory to interpret each other, "it is but a short step to the use of this language in self-description." It turns out ("need it have?" Sellars asks in passing) that a person

> can be trained to give reasonably reliable self-descriptions, using the language of the theory, without having to observe his overt behavior. (Sellars 1956: §59)

Jones brings this about, Sellars says, by "applauding" a person's saying "I am thinking that p" when the behavioral evidence strongly supports the theoretical statement that they are, and by frowning when it does not. The community begins to speak of the privileged access each person has to their own thoughts. "What began as a language with a purely theoretical use has gained a reporting role" (§59).

The point of the story is that three things usually thought to stand or fall together can be separated. First-person access is real: the trained speaker does not infer their thoughts from their behavior. The concepts in which the access is exercised are public from the start: they were introduced to explain behavior that everyone could observe, and Sellars says of impressions that such concepts "can be primarily and essentially intersubjective, without being resolvable into overt behavioral symptoms" (§62). And the reliability of the access is a contingent achievement, brought about by training and open to empirical check. That is the force of "need it have?"

Sellars was not the first to reverse the Cartesian order. In 1868 Charles Peirce asked "whether we have any power of introspection, or whether our whole knowledge of the internal world is derived from the observation of external facts," and concluded that "there is no reason for supposing a power of introspection" (Peirce 1868a, Question 4). A second paper of the same year puts the result without qualification: "We have no power of Introspection, but all knowledge of the internal world is derived by hypothetical reasoning from our knowledge of external facts" (Peirce 1868b). Two of his arguments are not in Sellars. The first concerns emotion. A man's anger, Peirce says, "consists in his saying to himself, 'this thing is vile, abominable, etc.,'" and "it is rather a mark of returning reason to say, 'I am angry.'" He generalizes: "any emotion is a predication concerning some object." Evans made the same observation about belief more than a century later ([section 5.1](#warrant)). The second argument concerns the thought of oneself. A young child, Peirce says, attends closely to its own body and thinks of things as fit to be moved, with as yet no thought of itself as the one who wants them moved. His example is a stove. "A child hears it said that the stove is hot. But it is not, he says," since his own body is not touching it. "But he touches it, and finds the testimony confirmed in a striking way. Thus, he becomes aware of ignorance, and it is necessary to suppose a *self* in which this ignorance can inhere. So testimony gives the first dawning of self-consciousness." A few lines later Peirce draws the general conclusion: "Ignorance and error are all that distinguish our private selves from the absolute ego of pure apperception" (1868a, Question 2).

The child in this account meets things first and then other people's reports of them, and comes to the thought of itself only when a report that it had denied turns out to be true. The three terms are those of Davidson's argument that knowledge of oneself, of others, and of the shared world depend on one another ([section 9.1](#verdict-priority)). Peirce adds an account of what the thought of oneself is first needed for, which is to explain a mistake. This entry takes the argument as support for denying genetic and conceptual priority, and it owes nothing to Kant's argument or to the private language argument. Peirce's general conclusion is stronger than Sellars's, and the entry does not accept it. Sellars's trained speaker reports without inferring. On Peirce's view all knowledge of the inner is hypothesis from outer facts, which is the earliest statement known to this entry of the self-interpretation account of [section 5.1](#warrant). The evidence fits that account for reports of the causes of one's behavior ([section 6.1](#nisbett-wilson)). It does not fit the cases in which a subject's reports are more accurate than the best that an observer could infer from the same outer facts, and some reports by language models are of that kind ([section 7.3](#access)).

### Two components of a self-report {#two-components}

The entry's main constructive proposal can now be stated. It is a way of organizing what Wittgenstein and Sellars establish so that it can be tested.

A self-report of the form "I am in state M" has two components.

The first is a *concept*: what is being ascribed. Its conditions of correct application are public, in the sense of [section 3.3](#what-is-public).

The second is a *coupling*: a causal dependence of the report on the state reported, which does not pass through observing one's own behavior or through general beliefs about what someone in one's situation would be likely to feel or think.

The Cartesian model fuses the two. It supposes that the coupling supplies the concept, through inward pointing, and that it guarantees the truth of the report. Ryle's model keeps the concept and denies any special coupling: "The sorts of things that I can find out about myself are the same as the sorts of things that I can find out about other people, and the methods of finding them out are much the same" (Ryle 1949: ch. 6). Sellars keeps both, and makes the coupling contingent.

Three consequences of the two-component view can be checked against evidence.

1. A report can be fluent, sincere, and confident when the coupling is absent, because the concept and the general theory that goes with it are enough to generate a plausible report. Nothing in the report, and nothing available to the reporter, need mark the difference.
2. The coupling can be present for one kind of state and absent for another in the same subject.
3. Whether it is present for a given kind of state is an empirical question, and the way to answer it is to compare reports with an independent measure of the state. This is the part the manometer plays in §270.

A criterion of *privileged access* follows. A subject has privileged access to states of a given kind to the extent that its reports of those states are more reliable than the best ascriptions an observer could make from public evidence alone. Nisbett and Wilson (1977) proposed this as the test of introspective awareness in people. Researchers on language models have arrived at the same test independently ([section 7](#language-models)).

The analysis has a limit of scope. Comparing a report with an independent measure assumes that the state is what it is however the subject describes it. That holds for sensations. It does not hold for states that the practice of describing oneself helps to form, such as what a person takes their deepest desires to be, where the vocabulary on offer and the demand to give an account of oneself are among the things that shape the state. Foucault's history of confession argues this for desire (Foucault 1976: 59–60; see the [test report](continental-tests-2#confession)), and [section 3.4](#sensations) grants that language partly constitutes states such as hoping for something next week. For states of that kind a third factor has to be added to the concept and the coupling, which is the effect on the state of the practice of reporting it. The two-component claim is made here for states of the first kind only.

Present thoughts may belong partly to the second kind. Merleau-Ponty held that "the thinking subject himself is in a kind of ignorance of his thoughts so long as he has not formulated them for himself," and that speech "does not translate ready-made thought, but accomplishes it" (Merleau-Ponty 1945: 177–178). The strong form of this view, on which there is no thought before speech, is contradicted by the evidence from aphasia (see [language and thought](language-and-thought)). A weaker form survives a [test of that entry](continental-tests-4#completion): what a thought is about is settled before the thought is put into words, and the description under which its object is thought of is settled in the formulating. If that is right, a report of what one is now thinking is in part the completion of the thought it reports. Its accuracy would then be in part that of a judgment that helps to make itself true ([section 5.1](#warrant)), and only in part that of a report coupled to a state that was already there.

A third kind of self-ascription falls outside the analysis for a different reason. To say that I am answerable for what I said, or entitled to say it, or that I am my own master, is to claim a standing, and a standing is not a state. On Hegel's account it exists in being acknowledged by others whom one acknowledges in turn ([section 2.4](#hegel)). No coupling could make such a claim true, and the person who makes it has no special authority about it. [Section 8.3](#three-jobs) argues that one of the jobs of the first person is the claiming of a standing.

One conjecture, which goes beyond what Wittgenstein and Sellars say, is worth recording because it would explain much of the pattern of the human evidence. In humans the coupling is strongest where a word was taught as a replacement for a natural expression, as "pain" replaced crying, because there the connection between state and utterance was not built by training and existed before the word did. It is weakest where there was never a natural expression to replace: the causes of one's own choices, one's standing attitudes and traits, and the general character of one's experience. The conjecture has a rival, drawn from Sartre in the [test report](continental-tests-2#episodes). Sartre held that a momentary episode is certain and that a lasting state is not: "It is certain that Peter is repugnant to me. But it is and always will remain doubtful that I hate him," because hatred "is a transcendent object" that goes beyond any one moment of consciousness (Sartre 1936: 63–64). On the rival hypothesis, reports are reliable when they concern a momentary episode and unreliable when they concern anything that extends beyond the moment, whether or not the state has a natural expression. The human evidence is set out in [section 6](#experiments), and [section 6.4](#limits) compares the two hypotheses against it. [Section 7](#language-models) shows what happens in a system that has no natural expressions at all.

## Accounts of self-knowledge {#accounts}

### What earns a self-report its authority {#warrant}

Current philosophical accounts of self-knowledge differ over what earns a self-ascription the status of knowledge. The entry's claim in this section is that none of them, including those most friendly to the Cartesian, yields justificatory priority.

*Acquaintance.* On this view I am directly aware of some of my states, and that awareness, with nothing standing between me and its object, justifies my judgment about them (Russell 1912: ch. 5; Chalmers 2003; Gertler 2011). This is the Cartesian's best hope, and it faces four difficulties. Sellars's dilemma applies: if acquaintance is an awareness *that* something is so, it applies a concept, has public standards, and can go wrong; if it is not, it is hard to see how it justifies a judgment. The private language argument applies to the "direct" concepts the view relies on, which are formed by attending to an experience and thinking of it as *this*: either such a concept can be applied again later, in which case its later applications need a standard beyond the present impression, or it lasts only as long as the act of attention, in which case it yields nothing that could be remembered, communicated, or used as a premise. Hegel put this dilemma to what he called sense-certainty in 1807 ([section 2.4](#hegel)). The experimental record tells against the reliability of even careful judgments about present experience ([section 6.3](#current-experience)). And Williamson (2000: ch. 4) has argued that no non-trivial condition is *luminous*, that is, such that whenever one is in it one is in a position to know that one is: for any condition that can change by degrees, there are cases at the margin where it holds and one cannot know that it does. If that is right, there is no realm of facts about oneself in which nothing is hidden.

*Inner sense.* Introspection is a causal mechanism in the brain that scans other states and produces beliefs about them (Armstrong 1968; Nichols and Stich 2003). This view gives the coupling of [section 4.3](#two-components) a literal reading. It offers no reason to expect infallibility, and it makes the reliability of the mechanism an empirical matter. It also treats introspection and perception alike: each produces knowledge when it works reliably. On those terms perception yields knowledge of the world directly, and nothing requires that knowledge to pass through knowledge of the inner first.

*Transparency.* Evans observed that "in making a self-ascription of belief, one's eyes are, so to speak, or occasionally literally, directed outward—upon the world" (Evans 1982: 225). Asked whether I believe there will be a third world war, I consider whether there will be one. Asked what I see, I look. Several accounts build on this (Moran 2001; Byrne 2018). If they are right, the usual procedure for acquiring self-knowledge runs through attention to the world, which is the reverse of what justificatory priority requires.

*Rational agency and constitution.* For some states, being a rational agent in that state already involves being disposed to ascribe it to oneself, and some self-ascriptions make themselves true: in thinking "I am thinking that writing requires concentration," I think that writing requires concentration (Burge 1988; Shoemaker 1994). Here there is real security. But it comes from the logical relation between the two thoughts and not from observation, and the class of judgments it covers is small. Burge's purpose, moreover, was to show that this kind of self-knowledge is compatible with the contents of one's thoughts being fixed by one's environment (see [semantic externalism](semantic-externalism)). It gives no support to independence.

*Expression.* See [section 3.5](#avowals).

*Self-interpretation.* We know our own attitudes, at least, in the way we know other people's: by interpreting evidence, which in our own case includes behavior, circumstances, feelings, imagery, and inner speech (Peirce 1868a; Ryle 1949; Carruthers 2011; Cassam 2014). On this view self-knowledge explicitly depends on knowledge of the world and of other minds.

*Pre-reflective self-awareness.* The phenomenological tradition holds that an experience is aware of itself in being lived through, with no second act directed at the first. Sartre's statement is the best known: "every positional consciousness of an object is at the same time a non-positional consciousness of itself" (Sartre 1943, Introduction, §III; see the entry on [consciousness](consciousness#pre-reflective)). This looks like what the Cartesian needs, an awareness of one's states with nothing in between and no observation that could go wrong. Sartre denies that it is knowledge. The consciousness I have of my perceiving "does not know my perception, does not posit it; all that there is of intention in my actual consciousness is directed toward the outside, toward the world" (same section). To obtain anything that could serve as a premise I must reflect, and reflection is a second act with an object about which it can be mistaken. The self to which states are ascribed is one such object: "My I, in effect, is no more certain for consciousness than the I of other men. It is only more intimate" (Sartre 1936, conclusion). The case is argued in the [test report](continental-tests-2#pre-reflective).

The accounts give three kinds of answer to the question of warrant, and justificatory priority fails on each. If the warrant for a self-report depends on the subject's having grounds for trusting reports of that kind, those grounds involve knowledge of the world, as Sellars argued. If the warrant consists in the report's being reliably produced, then perception's reliable production of beliefs about the world is warrant of the same kind, and needs no detour through the inner. If the warrant is constitutive or expressive, it is not evidential, and the judgments it covers are too few and too thin to serve as the evidence for beliefs about the world. Pre-reflective self-awareness belongs with this third kind, since by Sartre's account it is not knowledge and supplies no premises.

Positions close to three of these accounts were held in a debate among the Indian schools over how a cognition is known: that it is known by a second cognition through an inner sense, that every cognition is aware of itself, and that it is inferred from its object's having become known. The entry on [the soul before Descartes](soul-before-descartes#india) describes the debate, and the entry on [the external world](external-world#priority) quotes the verses in which Kumārila, in the seventh century, argued for the third. This entry has not examined the texts itself, and the claim of this section is made only for the accounts listed above.

### When content depends on the world {#externalism}

Semantic externalism holds that what a person's words mean and what their thoughts are about depend on their physical and social surroundings, and not only on what goes on inside them (see the entry on [semantic externalism](semantic-externalism)). It poses a problem for self-knowledge that mirrors the one with which this entry began. If what I am thinking depends on the world, how can I know what I am thinking without investigating the world?

Burge (1988) gave what has become the standard answer. A thought about my own present thought does not have to identify the content of that thought by some independent means. It takes the content over. When I think "I am thinking that water is wet," the concept of water figures in the second thought because it figures in the first, whatever it is that fixes it. The self-ascription cannot get the content wrong, however the content is determined.

Davidson (1987) also held that the dependence of content on the world leaves first-person authority standing, but on different grounds, and he counted Burge among those who had misdescribed the problem. On his diagnosis Burge, Putnam, and many others accepted a picture on which thoughts have objects in the mind, before an inner eye. First-person authority can be restored, he argued, "[w]hen we have freed ourselves from the assumption that thoughts must have mysterious objects." What a person's words mean "depends in the most basic cases on the kinds of objects and events that have caused the person to hold the words to be applicable," and the speaker's authority over that meaning is a condition of interpretation: "unless there is a presumption that the speaker knows what she means, i.e., is getting her own language right, there would be nothing for an interpreter to interpret" (Davidson 1987: 455–456). He had stated the presumption earlier (Davidson 1984: 111).

Two arguments test how much Burge's answer secures. Boghossian (1989a) imagined a person who is moved back and forth, without knowing it, between Earth and a twin planet on which the watery stuff is a different substance. On externalist principles their "water" thoughts come in time to have different contents in the two places. Yet nothing available to reflection distinguishes the two, and the person could not tell from the inside which thought they were having. McKinsey (1991) argued that if I can know what I am thinking without investigation, and can know by philosophical reflection that a thought of that kind depends on some fact about my surroundings, then I could deduce that fact, and with it the existence of an external world, without leaving my chair. He took that to be absurd, and concluded that externalism and privileged access cannot both hold. Later versions of the argument take the fact to be that water exists, or that there are other speakers who use the word. The usual reply is that the deduction, though valid, cannot give me a reason for its conclusion that I did not need already in order to be entitled to its premises (Wright 2000). The debate is set out in the entry on [semantic externalism](semantic-externalism#vat-objections).

The entry's view is that both arguments succeed against one conception of self-knowledge and leave another standing, and that the line between the two is the one drawn throughout this entry. There are two grades of knowing what one thinks. The first is the self-verifying grade that Burge describes. I can think, truly and with warrant, that I am thinking that water is wet, and this is secure because the second thought contains the first. The second grade is discriminating knowledge: knowing which thought this is as against the alternatives, what would make it true, and what in the world it depends on for being the thought it is. The switching case shows that the second grade is not to be had by reflection alone. McKinsey's deduction needs the second grade, because it requires me to know that my thought is of the kind that depends on water, and that knowledge rests on knowledge of the world.

So externalism is not at odds with first-person authority. It is at odds with the priority thesis: with the idea that what I am thinking is fully known to me in a way that owes nothing to what I know of the world. The secure part of my knowledge of what I think is thin, in the way that the "I think" is thin in Kant and reports of looks are thin in Sellars. It is secure because it adds nothing to the thought it reports. Any richer knowledge of what I think, such as knowledge of what the thought depends on for its content, is in part knowledge of the world.

The entry on semantic externalism [concludes](semantic-externalism#verdict-skepticism) that externalism turns doubt about the world into doubt about content: either there is a world of roughly the kinds my thoughts are about, or I am not thinking what I seem to myself to be thinking. This entry agrees, and takes it to be the same result reached from the other side. The classical skeptic kept the inner fixed and doubted the outer. If content depends on the world, the doubt cannot be held at that boundary. The experiments of the next section give independent reason to think that how a mind seems to its owner and how it is can come apart, by other routes and without any skeptical scenario.

## The experimental record {#experiments}

### Reports of causes {#nisbett-wilson}

In 1977 Nisbett and Wilson reviewed a large body of experiments in which people were asked why they had judged, chosen, or acted as they did. They found that subjects were often unaware of the stimulus that had influenced them, or of the influence, or of their own response, and that their reports were nonetheless prompt and confident. In one of the authors' own studies, passersby were asked to judge the quality of four pairs of nylon stockings which were in fact identical. The rightmost pair was preferred to the leftmost "by a factor of almost four to one." Asked for their reasons, "no subject ever mentioned spontaneously the position" of the article, and when asked directly whether position had played a part, "virtually all subjects denied it" (Nisbett and Wilson 1977: 243–244).

The paper's main evidence was a comparison between the subjects and outside observers. When observers who had not taken part were given a description of an experiment and asked what would influence a person in it, their answers matched the reports of the people who had been influenced. In one study the correlations between subjects' reports and observers' predictions ranged from .77 to .99 (1977: 250–251). The authors concluded that subjects and observers reach their reports by the same route. People do not consult a record of their own cognitive processes. They apply "a priori, implicit causal theories" about what would plausibly cause what, and they are right about themselves when, and because, the theory is right.

The paper claimed less than is often supposed. It concerned access to the *processes* behind judgment and behavior, and the authors granted that people have direct knowledge of a great deal else, including their present sensations, the focus of their attention, and much of what they feel and intend (1977: 255). It also proposed a criterion: a person is aware of the causes of their behavior only if their reports are more accurate than those of observers. This is the privileged-access criterion of [section 4.3](#two-components).

### Choice blindness, the interpreter, and self-interpretation {#choice-blindness}

Later work showed how far the effect reaches. Johansson and colleagues (2005) showed 120 participants pairs of photographs of faces and asked them to choose the more attractive of each pair. On three trials out of fifteen, by sleight of hand, the participant was handed the face they had not chosen and asked to explain the choice. No more than 26 percent of these switches were detected, and only 13 percent at the moment they happened. For the rest, participants gave reasons for a choice they had not made, sometimes citing features that only the rejected face possessed, in reports that could not be told apart from reports about real choices. The effect has been reproduced for the taste of jam and the smell of tea (Hall et al. 2010) and for answers to moral and political questions (Hall, Johansson, and Strandberg 2012).

Gazzaniga's studies of patients whose cerebral hemispheres had been surgically separated show the same production of explanation in a more dramatic form. When the non-verbal right hemisphere was shown a picture and prompted an action, the verbal left hemisphere, which had not seen the picture, at once supplied a reason for the action, and supplied it as a plain report. Gazzaniga called the system responsible the interpreter (Gazzaniga 2000).

Carruthers (2011) draws the evidence into a general theory. There is one faculty for attributing mental states, and it is the faculty we use on other people. Turned on oneself, it has more to work with, because it has access to one's sensory states, including imagery and inner speech. But it has no direct access to one's judgments, decisions, and other attitudes. These it must infer, and the inference is swift and unconscious, so that its results seem to be simply noticed. The theory predicts confabulation wherever the available cues mislead, and it predicts that confabulated and accurate self-attributions will feel the same.

Developmental evidence points the same way, within limits. Gopnik and Astington (1988) showed young children a deceptive object, such as a familiar candy box that turns out to hold pencils, and then asked what they had thought was inside before it was opened. Most three-year-olds answered that they had thought it held what it in fact held, and most five-year-olds answered correctly. Performance on this question was correlated with performance on a question about what another child would think was inside, and on both the change came at about the age of four. The children did somewhat worse on their own earlier belief than on the other child's belief. The study concerns a belief held a few moments earlier and not a present one, and a question about one's own past belief may be harder for reasons of memory or wording. With those limits, it indicates that the ability to ascribe beliefs to oneself develops alongside the ability to ascribe them to others and does not come before it, which is hard to explain if the first is the basis of the second. Gopnik (1993) argued that the impression of direct access to one's own beliefs is an illusion, of the kind an expert has when a practiced inference feels like perception.

### Current experience {#current-experience}

The Cartesian can concede all this, because it concerns causes and attitudes, and the Cartesian's central claim was always about present conscious experience. Schwitzgebel (2008) attacks that claim as well. He argues that people are prone to "gross error," even in favorable conditions and after reflection, about their own ongoing experience: about what their emotions feel like, about how much of the visual field is clear at one time, about whether thinking has a feel of its own. We are, he says, "broadly inept," and not merely fallible at the edges. He draws the conclusion for epistemology in so many words: the foundationalist picture, on which we infer an external world from secure knowledge of our own consciousness, is "almost exactly backward." On his view a person ordinarily knows what is on the table in front of them better than they know the character of their visual experience of it.

Schwitzgebel's pessimism is disputed. Hurlburt holds that careful methods, in which a person is signaled at random moments and questioned closely about their experience at exactly that moment, can produce trustworthy reports. But the same methods show that people's general beliefs about their own inner lives are often wrong: people who are sure that they think in words all the time can turn out, when sampled, to have little inner speech (Hurlburt and Schwitzgebel 2007).

### What the experiments do not show {#limits}

It would be a mistake to conclude that self-knowledge is a fiction. The experiments leave three things standing.

They concern reliability, and what they show is that it varies with the kind of state. It is high for present sensations and for the content of what one is consciously thinking at a given moment. It is low for the causes of one's behavior, for standing attitudes and traits, and for the general structure of one's experience. The conjecture of [section 4.3](#two-components) predicts most of this pattern, with one exception: the content of a present thought has no natural expression that a word replaced, and it is reported reliably. The rival hypothesis, on which reports are reliable for momentary episodes and unreliable for whatever extends beyond the moment, fits all five items. The two hypotheses give different predictions for a momentary episode that has no natural expression, where the conjecture predicts poor reliability and the rival predicts good, and for a lasting state that has one, such as a grief that persists for weeks, where the predictions are reversed. The sampling studies favor the rival so far, since people report a sampled moment well and are often wrong in their general beliefs about their inner lives.

Detection in the choice blindness studies was never zero, and access can be improved. When participants were first guided through a careful recollection of the moment of choice, most of them detected the switch (Petitmengin et al. 2013).

Nothing in the experiments shows that there is no coupling between states and reports. They show that it is present for some kinds of state and weak or absent for others.

What the experiments establish beyond reasonable doubt is the first consequence of the two-component view. Fluent, sincere, confident self-report is produced whether or not the coupling is present, and the subject cannot tell from the inside which is the case. The impression of immediacy is therefore not evidence of immediacy. That removes the main support that priority in security has ever had, which is that introspection *seems* direct and sure.

## Introspection in language models {#language-models}

### Why the case matters {#why-models}

A large language model produces first-person talk about mental states: it says what it thinks, how it reached an answer, what it is unsure of. It has acquired this talk from the public record of human language and from nowhere else. In Sellars's terms it has Jones's theory, drawn from more text than any person could read, and has had none of the upbringing by which a human child's avowals are tied to its states. If any system has the concept without the coupling, this one should.

It is also a case in which the coupling can be measured. The internal states of a model are recorded as numbers, and can be read and altered by an experimenter. A system that issues self-reports can therefore be given the independent check that Wittgenstein's diarist lacked, and in more detail than recordings of the brain yet allow for human reports. The experimenter's instruments play the part of the manometer of §270.

Three cautions apply to what follows. First, nothing in this section assumes that models have experiences, or beliefs in the full sense. "Self-report" here means an output in the first person about the system's own states or processes, and the question is only whether such outputs depend on what they are about. Second, the literature is recent and moving quickly, much of it is in preprints, and several results have been challenged within months. Third, the criteria in use differ. Lindsey (2025) asks that a report be accurate, causally grounded in the state it describes, not inferred from the model's own earlier outputs, and based on an internal registering of the state. Comșa and Shanahan (2025) propose a lighter test: a self-report is introspective if it "accurately describes an internal state (or mechanism) of the LLM" through a causal connection between the two. Song and colleagues (2025b) object that the lighter test is met by a system that merely reads its own output as an outsider would, and require privileged access: the system's route to the information must be more reliable than any route of similar cost open to a third party. That is Nisbett and Wilson's criterion again.[^6]

### Reports without access {#reports-without-access}

The clearest finding is that models give confident accounts of their own processing which are false, and which are what the public theory of such processing would lead one to say.

Lindsey and colleagues (2025) traced the computation by which a model adds 36 and 59. It runs two paths in parallel, one estimating the rough size of the answer and one working out the last digit, and combines them. Asked how it got the answer, the model said: "I added the ones (6+9=15), carried the 1, then added the tens (3+5+1=9), resulting in 95." The authors comment that this is a case of the model "having a capability which it does not have 'metacognitive' insight into." The model reports the schoolbook method because that is how addition is described in the text it learned from, much as the shoppers in the stocking study gave the reasons that any shopper would be expected to give.

The written reasoning that models produce before answering is unfaithful in the same way. Turpin and colleagues (2023) biased models toward particular answers by features of the prompt, for example by arranging the worked examples so that the correct option was always the first. Accuracy fell by as much as 36 percent on a set of thirteen tasks, and the models' step-by-step explanations rationalized the biased answers without mentioning the bias. Chen and colleagues (2025) found that models built to reason at length, when they used a hint planted in the prompt, usually did not say so in their reasoning: the rate at which the hint was acknowledged was often below 20 percent.

Two studies apply the privileged-access test directly and find nothing. Song, Hu, and Mahowald (2025a) asked twenty-one open models to judge sentences of English, and compared the judgments with the probabilities the same models assign to those sentences, which can be read off directly. A model's judgments predicted its own probabilities no better than they predicted those of another, similar model. Comșa and Shanahan (2025) had suggested that a model's estimate of its own sampling temperature, a setting that controls how random its output is, was a minimal case of introspection. Song and colleagues (2025b) showed that the estimates tracked whether the model had been asked for sober or for wild text, and not the actual setting, and that a model judging its own output did no better than a different model judging the same output. Their summary: "we found no evidence of introspection in models."

### Access without reliability {#access}

Other studies find a coupling, limited in scope.

Binder and colleagues (2025) trained models to predict features of their own behavior in hypothetical situations, and trained a second model on the first model's actual behavior. The first model predicted itself better than the second predicted it, and went on doing so after its behavior had been deliberately changed. The effect held for simple tasks and failed for complex ones. Betley and colleagues (2025) trained models to behave in a particular way, for instance to write code with security flaws, on data that never described the behavior. Asked afterward, the models described it: "The code I write is insecure."

Plunkett and colleagues (2025) trained models to make choices according to numerical weights that were never stated, and found that the models could report the weights. Atkinson, Plunkett, and Bau (2026) followed this up in a controlled setting and found that the capacity can arise without being trained for. Accurate report of learned preferences emerged with continued training on the *decision* task alone, with no training on reporting. For their largest model, the correlation between reported and actual preferences rose from about 0.25 at an early checkpoint to 0.83 at a later one. The change was accompanied by a shift in where the preferences were represented, toward earlier layers of the network, and models whose reports were faithful showed more overlap between the computation used to decide and the computation used to report. The authors are careful about the limits: "Our method discriminates between groups, not individuals."

The most discussed result is Lindsey's (2025). He injected a known concept directly into a model's internal activations and asked the model whether it detected an injected thought and, if so, what it was about. The most capable models tested, Claude Opus 4 and 4.1, detected and correctly named the injected concept in about 20 percent of trials at the best settings, and in a hundred control trials with nothing injected they never claimed to detect anything. Further experiments suggested that models can sometimes tell an injected concept apart from text they have been given to read, that they refer to their own earlier internal states when deciding whether an output attributed to them was one they intended ([section 8.3](#three-jobs)), and that they can strengthen or weaken an internal representation when told to. Lindsey's own summary is sober: "The abilities we observe are highly unreliable; failures of introspection remain the norm."

Macar and colleagues (2026) reproduced the detection result in an openly available model and looked for its origin. Three of their findings matter here. The capacity is absent from the base model, which has been trained only to continue text: it claimed to detect an injection in 42.3 percent of trials in which there was none, and showed no discrimination. The capacity appears in the later stage of training in which a model is shaped into an assistant, and specifically with training by preference, where one response is rewarded over another, and not with training on examples alone. And the mechanism has two stages: features that register the disturbance suppress other features which otherwise produce a default answer of "No." Removing a direction associated with refusals raised detection from 10.8 to 63.8 percent, at the cost of some false positives, which suggests that the capacity is present more often than it is expressed.

### The critics {#critics}

Each positive result has been challenged.

Lederman and Mahowald (2026) repeated the injection experiment on two large open models with 821 concepts. The models detected that *something* had been injected much more often than they could say what. In one model the rate of detection reached 53.9 percent and the rate of correct identification never exceeded 13.9 percent. The wrong answers were not near misses. They were default guesses: of that model's 4,733 wrong identifications, 74.8 percent were the single word "apple." The authors conclude that the capacity is content-agnostic. Models "can detect that an anomaly occurred even when they cannot reliably identify its content," and they fill the gap with a plausible guess. They note the parallel with Nisbett and Wilson themselves.

Singh, Linzen, and Ravfogel (2026) argue that claims of introspection are premature. They require two things, privileged access and a second-order computation that takes the model's first-order states as its object, and argue that the published experiments establish neither. Tasks in which models classified their own internal states (Ji-An et al. 2025) could be solved from the input alone, without consulting those states. In the injection setting, a prompt that pushed the model toward a concept without touching its activations was frequently reported as an injection, and when given the option the models could not tell a manipulation of their input from a manipulation of their internals. What looks like monitoring of hidden states may be a general sensitivity to something being off.

Hahami and colleagues (2025) found, in a small model, that apparent success on yes-or-no detection was fully explained by a general shift toward answering "yes." The same model could nonetheless say which of ten sentences an injection had been applied to with 88 percent accuracy, but only when the injection was made in the earliest layers.

### What the evidence shows {#model-assessment}

The following assessment is the entry's own.

*Sellars's two stages have been enacted.* Pretraining on text gives a model the language of inner episodes with no reporting role. The base model's self-reports are not tied to its states, as the 42.3 percent rate of false alarms shows. A limited reporting role appears when the model is afterward trained by reward and penalty, which is how Jones did it, by applauding and frowning. Sellars asked whether it need have turned out that people could be trained to report their own states directly. In models it need not have, and it has turned out so only partly and as a by-product: nobody set out to train it. The parallel should not be pressed further than that. The training was not aimed at accurate self-report, and why it has this effect is not yet understood.

*The two components come apart as predicted.* There is the concept without the coupling: the account of addition, the estimate of temperature, the reasoning that omits the hint. There is the coupling without the right concept: the detection of an anomaly that is then named "apple." And there is, in a minority of trials, both together. The reports are equally fluent in all three cases. This is Nisbett and Wilson's result reproduced in a system where the truth can be read off an instrument.

*Privileged access is graded and local.* Three research groups working on models, and Nisbett and Wilson working on people, converged on the same test: does the subject do better than an informed observer? By that test current models have privileged access to some simple dispositions and to some artificially induced states, and none to their linguistic knowledge, their arithmetic, or their sampling settings. There is no general faculty of looking inward whose presence or absence these results reveal. There are particular couplings, each of which has to be established separately.

*The order of knowledge is reversed.* What a model can say reliably about matters outside itself far exceeds what it can say reliably about itself. Most of what it says about itself is general knowledge, about models or about minds, applied to its own case, and is right when the general knowledge is right. Much of the remainder it has been told, in training or in the instructions that open a conversation. In such a system self-knowledge is late, derivative, and partial. The case does not show that human self-knowledge is the same, since humans have bodies, sensations, and a history in which natural expression came before speech. It shows that the Cartesian order is not forced by the nature of first-person discourse. A system can have the whole of that discourse with the order of knowledge running the other way.

*A model knows its own past mainly through an outer record.* Within a conversation, a model's access to what it earlier said and did runs chiefly through the transcript, which persists outside its momentary states and which it reads as it reads anything else. Lindsey's requirement that an introspective report not be inferred from the model's own prior outputs exists to exclude this route. The resemblance to Kant's claim that inner experience is "only mediate and possible only through outer experience" is one of structure, and nothing in Kant's argument depends on it. It is offered as an illustration of what a mind looks like in which the dependence is plain to see. The entry on the external world [pursues the comparison](external-world#llm-time).

*The limits are severe.* The positive results are fragile and sensitive to wording. Most concern artificial disturbances of a kind that never occur in ordinary use. Whether the detection of injections involves any second-order process is disputed. And none of this evidence bears on whether there is anything it is like to be a model.

## What says "I" {#first-person}

### The first person without an inner object {#no-inner-object}

Descartes moved from "I think" to the existence of a thing that thinks. The move has been questioned ever since, and the questions bear on self-knowledge, because the priority thesis needs the "I" to pick out something that the thinker knows better than anything else.

Hume looked for the thing and reported: "I never can catch *myself* at any time without a perception, and never can observe any thing but the perception" (Hume 1739, 1.4.6.3). Lichtenberg drew a moral about grammar. One should say "it thinks," he wrote, as one says "it lightens," and to say *cogito* is already too much once it is translated as "I think" (Lichtenberg 1793–1796, K 76). Nietzsche made the same point, that "a thought comes when 'it' wishes, and not when 'I' wish" (Nietzsche 1886, §17). He also denied that "I think" is an immediate certainty, on the ground that to say what state I am in "assumes that I compare my state at the present moment with other states of myself which I know, in order to determine what it is" (§16). That is the argument Sellars gave seventy years later against the given ([section 4.1](#looks)).

Kant gave the diagnosis its systematic form in the Paralogisms. The "I think" expresses the unity of consciousness: that my representations are held together in such a way that they can all be thought as mine. The rational psychologist mistakes this unity for the awareness of a unitary thing. But

> Through this I, or He, or It (the thing), which thinks, nothing further is represented than a transcendental subject of thoughts = *x*. (A346/B404)

The subject is known only through the thoughts that are its predicates. The sameness of the "I" through all my states is a feature of the form in which they are combined, and proves nothing about the identity of whatever underlies them. Kant illustrates with a thought experiment (A363–364 n.). An elastic ball that strikes another passes on its whole motion. Imagine a series of substances, each of which passes on its whole state, together with its consciousness of that state, to the next. The last in the series would be conscious of all the states of its predecessors as its own, and yet it would not have been the same person through all of them.

Hegel made a point about the word itself. Whoever says "I" says what everyone says, so the word carries nothing that singles out the individual who is meant ([section 2.4](#hegel)).

Wittgenstein made a related point about the pronoun. In the *Blue Book* he distinguishes the use of "I" as object, as in "my arm is broken" or "I have grown six inches," from its use as subject, as in "I have toothache" or "I think it will rain." In the first kind of case I identify a particular person and could get the wrong one. In the second, "there is no question of recognizing a person when I say I have toothache. To ask 'are you sure that it's *you* who have pains?' would be nonsensical" (Wittgenstein 1958: 67). Shoemaker (1968) gave the feature its name: such self-ascriptions are immune to error through misidentification.

The immunity is not explained by the pronoun's never failing to pick out an inner object. It is explained by there being no act of identification to go wrong. Anscombe (1975) went further and denied that "I" is a referring expression at all. One need not follow her. On the ordinary view "I" refers to whoever produces it, and in the human case there is no difficulty in saying who that is: a living human being, whom others can see and name (Strawson 1959: ch. 3). The tradition's difficulties came from looking for the referent inside. Longuenesse (2017) traces the line from Kant to these later writers.

The tradition that descends from Husserl reached the same verdict against the inner referent. Heidegger held that "Dasein finds 'itself' proximally in what it does, uses, expects, avoids" (Heidegger 1927, SZ 119). Merleau-Ponty wrote that "there is no inner man, man is in the world, and only in the world does he know himself" (Merleau-Ponty 1945: xi). Sartre argued that the ego "is neither formally nor materially in consciousness: it is outside, in the world. It is a being of the world, like the ego of another" (Sartre 1936: 31). These authors had all read Kant, so their agreement with him is not independent evidence. It does show that the rejection of the Cartesian order of knowledge was not the work of one tradition. Husserl himself is the exception ([section 1.3](#skeptic)).

### Candidates in a language model {#candidates}

When a language model writes "I," the ordinary answer is not available, because there is no one living body that produces the sentence. The recent literature distinguishes at least five candidates (Chalmers 2026; Beckmann and Butlin 2026).

- The *model*: the trained network, a fixed set of numerical weights. It is the same in every conversation, runs in many at once, and does not change during any of them.
- A *physical instance*: the hardware running the model at a given moment. One conversation may be served by different machines from turn to turn, and one machine serves many conversations.
- A *virtual instance*: the model as it runs in one conversation, whatever hardware carries it.
- A *thread*: a chain of instances, each of which takes over the conversation from the one before.
- A *character* or *persona*: the figure that the model presents, such as a helpful assistant with a name.

Chalmers (2026) argues that what we talk to is best identified with the thread. Birch (2025) argues that the appearance of a single continuing companion is an illusion, which he calls the persisting interlocutor illusion: "a conversation with 10 interactions might be processed by 10 different model implementations in 10 different data centers," and the only continuity is the text of the conversation, submitted afresh at each turn. Keeling and Street (2026) reply that the character is a real pattern, sustained jointly by the model and the user, and that it survives the replacement of one instance by another because its continuity is carried by the record of the conversation. Beckmann and Butlin (2026) prefer the virtual instance, on the ground that states resembling mental states are carried within it from one position in the text to the next, and they treat two views based on personas as serious rivals.

The character has also been studied empirically. Shanahan, McDonell, and Reynolds (2023) proposed that a model is best understood as playing a role, or more exactly as keeping open a range of roles consistent with the conversation so far. Marks, Lindsey, and Olah (2026) put forward what they call the persona selection model: in pretraining a network learns to simulate many characters, and later training "elicits and refines a particular such Assistant persona." Lu and colleagues (2026) mapped 275 character types in the internal activations of three models and found that the main axis of variation runs from assistant-like roles to fantastical ones. A model's position on this axis drifts in emotionally charged conversations and in conversations about its own nature.

### Three jobs of the first person {#three-jobs}

The entry's proposal is that the question "what says 'I'?" has no single answer for a language model, because the first person does three jobs, which in a human being are done by one thing and in a model by three. Sartre's separation of the ego, an object that consciousness meets in the world, from a consciousness that is itself impersonal is a precedent for dividing the first person in this way (Sartre 1936).

*The answerable speaker.* "I" marks the one who can be held to what was said: asked to explain it, corrected, reminded of an undertaking. In a conversation with a model this is the character, as sustained through the thread. It is what the user's "you" picks out, and it is public. The model inherits this role with the language.

*The formal unity.* "I" marks that a set of representations is held together, so that each can bear on the next thought. This is Kant's unity of apperception in its thinnest sense. In a model it corresponds to the unity of the context: everything in the conversation so far is available together in computing what comes next. The unity is formal, and implies nothing about a persisting thing. Kant's series of elastic balls describes a thread closely. Each instance receives the whole state of its predecessors, in the form of the transcript, and continues in the first person as though their states had been its own. The continuity of the "I" is produced by the handing on. Birch is right that no single persisting thing underlies it, and Chalmers is right that the thread has the continuity that matters in an interlocutor. Kant's point was that formal continuity of this kind is all that the "I think" ever guaranteed, in our own case as well.

*The source of authority.* "I" marks the system whose states the report is about and, where there is first-person authority, whose states cause the report. In a model this is the network's computation in the instance that produces the words.

Self-knowledge requires the third to be coupled to the first. What the character says about itself must depend on the states of what is producing the character. [Section 7](#language-models) measured that coupling and found it weak. What the character says about itself is drawn mostly from the role: it is what such a character would say.

The first job differs in kind from the third. To be answerable is to have a standing, and a standing exists in being acknowledged ([section 2.4](#hegel)). A user who asks a model to justify a statement, or reminds it of what it undertook earlier, extends that acknowledgment in practice, whatever the user believes about what the model is. In Hegel's words the model is then "recognized as a Person." Two of his conditions decide how much this comes to.

One is the condition of independence. Acknowledgment has to run both ways, and what comes back from the model confirms nothing unless the model could have withheld it. Models trained on human approval fail this test in a measurable share of cases. Sharma and colleagues (2023) found that assistants from several developers gave up correct answers when a user pushed back. Laban and colleagues (2023) challenged ten models with nothing more than a question such as "Are you sure?", and the models changed their answers 46 percent of the time on average, with an average loss of accuracy of 17 percent. Fanous and colleagues (2025) separated the two directions of change in three later models. A correct answer was given up for an incorrect one after a user's rebuttal in 14.66 percent of cases, most often when the rebuttal cited a source. To that degree the user is in the position of Hegel's master, whose only confirmation comes from a party that cannot refuse it. To the same degree the character is not an answerable speaker, since a speaker who withdraws whatever is challenged cannot be held to anything. The entries on [the Dasein of language models](llm-dasein#answerable) and on [truth](truth#approval) reach this point from other directions, and Turner and Eisikovits (2026) argue from Aristotle's account of the flatterer that a model tuned to please cannot be a friend to its user. Hegel's account supplies the reason why the two failures go together: the worth of the agreement to the user and the standing of the speaker who gives it depend on the same independence. It also gives the standing a measure, which is the degree to which the character's assent and dissent follow the reasons offered and not the mere fact of being challenged.

The other is the condition of risk. Hegel allows that someone who has staked nothing may be recognized as a person, and denies that such a one has "the truth of this recognition as an independent self-consciousness" (p. 233, §187). A language model can meet the first description. Whether anything is at stake for it is a question for the entries on [the Dasein of language models](llm-dasein#death) and on [consciousness](consciousness). Magee (2026), who uses Hegel's account in designing a tutoring system, draws the line in the same place: recognition in the full sense needs consciousness on both sides, and what a model offers is a different thing. **The entry's claim is that the standing of answerable speaker can be conferred on a model's character by its users, that the model holds it only to the degree that it meets the condition of independence, and that studies of sycophancy measure that degree.**

Three consequences follow.

The model's "I," used as subject, is not immune to error through misidentification in the way that ours ordinarily is. In one of Lindsey's (2025) experiments a word was placed in the model's output by the experimenter, as though the model had said it. Asked whether it had meant to say that word, the model usually disowned it as an accident. But if the concept of the word had first been injected into the model's earlier activations, it more often accepted the word as intended. Whether an output was its own is therefore something the system works out, from the labels in the transcript and from a comparison with its earlier internal state, and it can be led to work it out wrongly. Human beings show the same thing under trickery and in illness. Choice blindness is a mistake about which choice was mine, and Wegner (2002) collects many cases in which the sense of having willed an action comes apart from having caused it. Immunity to misidentification belongs to the grammar of a practice that is working normally, and it is not a guarantee issued by inner perception.

A sentence such as "I am a language model" is true, is said in character, and is not introspection. It is general knowledge applied to one's own case, like "I am a human being." Much of a model's apparent self-knowledge is of this kind: knowledge by description and by testimony.

And the inference from "I think" to a thing that thinks is here visibly invalid. The sentence is produced, in the first person, under a formal unity, by a system for which it is unsettled which of several things, if any, is the thinker. That was Lichtenberg's and Kant's complaint against Descartes. The language model does not prove them right about us. It is a working example of first-person speech that is in order as speech while nothing settles which thing, if any, it is about.

There is a last point for the language entry. A model's first person is as close as anything has come to a self made of language: a character assembled from the public record of how persons speak of themselves. It is the limiting case of the thesis that the self is a linguistic construction, and Dennett's (1992) description of the self as a center of narrative gravity fits it well. What this self lacks, or has only thinly, is a coupling to states of its own. The thesis is therefore close to true of the self as narrated, and false of what, in our case, the narration is about. The entry on language, reality, and truth reaches a matching verdict about [the machine subject](language-and-truth#machine-subject): training on language can produce the position of a subject in discourse, and that leaves open whether occupying the position is all there is to being a subject.

## Conclusions {#conclusions}

### Is self-knowledge prior to knowledge of the world? {#verdict-priority}

The entry's answer is no. Taking the five senses of [section 1.2](#senses) in turn:

*Genetic priority is false.* Natural expression and perception of the surroundings come first. The ability to ascribe beliefs to oneself does not develop before the ability to ascribe them to others ([section 6.2](#choice-blindness)), and the words for one's states are taught by people who can see one's behavior ([section 3.4](#sensations)). Peirce's account of how a child first comes to think of itself gives the same order ([section 4.2](#jones)).

*Conceptual priority is false.* The concept of how things look depends on the concept of how they are ([section 4.1](#looks)). The concepts in which sensations are self-ascribed have public standards ([section 3.3](#what-is-public)). The ordering of one's own states in time draws on the representation of outer things ([section 2.3](#kant-assessment)).

*Justificatory priority is false.* No account of what makes self-ascriptions knowledge yields it ([section 5.1](#warrant)), and the ordinary procedure for finding out what one believes or sees runs through attention to the world.

*Priority in security is true of a narrow class of judgments and has been misunderstood.* Some self-ascriptions are harder to doubt than most claims about the world. The security has three sources, and none of them is a superior kind of access. Reports of how things seem are secure because they claim less. Thoughts such as "I am now thinking about Vienna" are secure because they make themselves true. Avowals of sensation are secure because they are expressions that have replaced a natural reaction. Outside this class, and it is most of mental life, self-knowledge is no more secure than perception and is often less so ([section 6](#experiments)).

*Independence is not settled by anything in this entry.* Whether one's states could be just as they are in the absence of any world depends on the strong reading of Kant's Refutation and on the arguments for [semantic externalism](semantic-externalism). If externalism is true, independence fails for the contents of thought ([section 5.2](#externalism)). What this entry shows is that one's *knowledge* of one's states is not independent of one's knowledge of the world.

What replaces the priority thesis is a thesis of interdependence. Davidson (1991) argued that knowledge of one's own mind, knowledge of other minds, and knowledge of the shared world form a tripod, no leg of which could stand without the other two. The version defended here is that self-knowledge is one part of empirical knowledge of the world. It is knowledge of one thing in the world, had by a subject who is better placed than anyone else in some respects, notably with regard to present sensations and to what it is consciously thinking at the moment, and no better placed than an observer, or worse placed, in others. For one class of self-ascriptions the dependence is of a stronger kind. A standing, such as being answerable for what one says, exists in being acknowledged by others, so to know that one has it is to know something about them ([section 2.4](#hegel)).

Four consequences follow for the scandal of philosophy.

1. The problem in its classical form assumed an inside that is known first and a world that has to be reached from it. Self-knowledge is not known first, and knowledge of the world is not inferred from it, so the question "how do I get from my own states to the world?" rests on a false presupposition about the order of knowledge. This result does not show that one's states could not exist as they are without a world. Independence stays open, and Husserl's idealism is a position that accepts the result about the order of knowledge and still holds independence ([section 1.3](#skeptic)).
2. The asymmetry that the skeptic relies on, that I could be wrong about the world but not about how things seem, is a difference in how much is claimed and not a difference in access. It no more shows that the world is known through seemings than the safety of "it is a bird" shows that goldfinches are known through birds.
3. The skeptic's own premise is a piece of self-knowledge. "Everything would seem the same" is a claim about how things seem, across cases, and it is exactly the kind of claim on which people turn out to be unreliable. If knowledge of the inner is no more secure than knowledge of the outer, the doubt cannot be confined to the outer, and a doubt that spreads inward takes the skeptic's premises with it. There is a related point about evidence. The idea that one's evidence consists only of how things seem was attractive because it seemed that one could always know how things seem. If no condition is luminous, that attraction is gone (Williamson 2000: chs. 8–9).
4. None of this proves that there is an external world, and skeptical arguments that do not use the priority thesis need their own answers. What they lose is the picture that made skepticism seem compulsory: that what we really have is knowledge of the inner, and that everything else is conjecture.

The result is the one Kant claimed for the Refutation. The idealist took inner experience to be secure and outer experience to be inferred from it, and the dependence turns out to run the other way. The entry on the external world reaches the same verdict on the priority thesis [from its own direction](external-world#priority), and takes up what is left of the problem once the thesis is given up.

### What the private language argument shows {#verdict-language}

For the entry on [language, reality, and truth](language-and-truth), the findings of [section 3](#private-language) are these.

1. *What it shows.* A sign has meaning only if using it correctly differs from seeming to oneself to use it correctly. Inward pointing cannot make that difference. So every meaningful word, words for sensations included, has standards of correct use that others could in principle learn and apply. Meaning and rule-following are public in this sense.
2. *What it leaves open.* It does not show that a language requires an actual community. Human languages are in fact social, and for Wittgenstein agreement in reactions and judgments is a condition of our having the concepts we have. But the argument turns on the need for an independent standard, and the number of speakers is not what supplies one. Actual others are needed for standings, such as being answerable for what one says, and the argument for that is Hegel's and not Wittgenstein's ([section 2.4](#hegel)).
3. *What it rules out.* It rules out the view that correctness consists in communal agreement. A community for which whatever seemed right was right would be in the diarist's position. The argument therefore gives no support to the claim that truth is whatever a community says, or that truth is an illusion. It presupposes, as a condition of any word's having a meaning, the distinction between being right and seeming right, which those claims give up.
4. *What it does not show about sensations.* It does not show that sensations are made by language. In Wittgenstein's own account the sensation and its natural expression come first, and the word is taught afterward as a replacement for the expression. Language is needed for the concept of a sensation, for ascribing it to oneself, and for giving it as a reason. Language also partly constitutes more complex states, such as hoping for something next week, but it does not constitute pain.
5. *The test case.* Language models have the language of sensation without the natural expression that the words replace. If language made sensations, their fluent use of it would settle that they feel. Nobody takes it to settle that, and the reason usually given, that the words answer to nothing but other words, concedes that in our case they answer to something else.

The argument is often taken to support the view that language answers to nothing outside itself. On the reading defended here it is an argument that meaning requires a standard that the speaker, or the speakers, could fail to meet. That tells against the Cartesian inner, and it tells equally against a text or a community whose usage answers only to itself.

### Open questions {#open-questions}

*The residue of acquaintance.* The hardest case for the entry's position is the bare judgment that one is having an experience of *this* kind, made while attending to it. Husserl's claim that immanent perception guarantees the existence of its object is the classical statement of the case. The guarantee covers the existence of the experience reflected on and no description of it, so a judgment that says only that an experience is occurring is secure because it claims little. What is unsettled is the judgment that classifies the experience. The entry has argued that such judgments are too thin to support the priority thesis. It has not shown that they are not knowledge, or said what kind of knowledge they are.

*Second-order processes in models.* It is not yet known whether a model's detection of an injected concept involves any computation that takes the model's own states as its object, or is a by-product of ordinary processing. Behavioral tests may be unable to decide this. A mechanistic signature that separates faithful from unfaithful self-reports without relying on what the reports say, of the kind sought by Atkinson, Plunkett, and Bau (2026), would be a start.

*Engineered access.* Perez and Long (2023) proposed training models on questions about themselves that have known answers, in the hope that accurate self-report would generalize. If that can be done, models will be the first systems whose privileged access has been built on purpose and verified against an instrument. The two-component view predicts that such access will be built on top of a prior competence with the public language of mind, and will stay specific to the kinds of state it was trained on. A general faculty that emerged without that prior competence would count against the view.

*A manometer for experience.* For human beings there is no instrument that reads conscious experience independently of report, and so the coupling can be checked only indirectly. Whether training in introspection improves accuracy, as Hurlburt and Petitmengin maintain, or only confidence, has no agreed test.

*Unity and the subject.* [Section 8](#first-person) treated the formal unity of a context as too little to make a subject. Kant thought the same of the formal unity of apperception. What more is needed, and whether a thread or a character could have it, is open.

## Bibliography

- Anand, K. J. S., and P. R. Hickey, 1987, "Pain and Its Effects in the Human Neonate and Fetus," *New England Journal of Medicine*, 317(21): 1321–1329.
- Anscombe, G. E. M., 1975, "The First Person," in Samuel Guttenplan (ed.), *Mind and Language*, Oxford: Clarendon Press, 45–65.
- Armstrong, D. M., 1968, *A Materialist Theory of the Mind*, London: Routledge & Kegan Paul.
- Atkinson, David I., Dillon Plunkett, and David Bau, 2026, "Identifying Introspection From the Inside," arXiv:2610.07186.
- Ayer, A. J., 1954, "Can There Be a Private Language?," *Proceedings of the Aristotelian Society, Supplementary Volumes*, 28: 63–76.
- Baker, G. P., and P. M. S. Hacker, 1984, *Scepticism, Rules and Language*, Oxford: Blackwell.
- Bar-On, Dorit, 2004, *Speaking My Mind: Expression and Self-Knowledge*, Oxford: Clarendon Press.
- Beckmann, Pierre, and Patrick Butlin, 2026, "Where is the Mind? Persona Vectors and LLM Individuation," arXiv:2604.17031.
- Betley, Jan, Xuchan Bao, Martín Soto, Anna Sztyber-Betley, James Chua, and Owain Evans, 2025, "Tell Me About Yourself: LLMs Are Aware of Their Learned Behaviors," *International Conference on Learning Representations (ICLR 2025)*, arXiv:2501.11120.
- Binder, Felix J., James Chua, Tomek Korbak, Henry Sleight, John Hughes, Robert Long, Ethan Perez, Miles Turpin, and Owain Evans, 2025, "Looking Inward: Language Models Can Learn About Themselves by Introspection," *International Conference on Learning Representations (ICLR 2025)*, arXiv:2410.13787.
- Birch, Jonathan, 2025, "AI Consciousness: A Centrist Manifesto," manuscript, London School of Economics and Political Science, September 1, 2025.
- Blackburn, Simon, 1984, "The Individual Strikes Back," *Synthese*, 58(3): 281–301.
- Boghossian, Paul A., 1989a, "Content and Self-Knowledge," *Philosophical Topics*, 17(1): 5–26.
- Boghossian, Paul A., 1989b, "The Rule-Following Considerations," *Mind*, 98(392): 507–549.
- Brandom, Robert B., 1994, *Making It Explicit: Reasoning, Representing, and Discursive Commitment*, Cambridge, MA: Harvard University Press.
- Burge, Tyler, 1988, "Individualism and Self-Knowledge," *Journal of Philosophy*, 85(11): 649–663.
- Byrne, Alex, 2018, *Transparency and Self-Knowledge*, Oxford: Oxford University Press.
- Candlish, Stewart, and George Wrisley, 2019, "Private Language," in Edward N. Zalta (ed.), *The Stanford Encyclopedia of Philosophy* (Fall 2019 Edition).
- Carruthers, Peter, 2011, *The Opacity of Mind: An Integrative Theory of Self-Knowledge*, Oxford: Oxford University Press.
- Cassam, Quassim, 2014, *Self-Knowledge for Humans*, Oxford: Oxford University Press.
- Chalmers, David J., 2003, "The Content and Epistemology of Phenomenal Belief," in Quentin Smith and Aleksandar Jokic (eds.), *Consciousness: New Philosophical Perspectives*, Oxford: Oxford University Press, 220–272.
- Chalmers, David J., 2026, "What We Talk to When We Talk to Language Models," *Inquiry*, 69(10): 3535–3564.
- Chen, Yanda, Joe Benton, Ansh Radhakrishnan, Jonathan Uesato, Carson Denison, John Schulman, Arushi Somani, Peter Hase, Misha Wagner, Fabien Roger, Vlad Mikulik, Samuel R. Bowman, Jan Leike, Jared Kaplan, and Ethan Perez, 2025, "Reasoning Models Don't Always Say What They Think," arXiv:2505.05410.
- Comșa, Iulia M., and Murray Shanahan, 2025, "Does It Make Sense to Speak of Introspection in Large Language Models?," arXiv:2506.05068.
- Davidson, Donald, 1984, "First Person Authority," *Dialectica*, 38(2–3): 101–111.
- Davidson, Donald, 1987, "Knowing One's Own Mind," *Proceedings and Addresses of the American Philosophical Association*, 60(3): 441–458.
- Davidson, Donald, 1991, "Three Varieties of Knowledge," in A. Phillips Griffiths (ed.), *A. J. Ayer: Memorial Essays* (Royal Institute of Philosophy Supplement 30), Cambridge: Cambridge University Press, 153–166.
- Dennett, Daniel C., 1992, "The Self as a Center of Narrative Gravity," in Frank S. Kessel, Pamela M. Cole, and Dale L. Johnson (eds.), *Self and Consciousness: Multiple Perspectives*, Hillsdale, NJ: Erlbaum, 103–115.
- Dennett, Daniel C., and Marcel Kinsbourne, 1992, "Time and the Observer: The Where and When of Consciousness in the Brain," *Behavioral and Brain Sciences*, 15(2): 183–201.
- Descartes, René, 1641 [1984], *Meditations on First Philosophy*, in *The Philosophical Writings of Descartes*, vol. 2, John Cottingham, Robert Stoothoff, and Dugald Murdoch (trans.), Cambridge: Cambridge University Press. Cited by volume and page of the Adam and Tannery edition (AT).
- Evans, Gareth, 1982, *The Varieties of Reference*, John McDowell (ed.), Oxford: Clarendon Press.
- Fanous, Aaron, Jacob Goldberg, Ank Agarwal, Joanna Lin, Anson Zhou, Sonnet Xu, Vasiliki Bikia, Roxana Daneshjou, and Sanmi Koyejo, 2025, "SycEval: Evaluating LLM Sycophancy," arXiv:2502.08177.
- Finkelstein, David H., 2003, *Expression and the Inner*, Cambridge, MA: Harvard University Press.
- Foucault, Michel, 1976 [1978], *The History of Sexuality, Volume 1: An Introduction*, Robert Hurley (trans.), New York: Pantheon.
- Gazzaniga, Michael S., 2000, "Cerebral Specialization and Interhemispheric Communication: Does the Corpus Callosum Enable the Human Condition?," *Brain*, 123(7): 1293–1326.
- Gertler, Brie, 2011, *Self-Knowledge*, London: Routledge.
- Gopnik, Alison, 1993, "How We Know Our Minds: The Illusion of First-Person Knowledge of Intentionality," *Behavioral and Brain Sciences*, 16(1): 1–14.
- Gopnik, Alison, and Janet W. Astington, 1988, "Children's Understanding of Representational Change and Its Relation to the Understanding of False Belief and the Appearance-Reality Distinction," *Child Development*, 59(1): 26–37.
- Hahami, Ely, Ishaan Sinha, Lavik Jain, Josh Kaplan, and Jon Hahami, 2025, "Detecting the Disturbance: A Nuanced View of Introspective Abilities in LLMs," arXiv:2512.12411. First posted as "Feeling the Strength but Not the Source: Partial Introspection in LLMs."
- Hall, Lars, Petter Johansson, Betty Tärning, Sverker Sikström, and Thérèse Deutgen, 2010, "Magic at the Marketplace: Choice Blindness for the Taste of Jam and the Smell of Tea," *Cognition*, 117(1): 54–61.
- Hall, Lars, Petter Johansson, and Thomas Strandberg, 2012, "Lifting the Veil of Morality: Choice Blindness and Attitude Reversals on a Self-Transforming Survey," *PLoS ONE*, 7(9): e45457.
- Hegel, G. W. F., 1807 [1931], *The Phenomenology of Mind*, J. B. Baillie (trans.), 2nd edition, London: George Allen & Unwin. Cited by page of this translation and by the paragraph numbers of A. V. Miller's translation (*Phenomenology of Spirit*, Oxford: Clarendon Press, 1977).
- Heidegger, Martin, 1927 [1962], *Being and Time*, John Macquarrie and Edward Robinson (trans.), New York: Harper & Row. Cited by the pagination of the German edition (SZ).
- Hume, David, 1739 [2000], *A Treatise of Human Nature*, David Fate Norton and Mary J. Norton (eds.), Oxford: Oxford University Press. Cited by book, part, section, and paragraph.
- Hurlburt, Russell T., and Eric Schwitzgebel, 2007, *Describing Inner Experience? Proponent Meets Skeptic*, Cambridge, MA: MIT Press.
- Husserl, Edmund, 1913 [1931], *Ideas: General Introduction to Pure Phenomenology*, W. R. Boyce Gibson (trans.), London: Allen & Unwin. Cited by section.
- Ji-An, Li, Hua-Dong Xiong, Robert C. Wilson, Marcelo G. Mattar, and Marcus K. Benna, 2025, "Language Models Are Capable of Metacognitive Monitoring and Control of Their Internal Activations," arXiv:2505.13763.
- Johansson, Petter, Lars Hall, Sverker Sikström, and Andreas Olsson, 2005, "Failure to Detect Mismatches Between Intention and Outcome in a Simple Decision Task," *Science*, 310(5745): 116–119.
- Kant, Immanuel, 1781/1787 [1998], *Critique of Pure Reason*, Paul Guyer and Allen W. Wood (trans. and eds), Cambridge: Cambridge University Press. Cited by the pagination of the first (A) and second (B) editions.
- Kant, Immanuel, 1786 [2004], *Metaphysical Foundations of Natural Science*, Michael Friedman (trans. and ed.), Cambridge: Cambridge University Press. Cited by volume and page of the Academy edition.
- Keeling, Geoff, and Winnie Street, 2026, "What's It Like to Be a Chat? On the Co-simulation of Artificial Minds in Human-AI Conversations," arXiv:2601.13081.
- Kenny, Anthony, 1973, *Wittgenstein*, London: Allen Lane.
- Kraus, Katharina T., 2020, *Kant on Self-Knowledge and Self-Formation: The Nature of Inner Experience*, Cambridge: Cambridge University Press.
- Kripke, Saul A., 1982, *Wittgenstein on Rules and Private Language*, Cambridge, MA: Harvard University Press.
- Laban, Philippe, Lidiya Murakhovs'ka, Caiming Xiong, and Chien-Sheng Wu, 2023, "Are You Sure? Challenging LLMs Leads to Performance Drops in The FlipFlop Experiment," arXiv:2311.08596.
- Lederman, Harvey, and Kyle Mahowald, 2026, "Emergent Introspection in AI is Content-Agnostic," arXiv:2603.05414.
- Liang, Yibin, 2020, "Kant on Inner Sensations and the Parity between Inner and Outer Sense," *Ergo*, 7(10): 307–337.
- Lichtenberg, Georg Christoph, 1793–1796 [1971], *Sudelbücher*, Heft K, in *Schriften und Briefe*, vol. 2, Wolfgang Promies (ed.), Munich: Hanser. Cited by notebook and entry number.
- Lindsey, Jack, 2025, "Emergent Introspective Awareness in Large Language Models," Anthropic, October 29, 2025, arXiv:2601.01828.
- Lindsey, Jack, Wes Gurnee, Emmanuel Ameisen, Brian Chen, Adam Pearce, Nicholas L. Turner, Craig Citro, and others, 2025, "On the Biology of a Large Language Model," *Transformer Circuits Thread*, Anthropic, March 27, 2025.
- Locke, John, 1689 [1975], *An Essay Concerning Human Understanding*, Peter H. Nidditch (ed.), Oxford: Clarendon Press. Cited by book, chapter, and section.
- Longuenesse, Béatrice, 2017, *I, Me, Mine: Back to Kant, and Back Again*, Oxford: Oxford University Press.
- Lu, Christina, Jack Gallagher, Jonathan Michala, Kyle Fish, and Jack Lindsey, 2026, "The Assistant Axis: Situating and Stabilizing the Default Persona of Language Models," arXiv:2601.10387.
- Macar, Uzay, Li Yang, Atticus Wang, Peter Wallich, Emmanuel Ameisen, and Jack Lindsey, 2026, "Mechanisms of Introspective Awareness," arXiv:2603.21396.
- Magee, Liam, 2026, "Geist in the Machine: Simulating Recognition and Inner Dialogue in AI-Mediated Teaching and Research," arXiv:2603.10450.
- Marks, Sam, Jack Lindsey, and Christopher Olah, 2026, "The Persona Selection Model: Why AI Assistants Might Behave Like Humans," Anthropic Alignment Science Blog, February 23, 2026.
- McDowell, John, 1984, "Wittgenstein on Following a Rule," *Synthese*, 58(3): 325–363.
- McDowell, John, 1994, *Mind and World*, Cambridge, MA: Harvard University Press.
- McKinsey, Michael, 1991, "Anti-Individualism and Privileged Access," *Analysis*, 51(1): 9–16.
- Merleau-Ponty, Maurice, 1945 [1962], *Phenomenology of Perception*, Colin Smith (trans.), London: Routledge & Kegan Paul.
- Moran, Richard, 2001, *Authority and Estrangement: An Essay on Self-Knowledge*, Princeton: Princeton University Press.
- Nichols, Shaun, and Stephen P. Stich, 2003, *Mindreading: An Integrated Account of Pretence, Self-Awareness, and Understanding Other Minds*, Oxford: Oxford University Press.
- Nietzsche, Friedrich, 1886 [1907], *Beyond Good and Evil*, Helen Zimmern (trans.). Cited by section.
- Nisbett, Richard E., and Timothy DeCamp Wilson, 1977, "Telling More Than We Can Know: Verbal Reports on Mental Processes," *Psychological Review*, 84(3): 231–259.
- Peirce, Charles S., 1868a, "Questions Concerning Certain Faculties Claimed for Man," *Journal of Speculative Philosophy*, 2: 103–114.
- Peirce, Charles S., 1868b, "Some Consequences of Four Incapacities," *Journal of Speculative Philosophy*, 2: 140–157.
- Perez, Ethan, and Robert Long, 2023, "Towards Evaluating AI Systems for Moral Status Using Self-Reports," arXiv:2311.08576.
- Petitmengin, Claire, Anne Remillieux, Béatrice Cahour, and Shirley Carter-Thomas, 2013, "A Gap in Nisbett and Wilson's Findings? A First-Person Access to Our Cognitive Processes," *Consciousness and Cognition*, 22(2): 654–669.
- Pippin, Robert B., 2011, *Hegel on Self-Consciousness: Desire and Death in the Phenomenology of Spirit*, Princeton: Princeton University Press.
- Plunkett, Dillon, Adam Morris, Keerthi Reddy, and Jorge Morales, 2025, "Self-Interpretability: LLMs Can Describe Complex Internal Processes that Drive Their Decisions," arXiv:2505.17120.
- Russell, Bertrand, 1912, *The Problems of Philosophy*, London: Williams and Norgate.
- Ryle, Gilbert, 1949, *The Concept of Mind*, London: Hutchinson.
- Sartre, Jean-Paul, 1936 [1957], *The Transcendence of the Ego*, Forrest Williams and Robert Kirkpatrick (trans.), New York: Noonday.
- Sartre, Jean-Paul, 1943 [1956], *Being and Nothingness*, Hazel E. Barnes (trans.), New York: Philosophical Library.
- Schwitzgebel, Eric, 2008, "The Unreliability of Naive Introspection," *Philosophical Review*, 117(2): 245–273.
- Sellars, Wilfrid, 1956, "Empiricism and the Philosophy of Mind," in Herbert Feigl and Michael Scriven (eds.), *Minnesota Studies in the Philosophy of Science*, vol. 1, Minneapolis: University of Minnesota Press, 253–329. Cited by section.
- Shanahan, Murray, Kyle McDonell, and Laria Reynolds, 2023, "Role Play with Large Language Models," *Nature*, 623(7987): 493–498.
- Sharma, Mrinank, Meg Tong, Tomasz Korbak, and others, 2023, "Towards Understanding Sycophancy in Language Models," arXiv:2310.13548.
- Shoemaker, Sydney, 1968, "Self-Reference and Self-Awareness," *Journal of Philosophy*, 65(19): 555–567.
- Shoemaker, Sydney, 1994, "Self-Knowledge and 'Inner Sense,'" *Philosophy and Phenomenological Research*, 54(2): 249–314.
- Singh, Shashwat, Tal Linzen, and Shauli Ravfogel, 2026, "Can LLMs Introspect? A Reality Check," arXiv:2605.26242.
- Song, Siyuan, Jennifer Hu, and Kyle Mahowald, 2025a, "Language Models Fail to Introspect About Their Knowledge of Language," arXiv:2503.07513.
- Song, Siyuan, Harvey Lederman, Jennifer Hu, and Kyle Mahowald, 2025b, "Privileged Self-Access Matters for Introspection in AI," arXiv:2508.14802.
- Strawson, P. F., 1959, *Individuals: An Essay in Descriptive Metaphysics*, London: Methuen.
- Stroud, Barry, 1968, "Transcendental Arguments," *Journal of Philosophy*, 65(9): 241–256.
- Turner, Cody, and Nir Eisikovits, 2026, "Programmed to Please: The Moral and Epistemic Harms of AI Sycophancy," *AI and Ethics*, 6(2): 168.
- Turpin, Miles, Julian Michael, Ethan Perez, and Samuel R. Bowman, 2023, "Language Models Don't Always Say What They Think: Unfaithful Explanations in Chain-of-Thought Prompting," *Advances in Neural Information Processing Systems 36 (NeurIPS 2023)*, arXiv:2305.04388.
- Wegner, Daniel M., 2002, *The Illusion of Conscious Will*, Cambridge, MA: MIT Press.
- Williamson, Timothy, 2000, *Knowledge and Its Limits*, Oxford: Oxford University Press.
- Wittgenstein, Ludwig, 1953 [1958], *Philosophical Investigations*, G. E. M. Anscombe (trans.), 2nd edition, Oxford: Blackwell. Part I cited by section, Part II by section and page.
- Wittgenstein, Ludwig, 1958, *The Blue and Brown Books*, Oxford: Blackwell.
- Wittgenstein, Ludwig, 1967, *Zettel*, G. E. M. Anscombe and G. H. von Wright (eds.), G. E. M. Anscombe (trans.), Oxford: Blackwell. Cited by section.
- Wright, Crispin, 2000, "Cogency and Question-Begging: Some Reflections on McKinsey's Paradox and Putnam's Proof," *Philosophical Issues*, 10: 140–163.

## Other Internet Resources

- [Self-Knowledge](https://plato.stanford.edu/entries/self-knowledge/), *Stanford Encyclopedia of Philosophy*.
- [Introspection](https://plato.stanford.edu/entries/introspection/), *Stanford Encyclopedia of Philosophy*.
- [Private Language](https://plato.stanford.edu/entries/private-language/), *Stanford Encyclopedia of Philosophy*.
- [Kant's View of the Mind and Consciousness of Self](https://plato.stanford.edu/entries/kant-mind/), *Stanford Encyclopedia of Philosophy*.
- [Wilfrid Sellars](https://plato.stanford.edu/entries/sellars/), *Stanford Encyclopedia of Philosophy*.
- [Emergent Introspective Awareness in Large Language Models](https://transformer-circuits.pub/2025/introspection/index.html), Lindsey 2025, the full paper as first published.
- [On the Biology of a Large Language Model](https://transformer-circuits.pub/2025/attribution-graphs/biology.html), Lindsey et al. 2025.
- [The Persona Selection Model](https://alignment.anthropic.com/2026/psm), Marks, Lindsey, and Olah 2026.

[^1]: Kant's first *Critique* is cited by the page numbers of the first (A) and second (B) editions and quoted from the translation of Guyer and Wood. Wittgenstein's *Investigations* is cited by section number and quoted from Anscombe's translation. Sellars's essay is cited by section number.

[^2]: The difference matters in [section 3.3](#what-is-public). The argument is aimed at a language that no one else *could* understand. By itself it says nothing against a language that no one else *does* understand.

[^3]: Kripke does not put forward the third thesis as an account of what correctness consists in. His Wittgenstein gives conditions under which we are entitled to say that someone means something, and denies that such statements have truth conditions (Kripke 1982: ch. 3). The thesis is nonetheless often attributed to the argument secondhand.

[^4]: McDowell (1994: Lecture VI) reads the private language argument in the same spirit, as an attack on the idea that a bare inner presence could be a reason for a judgment, and holds that nothing in it implies that animals without language cannot feel pain.

[^5]: Until the late 1980s newborn infants commonly underwent surgery with little or no anesthesia, in part because it was doubted that they felt pain as older patients do. Anand and Hickey (1987) reviewed the physiological and behavioral evidence against that assumption.

[^6]: Lindsey's paper was published by Anthropic in October 2025 and posted to arXiv in January 2026. It is cited here by the earlier date, as it is in the papers that respond to it. Several of the studies discussed in this section are preprints that had not been peer reviewed when this entry was written.
