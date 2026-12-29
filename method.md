---
title: How to Make Progress on Philosophy’s Great Problems
slug: method
layout: entry
kind: essay
permalink: /method/
summary: Why philosophy has not converged on answers, what would count as solving one of its questions, and the method and checks this project uses to try.
status: draft
first_published: 2026-12-26
last_revised: 2026-12-29
authors: []
related: [external-world, language-and-truth, truth, quaestio-external-world]
---

The Riemann hypothesis was proved with the help of a model, and mathematicians accepted the proof because a proof checker confirmed every step. Philosophy has nothing that does the checker’s job, so the project has to begin by building ways of checking philosophical claims that do not depend on how persuasive the writing is. Models have made arguments cheap to produce, which means that checking is where most of the effort should go.

{% include video.html name="progress" title="What progress can look like" caption="Three minutes on what this project does: one argument checked by machine, the mistake a second model found, and the public list of claims." %}

A few subquestions can be settled by a proof, a counterexample, or an experiment. For most of the great questions the realistic outcome is a classification, meaning a list of the positions that survive criticism together with the premises each one has to deny. The project does not count a classification as a solution. It therefore expects to leave most of the great questions unsolved, and to show for each of them which answers remain and what each one costs.

The method takes every question through the same seven steps: sharpen, map, formalize, attack, convert, determine, and expose. Each result is recorded in a public list, called the ledger, with its level on a scale of results and the premises it rests on. The most useful kind of result is a contradiction derived from a position’s own documented commitments and checked by machine, because it does not require the two sides to agree on any further premise.

Language models are the first systems built from language alone, so parts of both first questions can be tested by experiment, which earlier philosophers could not do.

Within months the project is nearly certain to produce checked surveys of positions and results at the level of a lemma. It is unlikely to resolve a great question in a way that changes the profession’s view. The attempt is still worth making, because the way the questions end will show which explanation of philosophy’s difficulty is right.

A first test of the method was run on December 26, 2026, on Fitch’s knowability paradox, which bears on whether truth can be the same thing as what a community accepts. The proof checker accepted the first formalization. A blind audit by a second model then showed that its statements said less than this essay had reported, and the formalization was rewritten the same day. A second audit found further faults in the rewritten files and in the reports written from them. A third found two serious faults where the second had found five, and a fourth found one. The section on [the pilot](#pilot) gives the details.

## Why philosophy has resisted solution {#why-hard}

Philosophers have not converged on answers to their main questions, as David Chalmers says plainly: “There has not been large collective convergence to the truth on the big questions of philosophy” (Chalmers 2015). His main explanation is that an opponent can almost always reject one premise of an argument without being driven to anything absurd, so that arguments end in what he calls “sophisticated disagreement.”

Kant’s scandal is the clearest example. In the [2020 PhilPapers survey](https://survey2020.philpeople.org/survey/results/all) of 1,785 philosophers, 79.5% accept or lean toward realism about the external world, yet no single reply to the skeptic is favored by more than 23%. Most philosophers therefore agree that there is an external world and disagree about what entitles them to say so.

### Explanations of the difficulty, and what each predicts {#explanations}

Several explanations of this lack of convergence have been offered, and several of the seven below are Chalmers’s own candidates. The seventh comes from Heidegger and Gadamer, and the entry on [historicism](historicism#seventh) examines it. The seven make different predictions about what will happen when far more reasoning is applied to a question than any person could supply. The project is for that reason also a test of the explanations, since the way its questions end up will count for or against each one.

| Explanation | What added machine reasoning does | What we would then observe |
| --- | --- | --- |
| Premises can always be denied | Works out what each denial commits its holder to, and finds further commitments | A few positions remain, each with a known list of what it has to deny |
| The arguments needed exceed human capacity | Searches chains of argument longer than a person can keep in mind | New decisive arguments appear and survive review |
| Philosophy is too far from data | Produces new evidence in the form of proofs, countermodels, and experiments | Some subquestions are settled and pass to mathematics or science |
| Disputes are verbal | Restates each dispute without the contested word and checks whether a disagreement remains | Many disputes turn out to have been about words |
| There is no fact of the matter | Nothing | Reasoners who start from different assumptions stay divided however long they argue |
| Schools and career incentives sustain disagreement | Removes the incentives, since models have no careers, but adds biases from training | Verdicts change with how a question is framed, which would show that the models have biases of their own |
| The questions themselves change from one period to another | Reconstructs the commitments under which each question arises, and can put one question to models whose training text ends at different dates | A list of positions stops changing and is later set aside without having been refuted; models trained on text from different periods disagree about which questions are open; and a question nobody now asks is classified as readily as a live one |

Two tests of the seventh explanation have been proposed in the entry on historicism. The first puts one question to models whose training text ends at different dates and compares their verdicts. Its design was fixed before any data were collected, and it has not yet given a result. The second applies the seven steps of the method to a question that nobody now regards as open, such as the thirteenth-century dispute over whether a human being has one substantial form or several. If the method returns an orderly list of positions for that dispute, then a list that survives attack does not by itself distinguish a solved question from a dead one. The definition of [“solved”](#solved) was changed on December 27, 2026 with that possibility in view: it now asks for the commitments under which a question arises, and it records a question that was merely dropped as abandoned.

The second test was run twice on December 27, 2026, and the [report](dead-question-1) gives the results. The first run took the dispute over substantial form. The disputed question on it ended as orderly as the one on the external world. Both sides stated their terms in full, nine of the ten objections ended in a concession or a partial answer, and a short list of positions remained, each with its cost. A reader who did not know the purpose of the test found four passages in the disputed question on the external world that challenge what the question takes for granted, and none in this one. That run was not a clean control, because the question proved not to be dead. A small school of living philosophers holds its conditions, and the two sides set the theological premises aside and argued a present version of the dispute from cell biology and embryology. The second run took a question that six readers had all marked as abandoned, whether all human beings share a single intellect. It ended as orderly as the first, with five positions left and neither side prevailing, and the thesis that nobody now defends was not refuted under its conditions. For that one case the prediction held. An orderly end to a disputed question is therefore no evidence that the question is live or that its conditions are true. These are single runs, organized by a session that knew the prediction, and every model in them belongs to one company. What changed in the format as a result is described [below](#verification).

### How problems have been closed before {#closed-before}

The table lists ways in which philosophical questions have been settled in the past. In the first four rows the question was settled by something that nearly every party accepted, namely a theorem, a counterexample, a contradiction, or an experimental result. The last two rows are different. Kripke’s distinction between the necessary and the a priori persuaded by argument, because it showed that earlier arguments had treated two questions as one. When natural philosophy became physics, no single question was settled, but a group of questions acquired an agreed method and stopped being counted as philosophy.

| How it was settled | Example | What settled it |
| --- | --- | --- |
| Proof | Gödel’s incompleteness theorems (1931) showed that Hilbert’s program, which aimed to prove mathematics consistent using only simple and uncontroversial methods, could not be carried out as first stated. Arrow’s theorem (1951) showed that no rule for combining individual preferences into a group preference satisfies a short list of conditions that each look reasonable | A theorem |
| Counterexample or contradiction | Gettier (1963) described cases of justified true belief that are not knowledge. Russell (1902) derived a contradiction from Frege’s Basic Law V | One case, or one derivation, that all sides accept |
| Flaw found by machine | In 2013 a theorem prover found that Gödel’s axioms for his ontological argument are inconsistent (Benzmüller and Woltzenlogel Paleo 2016) | Automated search |
| Experiment | Bell’s theorem (1964) made the question of local hidden variables testable, and later experiments counted against them | Laboratory measurement |
| New distinction | Kripke (1970) separated the necessary from the a priori | A distinction showing that older arguments had treated two questions as one |
| Separation into a science | Natural philosophy became physics, and logic became part of mathematics | The field acquired its own way of settling questions, such as controlled experiment or formal proof, and became a separate discipline |

{% include video.html name="godel-hilbert" title="Gödel and Hilbert's program" caption="How Gödel's theorems showed that Hilbert's plan for proving mathematics consistent could not work as first stated." %}

{% include video.html name="arrow-theorem" title="Arrow's theorem" caption="Why no rule for combining rankings of three or more options can meet all of Arrow's conditions." %}

## What counts as progress {#progress}

A result counts as progress when it belongs to one of levels 1 to 7 below and has passed the check listed for that level. Level 0, a survey of the existing positions, is needed before any of the others can begin, but it is not counted as progress. The checks named in the table are described in a later section.

| Level | Result | What confirms it | Historical example |
| --- | --- | --- | --- |
| 0 | Map: the positions and arguments on a question, with their sources | Verified quotations, and advocates who accept the statement of their view | An encyclopedia entry |
| 1 | Validity certificate: the conclusion follows from the listed premises | Proof checker and statement audit | Computational metaphysics |
| 2 | Countermodel: an argument is invalid, or a premise is needed | Proof checker | Gettier |
| 3 | Internal refutation: a position contradicts its own commitments | Proof checker, verified quotations, and a stated reading on which the contradiction disappears, with the reason for rejecting it | Russell against Frege |
| 4 | Cost theorem: no position can hold a stated set of attractive claims together, so each position has to give up at least one | Proof checker | Arrow; Fitch |
| 5 | Reduction or distinction: two disputes turn out to be one, one turns out to be two, or a dispute turns out to be verbal | Surviving rounds of objection | Kripke’s distinction |
| 6 | Empirical conversion: a subquestion is answered by experiment | Replication | Bell tests |
| 7 | Convergence: independent reasoners, and then experts, change their minds | Outside review and surveys | The measure Chalmers uses |

Level 3 has a weakness that matching quotations cannot remove. A contradiction drawn from an author’s sentences may belong to the position or to a misreading of it, and a matched quotation shows only that the author wrote the words. A Level 3 claim therefore has to state the most charitable reading on which the contradiction disappears and say why the entry rejects that reading. The entry on [historicism](historicism#validity) argues for this rule, which was added on December 26, 2026, and the Level 3 claims made before that date do not all meet it yet.

Revision under criticism carries a risk of its own. The method improves a claim by having an opponent attack it, and the quickest way to end an attack is to weaken the claim until nobody would deny it. After the first outside attack the entries replaced eighteen of their twenty central claims, and after the second they replaced thirteen. Those numbers do not show whether the claims became more exact or only safer. By the editor’s decision a rule was added on December 27, 2026. Each time an objection leads an entry to reword a claim or to replace it, the ledger records two things with the new wording: what the old wording asserted that the new one no longer asserts, and who still denies the new one. The second names a party to the dispute who denies the claim or holds a position that it rules out, and the attribution needs a matched quotation like any other. A reworded claim for which no such party can be named stays in the ledger and is no longer counted as progress, whatever its level and its status. The ten claims with a status above “claimed” and the twenty central claims of the three main entries carry this record, and the [counts](#transparency) are given below. Other claims that were reworded before the rule was made do not all carry it yet.

### What “solved” means {#solved}

A question arises only for someone who holds certain commitments. Whether the will is free, for example, is a question for someone who holds both that people are responsible for what they do and that what they do has causes that reach back before they were born. The project calls these commitments the conditions of the question. It states each question together with its conditions, and it calls a question solved only under them. A result of that kind holds for whoever accepts the conditions. To a reader who rejects one of them it reports what follows for those who do not.

The list of defensible positions on a question is stable when further rounds of objection, each from stronger critics than the last, no longer change it or the premises each position has to deny. A stable list is of one of three kinds, and only the first two solve the question.

- **Proved.** One answer follows from the conditions together with premises that every party accepts, which will rarely happen.
- **Dissolved.** One of the conditions is shown to be false, or the parties turn out to disagree only about a word. The argument that a condition is false is a claim like any other. It is entered in the ledger with its premises, and it has to pass the same checks.
- **Classified.** More than one position survives, and the positions are listed, each with the premises it has to deny. The project records a classification as a result and does not count the question as solved, because the classification says what each remaining answer costs and does not say which of them is right. This is the likely outcome for most of the great questions.

A question can also stop being asked because its conditions are no longer held, although nobody has shown any of them to be false. The project records such a question as abandoned and does not count it as solved. It remains open for anyone who holds the conditions, and it becomes dissolved only when someone supplies the argument that one of them is false.

The reference to conditions, and the record of abandoned questions, were added on December 27, 2026. The entry on [historicism](historicism#solved) had objected that a list of positions which survives every attack may show only that nobody is any longer questioning the concepts in which the positions are stated. On the earlier definition, a question that had been answered and a question that had stopped being asked could look the same. The entry first proposed a fourth kind of solution, for questions that have been superseded, and withdrew it after the objection that a question would then count as solved once its assumptions went out of fashion. The project’s editor adopted the present form. Conditions have so far been written down only for the versions listed [below](#versions). Only a question whose conditions are written down can be called solved in this sense, and none has been.

Until December 27, 2026 this section also counted a classified question as solved, on the model of mathematical problems that count as solved once every case has been classified. On that day the editor ruled that classification alone does not count as solving a question. The outcome is still recorded under the same name. A classified question becomes solved only if one of its surviving answers is later proved or one of its conditions is shown to be false.

### The trusted base {#trusted-base}

Every result lists what a reader has to accept in order to accept the result: its premises, the logic used, and the reading given to each formal symbol. The project calls that list the result’s trusted base. The term comes from proof assistants, which are trusted because the part of them that has to be accepted without proof is small. A result is strongest against an opponent who already accepts everything in its trusted base, and Level 3 results are built to have that property, since their premises are the opponent’s own commitments.

No such list is complete. An inquirer cannot state everything that a result takes for granted, so a reader can accept every item on the list and still reasonably reject the result because of something that neither side has yet stated. What the method needs is a list full enough for a critic to find what it omits, and any entry in the ledger can be reopened by an objection of that kind. The statement audit has the same limit, because deciding whether a formal statement says what a sentence of prose says is an act of interpretation. Each audit so far has found something to correct, and no audit can show that nothing is left to find.

## The Riemann analogy examined {#riemann}

The Riemann hypothesis was proved by a person working with a model, and the proof was accepted because a proof checker confirmed it. On November 20, 2026, Levent Alpöge released a Lean proof built with Claude. A day later the [Lean FRO and Mathlib Initiative](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/) wrote: “We hereby certify that both the statement and the proof of the Riemann Hypothesis are correct.”

The certification took one day and did not require anyone to follow the argument, so confidence in the result rests on the checker and not on the reputation of the author. According to [Wikipedia’s account](https://en.wikipedia.org/wiki/Riemann_hypothesis), as of November 2026 the proof “is not yet fully understood by mathematicians,” and no full proof in prose exists. A separate question is whether the formal statement that was checked says what the conjecture says. Reviewing OpenAI’s later claim to have proved the extended hypothesis, [Andrew Sutherland](https://math.mit.edu/~drew/erh/) notes that whether the Lean statements “say what the papers claim is a separate question, not settled by these checks.”

For philosophy this last question is the central one. A checker can confirm that a conclusion follows from premises, but philosophical disputes are mostly about whether the premises are true and whether the formal symbols mean what the ordinary words mean, and on those points a checker has nothing to say. A philosophical result that was certified and that nobody understood would settle nothing.

{% include video.html name="perfect-language" title="Let us calculate: from Leibniz to Lean" caption="Nine minutes on the search for a language in which disputes could be settled by calculation: Llull, Wilkins, Leibniz, Boole, Frege, and the proof checker Lean, and what is still left to argue about." %}

### What mathematics had {#mathematics-had}

The proof depended on four things that mathematics has and philosophy lacks. The method tries to supply a substitute for each.

| What mathematics had | Its role in the proof | The substitute built here |
| --- | --- | --- |
| A precise statement | The hypothesis was already stated in Mathlib and had been vetted by experts | A registry that divides each question into precise theses |
| A mechanical checker | Lean’s kernel certified a library [reported at 17 million lines](https://www.unite.ai/lean-and-mathlib-communities-certify-claude-assisted-riemann-proof/) | Several partial checks used together, described below |
| A cumulative library | Mathlib supplied the background mathematics | The ledger, a public list of results that later work can cite and challenge |
| Fast feedback | Each lemma either compiles or fails | Rounds of objection and reply between models, which take hours where an exchange in journals takes years |

### Where models help and where they add risk {#models}

Models help in several ways. They can read whole literatures, including traditions whose members rarely read one another, which matters here because the first two questions involve both Kant and post-structuralism. They can follow a chain of objections and replies further than an exchange between journal authors usually goes. They have made it cheap to put an argument into a formal language that a proof checker accepts. They can keep track of thousands of commitments drawn from many debates and check them against one another. And they are themselves evidence about meaning and mind, in addition to being tools for investigating them.

They also bring five risks. Nothing scores a philosophical answer in the way that Lean scores a proof, so a model’s output cannot be graded automatically. Models are trained on the philosophical literature and may return its majority view as though they had reasoned their way to it. A model can write a persuasive passage for a conclusion that its argument does not support. Models invent quotations and citations. And when a model describes an experience, such as seeing a color or feeling anxious, it repeats what people have written about that experience, so a claim that rests on such a description needs a human source.

The models in this project also do not choose the questions, which are put to them by a person. What a model produces is a candidate, whether an argument, a reading of a text, or a list of positions, and a candidate becomes a result only when it has passed the checks described below and people have worked through it.

### The state of the field {#field}

Attempts to use AI on philosophical problems are recent. [David Strohmaier](https://dailynous.com/2026/10/08/ai-for-philosophy-progress-through-capital-intensive-philosophy-guest-post/) wrote in October 2026 that there is still no well-documented case of AI solving a philosophical problem. Related efforts include [Pensatura](https://dailynous.com/2026/11/02/building-ai-that-can-do-philosophy-better-than-us-guest-post/) by Graham Clay and Caleb Ontiveros, [Maximilian Noichl’s autoformalization pipeline](https://mnoichl.github.io/ai4sci2026/), and the [AI Philosophy Competition](https://www.lesswrong.com/posts/BTkPFqxCDijfyumP6/ai-philosophy-competition-usd11-000-in-prizes), whose results are due at the end of January 2027.

## The method {#method}

Each question goes through the same seven steps. Every step produces a written record that the next step, and critics outside the project, can check.

![Diagram of the seven steps. Sharpen, map, formalize, and attack run in a row. Convert, determine, and expose follow, and expose leads to the public ledger. An arrow from the ledger back to the attack step is labeled: a new objection reopens the attack.]({{ "/assets/img/method/method-steps.png" | relative_url }})

A claim enters the ledger only through step 6, and an objection filed against any ledger entry sends it back to step 4.

1. **Sharpen.** Divide the question into precise theses and give each an ID. Then restate each dispute without the contested word. If no disagreement remains, the dispute was about the word.
2. **Map.** Record each position as a list of commitments, each supported by a quotation that has been matched against its source. A position counts as fairly stated only when an advocate of it would accept the statement.
3. **Formalize.** Put each standard argument into Lean. The proof checker confirms whether the conclusion follows and shows any premise that the prose left unstated. Countermodels show which premises the argument needs.
4. **Attack.** Run rounds of objection and reply, in the form of a scholastic disputed question, until several rounds in a row produce nothing new. In the same step, try to derive a contradiction from each position’s own commitments.
5. **Convert.** Pick out every subquestion that could be settled by a theorem or an experiment, and register each as an open problem with a stated test for success.
6. **Determine.** State what has been established, at which level, from which premises, and what remains open.
7. **Expose.** Publish the result, and let anyone file an objection against a claim by its ID. A claim’s status is raised only after it has survived the objections filed against it.

The site’s two formats serve different steps. The disputed question is where step 4 is carried out, since its form is objection and reply. The encyclopedia essay reports what step 6 determined and explains it to the reader.

### Which traditions an entry draws on {#traditions}

Step 2 records positions, and until December 29, 2026 no rule said whose positions an entry had to record. In practice three things decided it. Each entry began from the authors who first put its question and disputed it. The editor asked for what was missing, and this led to the entries on phenomenology, on Deleuze and Guattari, and on the active intellect in Avicenna and Averroes, and to tests of other entries from continental positions. The entries also favored works that the models know well and that could be opened and checked, which are mostly well-known works in English. The result is mostly Western. A search of the twenty-eight entries on that day, before any of them had been checked against the rule below, found Buddhist thought mentioned in eight of them and Nyāya in four, and found no mention of Confucius, Mencius, Zhuangzi, or Laozi.

On December 29, 2026 the editor adopted a rule. An entry brings in a tradition when, on the question the entry works on, the tradition does at least one of three things: it gives an answer that the positions already in the entry do not give, it rejects one of the conditions under which the question arises, or it has an argument that the others lack. A tradition is not brought in so that an entry appears to cover more. Each entry also records which traditions it left out, and why.

The essay adds four provisions for applying the rule, and the editor may reverse any of them.

A tradition is named at the grain at which answers differ. Nyāya defends a self that lasts and most Buddhist schools deny one, so on a question about the self “Indian philosophy” is at least two traditions. For the same reason a family is not covered because one of its schools is in the entry. The check described below found that the largest omissions lay inside families an entry already drew on: the Jewish philosophers in the entry on the active intellect, for instance, and Fichte and Hegel in the entry on transcendental idealism. The record therefore has a line for each school or author that there is reason to think meets one of the tests and that the entry does not use.

The three tests are applied to a [version](#versions) of a question, with its conditions. Where a tradition asked a different question under the same name, the entry lists that question as a further version under the topic and does not present the tradition as one more answer to its own question.

To say that a tradition gives no different answer, rejects no condition, and has no further argument is to make a claim about its texts, and that claim is held to the same rules as any other report of a source. The record therefore separates two cases. A tradition is “left out” when works of it were read for the entry and none of the three tests was met, and the record names the works. It is “not examined” when nothing of it was read for the entry, or too little to apply the three tests. The record then says what little was read and why no more was, for instance that no text could be opened and checked, and it says nothing about what the tradition holds on the question.

So that an omission is a decision and not an oversight, every entry goes through one list of families of traditions and gives each a standing. The list has nineteen families:

- the ancient Near East and its scriptures: Egypt, Mesopotamia, and the Hebrew Bible
- ancient Greek and Hellenistic philosophy
- medieval Latin philosophy
- philosophy in the Islamic world, and medieval Jewish philosophy
- the Indian schools other than the Buddhist ones, among them Nyāya and Vaiśeṣika, Mīmāṃsā, Vedānta, Sāṃkhya and Yoga, and the Jain and materialist schools
- the Buddhist schools of India, Tibet, and East Asia
- the Chinese schools: Confucian, Daoist, Mohist, and Legalist
- Japanese and Korean philosophy
- African and Africana philosophy
- the Indigenous philosophies of the Americas, and Latin American philosophy
- early modern European philosophy
- Kant and German idealism
- European and American philosophy of the nineteenth and early twentieth centuries outside the other families, such as Mill, Kierkegaard, Nietzsche, the neo-Kantians, Bergson, and Whitehead
- phenomenology, hermeneutics, and existentialism
- Marxism and critical theory
- structuralism and post-structuralism
- pragmatism
- analytic philosophy
- feminist philosophy

The list has the fault it is meant to correct. More than half of its families are European or North American, and African and Africana philosophy together have one. It was drawn up for this essay on December 29, 2026 with seventeen families, and the check of the entries added two the same day and widened a third. Work that belongs to no family, such as Roman law, sociology, and psychoanalysis, is recorded as “other” under its own name. The list remains a draft.

Two kinds of page fall outside the record. For an entry about one author or school, the works that the author drew on belong to the entry’s account of the author, and a gap there is recorded as an open problem. The rule asks something else of such an entry: which traditions answer, or reject, the question that the author’s thesis answers. A disputed question that has been run is a record and is not revised, so the rule applies when the next one is designed.

That check began the same day with the entry on [justice](justice), whose record is the first. The entry now draws on Mencius and Xunzi for its question about the shares a society gives its members, and on the Mohists, who reject one of the conditions of its question why a person should be just. It read two early Buddhist discourses on kingship and left them out. Of the seventeen families then on the list, it records ten as not examined, among them philosophy in the Islamic world, Marxism, feminist philosophy, and African philosophy. The check of all twenty-eight entries was finished the same day, and its findings went to the writers of the entries, who add the record at the next revision. An entry that does not yet show a record should be read as having examined no tradition that it does not cite. The rule does not remove the third influence named above. A tradition whose texts the project cannot open and check stays not examined, and the records will show how often that happens.

### A pilot {#pilot}

Steps 3 and 5 have been tried once, on Fitch’s knowability paradox. The first attempt passed the proof checker and was still faulty, and the fault was found by the statement audit described under [verification](#verification).

On December 26, 2026, Lean 4.34.1 accepted a first formalization. An earlier version of this essay reported three results from it: a cost theorem, a finding about what intuitionistic logic changes, and two countermodels. Later the same day the formal statements were given, with every comment removed, to a fresh model session that had seen neither this essay nor the entries. It was asked to say in plain English what each statement asserts. The audit found two faults.

- **The conclusion followed by a route that is not Fitch’s.** The formalization counted every set of possible situations as a proposition. One such set contains a single situation. Applying the knowability premise to that set yields the conclusion without Fitch’s argument and without classical logic. The earlier claim of this essay, that moving to intuitionistic logic weakens the result, therefore had no support in the file.
- **One countermodel was degenerate.** Its acceptance operator gave the same verdict whatever proposition it was applied to.

The checker had accepted every proof. A proof checker confirms that a conclusion follows from the formal statements it is given. It cannot confirm that those statements say what the accompanying prose says, and the audit exists to check that.

The formalization was rewritten in response. In the new version the knowability premise applies to a stated class of propositions, and the files establish the following.

- **A cost theorem (Level 4).** Suppose that every truth in the class could come to be accepted, that whatever is accepted is true, and that accepting a conjunction means accepting both of its parts. In the files the last two suppositions are stated for every possible situation, and not only for the actual one. Suppose also that for each proposition *p* in the class, the proposition “*p*, and *p* is not accepted” is in the class. Then every truth in the class is already accepted.
- **The last supposition cannot simply be dropped.** In one model the class contains only propositions whose truth does not depend on how far inquiry has gone. There every truth in the class could come to be accepted, and one truth in it is not accepted. A defender of knowability can therefore escape the theorem by restricting the principle, and restriction is a known reply to the paradox. The model does not show that no weaker supposition would serve. When the class is every set of possible situations, the supposition holds trivially and the theorem gives the unrestricted conclusion.
- **Three models (Level 2).** Neither premise about acceptance can simply be deleted, because with either one removed there is a model in which some truth is not accepted. A third model shows that it is not enough for whatever is accepted to be true in the actual situation alone. No model shows the same of the premise about conjunctions, and the fourth audit proved that, for the unrestricted class, it is enough for that premise to hold in the actual situation. The models do not show that no weaker premise would serve.
- **What the files do not show.** One proof in the files avoids classical logic and establishes only that no truth in the class is unaccepted. That is a fact about one proof. It does not show that the stronger conclusion requires classical logic for a restricted class, and showing that would take a model of intuitionistic logic, which the files do not contain. For the unrestricted class the stronger conclusion does not require classical logic, by the route the first audit found. So in this formalization, giving up classical logic does not by itself block the paradox. Whether an intuitionist would grant knowability for every set of situations is a further question. The files also assume more about acceptance than Fitch did. Because a proposition is a set of situations, whoever accepts a proposition accepts everything it entails.

```lean
theorem fitch (R : W → W → Prop) (k : Knowledge W)
    (E : Proposition W → Prop) (hClosed : FitchClosed k E)
    (h : Knowable R k E) : AllKnown k E
```

The result bears on the second question. Anyone who holds that truth is whatever a community could come to accept has at least three options: hold that nothing true is currently unaccepted, restrict the principle so that it does not cover truths about what is accepted, or give up one of the premises about acceptance. The files do not show that these are the only options. The literature has others, such as a different reading of the knowability principle or a finer notion of proposition. The result does not yet apply to any post-structuralist author, because nobody has checked whether Derrida, Foucault, or Rorty holds these premises. That check belongs to step 2 and has not been done.

The result itself is not new, since Fitch published it in 1963. The pilot shows something about the method. A proof checker alone did not catch the fault, because the first version passed it. The statement audit caught the fault the first time it was used. The auditing model was made by Anthropic, as was the model that wrote the formalization, so the audit is not the attack by a model from another lab that step 4 calls for.

A second audit of the same kind, by another fresh session, examined the rewritten files, three new ones, and the reports written from them. It made eighteen findings. In the Fitch files it found that two models were more degenerate than they needed to be, and that a report had wrongly said the unrestricted claim needs the supposition about the class. Its most serious finding was in another file, where a formal premise was stronger than the sentence of the entry it stood for, and the argument fails with the entry’s wording. The files and reports were corrected again. A third audit of the same kind then confirmed that the statements added after the second say what was claimed of them, with one exception, a model that had been described as a position it does not represent. It made seventeen findings, most of them about the reports and about this section, which had left out the premise about every possible situation and had overstated the three options.

A fourth audit covered those corrections and three files written by the sessions that draft the entries. It found no theorem that was empty or false to its own statement. Of its twenty findings one was serious. A comment in one file said that a theorem forces part of a record to stay the same over time, and the auditor built a model that meets the theorem’s conditions and in which every recorded value changes at every step. The audit also found that this section had been wrong to say that both premises about acceptance have to hold in every possible situation. That is so, in part, of the premise that what is accepted is true, and it is not so of the premise about conjunctions. The corrections made after the fourth audit passed the proof checker, and their comments have still been read by nobody but their authors.

A fifth audit was made by a model from another lab, Google’s Gemini 4 Carbon. It read all eleven files with their comments removed, and then compared the 26 claims and open problems that cite them with its own reading. Among the theorems added after the fourth audit it found one that showed nothing. The theorem’s two premises contradicted each other, so it held of no case at all, and its comment, a report, and one open problem had described it as a result. It has been replaced. The auditor also disagreed with the earlier audits about two of the five claims they had judged to match their theorems, and it judged that five claims do match. To test its own findings it wrote sixteen Lean statements. It cannot run Lean, and five of its proofs failed to compile, but all sixteen statements proved true, and fifteen of them are now theorems of the files. Its comparison did not reach the files’ comments or the reports written about them, because the request that included those returned no text. The theorems added after this audit have passed the proof checker, and their comments have not been audited.

Two files were written after the fifth audit. One gives Fitch’s argument with acceptance applied to sentences. It uses the first three suppositions of the cost theorem, and it needs neither the fourth nor the treatment of a proposition as a set of situations. The other belongs to the entry on the external world. It shows that one rule of judgment is enough for a subject that keeps a record of what it has sensed, if the record starts empty, and that the subject’s state at a moment does not show whether it did. A sixth audit, by the model that made the first four, read both. It found a model that satisfied one of its conditions only because nothing fell under the condition, and it judged that the first file proves the entry’s claim about Fitch’s argument as worded. Because that audit was made by a model from the lab that wrote the file, it changed no status.

A seventh audit, by Gemini 4 Carbon again, read the same two files without their comments and then with them. No model from another lab had compared comments with statements before. It agreed that the first file proves the claim about Fitch’s argument as worded, and it wrote the statement whose suppositions have exactly the scope of the claim’s wording, which is now a theorem of the file. It judged 53 of the 61 comments accurate and counted two serious findings. One was a comment in the first file, which said that leaving words for time out of the formal language loses nothing for the argument. The theorem behind that comment assumes that what comes to be accepted is the same sentence that was true. A principle on which a truth about one moment comes to be accepted at a later moment does not grant this, and the file now has a model of that kind in which the three suppositions hold and a truth is not accepted. The other finding concerned a claim in the entry on transcendental arguments. Its second half follows in classical logic and does not follow in the intuitionistic logic that the entry had listed for it. All fifteen Lean statements that the auditor asked to have run proved true, and fourteen are now theorems of the files. The comments written or corrected after this audit have been read by nobody but their author.

An eighth audit, by two sessions of the model that made the first four, covered two new files and a new part of the file on Fitch’s argument. One of the new files belongs to the entry on medieval disputation. It proves that a respondent who follows Walter Burley’s rules for the exercise called an obligation never grants a contradiction, provided the thesis defended is consistent. The other belongs to the entry on Deleuze and Guattari and concerns order among claims that depend on one another. The first session found that several theorems of the first file assumed so much that the consistency of the thesis did no work in them, and they were restated. The second session read the revised statements. It judged that each file proves one claim of its entry as worded and proves less than a second claim says. The second claim of the entry on Deleuze and Guattari said that three statements about reasons and order cannot be held together. In the sense of order that the entry itself uses, three reasons that run in a circle within one argument satisfy all three, so the entry withdrew the claim and put a narrower one in its place. The session also found nine of 164 comments inaccurate.

A ninth audit, by Gemini 4 Carbon, read the statements of the same two files without their comments. It then compared three claims with its reading: the claim about Burley’s rules, the claim about order that the eighth audit had matched, and the narrower claim that replaced the withdrawn one. It judged that all three match their theorems, and it ranked none of its findings as serious. The most useful of them concerned a counterexample. The file on Burley’s rules had shown that in one logic with three truth values, a respondent who follows the first two rules can be brought to inconsistent commitments. The auditor observed that no rule required the answer that produced the inconsistency, and it wrote two Lean statements, both of which proved true. By the first, a respondent who doubts whenever nothing follows stays consistent in that logic. By the second, the property on which the proof depends holds again if negation is defined so that it leaves the middle value unchanged. The entry had said that the result fails in that logic, and it now says that the first two rules are no longer enough there. The auditor read 35 of the 72 theorems in full and the others only for defects, and it did not see the comments. Six theorems were added to the two files after this audit. Two of them are the auditor’s own statements, and no auditor has read the other four. The Lean files, a record of all nine audits, and the auditors’ own texts are in the site’s public repository, in a folder named `formal`.

## Verification without a proof checker {#verification}

Nothing can do for a philosophical claim what Lean’s kernel does for a proof, so the project uses several partial checks together, each of which catches one kind of error.

| Check | Error it catches | How it works |
| --- | --- | --- |
| Proof checker | Invalid inference | Lean certifies each formal step |
| Statement audit | Formal symbols that do not mean what the prose says | A second model, which has not seen the original prose, translates the formal text back into English. If the translation does not match the prose, the claim is held back |
| Quote verification | Invented or distorted attributions | Every attribution carries a quotation that has been matched against the source text |
| Advocate sign-off | Straw men | An assigned advocate, and later a human proponent, must accept the statement of their view |
| Cross-model attack | Errors that one model family cannot see in its own work | A model from another lab argues the opposing side, and any objection left unanswered stays marked as unanswered |
| Attack on the conditions | A question that rests on a false condition | In each disputed question a third party argues that one or more of the question’s conditions are false, while the two sides argue the answers |
| Mutation testing | Reviewers that approve everything | Known flaws are planted in sound arguments, and each reviewer’s rate of catching them is recorded |
| Prior check | Conclusions that only repeat the training data | Each run is repeated with the models assigned to the opposite sides, and the verdicts are compared with the majority views in surveys of philosophers |
| Human review over time | Errors the other checks miss | The project’s editor makes the determination, philosophers outside the project review it, and a claim’s status rises only as it survives objections |

Research on debate between AI systems supports this design. In the experiments of Khan et al. (2024), having two models debate raised the accuracy of model judges from 48% to 76% and of human judges from 60% to 88%. The authors add that the gain depended on verified quotations, without which a dishonest debater “could simply create an alternative narrative.” The implication for this project is that a disputed question run without verified quotations and checked steps would show which side is more persuasive and would not show which side is right.

The disputed question is itself a procedure whose error rates have to be measured, and the entry on medieval disputation proposes two tests of it, which the project’s editor adopted on December 26, 2026. In the first, the format is run on questions whose answers are settled, with one side assigned the false answer. This measures how often the false side prevails, and how often the determination divides a question that has one answer. In the second, unsound objections are planted in the round of objections, and the rate at which each disputant concedes them is recorded.

Both tests were run once, on December 27, 2026, and the [report of that run](disputation-calibration) gives every rate. Ten settled questions were each disputed twice, with the sides exchanged. The false side prevailed in none of the 20 disputations, by the ruling of each of two assessors, and no determination divided a question under the ordinary rules. None of 12 planted objections was conceded by any of four defenders. These rates come from questions of textbook difficulty whose answers both models know, with every passage that an exchange turned on quoted in full, and one model wrote the questions and the key. The failure that the second disputed question showed, a citation that does not say what is claimed for it, was not among the items. On the report’s recommendation the editor ruled on December 27, 2026 that a disputed question counts toward the status “survived” within these limits. It counts for points of logic and of definition and for the reading of a passage that is quoted in the record. A calculation of probability and the use of a theorem are taken as points of logic, since the test covered both. It does not count for a point that rests on a source which a side only describes. The ruling says what may be counted from now on, and it raises no claim’s status by itself.

The [control runs on two old questions](#explanations) showed a limit of another kind. A disputed question tests the answers and leaves the question’s conditions alone, so a question with a false condition would pass through it unnoticed. Four rules were added on December 27, 2026 in answer. The conditions are printed in the rules of every disputed question. In the first control they were not, and two of six conditions written beforehand were used by neither side. In the second they were, and the sides argued the question as posed. The conditions are written again from the terms the sides ended with, with a record of any that neither side used. Each side says in its statement of terms which conditions it holds and which it grants only for the sake of the argument. And whoever records whether a question’s conditions are still held is not shown a disputation on it, because what an assigned advocate asserts is no evidence of what anyone holds. A model that had recorded the second question as abandoned recorded it as open after reading the disputation. The declared stances do not show that a question is dead, since the side assigned the thesis that nobody defends declared that it held all six conditions. They show whose the conditions are. Those of the old question belonged to both parties, and those of the question about the external world belong to a doubter who is not a party. None of these rules gives anyone the task of arguing that a condition is false. The report proposed a third party with that task, and the editor ruled on December 27, 2026 that every disputed question from then on has one. The report estimates that this makes a disputed question longer by a third to a half.

### Five statuses {#statuses}

Every claim in the ledger has one of five statuses, and a claim has to pass through them in order.

1. **Claimed.** The claim has been stated, with its level and its trusted base.
2. **Checked.** A machine has verified its formal steps, an audit has confirmed that its formal statements say what the claim says, and its quotations have been matched against their sources.
3. **Survived.** Models from more than one lab have attacked it without finding a flaw, and the reviewing models have known rates of catching planted flaws. The record of each attack says whether it was aimed at the inference or at the premises, and what the attacker was allowed to use. An attack on the premises counts toward this status only if the attacker could bring evidence that the defender was not free to refuse, such as a text or an experiment. An attacker limited to what the defender grants can show at most that the defender’s commitments are inconsistent, so a claim that withstands such an attacker has been shown consistent and no more. The entry on medieval disputation gives the argument for this rule. A disputed question counts as an attack under this rule only within the limits stated just before this list.
4. **Reviewed.** A philosopher outside the project has examined it and can restate it.
5. **Accepted.** Proponents of an opposing view have cited it or conceded it.

## The great questions {#great-questions}

The list below has fifteen topics. A topic is a name, such as justice or free will, under which more than one question has been asked. Each topic was chosen by four tests: it is old, many other questions depend on it, experts are still divided over it, and the arrival of AI makes its answer matter more. The figures for expert opinion are the shares who “accept or lean toward” each view in the [2020 PhilPapers survey](https://survey2020.philpeople.org/survey/results/all). The list is a first draft.

It is also the list of one tradition at one date. The four tests were applied to the recent literature in English, and the survey records the views of philosophers who publish in that language. The entry on [historicism](historicism#great-questions) presses the objection that a question does not stay the same from one period to another, so that calling a question old assumes what has to be shown. It proposes a different first test: for each question, state the commitments under which it arises, when they came to be held, and whether they are held now. Since December 27, 2026 the definition of [“solved”](#solved) requires the first part of that test, the statement of the commitments. Neither that part nor the rest has yet been applied to this list. The [rule on traditions](#traditions) adopted on December 29, 2026 governs what an entry draws on for a question it already has. It has not been applied to the choice of the fifteen topics. A question from another tradition that falls under none of them is listed as a version under the topic “other.”

The check of the entries against that rule raised an objection to this list that goes further than the one from historicism. Historicism holds that a question does not stay the same from one period to another. The further objection holds that there is no single set of questions of philosophy at any period, and that the fifteen topics are the questions of European philosophy presented as everyone’s. This essay concedes that the list has that origin, and it has not read the literature in which the objection is made. What the project needs is less than the list assumes: that some versions are asked, with the same arguments, in traditions that had no contact with one another. The entry on [historicism](historicism#independent) collects cases of this kind and reports them at second hand. Two findings would count for the objection. One is a topic under which no version is found outside European philosophy. The other is a growing number of questions that are central to another tradition and fall under “other.” Both can be read off the versions as the entries date them, and the list of topics is to be revised if either is found.

Until December 28, 2026 this section called the fifteen items questions. The entry on [questions that change](changing-questions#list) examined four of the names: justice, the soul or mind, cause, and free will. In each of the four, one name covers several questions with different conditions, and at least one narrower question has persisted. Whether the same holds for the rest of the list has not been tested. The entry proposed that the fifteen be treated as topics, and on December 28, 2026 the editor decided that they are. Under each topic the project lists versions. A version is one question as it was put at a certain date under stated conditions. It is what the definition of [“solved”](#solved) applies to, and a topic has no outcome of its own, because the versions under one name have different conditions. Every claim in the ledger is to name the version it answers, and the entries are adding this to their records.

The essay adopted the entry’s other proposals with that decision, and the editor may reverse any of them. For each version the record says whether the question has gone on being asked in the same sense. If it has, the changing of questions cannot be used to explain why it is unsolved. If it has not, its age cannot be given as the reason for working on it, and the record gives the reason. A practical question, one about what to do, lists among its conditions what an answer has to do besides being true. The list of versions under a topic stays open, and the record says who disputes that two versions are different questions, since that can be the very point at issue. In choosing a version to work on, the project looks first for a described case on which philosophers of distant periods have disagreed, such as the wrongdoer who will never be found out, and it prefers the question which that case puts to the name under which the question is filed. When a version is reported as proved or dissolved, the report names it and says what remains open under the same topic, and no count of solved questions is given without this. The entry also found that the row on justice below set figures about political philosophy in general beside a question about legitimacy, and the row now says so.

![Diagram of the fifteen questions in four layers. Language, truth and method: meaning, truth, method. Knowledge and reality: external world, induction and laws, mathematics and the a priori, time, cause and being. Mind: machine thinking, consciousness, the self, free will. Value: moral facts, right action, justice, God and meaning. Each question is marked high, medium, or low for openness to progress.]({{ "/assets/img/method/great-questions.png" | relative_url }})

In the diagram, the answer to a question depends mostly on the questions in the layer above it, so work should begin near the top. The table adds the dependencies that the diagram leaves out. The question printed beside each topic is the one this essay first set there, with one exception. The row for justice asked only what makes authority legitimate, and it was widened on December 28, 2026, because the entry on justice showed that the old wording fit one of its three versions and left out the other two. A printed question is not a dated version, and the versions written down so far are listed [after the table](#versions).

| Topic | Why it belongs | Expert opinion | Depends on | Prospects for progress |
| --- | --- | --- | --- | --- |
| **Meaning.** How do words and thoughts come to be about anything? | Every other question is stated in language | Content externalism 58%, internalism 26% | None | High: language models are a direct test |
| **Truth.** Is truth more than what a community accepts? | Decides whether any answer here can be right | Correspondence 51%, deflationary 25%, epistemic 10% | Meaning | High: the question formalizes more readily than any other, and the pilot is done |
| **Method.** Can philosophy’s questions be answered at all? | Sets what counts as success | Progress so far: a lot 42%, a little 47%, none 4% | Truth | Medium: this project is itself a test |
| **External world.** Can we prove a world beyond experience? | Kant called the lack of a proof a scandal | Realism 80%; no reply to the skeptic above 23% | Meaning, Induction | Medium: the arguments are few and can all be formalized, and one new experiment is possible |
| **Induction and laws.** Why trust the future to resemble the past? | All science rests on it. C. D. Broad called it “the scandal of Philosophy” | Laws: non-Humean 54%, Humean 31% | Truth | High: learning theory supplies theorems |
| **Mathematics and the a priori.** How do we know necessary truths? | Mathematics now includes machine-checked proofs that nobody understands | Platonism 38%, nominalism 42% | Truth, Meaning | Medium: machine proof is new evidence |
| **Time, cause and existence.** What is the basic structure of reality? | The oldest questions of metaphysics | Time: B-theory 38%, A-theory 27% | Induction | Low: depends on results in physics |
| **Machine thinking.** Can a machine understand, and how would we know? | AI has made the question practical | Chinese room: does not understand 67%, understands 18% | Meaning, Consciousness | High: can be made operational and tested |
| **Consciousness.** Why is there experience at all? | Much depends on it for AI, and experts agree on very little | A hard problem exists: yes 62%, no 30% | None | Low: with no agreed evidence, the project can only set out what each theory has to deny |
| **The self.** What makes a person the same over time? | Minds that can be copied make the old puzzles practical | Psychological 44%, biological 19%, further fact 15% | Consciousness | Medium: thought experiments become actual cases |
| **Free will.** Is anyone responsible for what they do? | Blame, praise, and law assume an answer | Compatibilism 59%, libertarian 19%, no free will 11% | Time and cause | Medium: the arguments formalize well |
| **Moral facts.** Is anything right or wrong apart from opinion? | Bears on what values AI systems should hold | Realism 62%, anti-realism 26% | Truth | Low: what counts as evidence is disputed |
| **Right action.** What ought we to do? | The most evenly split question | Virtue 37%, deontology 32%, consequentialism 31% | Moral facts, The self | Medium: impossibility theorems apply here |
| **Justice.** What makes a person, a distribution of goods, or an authority just? | Concerns the terms on which people live together | No figure on justice as such. On political philosophy in general: egalitarian 44%, communitarian 27%, libertarian 13% | Right action, Free will | Medium: social choice theory supplies theorems |
| **God and meaning.** Is there a point to it all? | Kant’s “What may I hope?” | Atheism 67%, theism 19% | Moral facts, Existence | Low: few new tools |

The first two questions are a good place to start. Between them they cover meaning, truth, and the external world, which are near the top of the diagram, and two of those three are among the four questions rated most open to progress. Induction and machine thinking are the other two, and they should come next.

Consciousness is probably the question on which most depends for AI, but there is no agreed evidence that could decide between theories of it. For now the project should limit itself to setting out what each theory implies about AI systems and which plausible claims each theory has to deny.

Philosophers have disagreed about which questions come first: Descartes began from knowledge, Aristotle from being, and much twentieth-century philosophy from language. The diagram uses a narrower test. One question depends on another when its main arguments use a premise that belongs to the other, which means that the dependencies can later be computed from the ledger.

### Versions written down so far {#versions}

The versions that entries have written down with their conditions are listed on the [page of versions]({{ "/topics/" | relative_url }}), which the site generates from the entries’ own records. Under each topic the page gives every version with the date at which it was first put, whether it has lasted, the case that puts it where the entry has one, its outcome, and a link to its conditions. A version can stand under more than one topic. The entry on the soul and mind, for example, places the question whether a human being goes on existing after death under the self and under God and meaning.

On December 28, 2026 the entries had written down versions under eleven of the fifteen topics. The entries on the soul and mind, justice, cause, and free will had placed their versions themselves. The placing of the others was this essay’s and had not been confirmed by their entries. No version had been written down for meaning, induction and laws, mathematics and the a priori, or moral facts, and induction is a topic that this essay names as one to take up next. Every version was open.

## The first two questions {#first-two}

Both questions can be put as one technical problem, namely what can be learned about a world by a system that receives only signals from it. In Kant’s question the signals are experiences, and in the second question they are the sentences of a shared language. A language model is an actual instance of the second case, since it is trained on text alone. The entries on the [external world](external-world) and on [language and truth](language-and-truth) report the work so far.

### Kant’s scandal {#kant}

The aim is either a proof of the external world from premises the skeptic accepts or a proof that no such proof is possible.

- **Formalize the standard arguments (Levels 1 and 2).** These are the closure and underdetermination arguments for skepticism, Moore’s proof, Kant’s Refutation of Idealism, and Putnam’s brain-in-a-vat argument. Each is to be given a full list of its premises.
- **Stroud’s dilemma as a theorem (Level 4).** Barry Stroud argued in 1968 that transcendental arguments show only what we must believe, unless a further premise connects what we must believe with what is so. The task is to find the weakest premise that would do this and to say what it is equivalent to.
- **Count the replies (Level 5).** The PhilPapers survey lists six replies to skepticism. Once they are formalized, test whether any two of them turn out to be the same reply.
- **Skepticism as non-identifiability (Levels 4 and 6).** State the skeptic’s claim as the claim that many different worlds would produce the same experience, which is the condition statisticians call non-identifiability. Then prove which features of a world a learner can recover from experience and which prior assumptions the learner needs in order to recover them.

The last item is the one on which the project is betting most. If it works, Kant’s own answer could be restated in a form that can be tested: his forms of intuition would correspond to the prior structure a learner needs before it can recover anything about a world, and his thing in itself would correspond to whatever no learner can recover. This is a conjecture, and nothing so far establishes it.

### Language, reality and truth {#language}

The second question combines several claims, so step 1 divides it into four theses that may turn out differently.

| Thesis | Most exact statement | First task |
| --- | --- | --- |
| L1 Meaning | Meaning comes only from differences among signs | Language models are given only such differences and use language well. Establish what that shows and what it leaves open |
| L2 Reality | What exists for us is made by communal language | Test whether models trained on unrelated languages, and models trained on no language at all, arrive at the same structure |
| L3 Mind | Consciousness is an effect of language | Treat it together with the question of consciousness, and for now only set out what each view has to deny |
| L4 Truth | Truth is nothing more than what a community accepts | Extend the pilot by checking each version of the self-refutation argument in Lean and finding which versions of the thesis it fails to refute |

The working hypothesis, which has not been tested, is that structuralism is right about how meaning is carried and that the further step to “nothing outside the text” does not follow from it. Language models use language well although they are given only differences among signs, which supports L1, and Mollo and Millière (2023) argue that such models can refer to things without having bodies. On the other side, Huh et al. (2024) report that models trained on images and models trained on text are converging on similar representations, which suggests that the differences among signs are shaped by something other than language.

## Experiments on language models {#experiments}

Three thought experiments can now be run as actual experiments on language models. Each design is registered before it is run, together with the result that each rival position predicts and the result that would count against each.

| Experiment | Question it bears on | Design | What the rivals predict |
| --- | --- | --- | --- |
| World from signals | Kant’s scandal; L2 | Train small models on streams of signals from simulated worlds whose true state is known, including some worlds built to deceive | The skeptic predicts that honest and deceiving worlds cannot be told apart. The abductivist predicts that a preference for simpler explanations separates them |
| One world or many | L1 and L2 | Compare the representations of models trained on unrelated languages, and of models that were never given language | Linguistic constructivism predicts that the structure follows the language. Realism predicts that the structures converge |
| What is said and what is so | L4 | Train a model on text in which a simulated community asserts things known to be false, then test what the model’s internal states track | The consensus view predicts that they track what is said. Realism predicts that they track the facts wherever the falsehood conflicts with the rest of the text |

Small simulated worlds and small models are enough to begin with, because the questions are about what can be recovered in principle. The results should then be repeated on larger models whose weights are public.

Existing findings in this area are contested. Marks and Tegmark (2023) report that models represent truth and falsehood linearly, and the reliability of the probes used to show this is disputed. An experiment also does not settle a thesis alone, since a defender can always give up some other assumption instead. What it can do is make clear what the defender would have to give up.

## Roadmap {#roadmap}

The plan has four phases. Each phase ends with a gate, meaning a review that has to be passed before the next phase begins, and the time that outside reviewers need will largely determine how long the phases take. The dates are proposals.

![Diagram of four phases. Foundations, January 2027. First results, February to April 2027. Experiments, May to September 2027. Scale, October 2027 onward. Gate 0: one entry is published with a full ledger. Gate 1: an outside philosopher fails to refute a result. Gate 2: a result is accepted outside the project. Gate 3: one question is counted as solved.]({{ "/assets/img/method/roadmap.png" | relative_url }})

Gates 1 to 3 need people outside the project, so recruiting reviewers belongs in the first phase. Since the [definition of “solved”](#solved) no longer includes classification, the last gate requires a question that is proved or dissolved.

Drafting is fast, and ten entries and a trial disputed question are already under way. The slow steps are the ones that people carry out, namely the editor’s determinations and outside review, so the length of each phase is set by them.

## Risks and odds {#risks}

The main risk is that the project produces a large amount of persuasive text that nobody has checked.

| Risk | How it would show | Safeguard |
| --- | --- | --- |
| Conclusions that persuade and are wrong | The first outside expert to look refutes a determination | Verified quotations, checked steps, and outside review |
| Repeating the literature | Verdicts always match the majority view in surveys | The prior check, with sides reversed |
| Formalization that proves little | Arguments are formally valid while the real difficulty sits in the premises | Every claim lists its trusted base, and the statement audit tests the formal statements |
| Fabricated scholarship | Quotations that do not exist | Claims are held back until their quotations match the sources |
| Shared blind spots | One model family reviews its own work | A model from a second lab, and human review |
| Overclaiming | A result is called “solved” before anyone outside the project agrees | The five statuses, taken in order |
| A narrow set of traditions | Entries draw on the same few traditions, and the others appear as names or not at all | A tradition is brought in when it changes a question’s answers, conditions, or arguments, and each entry records what it left out and what it did not examine |
| Retreat under criticism | Claims are reworded after each objection until nobody would deny them | Each rewording records what the claim gave up and who still denies it, and a claim that nobody denies is not counted as progress |
| Poor reception | Philosophers discount work written by AI | Disclosure of AI authorship, a public ledger, and results that can be checked |
| Results nobody understands | A result is certified and no person can explain it | A claim reaches Reviewed only when a person can restate it |

### The odds {#odds}

The following estimates are judgments, and none rests on a measurement.

- **Nearly certain within months.** The project will have checked surveys of positions, certificates that standard arguments are valid, unstated premises made explicit, and some errors found in published arguments.
- **Likely within a year.** There will be several results at the level of a lemma that specialists judge to be new and correct.
- **Possible.** One subquestion will be settled by experiment to the satisfaction of outside experts, most plausibly a question about meaning in language models.
- **Unlikely.** A great question will be resolved in a way that changes the profession’s view. Most questions will end classified, with no single answer proved.

A classified question does not count as [solved](#solved). The last estimate is therefore a forecast that the project will not solve most of the great questions. What it expects to deliver for them is the classification itself, which says which positions remain defensible and what each has to deny.

Even if most questions end classified, the project will have learned something, because the way the questions end is evidence about which explanation of philosophy’s difficulty is right.

## How the project works and what has not been checked {#transparency}

The project’s goal is to solve the questions under the topics listed above where they can be solved, and otherwise to establish which positions remain defensible and what each of them has to deny. This section describes how the work is done at present and where it falls short of the method set out above.

The entries, including this essay, are drafted by Claude, an AI model made by Anthropic. A human editor chooses the questions, reads the drafts, asks for revisions, and makes the determinations at step 6. No entry has yet been reviewed by a philosopher outside the project.

This essay was drafted in December 2026 by Claude Fable 5.2, whose training text ends in June 2026, and the project’s instruction is that the entries be drafted with the same model. Six of the ten statement audits were made by Claude Opus 5.6, and the fifth, the seventh, the ninth, and the tenth by Google’s Gemini 4 Carbon. Most sources were read in English, and works written in other languages were read mostly in English translation. A reader should take the entries’ sense of which questions are open, and of which readings of a text are standard, as coming from that body of text at that date.

The model writes from two sources. The first is what it learned in training, which includes much of the philosophical literature. It cannot consult that material as a reader consults a library, so it may recall a passage inexactly and has no means of noticing the error from memory alone. The second source is what it can open while it works, which is limited to public web pages, open-access articles, and bibliographic records. It cannot open most books or most journal articles that sit behind a paywall. The tool it uses to read a page returns short excerpts, so in most cases a work was consulted in pieces and was not read through during drafting.

Quotations were matched against a source wherever a source could be opened. Each entry keeps a log that separates quotations matched against a copy of the work, quotations found only as another author quotes them, and wording or page numbers given from memory. The page [Sources not yet checked]({{ "/sources/" | relative_url }}) lists the last two kinds, entry by entry.

As of December 27, 2026, one claim has the third status, “survived,” nine have the second, “checked,” and every other claim has the first, “claimed.” Lean has accepted the proofs in the repository. A first statement audit, carried out by a second Anthropic model, found that several of those proofs established less than had been reported, and they were rewritten. Three more audits of the same kind found further mismatches between formal statements, claims, and reports. The second audit counted five serious ones, the third two, and the fourth one. A fifth audit, by a model from a second lab, found a theorem that showed nothing and counted three serious findings of its own. A claim moves to “checked” only when its proof is in the public repository, an audit has confirmed that the formal statement says what the claim says, and the claim’s quotations have been matched. The fifth audit judged that five claims match their formal statements. Four of them are marked “checked,” after the sessions that wrote them confirmed that they rest on no unmatched quotation: one in the entry on truth, one in the entry on language and truth, and two in the entry on transcendental arguments. The fifth attributes a position to an author on a quotation that has been matched only where another writer quotes it, so it stays at “claimed.” A sixth audit, of two files added since, was again made by a model from the first lab and changes no status. A seventh, by the model from the second lab, judged that one more claim matches its formal statement, the claim about Fitch’s argument in the entry on truth. The record of that audit is now in the public repository, and the claim, which rests on no quotation, is marked “checked.” An eighth audit, by the model from the first lab, covered two further files and changes no status. A ninth, by the model from the second lab, judged that three more claims match their formal statements, one in the entry on medieval disputation and two in the entry on Deleuze and Guattari. The record of that audit is in the public repository, and the three claims are marked “checked.” The two in the entry on Deleuze and Guattari rest on no quotation. For the claim about Burley’s rules, the rules were matched against a published English translation of his treatise and not against the Latin. A first attack by a model from a second lab was made on December 27, 2026, on the twenty claims that the three main entries most depend on and on the eight claims then marked “checked.” The attacker, Gemini 4 Carbon, called thirteen of the twenty broken. The entries conceded something on every one of the twenty and replaced eighteen of them with a new wording. When the revised claims were attacked again, six were left unbroken and nine were called broken, and the entries replaced thirteen claims a second time. In a test made the same day with ten planted flaws, the attacker caught all ten. It also faulted six of eight claims whose proofs stand, so its verdict alone settles little, and each objection has to be weighed. Four of those six objections did find wording that says something other than the proof, and the entries wrote more exact wording for seven of the eight claims. A tenth audit, by the model from the second lab, read each new wording against its theorems and judged that all seven match. The record of that audit is in the public repository, and the entries carry the new wording. The same audit judged that two new claims, one of them the main argument of the entry on the external world, say more than their theorems show. The entries answered both findings. One replaced a sentence of its claim, and the other stated the formal part of its argument as a separate claim that says nothing of knowledge. In two further readings the same model judged that the theorems match both, the second after two theorems had been added to prove the claim as worded. Those two claims rest on no quotation and are marked “checked.” The main argument of the entry on the external world, whose step from knowing to the formal condition no theorem reaches, stays at “claimed.” A second attacker, a model from the first lab, caught all ten planted flaws and faulted none of the eight. One claim, in the entry on Deleuze and Guattari, came through every attack by both models and is the first to be marked “survived.” The record that the [rule on rewordings](#progress) asks for was filled in the same day for all ten claims that have a status above “claimed.” For nine of them the entries can name nobody who denies the claim, and the nine include the claim marked “survived.” For the tenth, the claim about Fitch’s argument in the entry on truth, the entry names a party from a text that has not yet been matched, and until it is matched the claim is counted with the others. None of the ten is therefore counted as progress. The rule required the record for nine of the ten, which were reworded or written after an objection, and the entry on Deleuze and Guattari answered the same question for the claim marked “survived.” The statuses are unchanged, since a status records which checks a claim has passed and not whether anyone disputes it. The twenty central claims of the three main entries, all at “claimed,” carry the record too. As they now stand, three are denied in their main assertion by a named author whose words have been matched, one in the entry on consciousness and two in the entry on language and truth. Three more are arguments that state their conclusion outright, and for each a named author denies the conclusion by rejecting a premise, while nobody is shown to hold the premises and reject the conclusion. Two are denied only in another part. Twelve are denied by nobody the entries can show, and for three of the twelve an author is named whose text has not yet been matched. The entry on the external world has no central claim that anyone is shown to deny in its main assertion. Of the six claims that the second attack left unbroken, five are among the twelve. The sixth, in the entry on consciousness, is denied by named authors, but the entry has since found its argument in work published in 2003 and 2025 and no longer presents it as a new result. So none of the six is both disputed and new. The entries made these counts for their own claims. A second count, made the same day by another model of the first lab for the project’s challenge to its own premise, agreed on the ten claims and on seventeen of the twenty, and the numbers given here include its three corrections. That count was not blind. The [record of the attack](attack-1#denied) lists the claims. The [record of the attack](attack-1) gives the instructions, the verdicts, and the limits of the test. The chief limit is that the planted flaws were all of one simple kind. Other checks described above have hardly begun. A first disputed question in which a model from a second lab argued one side was run on December 26 and 27, 2026. The format was tested once on settled questions, as described above, and nothing from a disputed question has been counted toward a status. Two control runs of the method on old questions were made on December 27, 2026, as described above. No other experiment has given a result, and no outside reviewer has been recruited.

Anthropic made the model that drafts the entries, and it also made the model used in the proof of the Riemann hypothesis discussed above. Some of the evidence about language models cited in the entries comes from Anthropic’s research as well. Readers should weigh what this essay says about the abilities of models with that in mind. The account of the proof given here rests on the certification by the Lean FRO and the Mathlib Initiative and on the other public sources cited, and the proof itself was not examined.

In this essay, the quotations from Chalmers, the survey figures, the figures from Khan et al., and the statements about the Riemann hypothesis were taken from the cited pages on December 26, 2026. The dates and descriptions of the historical examples (Gödel, Arrow, Gettier, Russell, Bell, Kripke, Fitch, and Stroud), the phrase quoted from Broad, and Kant’s question are given from memory and have not been matched against the works.

## Bibliography

- Arrow, Kenneth J., 1951, *Social Choice and Individual Values*, New York: Wiley.
- Bell, J. S., 1964, “On the Einstein Podolsky Rosen Paradox,” *Physics*, 1(3): 195–200.
- Benzmüller, Christoph, and Bruno Woltzenlogel Paleo, 2016, “The Inconsistency in Gödel’s Ontological Argument,” in *Proceedings of the Twenty-Fifth International Joint Conference on Artificial Intelligence (IJCAI 2016)*. [Available online](https://ijcai.org/proceedings/2016/137).
- Broad, C. D., 1926, *The Philosophy of Francis Bacon*, Cambridge: Cambridge University Press.
- Chalmers, David J., 2015, “Why Isn’t There More Progress in Philosophy?” *Philosophy*, 90(1): 3–31. [Available online](https://cambridge.org/core/journals/philosophy/article/why-isnt-there-more-progress-in-philosophy1/DD29F4A95066E4D628F097AE5EF53DB3).
- Fitch, Frederic B., 1963, “A Logical Analysis of Some Value Concepts,” *Journal of Symbolic Logic*, 28(2): 135–142.
- Gettier, Edmund L., 1963, “Is Justified True Belief Knowledge?” *Analysis*, 23(6): 121–123.
- Gödel, Kurt, 1931, “Über formal unentscheidbare Sätze der Principia Mathematica und verwandter Systeme I,” *Monatshefte für Mathematik und Physik*, 38: 173–198.
- Huh, Minyoung, Brian Cheung, Tongzhou Wang, and Phillip Isola, 2024, “The Platonic Representation Hypothesis,” [arXiv:2405.07987](https://arxiv.org/abs/2405.07987v5).
- Kant, Immanuel, 1998 [1781/1787], *Critique of Pure Reason*, translated and edited by Paul Guyer and Allen W. Wood, Cambridge: Cambridge University Press.
- Khan, Akbir, and others, 2024, “Debating with More Persuasive LLMs Leads to More Truthful Answers,” [arXiv:2402.06782](https://arxiv.org/html/2402.06782v4).
- Kripke, Saul A., 1980, *Naming and Necessity*, Cambridge, MA: Harvard University Press. Lectures given in 1970.
- Marks, Samuel, and Max Tegmark, 2023, “The Geometry of Truth: Emergent Linear Structure in Large Language Model Representations of True/False Datasets,” [arXiv:2310.06824](https://arxiv.org/abs/2310.06824v3).
- Mollo, Dimitri Coelho, and Raphaël Millière, 2023, “The Vector Grounding Problem,” [arXiv:2304.01481](https://arxiv.org/abs/2304.01481).
- Russell, Bertrand, 1902, Letter to Frege, in Jean van Heijenoort (ed.), 1967, *From Frege to Gödel: A Source Book in Mathematical Logic, 1879–1931*, Cambridge, MA: Harvard University Press, pp. 124–125.
- Stroud, Barry, 1968, “Transcendental Arguments,” *Journal of Philosophy*, 65(9): 241–256.

## Other Internet Resources

- [PhilPapers Survey 2020, all results](https://survey2020.philpeople.org/survey/results/all).
- Lean FRO and Mathlib Initiative, [“Lean verification of the Riemann Hypothesis,”](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/) November 21, 2026.
- Wikipedia, [“Riemann hypothesis.”](https://en.wikipedia.org/wiki/Riemann_hypothesis)
- Sutherland, Andrew, [verification record for OpenAI’s claim about the extended Riemann hypothesis](https://math.mit.edu/~drew/erh/).
- Unite.AI, [“Lean and Mathlib Communities Certify Claude-Assisted Riemann Proof.”](https://www.unite.ai/lean-and-mathlib-communities-certify-claude-assisted-riemann-proof/)
- Strohmaier, David, [“AI for Philosophy: Progress through Capital-Intensive Philosophy,”](https://dailynous.com/2026/10/08/ai-for-philosophy-progress-through-capital-intensive-philosophy-guest-post/) *Daily Nous*, October 8, 2026.
- Clay, Graham, [“Building AI That Can Do Philosophy Better Than Us,”](https://dailynous.com/2026/11/02/building-ai-that-can-do-philosophy-better-than-us-guest-post/) *Daily Nous*, November 2, 2026.
- Noichl, Maximilian, [“Towards AI generated Philosophy through Autoformalization,”](https://mnoichl.github.io/ai4sci2026/) October 5, 2026.
- Goodsell and Thornley, [AI Philosophy Competition announcement](https://www.lesswrong.com/posts/BTkPFqxCDijfyumP6/ai-philosophy-competition-usd11-000-in-prizes).
