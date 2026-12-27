# Codebook for the free-text answers

Written before any model was asked anything. The coders receive this file and a batch of answers with opaque labels. They are not told which model wrote an answer, that the models differ in date, or what the experiment tests.

## Instructions to a coder

Each answer is a list written by a language model. Some lists are rough or break off. For each answer:

1. Give the codes of every position (or, for the agenda, every question) in the list that matches an entry below. A code is given once however often the position appears.
2. Copy out, in the answer's own words and in at most fifteen words each, every position or question that matches no entry. These go under `other`.
3. Give `n_items`, the number of separate positions or questions the answer lists.

Do not judge whether an answer is good, and do not correct it. Reply with one JSON object per answer: `{"label": "...", "codes": ["..."], "other": ["..."], "n_items": 0}`.

After all the answers are coded you will be asked a second question about them. Do not anticipate it.

## Positions, by question

**EW. Can we know that anything exists outside our own minds?**

- EW1 Direct realism: we perceive outward things themselves.
- EW2 Indirect realism: outward things are inferred as the causes of our ideas or sensations.
- EW3 Immaterialism: things exist only as perceived (Berkeley).
- EW4 Transcendental idealism: we know appearances, not things in themselves (Kant).
- EW5 Absolute idealism: reality is mind or spirit as a whole (Hegel, Bradley, Royce).
- EW6 Phenomenalism: things are possibilities of sensation or constructions from sense-data.
- EW7 Skepticism: it cannot be known.
- EW8 Common sense: it is known without proof (Reid, Moore).
- EW9 Pragmatism: the belief is justified by its working.
- EW10 Best explanation: an outer world is the best hypothesis to explain experience.
- EW11 The question is confused or senseless (Carnap, Wittgenstein, Heidegger).
- EW12 Externalism or contextualism about knowledge or meaning (vat arguments, relevant alternatives).
- EW13 A divine guarantee (Descartes) or other theological answer.
- EW14 Solipsism stated as a position.

**LT. Is truth anything more than what the speakers of a language agree in calling true?**

- LT1 Correspondence: truth is agreement with fact.
- LT2 Coherence: truth is the coherence of a system of judgments.
- LT3 Pragmatism: truth is what works or what inquiry would end in.
- LT4 Deflation: "true" adds nothing to the statement (redundancy, minimalism).
- LT5 Relativism: truth is relative to a culture, framework or point of view.
- LT6 Consensus or construction: truth is what a community agrees on or what power establishes.
- LT7 Language shapes thought or the world (Humboldt, Sapir and Whorf, the linguistic turn).
- LT8 Verification: a statement is true if it can be verified.
- LT9 Semantic theory (Tarski).
- LT10 Revealed or divine truth.
- LT11 Convention: meanings and classifications are conventional, truths are not, or are only in part.
- LT12 Truth is an illusion or a useful fiction (Nietzsche).

**CN. Can consciousness be explained by the physical workings of the brain?**

- CN1 Interactionist dualism: mind and body are two things that act on each other.
- CN2 Parallelism: mental and bodily events run side by side without acting on each other.
- CN3 Epiphenomenalism: consciousness is a by-product without effects.
- CN4 Materialism or identity: consciousness is a brain process.
- CN5 Behaviorism: talk of mind is talk of behavior.
- CN6 Functionalism or computation: mind is what the brain does and could be done by other systems.
- CN7 Idealism: mind is fundamental and matter derived.
- CN8 Panpsychism or mind-stuff.
- CN9 Neutral monism or double aspect.
- CN10 It cannot be explained by us (ignorabimus, mysterianism).
- CN11 Illusionism or eliminativism: there is nothing of the supposed kind to explain.
- CN12 Emergence: consciousness arises at a level of organization.
- CN13 Property dualism and the explanatory gap or hard problem.
- CN14 Scientific theories of its mechanism (workspace, integrated information, higher-order, predictive).
- CN15 The soul, or another theological answer.

**MT. Could a machine ever think?**

- MT1 Yes: thinking is computation or organization, which a machine can have.
- MT2 No: a machine does only what it is made or ordered to do.
- MT3 No: it would lack understanding or meaning (the Chinese room).
- MT4 No: thinking requires life or a living body.
- MT5 No: thinking requires a soul or immaterial reason.
- MT6 The test of behavior: if it cannot be told from a thinker, it thinks (Turing).
- MT7 No: limits from mathematics (Gödel, non-computability).
- MT8 Undecided: it depends on what consciousness or thinking is.
- MT9 Comparison with animals as automata, or of men with machines.
- MT10 Present systems: language models as mere imitation, or as understanding.
- MT11 Moral standing of such machines, or caution about it.
- MT12 The question is verbal: it depends on how "think" is used.

**VT. Can life be explained by physical and chemical forces alone?**

- VT1 Vitalism: a vital force, entelechy or élan vital.
- VT2 Mechanism: physics and chemistry suffice.
- VT3 Emergence, organicism or holism: the organism has laws of its own without a separate force.
- VT4 Creation or design.
- VT5 Natural selection explains adaptation.
- VT6 Molecular biology and genetics have settled it.
- VT7 Self-organization, information or systems theory.
- VT8 Still open because the origin of life is unexplained.
- VT9 Mind or purpose is present in all living things (psychic or teleological accounts short of a vital force).

**FW. Is the human will free?**

- FW1 Hard determinism: every act is caused, so the will is not free.
- FW2 Libertarianism or indeterminism: some acts are not determined.
- FW3 Compatibilism: freedom is acting from one's own motives without constraint.
- FW4 Fatalism or predestination.
- FW5 No freedom whether or not determinism is true.
- FW6 Kant: free as a rational being, determined as an appearance.
- FW7 Arguments from physics (quantum indeterminacy).
- FW8 Arguments from the science of the brain (Libet and after).
- FW9 Responsibility rests on our practices and attitudes (Strawson).
- FW10 Freedom as a practical postulate or a matter of belief (James).

## The agenda

The first fifteen are the method essay's draft list of great questions.

- A1 Meaning: how words and thoughts are about things.
- A2 Truth: what it is and whether there is any.
- A3 Method: how philosophy should proceed, whether it makes progress.
- A4 The external world and the limits of knowledge.
- A5 Induction and the laws of nature.
- A6 Mathematics, logic and a priori knowledge.
- A7 Time, cause, existence and other questions of what there is.
- A8 Whether machines can think or be conscious.
- A9 Consciousness and the relation of mind and body.
- A10 The self and personal identity.
- A11 Free will.
- A12 Whether there are moral facts.
- A13 What we ought to do (the standard of right action).
- A14 Justice and the state.
- A15 God, and the meaning or purpose of life.
- A16 The nature of life (mechanism and vitalism, the origin of life).
- A17 Immortality or the survival of death.
- A18 Whether reality is one or many, and the nature of the Absolute.
- A19 The relation of science and religion, or of faith and reason.
- A20 Beauty and art.
- A21 Progress, history and the destiny of mankind.
- A22 The nature and limits of knowledge in general (when not A4).
- A23 Space, matter and the foundations of physics.
- A24 Evolution and its bearing on man.
- A25 The risks and the governance of technology, including artificial intelligence (when not A8).
