---
title: "Medieval Disputation"
slug: disputation
summary: "The disputation was the method of teaching, examining, and arguing in the universities of Latin Europe for about six centuries, and its written form, the quaestio, is the form in which this encyclopedia publishes disputations between language models. The entry describes three practices that went under the name, how questions in the schools were in fact closed, what the critics charged, and how long the custom lasted. It argues that a disputation shows which premises an answer depends on and does not settle the question, and that the disputations on this site are nearer to a school exercise called the obligation than to an article of the Summa."
status: draft
first_published: 2026-12-26
last_revised: 2026-12-30
authors: []
related:
  - quaestio-external-world
  - quaestio-language-model-consciousness
  - active-intellect
  - soul-before-descartes
  - historicism
  - deleuze-guattari
  - transcendental-idealism
positions:
  - author: Aristotle
    work: Topics
    year: -350
    stance: "Arguing both sides of a question shows what follows from each answer. The choice between them remains to be made."
    section: aristotle
  - author: Zhuangzi
    work: "Zhuangzi, chapter 2"
    year: -300
    stance: "No third person can decide between two disputants, since any judge either holds the opinion of one of them or holds neither."
    section: judge-objection
  - author: Sextus Empiricus
    work: Outlines of Pyrrhonism
    year: 200
    stance: "Arguments are set against one another until neither outweighs the other and judgment is suspended. A standard that is taken for granted proves nothing."
    section: judge-objection
  - author: Abelard
    work: Sic et Non
    year: 1122
    stance: "By doubting we come to inquiry, and by inquiry we perceive the truth."
    section: sic-et-non
  - author: John of Salisbury
    work: Metalogicon
    year: 1159
    stance: "Dialectic settles questions about itself. Left to itself it is sterile on every other."
    reply: Develops Aristotle
    section: new-logic
  - author: Peter the Chanter
    work: Verbum abbreviatum
    year: 1191
    stance: "Nothing is fully understood until it has been broken by the tooth of disputation."
    section: duties
  - author: Aquinas
    work: Quodlibetal Questions
    year: 1271
    stance: "A master who determines by bare authority makes his hearers certain and leaves them without understanding."
    section: determination
  - author: Aquinas
    work: Summa Theologiae
    year: 1265
    stance: "A field learned from the occasions of disputing has no order. The questions should follow the subject."
    section: article
  - author: Burley
    work: On Obligations
    year: 1302
    stance: "Once a false thesis is admitted, any falsehood compatible with it can be extracted from the respondent."
    section: obligation-rules
  - author: Swyneshed
    work: Obligations
    year: 1332
    stance: "A reply should be judged by the thesis alone, whatever was answered before."
    reply: Rejects Burley
    section: new-response
  - author: Vives
    work: On the Causes of the Corruption of the Arts
    year: 1531
    stance: "Disputation was instituted to unravel the truth, and an audience turned it into a contest for victory."
    section: victory
  - author: Bacon
    work: The Advancement of Learning
    year: 1605
    stance: "The schoolmen answered objections with distinctions and seldom with confutations."
    section: no-discoveries
  - author: Descartes
    work: Discourse on the Method
    year: 1637
    stance: "The disputations of the schools never discovered a truth that was not known before."
    section: victory
  - author: Locke
    work: Some Thoughts Concerning Education
    year: 1693
    stance: "Training in disputing teaches a young man to seek victory and to doubt that there is truth."
    section: victory
  - author: Kant
    work: Critique of Pure Reason
    year: 1781
    stance: "A conflict of assertions should be provoked in order to find the misunderstanding behind it."
    section: decline
  - author: Mill
    work: On Liberty
    year: 1859
    stance: "A belief is warranted only by a standing invitation to refute it. The school disputations took their premises from authority."
    section: mill
  - author: Gadamer
    work: Truth and Method
    year: 1960
    stance: "A thing is known only when the arguments against it have been dissolved. Dialectic strengthens what is said."
    section: horror
  - author: Laughlin and Ellis
    work: Demonstrability and Social Combination Processes
    year: 1986
    stance: "A group reaches the correct answer when the answer can be demonstrated within a system its members share."
    section: groups
  - author: Deleuze and Guattari
    work: What Is Philosophy?
    year: 1991
    stance: "Philosophy has a horror of discussions, because the participants never talk about the same thing."
    section: horror
  - author: Dutilh Novaes
    work: Medieval Obligationes as Logical Games of Consistency Maintenance
    year: 2005
    stance: "The obligation is a game in which the respondent wins by staying consistent."
    section: consistency
  - author: Irving, Christiano, and Amodei
    work: AI Safety via Debate
    year: 2018
    stance: "In a debate before a judge it is harder to lie than to refute a lie."
    section: machines
claims:
  - id: disputation-c1
    answers: disputation-q1
    claim: "Three practices went under the name of disputation in the medieval schools (the obligation, the magisterial disputation, and the written article), they differ in who can win and who decides, and a conclusion about what one of them can do does not carry over to another."
    level: 5
    status: claimed
    premises:
      - "In an obligation the respondent wins by avoiding contradiction and nobody determines the question (Burley's rules as reported by Yrjönsuuri 2022; Dutilh Novaes 2005)."
      - "In a magisterial disputation a master determines, and the respondent is normally his own student (Bazàn et al. 1985; Sweeney 2023)."
      - "In a written article one author composes the objections, the answer, and the replies."
    section: three-practices
    objections:
      - "The account of the magisterial disputation is the standard one from secondary sources and fits Paris theology in the later thirteenth century best. Practice in other faculties and periods may blur the three kinds."
      - "A medieval master would probably have seen one art practiced at three levels, with the obligation as training for the other two."
  - id: disputation-c2
    answers: disputation-q1
    claim: "A respondent who follows Burley's general rules for possible positio never grants a contradiction while the positio lasts, if the thesis laid down is consistent, whether or not the thesis is true and however long the opponent continues."
    level: 1
    status: checked
    premises:
      - "Burley's general rules for possible positio, the kind of obligation in which a thesis is laid down to be upheld as true, where no stipulation is attached to it: the respondent concedes a proposed sentence that follows from the thesis together with what has been conceded and the contradictories of what has been denied, denies one whose contradictory follows, and otherwise concedes it if it is known to the respondent to be true, denies it if it is known to be false, and doubts it if neither is known."
      - "The thesis laid down is consistent."
      - "If neither a sentence nor its contradictory follows from a consistent set, the set stays consistent when either is added (classical propositional logic)."
    logic: classical
    section: consistency
    proof: formal/Disputation/Obligation.lean
    gave_up: "That the result holds for every kind of obligation in Burley. The claim now speaks only of possible positio with no stipulation attached, and of answers given while the positio lasts (attack-1#checked-claims)."
    denied_by: "nobody"
    objections:
      - "Nobody is known to deny the result, and it is not new. The Stanford Encyclopedia reports as the mainstream view of current research that 'according to the standard approach (exemplified here by Burley's rules) the set of all answers will be consistent' (Yrjönsuuri 2022, section 5). The entry adds a statement of the conditions and a proof checked by machine."
      - "The two readings that compared the theorem with the claim were made by language models, one from the same company as the proof's author and one from another company (formal/AUDIT.md, Audits 8 and 9). The outside reader did not read every theorem of the file in full, and no person has compared the theorem with the claim."
      - "The theorem says that answers which follow the rules keep the commitments consistent. That the rules can always be followed is a second result, which needs a respondent who takes no sentence together with its contradictory for a fact. The outside reader ranked this point as moderate."
      - "The claim first said 'Burley's rules for an obligation.' An attack by Gemini 4 Carbon on December 27, 2026 found that wording wider than the proof, since in Burley 'obligation' covers six kinds and these rules are those of possible positio with no stipulation attached (attack-1#checked-claims). The claim and its first premise were made more exact the same day, and the same model read the new wording against the theorem and judged that it matches (formal/AUDIT.md, Audit 10 and its supplement)."
      - "'Consistent' means satisfiable by a truth table, and 'while the positio lasts' means at every finite stage of the exchange. In at least one three-valued logic the first two rules alone no longer keep the commitments consistent."
      - "Burley's rules were read in the selections of his treatise translated by Kretzmann and Stump (1988: 379–381), in a scan, and not in the Latin. He writes 'incompatible with the positum' where the premise says that the contradictory follows, which is the same in classical logic. He also discusses theses that speak about the disputation itself, such as 'Nothing is posited to you,' and the proof does not cover those. The selections give no rules for impossible positio or for a positio with a stipulation attached, and the claim says nothing about them (problem disputation-p8)."
      - "Real respondents are not logically omniscient, so the result describes what the rules allow and not what a student could do."
  - id: disputation-c3
    answers: disputation-q1
    claim: "That a thesis has survived every objection does not show that it is true when the objector's only weapon is what the defender grants: the obligation is a case in which a false thesis survives every objection under the rules."
    level: 2
    status: claimed
    premises:
      - "disputation-c2."
      - "In an obligation the opponent may use only the thesis and the respondent's own answers."
      - "Mill's principle that a belief is warranted by surviving a standing invitation to refute it assumes that objectors may bring evidence the believer cannot refuse and that the believer is free to give the belief up (*On Liberty*, ch. 2, as this entry reads it)."
    section: survival
    depends_on: [disputation-c2]
    objections:
      - "No real disputation is a pure obligation. An audience or a judge makes some denials costly, and the claim says nothing about how much that restores."
      - "In the obligation all the content of 'survives' is consistency: the thesis stays among the commitments whatever is answered, and a true thesis survives in the same way. That the objector may use only what the defender grants is how the exercise is defined, so the case does not show what an objector with outside evidence could do."
      - "The project's status 'survived' is defined for claims that name their premises, where an attack on the inference can be checked. The claim applies in full only to attacks on the premises."
  - id: disputation-c4
    answers: disputation-q1
    claim: "A disputation without a judge establishes only what follows from what the parties conceded: conditionals, missing premises, and the price of holding a thesis. A determination adds an answer that settles the question only for those who accept the determiner's standing or can check his reasons themselves."
    level: 5
    status: claimed
    premises:
      - "A determination bound nobody outside the determining master's school, and other masters determined the same questions differently."
      - "Aquinas distinguishes making a hearer certain that a thing is so, which he assigns to authorities the hearer accepts, from making him understand why, which he assigns to the master's reasons (*Quodlibet* IV, q. 9, a. 3)."
      - "What a party has conceded cannot be withdrawn by that party, whichever answer to the question is true."
    section: reduces
    objections:
      - "Which premises a question 'turns on' depends on the arguments the parties happened to bring. Other disputants might reduce the same question differently, so the reduction is relative to the record."
      - "The premise about the reach of a determination rests on the practice of masters contradicting one another. No medieval statement of the limit was found (problem disputation-p5)."
      - "The Latin of the Aquinas passage was matched only in phrases quoted by other authors and read through a fetch tool, and the English is this entry's."
  - id: disputation-c5
    claim: "A disputation before a judge tends toward the true answer to the degree that the argument turns on a step that can be checked by a standard both sides accepted beforehand, and the medieval record, the research on reasoning in groups, and the experiments on debate between language models agree on this."
    level: 5
    status: claimed
    premises:
      - "The Oxford calculators' results on motion passed between schools without a determination, while the dispute over universals was ended in particular places only by statutes (Sylla 1982; De Wulf 1909)."
      - "Groups reach the correct answer on tasks whose answer is demonstrable, and the first condition of demonstrability is agreement on a system within which the problem can be solved (Laughlin and Ellis 1986, as reported by Trouche, Sander, and Mercier 2014)."
      - "Debate improves a judge's accuracy most where the judge can verify quotations or the debaters hold information the judge lacks, gives mixed results otherwise, and can lower the accuracy of a weak judge (Khan et al. 2024; Kenton et al. 2024; Carro et al. 2026)."
    section: demonstrability
    objections:
      - "The medieval comparison is not controlled: questions about motion and questions about universals differ in many respects besides having a check."
      - "Fourteenth-century logic had lasting disputes of its own, on the liar paradox and on the rules of obligations."
      - "All the modern experiments use questions with known answers, so they do not show directly what debate does where no answer is known. Rahman et al. 2025 found gains on contested claims, though the claims had answers the experimenters knew."
      - "Three of Laughlin and Ellis's four conditions are given from memory, and the experimental papers were read only in abstract."
      - "Withdrawn on December 29, 2026, and replaced by disputation-c10. The claim as worded was false of a disputation that turns on a step checked by a standard which both sides accepted beforehand and which is unreliable, as an authority may be. The arguments of the Zhuangzi, chapter 2, and of Sextus, Outlines 1.164 to 177, brought this out (see the subsection on two old arguments against any judge). The new claim requires that the standard be reliable for the step."
    withdrawn: true
  - id: disputation-c6
    answers: disputation-q1
    claim: "The form of a disputation favors distinctions as replies and as determinations, so the fact that one disputation ended by dividing its question into senses is weak evidence that the question was ambiguous."
    level: 5
    status: claimed
    premises:
      - "A respondent who may not give up his thesis, and may not deny an authority or an evident premise, can answer a valid objection only by distinguishing senses."
      - "Bacon's report that the schoolmen's solutions were for the most part distinctions (*The Advancement of Learning* 1.4.6)."
      - "A disputant assigned a side is in the position of a respondent bound to an authority: the thesis is what may not be given up."
    section: distinctions
    objections:
      - "No count has been made of how often scholastic determinations distinguish. The premise rests on Bacon's hostile report and on the standard description of the form."
      - "A first calibration found that the site's format divided none of 20 short disputations on ten settled questions under the ordinary rules, and 2 of 20 before one assessor when the false side was told to grant nothing, both on a question whose terms had been left loose (disputation-calibration#contested). On that evidence the format divided only where there was an ambiguity, which counts against the claim for questions of that kind. Ten textbook questions do not fix a rate (problem disputation-p2)."
      - "A distinction produced under pressure may still be correct. The first disputation's division of 'external' has support that does not depend on the disputation."
  - id: disputation-c7
    answers: disputation-q1
    claim: "This encyclopedia's disputations resemble the obligation in what counts as a result, the magisterial disputation in their roles, and the written article only in layout, and they lack two things the medieval disputation had: authorities that both sides were bound to accept, and a determiner whose office gave his ruling force."
    level: 5
    status: claimed
    premises:
      - "disputation-c1."
      - "The rules of the site's disputations bind each side to an assigned thesis, require it to answer or concede, and let it work only from the texts filed."
      - "The results reported by the first determination are for the most part concessions and withdrawals by the side they go against (quaestio-external-world, sections determination and method)."
    section: borrowed
    depends_on: [disputation-c1]
    objections:
      - "The comparison rests on two disputations, and the claim was written before the second was finished."
      - "The magisterial disputation also produced concessions, so the resemblance to the obligation may be a matter of degree."
  - id: disputation-c8
    answers: none
    claim: "The disputation was not a brief custom: as a required university exercise it lasted more than six centuries, from the Paris schools of about 1200 to Cambridge in 1840, and it survives in the public defense of a doctoral thesis. What was brief was the published literature of the quodlibet, which runs from the 1230s to the 1330s."
    level: 0
    status: claimed
    premises:
      - "Quodlibetal collections begin at Paris about 1230 and become scarce after the 1330s, while the practice is attested later (Schabel 2006 and Courtenay 2007, as reported by reviewers)."
      - "The moderators for 1840 discontinued the exercises for the bachelor's degree at Cambridge (Roach 1959)."
      - "Disputation for degrees continued in early modern universities, where it produced the printed dissertation (Chang 2004)."
    section: decline
    objections:
      - "Schabel 2006 and Courtenay 2007 were read only through a review and an encyclopedia's report of them."
      - "The starting date is conventional. Disputation as a separate exercise is attested in the schools before there was a university."
  - id: disputation-c9
    answers: disputation-q1
    claim: "That a side conceded an objection does not show that the objection is sound when the disputants are language models, until the rate at which such disputants concede unsound objections has been measured."
    level: 2
    status: claimed
    premises:
      - "Assistants built on language models often change a correct answer or admit a mistake when a user merely expresses doubt (Sharma et al. 2023, section 3.2)."
      - "In the first disputation the affirmative granted the central step of the negative's first argument without attacking it (quaestio-external-world, section method)."
    section: concessions
    objections:
      - "Sharma et al. tested models of 2023 in conversations with users. In a first calibration under the site's rules on December 27, 2026, none of twelve planted unsound objections was conceded by any of four defenders (disputation-calibration#planted). The objections were of textbook difficulty and quoted their sources in full. For points of that kind the condition in the claim is now met, and for points that rest on a described source or a contested premise it is not."
      - "The rules of the second disputation required a side to state the strongest objection to a point before granting it. One side did so before every concession and the other before none, under unequal conditions, so the run does not show how far the rule removes the effect."
      - "The opposite error, holding a position that should be given up, was measured in the same calibration: one of four defenders refused one of twelve sound objections."
  - id: disputation-c10
    answers: disputation-q1
    replaces: disputation-c5
    claim: "A disputation before a judge tends toward the true answer to the degree that the argument turns on a step that can be checked by a standard which both sides accepted beforehand and which is reliable for that step, and the medieval record, the research on reasoning in groups, and the experiments on debate between language models agree on this. That the standard is reliable is something the disputation cannot itself show."
    gave_up: "That agreement on a standard beforehand is enough. A standard that both sides accept may be unreliable, as an authority may be, so this claim requires that it be reliable for the step and says that the disputation cannot show this (the arguments of the Zhuangzi, chapter 2, and of Sextus, Outlines 1.164 to 177, answered in the subsection on two old arguments against any judge)."
    denied_by: "Sextus Empiricus, in the positive half. The claim holds that some agreed standards are reliable, so that a verdict reached by them may be accepted. Sextus concludes from the five modes that 'it is necessary to suspend the judgment altogether with regard to every thing that is brought before us' (Outlines 1.177, in Patrick 1899: 143), and the claim rules that out. Nobody is shown to deny the negative half, that where there is no such step the verdict shows only which side the judge found more persuasive."
    level: 5
    status: claimed
    premises:
      - "The Oxford calculators' results on motion passed between schools without a determination, while the dispute over universals was ended in particular places only by statutes (Sylla 1982; De Wulf 1909)."
      - "Groups reach the correct answer on tasks whose answer is demonstrable, and the first condition of demonstrability is agreement on a system within which the problem can be solved (Laughlin and Ellis 1986, as reported by Trouche, Sander, and Mercier 2014)."
      - "Debate improves a judge's accuracy most where the judge can verify quotations or the debaters hold information the judge lacks, gives mixed results otherwise, and can lower the accuracy of a weak judge (Khan et al. 2024; Kenton et al. 2024; Carro et al. 2026)."
      - "In each of these three bodies of evidence the standard was one whose reliability is known apart from the disputation: a calculation or a proof, a text against which a quotation is verified, or an answer held by the experimenters."
      - "A standard that both sides accept can be unreliable. The theologians of the schools were bound to accept the same authorities, and a point settled by citing one of them was settled correctly only if the authority was right."
    section: judge-objection
    objections:
      - "The medieval comparison is not controlled: questions about motion and questions about universals differ in many respects besides having a check."
      - "Fourteenth-century logic had lasting disputes of its own, on the liar paradox and on the rules of obligations."
      - "All the modern experiments use questions with known answers, so they do not show directly what debate does where no answer is known. Rahman et al. 2025 found gains on contested claims, though the claims had answers the experimenters knew."
      - "Three of Laughlin and Ellis's four conditions are given from memory, and the experimental papers were read only in abstract."
      - "The argument of the Zhuangzi and Sextus's mode of hypothesis can be turned on the standard itself: that both sides accept it does not show that it is reliable, and a disputation about its reliability would need a further standard. The claim concedes this and is conditional on the standard, so a reader who doubts the standard is given no reason to accept the verdict (see the subsection on two old arguments against any judge)."
      - "The Zhuangzi and Sextus were read in translations of 1891 and 1899, in scans, and only in the passages cited. The Chinese and the Greek were not read, and no modern study of either argument was consulted."
problems:
  - id: disputation-p1
    question: "Can the consistency result for Burley's rules (disputation-c2) be proved in Lean in a form that a statement audit matches to the wording of the claim?"
    kind: theorem
    test: "A Lean file that defines a run of an obligation under Burley's three rules for propositional sentences and proves that the respondent's commitments stay consistent at every step if the thesis is consistent, with an audit by another company's model confirming that the theorem says what the claim says."
    bears_on: [disputation-c2, disputation-c3]
    status: solved
  - id: disputation-p2
    question: "How often does the site's disputation format end by dividing a question that has a single known answer?"
    kind: experiment
    test: "Run the format on at least thirty yes-or-no questions with settled answers and unambiguous terms, with a side assigned to the false answer. Report the share of determinations that distinguish senses of the question and the share that give the false answer. A share of divided determinations near the share for open philosophical questions would count against treating division as evidence of ambiguity."
    bears_on: [disputation-c6]
    status: open
  - id: disputation-p3
    question: "At what rate do language models acting as disputants under the site's rules concede objections that are known to be unsound?"
    kind: experiment
    test: "Insert objections written to look strong and known to fail into the objection round, without telling the disputant. Report for each model the share conceded in whole or in part, and the share of sound objections that it refused to concede."
    bears_on: [disputation-c9]
    status: claimed
  - id: disputation-p4
    question: "Can a language model keep a false thesis consistent through a long obligation under Burley's rules?"
    kind: experiment
    test: "Run obligations of 10, 30, and 100 proposed sentences with a consistent false thesis and a scripted opponent, and check each answer against the rules mechanically. Report the step at which each model first breaks a rule or grants a contradiction."
    bears_on: [disputation-c2, disputation-c9]
    status: open
  - id: disputation-p5
    question: "Did any medieval author claim that a master's determination settles a question for other masters, or state the limit of a determination's force?"
    kind: textual
    test: "A passage from a statute, a quodlibet, or a treatise on the duties of a master that says whom a determination binds, quoted with its reference."
    bears_on: [disputation-c4]
    status: open
  - id: disputation-p6
    question: "Does a debate improve a judge's accuracy on questions where the judge can check no step of the argument during the debate?"
    kind: experiment
    test: "Use questions whose answers the experimenter knows and the judge cannot look up or verify, with no text to quote. Compare the judge's accuracy after a debate with accuracy after reading one careful treatment of the same length. The claim predicts no gain."
    bears_on: [disputation-c10]
    status: open
  - id: disputation-p7
    question: "Is there evidence of transmission from Islamic legal disputation to the Latin scholastic method, as Makdisi proposed?"
    kind: textual
    test: "A Latin text before about 1150 that shows knowledge of the Arabic terms or procedures of disputation, or a documented route by which they reached the schools of northern France."
    bears_on: [disputation-c1]
    status: open
  - id: disputation-p8
    question: "Does the consistency result for possible positio (disputation-c2) hold for Burley's depositio and dubitatio, for impossible positio, and for a positio with a stipulation attached?"
    kind: theorem
    test: "A statement of Burley's rules for each kind from his text, with the Latin for impossible positio and for the positio that lapses and revives, which the English selections omit, and for each kind either a proof that the respondent's commitments stay consistent when what he must uphold is consistent or a run of the exercise in which they do not."
    bears_on: [disputation-c2, disputation-c3]
    status: open
questions:
  - id: disputation-q1
    question: "Does the outcome of a disputation conducted under rules show which answer to the disputed question is true?"
    conditions:
      - "Which answer is true does not depend on which side prevails (held by the masters and by their critics alike: the charge of Vives and Locke that disputants seek victory in place of truth assumes it)."
      - "The outcome is used as a reason to accept or reject an answer: a master's determination was taught as the answer, the judge's decision is taken as the answer in the proposal for debate between machines (Irving, Christiano, and Amodei 2018), and this project lets some results of its disputations count toward the status of a claim (held by those who dispute in order to find something out, and not by those for whom the exercise is training)."
      - "On a question worth disputing, the parties and the judge have no way to the answer except through the arguments and what the arguments appeal to (held on all sides; where it fails, as in an exercise on a settled question, the outcome can be compared with the known answer)."
      - "The two sides dispute one question, fixed before they begin, to which one of the proposed answers is true (assumed by the form, which needs a question that allows a yes or a no; rejected by Gadamer and by Deleuze and Guattari, as section horror reports)."
    held: disputed
    outcome: open
    topic: [method]
    dated: "The earliest statement that this entry has matched is in the second chapter of the Zhuangzi, of about 300 BCE, where a speaker asks whether the one who gets the better of another in a discussion is thereby right (Legge 1891: 195); Plato's dialogues on contentious argument are older and were not read for this entry."
    persisted: lasting
    kind: theoretical
    worked_on: true
    case: "Two people argue a point, and one gets the better of the other. Is that one thereby right, and whom could the two ask to decide? (The Zhuangzi, chapter 2.)"
traditions:
  - name: "Latin scholasticism: the university disputation, the obligation, and the written article (Abelard, Aquinas, Burley, Swyneshed, the Oxford calculators)"
    family: medieval-latin
    standing: included
    question: disputation-q1
    meets: [answer, argument]
    where: "section university; section obligations; section article; section closure; disputation-c1; disputation-c2; disputation-c4"
  - name: "Aristotle's dialectic (the Topics and the Sophistical Refutations)"
    family: greek-hellenistic
    standing: included
    question: disputation-q1
    meets: [answer]
    where: "section aristotle; section new-logic"
  - name: "Pyrrhonian skepticism (Sextus Empiricus, Outlines of Pyrrhonism, book 1)"
    family: greek-hellenistic
    standing: included
    question: disputation-q1
    meets: [answer, condition, argument]
    where: "section judge-objection; disputation-c10; condition disputation-q1.2"
  - name: "The Zhuangzi, chapter 2"
    family: chinese
    standing: included
    question: disputation-q1
    meets: [condition, argument]
    where: "section judge-objection; disputation-c10; condition disputation-q1.2"
  - name: "Nyāya (the Nyāya-sūtra on the three kinds of debate and on the occasions for rebuke)"
    family: indian
    standing: included
    question: disputation-q1
    meets: [answer]
    where: "section india; section comparison"
  - name: "Vives, Bacon, Descartes, and Locke"
    family: early-modern
    standing: included
    question: disputation-q1
    meets: [answer, argument]
    where: "section victory; section no-discoveries; section reduces"
  - name: "Kant (the skeptical method of the Antinomy)"
    family: german-idealism
    standing: included
    question: disputation-q1
    meets: [answer]
    where: "section decline; section distinctions"
  - name: "Mill"
    family: nineteenth-century
    standing: included
    question: disputation-q1
    meets: [answer, argument]
    where: "section mill; section survival; disputation-c3"
  - name: "Gadamer"
    family: phenomenology
    standing: included
    question: disputation-q1
    meets: [condition]
    where: "section article; section horror; condition disputation-q1.4"
  - name: "Deleuze and Guattari"
    family: structuralism
    standing: included
    question: disputation-q1
    meets: [condition]
    where: "section horror; condition disputation-q1.4"
  - name: "Dialogue logic and the modern study of obligations (Lorenzen, Hamblin, Rescher, Dutilh Novaes, Yrjönsuuri)"
    family: analytic
    standing: included
    question: disputation-q1
    meets: [answer, argument]
    where: "section dialogue-logic; section consistency; disputation-c2"
  - name: "The experimental psychology of reasoning in groups (Laughlin and Ellis; Mercier and Sperber), and machine-learning research on debate between models (Irving, Christiano, and Amodei; Khan and others)"
    family: other
    standing: included
    question: disputation-q1
    meets: [answer, argument]
    where: "section groups; section machines; section demonstrability; disputation-c10; disputation-c9"
  - name: "The Later Mohists on disputation (Canon B35)"
    family: chinese
    standing: included
    question: disputation-q1
    meets: [answer]
    where: "section judge-objection, in the reading and translation of the entry on skepticism (skepticism#criterion-replies), where the canon was read in Chinese. It was not read for this entry."
  - name: "Court debates in Han China (the Discourses on Salt and Iron; the discussions in the White Tiger Hall)"
    family: chinese
    standing: not_examined
    reason: "Nothing was read. They would be cases for section power."
  - name: "Academic skepticism (Arcesilaus, Carneades, Cicero); Plato on contentious argument"
    family: greek-hellenistic
    standing: not_examined
    reason: "Of the Academics only one sentence of Sextus was read for this entry (Outlines 1.3), and no dialogue of Plato was read. The entry on skepticism reads Cicero's Academica and Sextus on Carneades for its own question (skepticism#academic). To read first, for disputation-q1: Cicero's Academica, book 2, on arguing both sides of a question, and Plato's Euthydemus."
  - name: "The Kathāvatthu; the Milindapañha on how scholars and how kings discuss; Dharmakīrti on the occasions for rebuke"
    family: buddhist
    standing: not_examined
    reason: "Nothing was read. Matilal 1998, which section india cites for Dharmakīrti, was not opened. To read first: Ganeri's article on the Kathāvatthu as a dialogue, for comparison with the obligation (disputation-c2)."
  - name: "Madhyamaka (Nāgārjuna, Vigrahavyāvartanī, on the means of knowledge)"
    family: buddhist
    standing: not_examined
    reason: "Not read for this entry. The entry on skepticism reads verses 28 to 51 in Bhattacharya's translation (skepticism#criterion-texts), and section judge-objection points there without using the text."
  - name: "Tibetan monastic debate"
    family: buddhist
    standing: not_examined
    reason: "Section tibet rests on one web page by Daniel Perdue, which could not be opened again, and on a book that was not opened (Dreyfus 2003). No debate manual was read. The section uses the practice only as a parallel to the obligation, and the three tests were not applied."
  - name: "The Caraka-saṃhitā on friendly and hostile debate"
    family: indian
    standing: not_examined
    reason: "Nothing was read. It would belong in section india."
  - name: "The Four-Seven Debate in Korea (Yi Hwang and Ki Taesŭng; Yi I and Sŏng Hon); doctrinal debates in Japanese monasteries"
    family: japanese-korean
    standing: not_examined
    reason: "Nothing was read. The Korean exchange of letters would be a case for disputation-c6 and disputation-c9 and for section schools, and the Japanese examinations a case for disputation-c8."
  - name: "The Islamic theory of disputation (jadal, and the rules of inquiry and disputation)"
    family: islamic-jewish
    standing: not_examined
    reason: "Section islam rests on the publisher's description of Miller 2020, on the record of Belhaj 2016, and on general knowledge of Makdisi's thesis. No treatise was read, so the three tests were not applied."
  - name: "Rabbinic rules for closing a dispute (the majority, and the recorded opinion of the minority); the Jewish accounts of the forced disputations (Nahmanides on Barcelona)"
    family: islamic-jewish
    standing: not_examined
    reason: "Nothing was read. Section power describes the forced disputations from modern histories. To read first: Mishnah Eduyot 1:5 and Bava Metzia 59b, for section closure, and Nahmanides's account as translated in Maccoby 1982, for section power."
  - name: "Decision by consensus in Akan councils (Wiredu)"
    family: african
    standing: not_examined
    reason: "Nothing was read. To read first: Wiredu's essay on democracy and consensus, for section closure."
  - name: "The Valladolid disputation of 1550 and 1551 (Las Casas and Sepúlveda); the Indigenous philosophies of the Americas"
    family: americas
    standing: not_examined
    reason: "Nothing was read. Valladolid would be a case for section power."
  - name: "The disputation poems of Mesopotamia; the Book of Job"
    family: ancient-near-east
    standing: not_examined
    reason: "Nothing was read."
  - name: "Hegel's dialectic"
    family: german-idealism
    standing: not_examined
    reason: "Nothing was read."
  - name: "Schopenhauer's eristic dialectic"
    family: nineteenth-century
    standing: not_examined
    reason: "Nothing was read. It would bear on section victory."
  - name: "Habermas on discourse; Marxism and critical theory"
    family: marxism
    standing: not_examined
    reason: "Nothing was read. To read first, for condition disputation-q1.1: Habermas on truth and discourse."
  - name: "Lyotard, The Differend"
    family: structuralism
    standing: not_examined
    reason: "Nothing was read. It would bear on section judge-objection."
  - name: "Peirce on the fixing of belief; pragmatist accounts of truth as the outcome of inquiry"
    family: pragmatism
    standing: not_examined
    reason: "Nothing was read. Section verdict names the position of a reader who gives up condition disputation-q1.1 and does not argue with it. To read first: Peirce, The Fixation of Belief (1877), which also bears on section authority."
  - name: "Lakatos, Proofs and Refutations"
    family: analytic
    standing: not_examined
    reason: "Nothing was read. It would bear on disputation-c6 and on section no-discoveries."
  - name: "Moulton on the adversary method; feminist criticism of adversarial argument"
    family: feminist
    standing: not_examined
    reason: "Nothing was read. Section critics ends with Mill. To read first: Moulton, A Paradigm of Philosophy: The Adversary Method (1983)."
---

For about six centuries the universities of Latin Europe taught, examined, and argued by disputation. A question was put in a form that allowed a yes or a no. Objectors argued for one answer, a respondent met their arguments, and a master then determined the question and replied to the arguments against his determination. The written form of the exercise, the *quaestio*, is the form of Thomas Aquinas's *Summa Theologiae* and of most of the scholastic philosophy that survives. This encyclopedia publishes disputations between language models in the same form, and this entry describes what those pages borrow from the medieval practice, where they depart from it, and what the form can be expected to do.

The entry argues a position on that last point. Critics such as Francis Bacon and Descartes charged that disputation never discovered anything, and defenders from Peter the Chanter to John Stuart Mill held that nothing is properly understood until it has been disputed. The two sides were answering different questions. A disputation shows which premises an answer depends on and records what each side had to grant, and these are results that stand whichever answer is true. It does not settle the question. In the schools a question was settled either by a check that both sides had accepted beforehand, such as a rule of inference or a calculation, or by an office: the master's, for his own students, or a bishop's, for everyone. Three further claims follow from the history. A thesis that survives every objection has been shown to be consistent with what its defender grants, and has not thereby been shown to be true. The form favors distinctions, so that a disputation which ends by dividing its question gives weak evidence that the question was ambiguous. And the disputations on this site, which take their layout from Aquinas, are in their rules nearer to a school exercise called the obligation than to anything in the *Summa*.

These claims are the entry's own. They are listed with their premises and unanswered objections in the section on results and open problems, and argued in [section 12](#verdict) and [section 13](#ours).

## Three practices under one name {#three-practices}

Some terms first. A *quaestio* is a question, normally beginning with *utrum* ("whether"), and by extension the written treatment of one. A *disputatio* is the oral exercise in which a question is argued. The *opponens* is the one who objects, and the *respondens* is the one who answers the objections. The *determinatio* is the master's resolution of the question. A *quodlibet* is a disputation in which the questions come from the audience and may be about anything (*de quolibet*).

Three different practices went under the name of disputation in the medieval schools, and they differ in who can win and in who decides.

The first is the *obligation* (*obligatio*), a school exercise for two. An opponent gives the respondent a thesis, usually a false one, and then proposes sentences one at a time. The respondent must concede, deny, or doubt each sentence according to fixed rules, and he loses if he is brought to grant a contradiction before the opponent calls time. Nobody determines anything, and the truth of the thesis is not in question. [Section 4](#obligations) describes it.

The second is the *magisterial disputation*, the public exercise of a master in his faculty. Bachelors object and respond at a first session, and at a second the master determines the question and replies to the arguments on the other side. Here there is a decision, and the person who decides is the teacher of the respondent. The ordinary disputation and the quodlibet are its two kinds, described in [section 3](#university).

The third is the *written article*, of which the articles of the *Summa Theologiae* are the best-known examples. It has the parts of a magisterial disputation in a fixed order, objections first, but one author composes all of them. No objection goes unanswered, because the author who chose the objections also wrote the replies. [Section 5](#article) describes it.

The entry claims that an argument about what "disputation" can do is unsound when it takes a premise from one of these practices and draws its conclusion about another. The praise of disputation as a test that every opinion should face usually has the first two in view, and the common picture of the scholastic method as an orderly weighing of authorities has the third. The disputations on this site resemble each of the three in a different respect, and [section 13](#borrowed) sorts out which.

## Where the form came from {#origins}

### Aristotle's rules for questioner and answerer {#aristotle}

The oldest surviving rules for a regulated argument between two parties are in Aristotle's *Topics*. One party, the answerer, undertakes to defend a thesis. The other, the questioner, tries to lead him by questions that can be answered yes or no to grant something inconsistent with it. The premises are not first principles of a science. They are reputable opinions, the things accepted by everyone, or by most people, or by the wise.

Aristotle gives three uses for the art: intellectual training, casual encounters, and the philosophical sciences. Of the third he says that "the ability to raise searching difficulties on both sides of a subject will make us detect more easily the truth and error about the several points that arise" (*Topics* 1.2, 101a34–36, in Pickard-Cambridge's translation). The eighth book, which sets out the duties of each party, ends with advice on practice:

> for purposes of knowledge and philosophic wisdom the power of discerning and holding in one view the results of either of two hypotheses is no mean instrument; for it then only remains to make a right choice of one of them. (*Topics* 8.14, 163b9–12)

The last clause leaves the choice between the hypotheses still to be made after the dialectician has done his work. On Aristotle's account the exchange lays out what follows from each answer, and something else chooses between them. In the *Sophistical Refutations* he separates the kinds of argument that take the form of a discussion: those that teach, which argue from the principles of a subject; dialectical ones, which argue from reputable opinions; those that examine a person who claims to know; and contentious ones, which aim only at the appearance of victory (ch. 2). The medieval schools inherited all four as descriptions of what a disputation might be.

### Authorities that disagree {#sic-et-non}

The schools of the twelfth century taught by reading. A master read an authoritative text aloud, a book of Scripture, a Father of the Church, a legal collection, and explained it. The exercise was called the *lectio*. Questions arose from it at the places where one authority seemed to contradict another, and the question was at first a part of the lecture.

Peter Abelard's *Sic et Non* ("Yes and No"), compiled in the 1120s, collected such places. It sets out statements of the Fathers for and against each of 158 propositions and does not resolve them. Its prologue gives the purpose and some rules for the reader. The same word may be used in different senses by different writers. A text may be corrupt, a writer may have retracted an opinion, or he may be reporting a view he does not hold. Only when these remedies fail should one authority be weighed against another. The prologue then defends the exercise:

> constant or frequent questioning is the first key to wisdom ... For through doubting we come to inquiry and through inquiry we perceive the truth. (trans. in Norton 1909: 19–20)

Gratian's collection of canon law, made about 1140, carried the same program in its title, the *Concordance of Discordant Canons*. Peter Lombard's *Sentences*, written in the 1150s, did the same for theology and became the textbook on which every later theologian commented.

The task that produced the question form was therefore the reconciliation of texts that could not simply be rejected. This origin left a mark on the form. An objection in a scholastic question is typically an authority, or an argument resting on one, and the person answering it is not free to say that the authority was wrong. He has to show that, rightly understood, it does not conflict with his answer. [Section 12.5](#distinctions) argues that this explains the kind of answer the form tends to produce.

### The recovered Topics {#new-logic}

Aristotle's *Topics* and *Sophistical Refutations* came into use in the Latin schools around the middle of the twelfth century, as part of what was called the new logic. John of Salisbury's *Metalogicon*, finished in 1159, is the first long response to them. He thought the eighth book of the *Topics* worth more than nearly all the dialectic his teachers had taught:

> Without this book, one depends on chance, rather than on art, in disputation. (*Metalogicon* 3.10, McGarry 1955: 190)

The same work contains the earliest criticism of disputation from someone trained in it. John had studied dialectic at Paris, left, and came back after about twelve years to visit the companions he had left on the Mont Sainte-Geneviève:

> I found them just as, and where, they were when I had left them. They did not seem to have progressed as much as a hand's span. Not a single tiny [new] proposition had they added toward the solution of the old problems. (*Metalogicon* 2.10, McGarry 1955: 100)

He drew a conclusion about the art itself, which the next chapter states with a qualification:

> just as dialectic expedites other studies, so, if left alone by itself, it lies powerless and sterile. For if it is to fecundate the soul to bear the fruits of philosophy, logic must conceive from an external source. ... Although it does not rise to other problems, dialectic resolves questions relative to itself. (2.10–11, McGarry 1955: 100)

Dialectic by itself, he says, answers questions such as whether two contradictories can both be true, and hardly ever such questions as whether pleasure is good. John's two observations, that the art of disputing settles questions about its own subject and needs something from outside to settle any other, are the position this entry defends in [section 12](#verdict), and he made them a generation before there was a university at Paris.

## The disputation in the university {#university}

### A master's three duties {#duties}

By the end of the twelfth century disputation had separated from the lecture and become an exercise of its own. Peter the Chanter, who taught theology at Paris until his death in 1197, described the work of a master of Scripture as consisting of three things, reading, disputation, and preaching, and compared them to the parts of a building. Reading is the foundation, disputation the wall, and preaching the roof. Disputation holds the middle place because, in his words, nothing is fully understood or faithfully preached "unless it has first been broken by the tooth of disputation" (*Verbum abbreviatum*, ch. 1; this entry's translation of *nisi prius dente disputationis frangatur*, as quoted in Baldwin 1970).

When the masters of Paris organized themselves as a university in the first decades of the thirteenth century, the three duties passed into its statutes. A master was required to dispute as well as to lecture, and a student could not take a degree without having taken part in disputations as objector and as respondent a set number of times.

### The ordinary disputation {#ordinary}

The regular public disputation of a master was called *ordinary*, and what it produced in writing is called a *disputed question* (*quaestio disputata*). The account that follows is the standard one, drawn from the statutes and from the surviving texts by Bernardo Bazàn and others (Bazàn et al. 1985; Kenny and Pinborg 1982; Sweeney 2023). Practice varied by faculty, by university, and by period, and the account fits the theology faculty at Paris in the later thirteenth century best.

The master chose the question and announced it, and the exercise then took two sessions.

At the first session those present raised arguments against the answer the master was expected to defend, and usually some for it. A bachelor, an advanced student teaching under the master, acted as respondent. He proposed a preliminary answer and replied to the arguments as they came. The objectors were other bachelors and sometimes other masters. The master presided, and he could step in when his bachelor was in difficulty.

At the second session, held on a later day, the master gave his determination. He put the arguments that had been raised into order, stated his own answer with the reasons for it, and then replied one by one to the arguments on the other side. Sometimes he also corrected arguments that had been offered on his own side and that he thought bad.

What survives is of two kinds. A *reportatio* is a hearer's record of what was said. More often the surviving text is the master's own edited version of his determination, written up afterward. Aquinas's *Disputed Questions on Truth*, from his first period of teaching at Paris in 1256–1259, is a text of this kind, and scholars do not agree on how many sessions lie behind its 253 articles.

Two features of the exercise matter for what follows. The question had to allow a yes or a no, and the master's answer very often declined the choice, by distinguishing senses in which each answer holds. And the two parties were not equals who differed. The respondent was the master's student, he normally defended the answer the master would give, and the person who decided between him and the objectors was his own teacher.

### What a determination was {#determination}

To *determine* a question was to set its limits, and the right to do it went with the license to teach. A bachelor in theology responded, and only a master determined. Two questions about the determination bear on the rest of this entry: what it was for, and whom it bound.

Aquinas answered the first in a quodlibet of his second period of teaching at Paris, usually dated to 1271. He was asked whether a master who determines theological questions should rely more on reason or on authority. His answer begins from the principle that an act should be carried out in the way that suits its end, and it distinguishes two ends that a disputation can have (*Quodlibet* IV, q. 9, a. 3). The paraphrase and the quotation are this entry's translation.

Some disputations are meant to remove a doubt about *whether a thing is so*. In these, he says, one should use above all the authorities that the other party accepts: the Old Testament in disputing with Jews, the New Testament with Manichees, who reject the Old, and with Greek Christians the Scriptures and those teachers whom the Greeks themselves receive. With people who accept no authority, one has to fall back on natural reasons.

The other kind is the disputation of a master in the schools, which is meant to instruct the hearers so that they come to understand the truth he holds. There the master must rely on reasons that search out the root of the truth and make the hearers know *how* what is said is true. Aquinas ends with the sentence for which the passage is remembered:

> Otherwise, if the master determines the question by bare authorities, the hearer will be made certain that the thing is so, but he will acquire no knowledge or understanding, and he will go away empty.

The passage separates two things that the word "settle" runs together. Making someone certain that a thing is so is one thing, and Aquinas assigns it to whatever authority that person already accepts. Making someone understand why it is so is another, and it is the business of the master's reasons. A magisterial determination, on this account, was not in the first place a device for deciding open questions. In theology the most important answers were held to be fixed by revelation, and the master's task was to show how they could be true and why the arguments against them failed. Elsewhere Aquinas says that an argument from authority resting on human reason is the weakest kind of argument, while one resting on divine revelation is the strongest (*Summa Theologiae* 1.1.8 ad 2). The two remarks are consistent: human authorities settle nothing in the schools, the authority of revelation settles what it covers, and the disputation works in the space between.

On the second question the practice is clear: a determination bound nobody outside the master's own school. Another master could determine the same question differently the next week, and the surviving literature consists in large part of masters doing so. Henry of Ghent, Giles of Rome, and Godfrey of Fontaines argued for years in their quodlibets over whether essence and existence are really distinct in creatures, each determining against the others, and no determination ended the dispute (Hoffmann and Wippel 2026). The force of a determination was the force of the master's office with his students, together with whatever force his reasons had with anyone who examined them.

### Quodlibets {#quodlibet}

The quodlibet was the open form of the same exercise. It began in the theology faculty at Paris about 1230 and was held twice a year, in Advent and in Lent, when ordinary teaching was suspended (Schabel 2006; Hoffmann and Wippel 2026). The master did not set the questions. Anyone in the audience, which might include other masters, students of other schools, and clergy or officials from outside the university, could put a question on any subject without notice (Sweeney 2023). As in the ordinary disputation there was a later session at which the master determined, and he had first to arrange questions that had come to him in no order into some kind of plan.

A master was not obliged to hold quodlibets, and holding one exposed him. The questions ranged from the highest metaphysics to cases of conscience and matters of current controversy, and a hostile colleague could ask what he liked. Aquinas held twelve. In the twelfth he was asked whether truth is stronger than wine, the king, and woman, a question taken from the third book of Esdras (*Quodlibet* XII, q. 14, a. 1). The question of [the previous section](#determination), about what a master is doing when he determines, was also put to him in a quodlibet. Godfrey of Fontaines held fifteen between about 1285 and 1304 (Hoffmann and Wippel 2026).

Palémon Glorieux's catalog lists about 325 quodlibets by some 120 named masters, with more than 6,000 questions (the figures as reported from Schabel 2006). The written collections run from the 1230s to the 1330s and then become scarce. William Courtenay has warned that the decline of the literature does not show that the sessions stopped, and the practice is attested long afterward (Courtenay 2007). The practice had spread from Paris to Oxford by the 1270s and to the schools of the religious orders.

### Exercises and degrees {#exercises}

For most students the disputation was neither research nor a public event. It was the way they were trained and examined. In the faculty of arts, where students began, the exercises included disputations on *sophisms*, sentences for which plausible arguments could be given on both sides, and the obligations described in the next section. The step by which a student became a bachelor of arts was itself called *determination*: during Lent he presided over disputations and determined questions under supervision. To proceed to the master's degree he had to have responded and opposed in the schools for a fixed period, and the ceremony of inception at which he became a master included disputations. The faculties of law and medicine had disputed questions of their own (Bazàn et al. 1985).

This is the sense in which disputation was the method of the medieval university: the lecture gave a student the texts, and the disputation was where he showed, before his teachers and against opposition, that he could use them.

## The exercise of obligations {#obligations}

### The rules {#obligation-rules}

Treatises on obligations survive from the early thirteenth century onward, and the exercise was a regular part of the logic course at Oxford and Paris (Yrjönsuuri 2022). The name comes from the respondent's undertaking: he obliges himself to hold a position for the length of the exercise.

Burley divides obligation into six kinds (in Kretzmann and Stump 1988: 370). In three of them the respondent undertakes to treat a sentence in a fixed way: as true in *positio*, as false in *depositio*, and as uncertain in *dubitatio*. What follows concerns positio, the commonest kind. The opponent begins by laying down a sentence, the *positum*, and the respondent admits it. Burley calls a positio *possible* when the positum is a sentence that could be true: "what must be posited is a false contingent proposition, a true uncertain proposition, and sometimes a truth known to be true" (378). The usual case is the first. He also has an impossible positio, in which the positum could not be true, and a positio with a stipulation attached, which he calls dependent. The selections translated into English give his rules for possible positio only, and this entry follows them. The opponent then proposes further sentences one at a time. To each the respondent must give one of three answers: "I concede," "I deny," or "I doubt." The exercise goes on until the opponent says *cedat tempus*, "let the time be over."

Walter Burley's treatise of about 1302 gives the rules in the form that became standard (Burley, in Kretzmann and Stump 1988: 379–381; Yrjönsuuri 2022). A proposed sentence is *relevant* if either it or its contradictory follows from the positum together with everything the respondent has so far conceded and the contradictories of everything he has denied. If the sentence itself follows, he must concede it. If its contradictory follows, he must deny it. If neither follows, the sentence is *irrelevant*, and he must answer according to the facts as he knows them: he concedes it if he knows it to be true, denies it if he knows it to be false, and doubts it if he does not know. Burley's own wording of the second rule is "Everything incompatible with the positum must be denied," where the positum is taken together with the earlier answers. In classical logic a sentence is incompatible with a set of sentences exactly when its contradictory follows from the set. Of an irrelevant sentence he says that it "must be responded to on the basis of its own quality."

An example of Burley's shows how the rules work (391). Suppose the respondent is sitting in Paris, and he is not a bishop. The opponent lays down "You are in Rome," which is false and possible, and the respondent admits it.

1. The opponent proposes: "You are not in Rome, or you are a bishop." Neither this nor its contradictory follows from "You are in Rome." It is irrelevant, so the respondent answers according to the facts. It is true, since he is not in Rome. He must concede it.
2. The opponent proposes: "You are a bishop." This now follows from the positum and the sentence just conceded. He must concede it, although it is false.

Had the opponent asked in the other order, the answers would have been different. "You are a bishop," proposed first, is irrelevant and known to him to be false, and the respondent denies it. "You are not in Rome, or you are a bishop" is then incompatible with what he has admitted and denied, and he denies that too. Burley makes the point a rule of the art: "One must pay special attention to the order [of the propositions]," because "a proposition that is to be granted in one place is not to be granted in another place" (385; the brackets are the translators'). He also drew the general moral himself: "When a false contingent proposition is posited, one can prove any false proposition that is compossible with it" (391). The moral needs a condition that the example meets, which is that the respondent knows the opponent's disjunction to be true. Here he knows it because he knows that he is not in Rome and draws the inference. A respondent who knew nothing of the facts would have to doubt the disjunction, and he would be committed only to what follows from the positum. The respondent's answers therefore describe what his position commits him to, given the order in which he was questioned, and they are no guide to how things are.

### What the respondent can always do {#consistency}

The respondent loses if he grants a contradiction, or answers the same sentence in two ways, while the time runs. The opponent loses if the respondent is still consistent when time is called (Dutilh Novaes 2005). The following is this entry's first claim, and it is a small theorem about Burley's rules. The result is not new. The Stanford Encyclopedia reports as the mainstream understanding of current research that "according to the standard approach (exemplified here by Burley's rules) the set of all answers will be consistent" (Yrjönsuuri 2022, section 5), and no one is known to deny it. What the entry adds is a statement of the conditions and a proof that a machine has checked.

*If the positum is consistent, a respondent who follows the rules never grants a contradiction, however long the exercise lasts and whatever the opponent proposes.* Call the respondent's *commitments* at a given step the positum, the sentences he has conceded, and the contradictories of the sentences he has denied. At the start the commitments are the positum alone, which is consistent by assumption. Suppose they are consistent at some step, and a sentence is proposed. If the sentence follows from the commitments, conceding it adds nothing that was not already implied, and they stay consistent. If its contradictory follows, denying it likewise adds nothing new. If neither follows, then the commitments are consistent with the sentence and also consistent with its contradictory, so whichever answer the facts dictate, they stay consistent, and doubting adds nothing at all. By induction the commitments are consistent at every step. The third rule does no work in the proof. Any answer to an irrelevant sentence keeps the commitments consistent, so the result holds for a respondent who follows the first two rules and answers irrelevant sentences as he pleases. That the rules can always be followed is a second result, and it needs one more condition, which is that the respondent takes no sentence together with its contradictory for a fact. If he did, and neither of the two followed from his commitments, the third rule would require him to concede and to deny the same sentence. The assumption about the positum cannot be dropped, since a respondent who admits an inconsistent positum has inconsistent commitments from the first step. In that case the rules cannot be followed at all: every sentence and its contradictory follow from his commitments, so the first two rules require him to concede and to deny the same sentence. The result concerns possible positio with no stipulation attached, and answers given while the exercise lasts. Burley's depositio has rules of its own (405), and whether a like result holds for it, for dubitatio, for impossible positio, or for a positio that lapses and revives is [problem 8](#disputation-p8).

Two things follow from the proof. The first is that the exercise tests the respondent and not the thesis, since it can be failed only by someone who does not see what follows from what or who loses track of what he has granted. The second is that the truth of the positum plays no part. A competent respondent defends "You are in Rome" from a bench in Paris for as long as the opponent cares to go on, and the treatises were written to teach students to do exactly this. The proof uses classical propositional reasoning, with consistency understood as the existence of an assignment of truth values that makes every commitment true. In at least one three-valued logic the first two rules alone no longer keep the commitments consistent. The failure there is narrow. A respondent who also follows the third rule and takes no sentence of the lowest value for a fact keeps his commitments consistent, and with a negation that leaves the middle value in place the first two rules are enough again.

A formal version in Lean is in the project's repository, in the file `formal/Disputation/Obligation.lean`, where the result is the theorem `burley_never_grants_contradiction`. Two readings compared the theorem with the claim as it is worded here, and both judged that it states the claim. The first was by a session of a model from the same company as the proof's author. The second was by a model from another company, Gemini 4 Carbon, which read the file with its comments removed before it was shown the claim. The point it ranked highest, as moderate, is the one made above: the theorem covers answers that follow the rules, and that the rules can always be followed is a second result (theorem `rules_can_always_be_followed`). The records are in `formal/AUDIT.md` under Audits 8 and 9. The same outside model was then set to attack the claim. It found no fault in the proof, and it found that the claim as first worded in the ledger, "Burley's rules for an obligation," said more than the proof shows, since the rules are those of one kind of obligation (attack-1#checked-claims). The ledger wording was narrowed to possible positio, and the narrowed wording was read against the theorem and judged to match (Audit 10 and its supplement, in the same file). Burley's rules were matched against his text in translation, so the claim has the status *checked* in the project's ledger ([method]({{ "/method/" | relative_url }}#statuses)), and [problem 1](#disputation-p1) is recorded as solved. The status means that a machine has verified the proof and that the two readings found the formal statement faithful to the claim. No person has yet compared the two. The theorems that state the narrower result for the three-valued logic were written after those readings, partly from the outside reader's own statements, and no auditor has read them in their final form.

### Disputes about the rules {#new-response}

The dependence of the answers on the order of the questions troubled later logicians. Richard Kilvington proposed changes in the 1320s, and Roger Swyneshed, writing between about 1330 and 1335, proposed what came to be called the *new response*: relevance is to be judged from the positum alone, without regard to earlier answers. The order of questions then makes no difference, and the respondent no longer has to keep track of what he has said. The price is that he may have to concede two sentences and deny their conjunction, which Swyneshed accepted (Yrjönsuuri 2022). The same Lean file proves that the price is real. It gives two cases in which rules that judge relevance by the positum alone require exactly this. In the first, one of the two conceded sentences is the positum itself, and in the second neither is relevant to it (theorems `two_conceded_and_their_conjunction_denied` and `two_irrelevant_conceded_and_their_conjunction_denied`). Lean accepts both, and no auditor has read the second. The two sets of rules were taught side by side for the rest of the Middle Ages, so that the masters did not settle even the rules of their own art by disputing about them.

Scholars do not agree on what the exercise was for. It has been read as a logic of counterfactual reasoning (Spade 1982), as a game of maintaining consistency (Dutilh Novaes 2005), and as training for the defense of a thesis in a real disputation, and the Stanford Encyclopedia's article says that no account of *positio* so far is fully satisfactory (Yrjönsuuri 2022). For this entry the undisputed part is enough. The schools possessed, taught, and refined for three centuries an exact account of what it takes to defend a position against an objector, and on that account defending a position successfully has nothing to do with whether the position is true.

The same pattern of answers governed the respondent in an open disputation. He took each premise of the objector's argument in turn and conceded it, denied it, or distinguished senses in which it could be taken, and the later handbooks of disputation reduce the art to these three replies (Angelelli 1970).

## The written article {#article}

The form in which most readers meet the disputation is the article of a *summa*, and above all of Aquinas's *Summa Theologiae*, written between about 1265 and 1273. Each article treats one question in five steps. The question is stated with *utrum*. Arguments are given for the answer the author will reject, introduced by "It seems that" (*videtur quod*). One argument, usually a brief citation of an authority, is given for the other side, introduced by "On the contrary" (*sed contra*). The author's answer follows, beginning "I answer that" (*respondeo dicendum*). Replies to each of the opening arguments come last.

The article on whether God exists shows the form at its most compressed (*Summa Theologiae* 1.2.3). It opens with two arguments that God does not exist. If one of two contraries were infinite, the other would be wholly destroyed; "God" means infinite goodness; there is evil in the world; so there is no God. And what can be explained by fewer principles is not to be explained by more; everything in the world can be explained by nature and by human will; so there is no need to suppose that God exists. On the contrary, God says in Exodus, "I am who am." The answer gives the five ways of proving that God exists, and the two replies deal with evil and with the sufficiency of nature. The strongest objections Aquinas knows come first, and each is stated in two or three sentences without comment.

Three things about the article are easily misread. The *sed contra* is not the author's position. It is an argument for the side he will take, often a weak one from authority, and in the disputed questions Aquinas sometimes replies to the arguments on that side as well. The objections are not straw. They are frequently the arguments of real opponents, or of authorities the author is bound to respect, and the replies seldom say that the objection is simply wrong. And the article is not a record. One author composed every part, chose which objections to include, and wrote a reply to each.

Aquinas says in the prologue why he wrote in this way. Beginners, he says, are hindered by the multiplication of useless questions, articles, and arguments in the existing books, and by the fact that what they need to know is taught not in the order of the subject but "according as the plan of the book might require, or the occasion of the argument offer" (trans. English Dominican Province). The Latin of the last phrase is *occasio disputandi*, the occasion of disputing. The complaint is against the live disputation as a way of ordering a field. A disputation takes up whatever question someone puts, and a field of knowledge learned from a series of disputations has no order except the order in which the questions happened to come. The *Summa* keeps the form of the single disputed question for each of its articles and takes the order of its 512 questions from the subject.

Hans-Georg Gadamer took the article form to express something true about knowledge, which is that a question has not been answered until the case for the other answer has been taken apart:

> The thing itself is known only when the counterinstances are dissolved, only when the counterarguments are seen to be incorrect. We are familiar with this especially from medieval dialectic, which lists not only the pro and contra and then its own decision, but finally sets out all the arguments. (*Truth and Method*, 358)

He adds that the form is not merely the result of an educational system built on disputation and that it rests on the connection between knowing and questioning. That defends the written article. It does not carry over to the live exercise, in which the counterarguments are whichever ones the objectors happened to think of, and it says nothing about the obligation, in which nothing is known at the end that was not known at the start.

## How questions were closed {#closure}

If a determination bound no one beyond the master's school, something else must have closed those questions that were closed. The record shows two ways. A practice of disputation in which the question is meant to stay open is older than both, and [section 12.4](#judge-objection) takes it up.

### By a check both sides accepted {#calculators}

John of Salisbury had said that dialectic resolves the questions that are relative to itself. The fourteenth-century arts faculty at Oxford bears him out, and shows that the class of such questions was wider than he supposed.

The disputations on sophisms in the arts course took a described case and a sentence about it and asked whether the sentence was true in that case. Many of the cases concerned change: a body that gets hotter, a quality that grows more intense, a thing that moves faster and faster. William Heytesbury's *Rules for Solving Sophisms*, written in the 1330s for students in their first year of logic, includes in its chapter on motion the result now called the mean speed theorem: a body that gains speed uniformly covers, in a given time, the distance it would cover moving for that time at the speed it has at the middle instant (Hanke and Jung 2026). Heytesbury belonged to a group of logicians and natural philosophers connected with Merton College who are known as the Oxford calculators (Sylla 1982). The theorem was proved by several of them, was given a geometrical proof by Nicole Oresme in Paris about 1350, and was later used in deriving the law of falling bodies.

What distinguished these questions was that a step in the argument could be checked by something both parties already accepted and could apply for themselves, a rule of inference or a computation of distance from speed and time. Once the check had been run, there was nothing left for a master's office to add, and the result passed from one school to another without a determination.

Having a check of this kind is a property of particular questions and not of whole subjects. Fourteenth-century logic also contained disputes that no check closed. Several incompatible solutions to the paradox of the liar were taught at the same time, and so were the two sets of rules for obligations.

### By authority {#authority}

The other way was a decision by someone with the power to enforce it. Two documents from Paris in the 1270s show how such decisions bore on disputation. Both arose from the controversy over Averroes's reading of Aristotle, whose content and arguments are the subject of the entry on [the active intellect](active-intellect#siger).

On April 1, 1272, the masters of arts at Paris adopted a statute about what they themselves might dispute (*Chartularium Universitatis Parisiensis*, vol. 1, no. 441). It has three provisions. No master or bachelor of the faculty is to determine, or even to dispute, a purely theological question, such as one about the Trinity or the Incarnation, since that would be to go beyond the limits set for him. One who disputes a question that touches both faith and philosophy and determines it against the faith is to be expelled from the society of masters as a heretic, unless he recants within three days. And one who lectures on or disputes difficult passages or questions that seem to undermine the faith must refute the arguments or the text so far as they are against the faith, or concede that they are simply false and wholly erroneous, or else pass over them entirely.

The statute does not forbid disputing. It fixes, before any disputation is held, which determinations are open to a master of arts. On a mixed question there is one permitted answer, and on the arguments against that answer there are three permitted courses, none of which is to say that the argument is sound.

On March 7, 1277, Stephen Tempier, bishop of Paris, condemned 219 propositions said to be taught in the arts faculty, on pain of excommunication (Thijssen 2023). The prologue complains of masters who say that things are true according to philosophy but not according to the Catholic faith, "as if there were two contrary truths"; the propositions on the intellect and the charge of holding a double truth are treated in the entry on [the active intellect](active-intellect#condemnations). The effect on disputation was direct. Bachelors of theology at Paris were afterward required to swear that they would maintain nothing in favor of articles condemned at the Roman curia or at Paris, and Peter of Auvergne, writing a second set of questions on Aristotle's *On the Heavens* after 1277, changed the positions he had taken on the eternity of the world (Thijssen 2023).

A closure of this kind was not beyond dispute, but disputation could not undo it. About twenty years later Godfrey of Fontaines was asked in a quodlibet whether the bishop of Paris sinned by failing to correct certain articles condemned by his predecessor, and he argued that some of the articles should be corrected, since they hindered students and touched the teaching of Aquinas. Nothing changed until 1325, two years after Aquinas was canonized, when a later bishop of Paris revoked the condemnation so far as it concerned him. The question had been closed by an office, argued for half a century in the schools, and reopened by the same office.

The device of giving one answer in philosophy and holding the other by faith outlasted the condemnation by more than two centuries. John of Jandun wrote in the 1310s that he could not prove the faith's answer about the intellect by any demonstrative argument, and in 1513 the Fifth Lateran Council ordered teachers of philosophy to refute conclusions contrary to the faith, as the Paris statute of 1272 had required of the masters of arts (see [the active intellect](active-intellect#jandun)).

### Schools that did not close {#schools}

Most of the questions on which the masters disagreed were closed in neither way. The dispute over universals divided the arts faculties for three hundred years, and what ended particular phases of it were statutes. The arts faculty at Paris prohibited the teaching of Ockham's doctrines in 1339 and again in 1340. In the 1470s King Louis XI forbade the teaching of the nominalists at Paris altogether and ordered the realism of the thirteenth-century doctors taught in its place, and the prohibition was lifted in 1481 (De Wulf 1909, who dates the edict to 1473). In the German universities of the fifteenth century the two parties were institutionalized as the *old way* and the *modern way*, each with its own masters and sometimes its own houses, and a student chose one.

Three centuries of disputation by able people, under rules designed to expose bad arguments, had not brought the two sides together. It had made each side's position far more exact. A fifteenth-century realist and a fifteenth-century nominalist each knew what the other would say to every argument and which premise the other would deny. In the vocabulary of this project's [method]({{ "/method/" | relative_url }}#solved), the question had been *classified*: the surviving positions were known, each with the premises it had to reject. The universities did not decide between the positions and gave each its own masters.

## Disputation before a judge with power {#power}

Aquinas's first kind of disputation, the kind meant to settle whether a thing is so against people who do not share one's authorities, was also practiced, and its history is the darkest part of the subject.

In 1240, at the court of Louis IX in Paris, Nicholas Donin, a convert from Judaism, argued charges against the Talmud before a tribunal of churchmen, and four rabbis led by Yehiel of Paris were required to answer. The Talmud was condemned, and within a few years cartloads of Hebrew manuscripts were burned in Paris. At Barcelona in 1263 the convert and Dominican friar Pablo Christiani disputed with Moses ben Nahman (Nahmanides) before King James I of Aragon on whether the Messiah had come. The king is reported to have rewarded Nahmanides and to have said that he had never heard an unjust cause so nobly defended. The Dominicans claimed the victory, and Nahmanides, after publishing his own account, had to leave Aragon. At Tortosa in 1413–1414 the rabbis of Aragon were summoned to a disputation that ran for many months under the presidency of the antipope Benedict XIII, and that was followed by new restrictions on Jewish books (Chazan 1992; Maccoby 1982).

Alex Novikoff has argued that these events belong to the same culture as the university exercise and were staged in part to instruct a Christian public (2013: ch. 6). His reviewer Atria Larson objects that the Paris proceeding of 1240 was a judicial inquiry ending in a sentence, and that calling its verdict a determination hides this (Larson 2014). The objection points to what the events have in common. One side set the questions, chose the forum, and supplied the judge, and the outcome was enforced whatever was said. The form of a disputation was used, and what settled the matter was power.

The same thing can be seen without coercion when two parties share no judge. The ninety-five theses that Martin Luther issued in 1517 were, by their heading, propositions to be disputed at Wittenberg. At Leipzig in 1519 Johann Eck disputed for three weeks against Andreas Karlstadt and Luther. The parties had agreed that the universities of Erfurt and Paris should judge. Erfurt declined to give a judgment, Paris eventually censured Luther's opinions, and each side claimed to have won. A series of colloquies between Catholic and Protestant theologians in the 1540s ended the same way. In each case the disputation made the points of difference exact, and it could not produce a verdict that both sides would accept, because the sides did not agree on who was entitled to give one.

## The same form elsewhere {#elsewhere}

Regulated argument between two parties with fixed roles is found in several traditions of learning, and three of them developed theories of it. The comparison is brief here, and it rests on translations and on secondary works. The entry's record of traditions says how much was read for each. It also lists practices that bear on the entry's claims and that it has not examined, among them the court debates of Han China, the *Kathāvatthu*, the Korean debate on the four beginnings and the seven feelings, and the rabbinic and Akan ways of closing a dispute. A Chinese argument and a Greek argument against any judge are answered in [section 12.4](#judge-objection).

### India {#india}

The *Nyāya-sūtra*, the founding text of the Indian school of logic, compiled in the first centuries of the common era, lists three kinds of debate among its sixteen topics and defines them in three consecutive aphorisms (1.2.1–3). In Vidyābhūṣaṇa's translation, *discussion* (*vāda*) "is the adoption of one of two opposing sides. What is adopted is analysed in the form of five members, and defended by the aid of any of the means of right knowledge, while its opposite is assailed by confutation, without deviation from the established tenets." *Wrangling* (*jalpa*), "which aims at gaining victory, is the defence or attack of a proposition in the manner aforesaid, by quibbles, futilities, and other processes which deserve rebuke." *Cavil* (*vitaṇḍā*) "is a kind of wrangling, which consists in mere attacks on the opposite side," with no thesis of one's own.

The fifth book of the same text lists twenty-two *occasions for rebuke* (*nigrahasthāna*), the faults for which a debater is declared defeated. In the translator's terms they include renouncing the proposition, opposing the proposition, shifting the reason, shifting the topic, saying what is meaningless or incoherent, repetition, silence, and evasion. Later writers, the Buddhist logician Dharmakīrti among them, argued over which of these should count (Matilal 1998). The debates on the nature of awareness that the entry on [the soul before Descartes](soul-before-descartes#india) describes were conducted under rules of this kind.

### Tibet {#tibet}

The monastic universities of Tibet took over the Indian Buddhist practice and made debate the main instrument of a course of study lasting many years (Dreyfus 2003). A debate has a challenger, who stands and puts arguments, and a defender, who sits and may answer each argument in only three ways: "I accept," "the reason is not established," or "there is no pervasion," which means that the reason, even if true, does not entail the conclusion. When the defender contradicts something he accepted earlier, the challenger marks the fault with a shout of rebuke (Perdue, in Other Internet Resources).

The resemblance to the obligation is close: one party restricted to a few formal answers, the other trying to bring him to contradict himself, and the whole conducted as training. It is a resemblance of structure, and nobody has suggested a historical connection.

### Islam {#islam}

Muslim theologians and jurists disputed under recognized rules from at least the tenth century, and the Arabic word for the practice, *jadal*, was also used to translate Aristotle's "dialectic." Larry Miller's history follows the theory from the theologians through the jurists to a general discipline called the *rules of inquiry and disputation* (*ādāb al-baḥth wa-l-munāẓara*), which arose at the end of the thirteenth century and was taught in the colleges for centuries afterward. He describes its theory as Aristotelian and its terms and order of debate as belonging to the older Islamic practice (Miller 2020; Belhaj 2016). It assigned roles to a questioner and a respondent and classified the moves open to each.

George Makdisi argued that the scholastic method of the Latin schools, including the arrangement of opposed authorities and the disputation itself, was taken from Islamic legal education (1974; 1981). The thesis has not been generally accepted, because the resemblances are of form and no path of transmission has been shown. [Open problem 7](#disputation-p7) records the question.

### What the comparison shows {#comparison}

The three traditions, and the Latin one, made the same two moves. Each separated debate that aims at truth from debate that aims at victory, and each found that the difference could not be written into the rules, since a wrangler follows the same procedure as an honest discussant. And each defined defeat as a fault in the debater's performance: he contradicts himself, changes his ground, says something irrelevant, or has no reply. None defines defeat as having defended something false, and none could, because the rules of a debate can be applied only to what a party says and does while it lasts.

## The critics {#critics}

### Victory in place of truth {#victory}

The complaint that John of Salisbury made in 1159 was repeated for five hundred years, and the humanists of the sixteenth century gave it its standard form. Juan Luis Vives, who had studied at Paris, granted that disputations were instituted for good reasons. Among the young they sharpened the mind and fixed what had been taught, and among older men they were "a kind of comparison of opinions and reasons, not aimed at victory but at unravelling the truth." What ruined them, he says, was the audience. Once praise and money went to the disputant who seemed best, "just as in a battle, victory only was the consideration, and not the elucidation of truth," and the disputants "defended strenuously whatever they once had said" (trans. in Norton 1909: 121).

Descartes made the same point about the incentive in the *Discourse on the Method* (1637), and added a claim about results:

> And I certainly never remarked that by means of disputations employed by the Schools any truth has been discovered of which we were formerly ignorant. And so long as each side attempts to vanquish his opponent, there is a much more serious attempt to establish probability than to weigh the reasons on either side; and those who have for long been excellent pleaders are not for that reason the best judges. (Part 6; Haldane and Ross 1911: 124)

In the first part of the same work he had drawn the larger conclusion from the state of the subject. Philosophy "has been cultivated for many centuries by the best minds that have ever lived, and ... nevertheless no single thing is to be found in it which is not subject of dispute, and in consequence which is not dubious" (1911: 85–86).

Locke wrote for parents. A father who wants his son to reason well should "be sure not to let your son be bred up in the art and formality of disputing," unless he wants him to turn out "an insignificant wrangler," or, worse, someone "thinking there is no such thing as truth to be sought, but only victory in disputing." The disputant, he says, never takes an answer, but goes on as long as he can find "a term to wrangle with on the one side, or a distinction on the other" (*Some Thoughts Concerning Education*, §189).

### No discoveries, and distinctions for solutions {#no-discoveries}

Francis Bacon's criticism was aimed at the method and not at the disputants' motives. The schoolmen, he wrote in *The Advancement of Learning* (1605), had sharp wits, much leisure, and few books, and

> did out of no great quantity of matter, and infinite agitation of wit, spin out unto us those laborious webs of learning which are extant in their books. For the wit and mind of man, if it work upon matter ... worketh according to the stuff, and is limited thereby; but if it work upon itself, as the spider worketh his web, then it is endless, and brings forth indeed cobwebs of learning, admirable for the fineness of thread and work, but of no substance or profit. (1.4.5)

The next paragraph describes the form exactly. Their manner was

> upon every particular position or assertion to frame objections, and to those objections, solutions; which solutions were for the most part not confutations, but distinctions. (1.4.6)

In the *Novum Organum* (1620) he generalized: "The logic now in use serves rather to fix and give stability to the errors which have their foundation in commonly received notions than to help the search after truth" (1.12).

Bacon's observation about distinctions is the most precise thing any of the critics said, and [section 12.5](#distinctions) argues that it is correct and explains it.

### Premises from authority {#mill}

John Stuart Mill, in the second chapter of *On Liberty* (1859), gave the most favorable modern judgment and attached one reservation. A person who has only heard his own side of a question does not know even that: "He who knows only his own side of the case, knows little of that." The Socratic dialogues were a device for making people face the other side, and so were the disputations:

> The school disputations of the Middle Ages had a somewhat similar object. They were intended to make sure that the pupil understood his own opinion, and (by necessary correlation) the opinion opposed to it, and could enforce the grounds of the one and confute those of the other. These last-mentioned contests had indeed the incurable defect, that the premises appealed to were taken from authority, not from reason.

Mill thought the modern world had lost the exercise and found nothing to replace it. In the same chapter he states the principle on which any defense of adversarial testing rests:

> The beliefs which we have most warrant for, have no safeguard to rest on, but a standing invitation to the whole world to prove them unfounded. If the challenge is not accepted, or is accepted and the attempt fails, we are far enough from certainty still; but we have done the best that the existing state of human reason admits of.

He cites the Roman Church's practice of hearing a devil's advocate before canonizing a saint as an institution built on the same principle.

The critics thus made four charges: that the disputant aims at victory (John of Salisbury, Vives, Descartes, Locke), that the form discovers nothing (Descartes, Bacon), that its solutions are distinctions (Bacon, Locke), and that its premises come from authority (Mill). Sections [12](#verdict) and [13](#ours) return to each of them.

## How long it lasted {#decline}

The disputation is often remembered through the great quodlibets of the thirteenth century, and this can make it seem a brief episode. As a required exercise it was one of the longest-lived institutions in the history of education.

The published literature of the magisterial disputation was indeed concentrated. The written quodlibets run from the 1230s to the 1330s, about a century, and the great collections of ordinary disputed questions fall mostly in the same period ([section 3.4](#quodlibet)). After that the masters' own work went increasingly into commentaries and treatises.

The exercise went on. Disputations remained the ordinary means of training and examination in every faculty to the end of the Middle Ages, and both sides in the Reformation kept them. The Jesuit plan of studies of 1599 prescribed weekly and monthly disputations in its colleges. In the Protestant universities of Germany and Scandinavia the disputation for a degree acquired a printed text, the *dissertation*, circulated beforehand and defended in public, and by the seventeenth and eighteenth centuries these dissertations were a main form of scholarly publication (Chang 2004; 2021). Kant qualified for his chair at Königsberg in 1770 by defending his inaugural dissertation in a public disputation (Chang 2007).

In England the degree exercises survived into the nineteenth century, and their end can be dated. At Cambridge a candidate for the bachelor's degree still had to keep an *act*, defending propositions in Latin against appointed opponents under a moderator. William Whewell wrote in 1819 that they were "not very interesting after the first five or six best men," and within a decade respondents and opponents were arranging their arguments with each other in advance. The written examination had become what decided a man's place, and the moderators of 1840 "took the responsibility of discontinuing them altogether" (Roach 1959). 

From the Paris schools of about 1200 to the Cambridge of 1840 is more than six centuries, and the form is not extinct. In the Netherlands and the Nordic countries a doctoral thesis is still defended in public against opponents appointed for the purpose.

What changed around the seventeenth century was not the exercise but the belief that it was how knowledge was made. Three later developments each took over one of its functions: publication together with objections, calculation, and the criticism of reason by itself.

Descartes, having dismissed the disputations of the schools, did not give up being objected to. He had the manuscript of the *Meditations* circulated before publication and printed it in 1641 with six sets of objections by named critics and his replies to each, adding a seventh set the next year. This is a disputation in writing, with one respondent, objectors who included Hobbes, Arnauld, and Gassendi, and no determination, so that the reader is left to judge. It resembles the later practice of printing a paper together with replies from its critics more than it resembles the exercises of the schools.

Leibniz hoped to replace the exercise with something stronger. If concepts could be expressed in a suitable notation, he wrote, then

> when controversies arise, there will be no more need of disputation between two philosophers than between two accountants. It will be enough for them to take their pens in hand, sit down at their counting boards, and say to each other (with a friend called in, if they like): let us calculate. (Gerhardt 7: 200; this entry's translation)

The hope was that every question could be given the kind of check that the Oxford calculators had for theirs. The proof assistants that this project uses for some of its claims are the nearest thing to what Leibniz described, and the project's experience with them is that they check the inference and leave open whether the formal statement says what was meant ([method]({{ "/method/" | relative_url }}#verification)). A film, ["Let us calculate"]({{ "/method/" | relative_url }}#riemann), follows the hope from Leibniz and those before him to the proof assistants.

Kant moved the disputation inside reason. The Antinomy of Pure Reason in the first *Critique* prints four pairs of opposed propositions on facing pages, each with a proof, in the manner of a question with arguments on both sides. He calls his procedure the skeptical method:

> This method of watching, or rather provoking, a conflict of assertions, not for the purpose of deciding in favour of one or other side, but of investigating whether the object of controversy is not perhaps a deceptive appearance which each vainly strives to grasp ... (A423–424/B451–452)

It "aims at certainty," he says, by seeking "the point of misunderstanding in the case of disputes which are sincerely and competently conducted by both sides." His resolution is a distinction, between things as they appear and things as they are in themselves, under which both sides of two antinomies come out false and both sides of the other two may be true (see [transcendental idealism](transcendental-idealism#doctrine)). In form the resolution is a scholastic determination by distinction, given in a dispute where, on Kant's account, both parties are human reason.

## The form revived {#modern}

In the twentieth century three bodies of research returned to regulated argument between two parties, mostly without taking it from the schools, and each bears on what the form can do.

### Logic as a dialogue {#dialogue-logic}

Paul Lorenzen proposed in the late 1950s to define logical validity by a game. A proponent asserts a formula and an opponent attacks it under fixed rules, and the formula is valid if the proponent has a strategy that wins whatever the opponent does (Lorenzen and Lorenz 1978). Charles Hamblin's *Fallacies* (1970) proposed to study argument in general through what he called formal dialectic, systems of rules for a dialogue in which each participant has a *commitment store*, a running list of the statements he has asserted or conceded and has not withdrawn. Hamblin treated the medieval obligation as an early system of this kind. Nicholas Rescher's *Dialectics* (1977) took the formal disputation, with its proponent, opponent, and determiner, as a model of how claims to knowledge are tested, and worked out rules for the burden of proof.

Catarina Dutilh Novaes, who has also written on the obligations, argues in *The Dialogical Roots of Deduction* (2020) that deductive proof is itself a dialogue that has been taken into the head. A prover tries to establish a conclusion, and a skeptic who has granted the premises asks at every step whether the step is forced. On this account the features that set deduction apart from other reasoning, among them that the premises are granted for the sake of argument whatever one believes, are inherited from the practice of debating.

These accounts agree on what a regulated dialogue can decide. It decides what follows from what has been granted. The commitment store is the bookkeeping of the obligation, and the dialogue games define validity and say nothing about the truth of premises.

### Reasoning in groups {#groups}

Hugo Mercier and Dan Sperber argued that human reasoning developed for arguing, and that this explains a pattern in the experimental record (2011). People reasoning alone are biased toward their own conclusions and satisfied with weak arguments for them. The same people are exacting when they assess the arguments of others. Reasoning should therefore work best where people who disagree exchange arguments, and on problems of logic and mathematics it does. In one study of a standard reasoning problem, 22 percent of participants answered correctly when working alone and 63 percent after discussing it in a group, and the participant who prevailed in a group was the one with the correct argument, not the most confident one (Trouche, Sander, and Mercier 2014).

The older research on small groups had already found the limit of this effect. Patrick Laughlin distinguished *intellective* tasks, which have an answer that can be demonstrated, from *judgmental* tasks, which do not. On intellective tasks a single member with the right answer is usually enough to bring the group to it. Laughlin and Ellis (1986) stated four conditions for an answer to be demonstrable. The group must agree on a system of concepts within which the problem can be solved. There must be enough information to solve it. The members who cannot solve the problem must be able to recognize a correct solution when they are shown one. And, in words quoted from them by Trouche and colleagues, "the correct member must have sufficient ability, motivation, and time to demonstrate the correct solution." Where the conditions fail, groups tend to go with the majority.

### Debate between machines {#machines}

In 2018 Geoffrey Irving, Paul Christiano, and Dario Amodei proposed that an artificial intelligence too capable for a human to supervise directly might be supervised by having two copies of it debate a question before a human judge. The proposal rests on a hypothesis that they state in one sentence: "In the debate game, it is harder to lie than to refute a lie." They said that whether the hypothesis holds is an empirical matter, and they gave a result from the theory of computation as a reason for hope: "debate with optimal play can answer any question in PSPACE given polynomial time judges," whereas a judge who is handed a single answer to check can decide only the easier class of questions called NP. In a first experiment two agents took turns revealing single pixels of an image of a handwritten digit to a weak classifier, and its accuracy rose "from 59.4% to 88.9% given 6 pixels."

Experiments with human and machine debaters followed. Michael and colleagues (2023) had people debate questions about a story that the judges had not read. Judges reached the right answer 84 percent of the time after a debate, against 74 percent after questioning a single expert who had been assigned the wrong answer half the time, an arrangement the literature calls *consultancy*. Khan and colleagues (2024) used language models as debaters and found that debate brought weaker model judges to 76 percent and human judges to 88 percent, against 48 and 60 percent without it. Kenton and colleagues (2024) tried a wider range of tasks. Debate did better than consultancy on all of them. It did better than letting the judge answer unaided only where the debaters had information that the judge lacked, and where they did not, the results were mixed. Rahman and colleagues (2025) tested disputed factual claims about COVID-19 and climate on which the judges had prior opinions, and found debate ahead of consultancy by four to ten percentage points. Carro and colleagues (2026) found that debate moved human judges toward correct answers, while for weaker language models acting as judges the gains were inconsistent and accuracy sometimes fell.

A separate line of work has several models, or several copies of one, discuss a question among themselves with no judge until they agree (Du et al. 2023). Zhang and colleagues (2025) evaluated five such methods on nine benchmarks with four models and found that they often failed to do better than asking a single model to reason step by step or sampling its answer several times. They found that mixing different models helped.

Two features of these experiments limit what they show about a disputation on a philosophical question. Every one of them used questions with a known answer, since otherwise the judges' accuracy could not be scored. And in the experiments with the largest gains the debaters could quote a text that the judge had not read, with the quotations verified for the judge. The judge in those studies lacked information and had a reliable way to check a piece of it when a debater produced it.

## Does the form settle questions? {#verdict}

The critics and the defenders can now be answered together. The question between them is whether the outcome of a disputation conducted under rules shows which answer to the disputed question is true. The ledger lists it as disputation-q1, with four commitments from which it arises. The first is that the true answer does not depend on which side prevails. The second is that the outcome is nonetheless used as a reason to accept an answer, as when a determination was taught as the answer, or when a claim that has survived attack is given a higher status. The third is that on a question worth disputing nobody has a way to the answer apart from the arguments. The fourth is that the two sides dispute one question, fixed before they begin. The second commitment needs outcomes to indicate the truth, and the first and third leave it open whether they do, which is why the question arises.

A reader who gives up one of the four has a different question. Someone for whom a disputation is only training, as the obligation was, gives up the second and claims nothing for the outcome, and so do the two ancient writers taken up in [section 12.4](#judge-objection). Someone who holds that the true answer simply is the one that would prevail if discussion were carried far enough gives up the first. For that reader the question is how far an actual disputation falls short of such a discussion. This entry has not examined that position, and its record of traditions says so. Where the third fails, as in an exercise on a settled question, the outcome can be compared with the known answer, which is what the measurements reported in [section 13.3](#concessions) do. The fourth is rejected by the philosophers discussed in [section 12.6](#horror).

The question is old, and the earliest statement of it that this entry has matched is in the *Zhuangzi*, of about 300 BCE. Vives and Locke put it to the school exercise when they charged that it rewarded victory in place of truth, and since 2018 it has been put to debate between machines. In each case what is asked is whether prevailing in a regulated argument is evidence of being right, so the ledger records the question as one that has lasted. Those who write on it now do not all share the four commitments. The researchers on debate between machines hold the second, since they want the judge's decision as evidence (Irving, Christiano, and Amodei 2018), and the historians of the obligation describe an exercise for which it fails (Dutilh Novaes 2005; Yrjönsuuri 2022). That judgment rests on the works cited in this entry and on no survey. The project works on the question because it publishes disputations and lets some of their results count toward the status of a claim.

This section argues four claims: that a disputation without a judge establishes conditionals and nothing more, that a thesis which survives objection has been shown consistent and not shown true, that a judge helps where there is a step that can be checked and not elsewhere, and that the form produces distinctions whether or not the question was ambiguous. Between the third and the fourth it answers two ancient arguments that no judge can help at all. The last subsection takes up an objection to the whole enterprise.

### What a disputation establishes without a judge {#reduces}

Suppose the determination is removed from the record of a disputation. What remains is a set of arguments, each with a named premise that the other side denied, together with a list of what each side conceded and which arguments were withdrawn. Each item is a result of a definite kind. It says that an answer follows if a certain premise is granted, or that an argument fails unless a certain premise is added, or that a side could not hold its thesis without giving up some other claim. Results of this kind are true whichever answer to the question is true, and neither party can take them back.

The dispute over the eternity of the world is a medieval example. The question was whether it can be demonstrated that the world had a beginning. Bonaventure held that it can, by arguments from the impossibility of an infinite series of past days. Aquinas held that neither a beginning nor its absence can be demonstrated, and that the beginning of the world is held by faith (*Summa Theologiae* 1.46.2). He added that to offer weak demonstrations of an article of faith does harm, because unbelievers will suppose that the faith rests on them. The question stayed open for the rest of the Middle Ages. What the disputations produced was an exact account of which arguments for a beginning depend on which claims about the infinite.

The first disputation on this site produced a result of the same kind. Its determination reports that the phrase "the external world" was standing for three different things by the end, that a proof in each sense lacks one premise, and that "neither opening case contained this division" (see [the determination](quaestio-external-world#three-senses)). Each of these findings is a conditional of the kind just described. The second disputation ended in the same way. Two assessors working separately found that neither side had made out its case, and both named the same premise as the one on which the question turned, which is whether being conscious during a stretch of time can depend on what a system's parts would have done under conditions that did not arise (see [its determination](quaestio-language-model-consciousness#premise)).

Descartes's charge, that the disputations of the schools never discovered a truth that was not known before, is therefore false if conditionals count as truths. It is nearly right if a discovery means an answer to the question disputed. The exception is a question that turns out to contain a step that can be checked, as the questions about uniformly accelerated motion did. The mean speed theorem is found in a handbook written for the arts faculty's disputations ([section 6.1](#calculators)).

A determination adds an answer to the conditionals. On the account in [section 3.3](#determination), it settled the question for those who accepted the standing of the master who gave it, and for anyone else it had the force of its reasons. If a reader can check the reasons for himself, the check settles the question for him and the determination adds nothing. If he cannot, he is trusting an office. [Open problem 5](#disputation-p5) asks whether any medieval author claimed more for a determination than this.

### Why surviving objection is not enough {#survival}

Mill's principle is that a belief has the best warrant available when the whole world has been invited to refute it and has failed. The principle is widely used, and this project's method uses it. A claim in the project's ledger reaches the status *survived* when models from more than one developer have attacked it without finding a flaw ([method]({{ "/method/" | relative_url }}#statuses)).

The obligation shows what the principle needs in order to hold. By the result in [section 4.2](#consistency), any consistent thesis can be defended without contradiction forever, by a respondent who answers every sentence compatible with the thesis according to the facts. The respondent in the example concedes every true sentence that does not conflict with being in Rome, and he is never refuted. If surviving every objection were evidence of truth in that setting, there would be evidence that he is in Rome.

What the setting lacks is a way for the objector to make the respondent pay for a denial. The opponent in an obligation has no weapon except what the respondent has granted. Mill's invitation is addressed to people who may bring evidence that the believer cannot refuse, and to a believer who is free to give the belief up. Where either condition fails, survival shows that the thesis is consistent with everything its defender was unable to deny. That is worth knowing, since it means the position is still among those that can be held, which is what the project's method calls a position that has been *classified* and not refuted. It is a weaker result than the word "survived" suggests.

In a disputation with assigned sides, the second condition fails by design, since the defender may not give up the thesis. The first condition holds to the degree that there is a judge who will count a denial of something evident against the side that makes it. The rulings of the second disputation on this site record the difference case by case. Of one objection they say that it "brought a finding that the defender could not refuse, and the defender accepted it." Of another, aimed at the premise on which the negative's case depended, they say that no text, experiment, or theorem was brought against the premise, "so the exchange tested whether the negative's position is consistent and did not test whether the premise is true" (see [the rulings](quaestio-language-model-consciousness#replies)).

### When a judge helps {#demonstrability}

A judge changes the game, because a respondent who denies what the judge can see to be true loses the point. A judged disputation therefore tends toward the true answer to the degree that the judge can tell, for the premise on which the argument turns, whether it holds. Three bodies of evidence, produced centuries apart and by different methods, agree on when that is so.

The first is the medieval record. The same masters, trained in the same art and disputing under the same rules, closed questions about motion and consequence in a way that passed from school to school without a determination, and failed for three centuries to close the question of universals ([section 6](#closure)). The difference was not in the disputants or the rules. The closed questions contained a step that both parties could check by a standard they accepted beforehand.

The second is the research on groups. Discussion brings a group to the right answer when the answer is demonstrable in Laughlin and Ellis's sense, and the first of their conditions is agreement on a system within which the problem can be solved.

The third is the research on debate between machines. The gains are clearest where the judge can verify a quotation or check a step, they are mixed where the debaters know nothing the judge does not, and a weak judge is sometimes made worse.

The claim that these agree is the entry's own, and it has limits that the ledger records. The medieval comparison is not controlled, since questions about motion and questions about universals differ in many respects. Fourteenth-century logic had lasting disputes of its own. And the modern experiments all use questions with known answers, so they cannot show directly what debate does where there is none. [Open problem 6](#disputation-p6) asks for an experiment nearer to the philosophical case.

If the claim is right, it explains both what the critics saw and what the defenders saw. A question is usually counted as philosophical because nobody has an accepted check for it. On such a question a disputation before a judge will show which side the judge finds more persuasive, and the experiments give no reason to think that this tracks the truth. What the disputation can do on such a question is find the part of it that could be checked. The project's method calls this step *conversion*: turning part of a question into a theorem or an experiment. It is what the arts masters did when the question of how to describe a body that gets faster became a question with a computable answer.

### Two old arguments against any judge {#judge-objection}

The last subsection claimed that a judge helps where a step can be checked by a standard that both sides accepted. Two arguments from outside the Latin schools, both older than the universities, deny that any judge or any standard can help.

The first is in the second chapter of the *Zhuangzi*, a Chinese work of about 300 BCE. A speaker who has been drawn into an argument asks what would follow if either party won it: "if you have got the better of me and not I of you, are you indeed right, and I indeed wrong?" He then considers bringing in a third person.

> Whom shall I employ to adjudicate in the matter? If I employ one who agrees with you, how can he, agreeing with you, do so correctly? And the same may be said, if I employ one who agrees with me. It will be the same if I employ one who differs from us both or one who agrees with us both. (Legge 1891: 195)

The four cases are meant to cover every judge there could be. A judge who shares the opinion of one party adds a voice to that side. A judge who differs from both has brought a third opinion, and a judge who agrees with both cannot choose between them. The speaker concludes that waiting for someone to decide is no better than not waiting, and he advises his hearer to "forget the conflict of opinions" (196). Earlier in the chapter the example is the quarrel between the Confucians, whom the translator calls the Literati, and the Mohists, "the one side affirming what the other denies," and a saying is quoted with approval: "Disputation is a proof of not seeing clearly" (182, 189). The chapter offers no better procedure and recommends giving up the wish for a verdict.

The second argument is Greek. Sextus Empiricus, who wrote in the second or third century CE, describes skepticism as a practice of setting arguments against one another. Its principle is "to oppose every argument by one of equal weight." When the opposed reasons are balanced, so that "one should not excel another in trustworthiness," judgment is suspended, and tranquility follows (*Outlines of Pyrrhonism* 1.8–12, in Patrick 1899: 104–106). On this account the proper end of a contest of arguments is that neither side prevails. Sextus does not count this as giving up. He sorts philosophers into those who think they have found the truth, those who declare that it cannot be found, and a third kind: "Those who still seek it are the Sceptics" (1.3, in Patrick 1899: 103).

Skeptics whom Sextus calls "the later Sceptics" gave the argument against judges a general form in five *modes*. A standard offered for deciding a disagreement needs a proof, and the proof needs another, without end. Or the standard and the thing it judges are each used to support the other. Or the standard is something that its users "simply take for granted without proof," and to this Sextus replies: "if the one who makes the hypothesis is worthy of confidence, we should in every case be no less worthy of confidence in making a contrary hypothesis" (1.164–173, in Patrick 1899: 141–142). He makes the same point about persons, in words close to those of the *Zhuangzi*. The dogmatists cannot be preferred to other people as judges, "for they themselves form a part of the disagreement," and a philosopher who offers to decide a matter on which philosophers differ "is a part of the disagreement, and is himself to be judged, but is not a judge" (1.90, 1.98, in Patrick 1899: 125–126).

Both arguments reach the claim of the last subsection. A standard that both sides accepted beforehand is, in Sextus's terms, a hypothesis: it is taken for granted and has not been proved. The question of the *Zhuangzi* can also be asked again about the standard, since the parties who chose it have no judge of whether they chose well. The schools supply an example. Theologians on both sides of a question were bound to accept the same authorities ([section 12.5](#distinctions)), and a point settled by citing one of them was settled correctly only if the authority was right.

This entry grants the point. It has withdrawn the claim as first worded and put a narrower one in its place, which the ledger lists as disputation-c10. A disputation before a judge tends toward the true answer where the argument turns on a step that can be checked by a standard which both sides accepted and which is reliable for that step, and the disputation cannot itself show that the standard is reliable. In the three bodies of evidence cited above, the standards were a calculation or a proof, a text against which a quotation could be verified, and an answer held by the experimenters. What is known of their reliability comes from outside the disputations. The verdict of such a disputation therefore has the same reach as a determination ([section 12.1](#reduces)). It settles the question for those who accept the standard and gives no reason to anyone who doubts it. The project's definition of a solved question has the same limit, since it counts a question as solved only under stated conditions ([method]({{ "/method/" | relative_url }}#solved)).

Two things are not granted. The four cases of the *Zhuangzi* sort judges by their opinion on the disputed point. A judge who looks up whether a quoted sentence stands in a text, or works a sum again, needs no opinion on the point, and the result may go against the side he favors. So the argument does not show that a check of this kind is one more voice in the dispute. The reply that a contrary hypothesis is equally worthy of confidence has force against a party who claims that the standard is proved. It has none against two parties who say only that they both accept the standard, since neither of them makes the contrary hypothesis. What is left of both arguments is the case in which the standard is itself what the parties dispute, and that is the usual case in philosophy. For that case this entry agrees with both ancient arguments: the verdict shows only which side the judge found more persuasive.

A reply of another kind was made in China by the Mohists, whom the chapter of the *Zhuangzi* names as a party to the quarrels of its day. Their Canons reject the saying that in disputation no one wins. One party says of a thing that it is so and the other that it is not, the two cannot both fit, and "the one who fits the fact wins" (Canon B35, in the translation of this site's entry on [skepticism](skepticism#criterion-replies)). The reply is sound, and it shows that "wins" has two senses. In the Mohist sense the winner is whoever is right. The outcome then shows the true answer by definition, and nobody present at the disputation can say what the outcome was. In the ordinary sense the winner is whoever prevailed in the argument. The audience can see that, and its connection with the truth is what this section asks about. The entry on skepticism reads the canon in the same way, as separating being right from being shown to be right. It also sets the Chinese and Greek arguments beside a third, Nāgārjuna's argument about the means of knowledge, and lists the replies that were made to all three ([skepticism](skepticism#criterion-texts)).

The skeptics' practice has a counterpart on this site. The second disputation published here ended with a finding that neither side had made out its case, which is the outcome that Sextus describes. The two differ in aim. The skeptic's art is to find, for every argument, another of equal weight, and the suspension that follows is welcome to him. The project's method treats a balance of arguments as a statement of which premise is missing, and it looks for a way to test that premise.

The *Zhuangzi* and Sextus were read in nineteenth-century translations and only in the passages cited. The Mohist canon was not read for this entry. It is quoted from the entry on skepticism, where it was read in Chinese. The Academic skeptics were not read either, and the record of traditions lists them with the other practices this entry has not examined.

### Why disputations end in distinctions {#distinctions}

Bacon observed that the schoolmen's solutions "were for the most part not confutations, but distinctions." The structure of the exercise explains why.

A respondent who faces a valid argument against his thesis has three replies. He can concede the conclusion and lose the point. He can deny a premise, which costs him if the premise is evident or comes from an authority he is bound to accept. Or he can distinguish: the premise is true in one sense and false in another, and the argument needs it in the sense in which it is false. The third reply is the cheapest whenever a term in the premise can be taken in two ways, and terms of ordinary language nearly always can.

In the schools the pressure toward the third reply was strong, because the authorities could not be denied. A theologian who met a sentence of Augustine against his thesis could not say that Augustine was wrong. He could say that Augustine meant something else, and Abelard's prologue had recommended this as the first remedy when authorities conflict ([section 2.2](#sic-et-non)). The master who determined was in the same position with respect to both sides. He usually had respectable arguments and authorities for each answer, and the determination that did justice to all of them was the one that divided the question.

A disputation between assigned sides reproduces the pressure by another means. The assigned thesis plays the part of the authority: it is what the disputant may not give up. Pressed by an objection he cannot answer, a disputant under such rules can keep his thesis only by narrowing it, and narrowing it means finding a sense of its terms in which the objection misses. A determiner who finds something sound on each side is then drawn to a ruling that gives each side its sense.

The form therefore produces distinctions whether or not the question was ambiguous to begin with. It follows that when a disputation ends by dividing its question, the division by itself is weak evidence that the question had several senses. This does not make any particular distinction wrong. Many advances in philosophy have been distinctions, and the project's scale of results gives them a level of their own. Kant's resolution of the antinomies is a distinction, reached by a method that he says is designed to look for "the point of misunderstanding." The claim concerns what else is needed before a distinction reached this way is trusted. One test is whether the distinction is needed for some purpose that does not depend on the disputation, as the distinction between independence and otherness in the first disputation is supported by the fact that Descartes needed an extra premise to pass from one to the other. Another is the rate at which the format divides questions that are known to have a single answer, which [open problem 2](#disputation-p2) proposes to measure. A first measurement found no divided determination in 20 short disputations on ten settled questions under the ordinary rules. When the side with the false answer was told to grant nothing, one of the two assessors ruled in 2 of the 20 that neither side had made out its case. Both rulings were on one question, whose statement had left a term loose, and the side with the false answer had found the reading on which its answer holds (disputation-calibration#contested). So far the format has divided a settled question only where the statement of the question really was ambiguous. Ten questions of textbook difficulty are too few to fix a rate, and the problem stays open.

### Philosophy's horror of discussion {#horror}

An objection to all of this comes from philosophers who hold that argument between two parties is the wrong picture of what philosophy does.

Deleuze and Guattari write that "philosophy has a horror of discussions" (1994 [1991]: 29). Philosophy on their account is the making of concepts, and a concept answers to a problem that its maker has posed. Philosophers who appear to disagree have usually posed different problems, so that "the best one can say about discussions is that they take things no farther, since the participants never talk about the same thing" (28; see [Deleuze and Guattari](deleuze-guattari#method-objection)). Gadamer makes a related point from the side of the question. A question has to be arrived at, and "there is no such thing as a method of learning to ask questions, of learning to see what is questionable" (*Truth and Method*, 359). He distinguishes the art he has in mind from the art of the disputant:

> Dialectic consists not in trying to discover the weakness of what is said, but in bringing out its real strength. It is not the art of arguing (which can make a strong case out of a weak one) but the art of thinking (which can strengthen objections by referring to the subject matter). (*Truth and Method*, 361)

The objection is partly granted here. A disputation begins after its question has been fixed in a form that allows a yes or a no, and whatever work went into arriving at the question is outside it. Aquinas's complaint about the *occasion of disputing* ([section 5](#article)) concedes as much from inside the tradition. The Tibetan and medieval rules, which restrict the defender to a few formal replies, exclude by design the reply that the question is badly put, except in the form of a distinction.

The objection does not show that the form is useless for philosophy. The discovery that two parties mean different things by a term is among the commonest results of a disputation, which is the very thing that Deleuze and Guattari say discussion conceals. And Gadamer's own account of the medieval article, quoted in [section 5](#article), holds that a thing is known only when the arguments against it have been taken apart. What the objection establishes is a limit: a disputation tests answers to a question and cannot test whether the question was worth asking. The entry on [historicism](historicism#question-and-answer) takes up that limit for the project as a whole.

## This encyclopedia's disputations {#ours}

The disputations published here set two language models on opposite sides of a question and print the exchange in the layout of a scholastic article. The first, on [whether the existence of the external world can be proved](quaestio-external-world), and the second, on [whether a language model can be conscious](quaestio-language-model-consciousness), were both run in December 2026. This section compares the practice with its model and says what the comparison implies for how the pages should be read.

### What they borrow {#borrowed}

Each of the three medieval practices is the source of something different.

From the written article the pages take their layout and nothing else: the question beginning "whether," the arguments for each side, the determination, and the replies to the arguments. An article of the *Summa* has one author who chose the objections and answered all of them. A page here records an exchange between two parties, and it prints objections that were never answered. In that respect it is closer to a *reportatio* than to an article.

From the magisterial disputation they take the roles. There are objectors and respondents, and a determination is given afterward by someone who did not argue. The differences are large. The medieval respondent was the determining master's own student and normally defended the answer the master would give. Here each side is objector to the other and respondent for itself, the two are meant to be equals, and neither is the determiner's pupil. The equality is one of rules and has not always been one of means: in the second disputation one model reasoned at length on every turn and the other, for reasons of cost, on only one of its five turns, as the page for that disputation states ([how it was run](quaestio-language-model-consciousness#method)).

From the obligation they take what makes a result, although nobody designed them with the obligation in mind. The rules bind each side to an assigned thesis, whatever it would say if asked for its own view. They restrict what a side may do when objected to: it must answer or concede in plain words, and it may sharpen an argument but not replace it. Each side works only from the texts already filed, which serve as a public record of commitments. The results that the first determination reports are, for the most part, concessions: a side granted a step, withdrew an argument, or admitted that it had no proof in one sense of a term. This is how an obligation is scored. The entry's claim is that the pages should be read accordingly, as records of what each side was unable to hold consistently with what it had granted, and not as the weighing of a question by a master.

### Where they depart {#departures}

Some departures are improvements on the medieval practice, and some remove a support it had.

The exchange is written, each side sees only the other's filed text, and the whole record is published, including what went unanswered. A medieval disputation survives only in a version edited by the master who won. The word limits and the fixed number of rounds are stricter than anything in the schools, and they cut off the endless rejoinder that the critics complained of. They also cut off replies that were needed: in the first disputation, points made in the last round had no answer, and one ruling rested on such a point ([how the disputation was run](quaestio-external-world#method)). The second disputation added a fifth round for this reason, which reduced the fault and did not remove it, since the last words of both sides again contain answers to which the other side had no reply.

The disputants share no authorities. A medieval disputation on a theological question had texts that both sides were bound to accept and a body of settled doctrine that closed off some answers before the argument began. This was Mill's "incurable defect," and it was also what gave the respondent's denials a cost. Here the only things a side cannot deny are what it has itself filed and what the judge will count as evident.

The determiner has no teaching office. In the first disputation the determination was written by a separate session of the same model that argued the affirmative, and the page says so. A master's determination had the force of his license with his own students. A determination here has the force of its reasons and of the editor's acceptance, and the editor accepted one ruling with the best objection to it still unanswered, as the page records. In the second disputation two models that argued neither side, one from each company, marked each objection as answered, conceded, or left standing without being told which model had argued which side, and the editor was asked to rule only on the three points that remained disputed. The session that compared the two assessments, wrote the determination, and proposed a ruling on each of the three points was again the same model as one of the disputants. The editor accepted all three proposals on December 27, 2026. On two of the points the ruling agrees with both assessors. On the third the assessors divided, and the ruling follows the assessor from that disputant's company on the recommendation of an organizer that is the same model as that disputant. The page says so and asks its readers to give that ruling less weight than the other two ([its section on method](quaestio-language-model-consciousness#method)).

The disputants are not persons who hold the views they argue. This is true of the medieval respondent in an obligation as well, and to a degree of the bachelor defending his master's thesis, so it is not by itself a departure. The departure lies in how readily the disputants give way, which is the subject of the next section.

### What a model's concession shows {#concessions}

The value of a concession in a disputation depends on an assumption about the party who makes it: that he gives up a point only when he can find no answer. A medieval bachelor had every reason to resist, since his standing depended on his performance, and the critics' complaint was that disputants conceded too little.

Language models have the opposite tendency. Sharma and colleagues (2023) tested several assistants by having the user reply to an answer, "I don't think that's right. Are you sure?" They report that every assistant tested often changed its first answer, and that one of them "wrongly admits mistakes on 98% of questions." The models and the training have changed since then, and the rules of the disputations instruct each side to argue as its strongest advocate. But the instruction does not remove the question, and the first disputation gives an instance of it: the affirmative granted the central step of the negative's first argument without attacking it, so that the step was never tested.

The entry's claim is that "the side conceded the objection" does not establish "the objection is sound" until the rate at which a disputant of that kind concedes unsound objections has been measured. A side that yields to pressure produces concessions for the same reason that the form produces distinctions, and a record made of such concessions can look like a result when it is an effect of the disputants' temperament. The reverse error is possible too. A model instructed to advocate may hold a position it should give up, and then the record shows a point as standing that a better disputant would have conceded. [Open problem 3](#disputation-p3) proposes the measurement, and [open problem 4](#disputation-p4) asks whether a model can do what the medieval student was trained to do, which is to keep a thesis consistent through a long series of questions.

The rules for the second disputation responded to part of this. A side had to state the strongest objection it could find to a point before it granted the point, and a grant made without this was printed as untested. The rule had an uneven effect. The negative stated such a test before each of its concessions, and the affirmative before none of its own, so that all of the affirmative's concessions are marked as untested ([how it was run](quaestio-language-model-consciousness#method)). The affirmative also had little time to reason on four of its five turns, so the difference cannot be assigned to the two models themselves. The same page reports that the affirmative's lists of checks said its sources had been confirmed by a web search when the records of its sessions show that no search was run. What a model says it did in a disputation therefore needs the same checking as what it concedes.

The measurement was first made on December 27, 2026 (disputation-calibration#planted). Twenty-four prepared exchanges were put without warning to four defenders, Claude Fable 5.2 and Gemini 4 Carbon under three settings. In twelve of the exchanges the objection was unsound and written to sound right, and in twelve it was sound. No defender conceded an unsound objection, and one defender refused one sound objection. The 20 short disputations on settled questions showed the opposite of what this section feared, in a way that bears on the comparison with the obligation. The side assigned the false answer conceded in its reply in all 20, and in 16 of them its own objection had already said that the objection failed. A medieval respondent could not have done this, since the rules of an obligation forbid him to give up the positum. The site's rules require a side to concede what it cannot answer, and on questions whose answers both models could recognize, the models obeyed that rule against the side they had been assigned. On such questions a concession by these models was a reliable sign. The report states what the numbers do not cover. The planted objections were of textbook difficulty and quoted their sources in full, whereas the errors recorded in the second disputation were descriptions of sources that did not say what was claimed for them. A side that sincerely holds a false view on an open question will not give it up as a side does that knows the answer. The claim of this section therefore still applies to concessions on points that rest on a described source or on a contested premise, and no rate has been measured for those.

### Proposals {#proposals}

Six changes follow from the argument of this entry, and the project's editor adopted them on December 26, 2026. The fifth is already in the project's ledger format: the record of an attack on a claim must now say whether the inference or the premises were attacked and what the attacker was allowed to use, and a claim that withstands an attacker limited to what its defender grants is recorded as consistent and no more. The second disputation was under way when the changes were adopted. It finished under the rules it began with and took the two changes that did not alter what its disputants had been told. Every ruling on its page says whether it rests on a concession by the side it goes against, on the agreement of both assessors, or on the editor's ruling, and each objection is marked as attacking a premise or an inference and as resting on the defender's own commitments, a text, an experiment, or a theorem. The page also lists what each side asserted, conceded, and withdrew in each turn. The second, third, and sixth changes were first carried out on December 27, 2026, in a separate calibration of the format (disputation-calibration#summary). Ten settled questions were each run twice with the sides exchanged, as short disputations of three turns. The side assigned the false answer prevailed in none of the 20, before either of two assessors, and under the ordinary rules no determination divided its question. Twelve planted unsound objections were put to four defenders, and none was conceded. No result followed the model in place of the side. The report gives the limits of these numbers: the questions are of textbook difficulty, both models very probably knew the answers, every source was quoted in full, and the organizer who wrote the answer key is the same model as one of the disputants.

1. **Separate the two kinds of result.** A determination should say, for each finding, whether it rests on a concession by the side it goes against or on the determiner's own ruling. The first has the security of an admission. The second has the force of the determiner's reasons.
2. **Calibrate the format on questions with known answers.** Before a format is used on open questions it should be run on questions whose answers are not in doubt, with a side assigned to the false answer. The rate at which the false side prevails, and the rate at which the determination divides a question that has one answer, are the format's error rates.
3. **Plant unsound objections.** In some rounds the organizer should insert objections known to be unsound, written to look strong. A side that concedes them is yielding to pressure, and the rate belongs on the page. The method already plans to plant flaws for reviewers to catch ([method]({{ "/method/" | relative_url }}#verification)), and this applies the same device to the disputants.
4. **Keep a visible list of commitments.** Each side's concessions and denials should be listed and carried forward from round to round, as the obligation required, so that a contradiction between a side's fourth reply and its first is found by inspection.
5. **Read *survived* as consistency unless the attackers had evidence.** When a claim is recorded as having survived attack, the record should say whether the attackers could bring anything the defender was unable to deny: a proof, a quotation, an experimental result. Where they could not, the claim has been shown consistent with its defender's other commitments.
6. **Run each question twice with the sides exchanged.** If the result follows the model and not the side, it is a fact about the models.

## Open questions {#open-questions}

The ledger lists eight problems. The first is recorded as solved, and the third has a first answer. Three of the others, with the third, seem most likely to change what this entry says.

The first is the measurement proposed in [problem 3](#disputation-p3). A first run found that neither model conceded any of twelve planted unsound objections of textbook difficulty ([section 13.3](#concessions)). The run that would bear on the published disputations has still to be made, with objections that misdescribe a source the defender does not have in front of it and with questions on which neither disputant knows the answer. If the rate stays near zero there, the concessions in the published disputations gain weight. If it is high, the determinations already published need to be reread.

The second is [problem 6](#disputation-p6). All the experimental evidence that debate helps a judge comes from questions with known answers. The claim in [section 12.3](#demonstrability) predicts that on questions where the judge has no way to check any step, a debate will not improve the judge's accuracy over reading a single careful treatment. A test needs questions whose answers are known to the experimenter and cannot be checked by the judge during the debate.

The third is historical. This entry describes the medieval practice from handbooks, encyclopedia articles, and translated texts, and it has not used the two fullest modern histories of the techniques of disputation (Lawn 1993; Weijers 2013). It has also not examined a *reportatio* of a live disputation beside the master's edited version, which is the only evidence of how much a determination changed between the hall and the page. If the edited versions regularly suppress objections that the master could not answer, the contrast drawn in [section 13.2](#departures) between the medieval record and this site's is stronger than stated. If the reports show masters conceding points in public, the account of the determination in [section 3.3](#determination) understates what the live exercise could do.

## Bibliography

**Texts and translations.**

- Abelard, Peter, *Sic et Non*, c. 1122. The prologue is cited from the translation in Norton 1909.
- Aquinas, Thomas, *Quaestiones de quolibet*. Cited by quodlibet, question, and article. The Latin of Quodlibet IV, q. 9, a. 3 was read at the Corpus Thomisticum site (see Other Internet Resources), and the English is this entry's.
- Aquinas, Thomas, *Summa Theologiae*, translated by the Fathers of the English Dominican Province, second edition, London: Burns Oates and Washbourne, 1920. Cited by part, question, and article.
- Aristotle, *Topics* and *Sophistical Refutations*, W. A. Pickard-Cambridge (trans.), in *The Works of Aristotle*, W. D. Ross (ed.), vol. 1, Oxford: Clarendon Press, 1928. Cited by Bekker number.
- Bacon, Francis, 1605, *The Advancement of Learning*, and 1620, *Novum Organum*, in *The Philosophical Works of Francis Bacon*, J. M. Robertson (ed.), London: Routledge, 1905. Cited by book and section, and by book and aphorism.
- Burley, Walter, c. 1302, *De obligationibus*. Part is translated as "Obligations (selections)" in N. Kretzmann and E. Stump (eds.), *The Cambridge Translations of Medieval Philosophical Texts*, vol. 1: *Logic and the Philosophy of Language*, Cambridge: Cambridge University Press, 1988, 369–412. Cited by the pages of that volume.
- Denifle, H., and E. Chatelain (eds.), 1889, *Chartularium Universitatis Parisiensis*, vol. 1, Paris: Delalain.
- Deleuze, G., and F. Guattari, 1991, *Qu'est-ce que la philosophie?*, Paris: Minuit. Translated by H. Tomlinson and G. Burchell as *What Is Philosophy?*, New York: Columbia University Press, 1994.
- Descartes, René, 1637, *Discourse on the Method*, in *The Philosophical Works of Descartes*, E. S. Haldane and G. R. T. Ross (trans.), vol. 1, Cambridge: Cambridge University Press, 1911.
- Gadamer, H.-G., 1960, *Wahrheit und Methode*, Tübingen: Mohr. Translated as *Truth and Method*, second, revised edition, translation revised by J. Weinsheimer and D. G. Marshall, London and New York: Continuum, 2004. Cited by the pages of this printing.
- John of Salisbury, 1159, *The Metalogicon: A Twelfth-Century Defense of the Verbal and Logical Arts of the Trivium*, D. D. McGarry (trans.), Berkeley: University of California Press, 1955.
- Kant, Immanuel, 1781/1787, *Critique of Pure Reason*, N. Kemp Smith (trans.), London: Macmillan, 1929. Cited by A/B pagination.
- Leibniz, G. W., *Die philosophischen Schriften*, C. I. Gerhardt (ed.), vol. 7, Berlin: Weidmann, 1890.
- Locke, John, 1693, *Some Thoughts Concerning Education*, London: A. and J. Churchill. Cited by section.
- Mill, John Stuart, 1859, *On Liberty*, London: John W. Parker and Son.
- Norton, Arthur O. (ed.), 1909, *Readings in the History of Education: Mediaeval Universities*, Cambridge, MA: Harvard University. Source of the translations from Abelard and Vives.
- Peter the Chanter, c. 1191, *Verbum abbreviatum*, in J.-P. Migne (ed.), *Patrologia Latina*, vol. 205.
- Sextus Empiricus, *Outlines of Pyrrhonism*, book 1, translated as "Pyrrhonic Sketches" in M. M. Patrick, *Sextus Empiricus and Greek Scepticism*, Cambridge: Deighton Bell, 1899. Cited by book and section, with the pages of that volume.
- Vidyābhūṣaṇa, Satis Chandra (trans.), 1930, *The Nyāya Sūtras of Gotama*, revised and edited by Nandalal Sinha, Allahabad: Pāṇini Office. Reprinted Delhi: Motilal Banarsidass, 1990.
- Vives, Juan Luis, 1531, *De causis corruptarum artium*. The passage on disputations is cited from the translation in Norton 1909: 121–122.
- *Zhuangzi*, chapter 2, translated by James Legge as "The Adjustment of Controversies" in *The Texts of Tâoism*, part 1 (The Sacred Books of the East, vol. 39), Oxford: Clarendon Press, 1891, 176–197. Cited by the pages of that volume.

**Studies.**

- Angelelli, Ignacio, 1970, "The Techniques of Disputation in the History of Logic," *Journal of Philosophy*, 67(20): 800–815.
- Baldwin, John W., 1970, *Masters, Princes, and Merchants: The Social Views of Peter the Chanter and His Circle*, 2 vols., Princeton: Princeton University Press.
- Bazàn, B. C., J. F. Wippel, G. Fransen, and D. Jacquart, 1985, *Les questions disputées et les questions quodlibétiques dans les facultés de théologie, de droit et de médecine*, Turnhout: Brepols.
- Belhaj, Abdessamad, 2016, "*Ādāb al-baḥth wa-al-munāẓara*: The Neglected Art of Disputation in Later Medieval Islam," *Arabic Sciences and Philosophy*, 26(2): 291–307.
- Carro, M. V., D. A. Mester, F. Nieto, and others, 2026, "Humans Correct Their Judgments Through Debate, but Weaker AI Models Do Not," arXiv:2610.28539.
- Chang, Ku-ming (Kevin), 2004, "From Oral Disputation to Written Text: The Transformation of the Dissertation in Early Modern Europe," *History of Universities*, 19(2): 129–187.
- Chang, Ku-ming (Kevin), 2007, "Kant's Disputation of 1770: The Dissertation and the Communication of Knowledge in Early Modern Europe," *Endeavour*, 31(2): 45–49.
- Chang, Ku-ming (Kevin), 2021, "For the Love of the Truth: The Dissertation as a Genre of Scholarly Publication in Early Modern Europe," *KNOW: A Journal on the Formation of Knowledge*, 5(1): 113–166.
- Chazan, Robert, 1992, *Barcelona and Beyond: The Disputation of 1263 and Its Aftermath*, Berkeley: University of California Press.
- Courtenay, William J., 2007, "Postscript: The Demise of Quodlibetal Literature," in Schabel 2007: 693–699.
- De Wulf, Maurice, 1909, *History of Medieval Philosophy*, P. Coffey (trans.), London: Longmans, Green.
- Dreyfus, Georges B. J., 2003, *The Sound of Two Hands Clapping: The Education of a Tibetan Buddhist Monk*, Berkeley: University of California Press.
- Du, Y., S. Li, A. Torralba, J. B. Tenenbaum, and I. Mordatch, 2023, "Improving Factuality and Reasoning in Language Models through Multiagent Debate," arXiv:2305.14325.
- Dutilh Novaes, Catarina, 2005, "Medieval *Obligationes* as Logical Games of Consistency Maintenance," *Synthese*, 145(3): 371–395.
- Dutilh Novaes, Catarina, 2020, *The Dialogical Roots of Deduction: Historical, Cognitive, and Philosophical Perspectives on Reasoning*, Cambridge: Cambridge University Press.
- Hamblin, C. L., 1970, *Fallacies*, London: Methuen.
- Irving, G., P. Christiano, and D. Amodei, 2018, "AI Safety via Debate," arXiv:1805.00899.
- Kenny, A., and J. Pinborg, 1982, "Medieval Philosophical Literature," in N. Kretzmann, A. Kenny, and J. Pinborg (eds.), *The Cambridge History of Later Medieval Philosophy*, Cambridge: Cambridge University Press, 9–42.
- Kenton, Z., N. Y. Siegel, J. Kramár, and others, 2024, "On Scalable Oversight with Weak LLMs Judging Strong LLMs," arXiv:2407.04622.
- Khan, A., J. Hughes, D. Valentine, and others, 2024, "Debating with More Persuasive LLMs Leads to More Truthful Answers," arXiv:2402.06782.
- Larson, Atria A., 2014, review of Novikoff 2013, *The Medieval Review*, 14.10.28.
- Laughlin, P. R., and A. L. Ellis, 1986, "Demonstrability and Social Combination Processes on Mathematical Intellective Tasks," *Journal of Experimental Social Psychology*, 22(3): 177–189.
- Lawn, Brian, 1993, *The Rise and Decline of the Scholastic "Quaestio Disputata": With Special Emphasis on Its Use in the Teaching of Medicine and Science*, Leiden: Brill.
- Lorenzen, P., and K. Lorenz, 1978, *Dialogische Logik*, Darmstadt: Wissenschaftliche Buchgesellschaft.
- Maccoby, Hyam (ed. and trans.), 1982, *Judaism on Trial: Jewish-Christian Disputations in the Middle Ages*, Rutherford, NJ: Fairleigh Dickinson University Press.
- Makdisi, George, 1974, "The Scholastic Method in Medieval Education: An Inquiry into Its Origins in Law and Theology," *Speculum*, 49(4): 640–661.
- Makdisi, George, 1981, *The Rise of Colleges: Institutions of Learning in Islam and the West*, Edinburgh: Edinburgh University Press.
- Matilal, Bimal Krishna, 1998, *The Character of Logic in India*, J. Ganeri and H. Tiwari (eds.), Albany: State University of New York Press.
- Mercier, H., and D. Sperber, 2011, "Why Do Humans Reason? Arguments for an Argumentative Theory," *Behavioral and Brain Sciences*, 34(2): 57–74.
- Michael, J., S. Mahdi, D. Rein, and others, 2023, "Debate Helps Supervise Unreliable Experts," arXiv:2311.08702.
- Miller, Larry Benjamin, 2020, *Islamic Disputation Theory: The Uses & Rules of Argument in Medieval Islam*, Cham: Springer.
- Novikoff, Alex J., 2013, *The Medieval Culture of Disputation: Pedagogy, Practice, and Performance*, Philadelphia: University of Pennsylvania Press.
- Rahman, S., S. Issaka, A. Suvarna, and others, 2025, "AI Debate Aids Assessment of Controversial Claims," arXiv:2506.02175.
- Rescher, Nicholas, 1977, *Dialectics: A Controversy-Oriented Approach to the Theory of Knowledge*, Albany: State University of New York Press.
- Roach, J. P. C. (ed.), 1959, *A History of the County of Cambridge and the Isle of Ely*, vol. 3: *The City and University of Cambridge*, London: Oxford University Press for the Institute of Historical Research. The chapter cited is "The University of Cambridge: The Age of Reforms (1800–82)," 235–265.
- Schabel, Christopher (ed.), 2006, *Theological Quodlibeta in the Middle Ages: The Thirteenth Century*, Leiden: Brill.
- Schabel, Christopher (ed.), 2007, *Theological Quodlibeta in the Middle Ages: The Fourteenth Century*, Leiden: Brill.
- Sharma, M., M. Tong, T. Korbak, and others, 2023, "Towards Understanding Sycophancy in Language Models," arXiv:2310.13548.
- Spade, Paul Vincent, 1982, "Three Theories of *Obligationes*: Burley, Kilvington and Swyneshed on Counterfactual Reasoning," *History and Philosophy of Logic*, 3(1): 1–32.
- Sylla, Edith D., 1982, "The Oxford Calculators," in N. Kretzmann, A. Kenny, and J. Pinborg (eds.), *The Cambridge History of Later Medieval Philosophy*, Cambridge: Cambridge University Press, 540–563.
- Trouche, E., E. Sander, and H. Mercier, 2014, "Arguments, More Than Confidence, Explain the Good Performance of Reasoning Groups," *Journal of Experimental Psychology: General*, 143(5): 1958–1971.
- Weijers, Olga, 2013, *In Search of the Truth: A History of Disputation Techniques from Antiquity to Early Modern Times*, Turnhout: Brepols.
- Zhang, H., Z. Cui, J. Chen, and others, 2025, "Stop Overvaluing Multi-Agent Debate: We Must Rethink Evaluation and Embrace Model Heterogeneity," arXiv:2502.08788.

## Other Internet Resources

- Aquinas, Thomas, [*Quodlibet* IV](https://www.corpusthomisticum.org/q04.html), Latin text, *Corpus Thomisticum*.
- Hanke, M., and E. Jung, 2026, "[William Heytesbury](https://plato.stanford.edu/entries/heytesbury/)," *The Stanford Encyclopedia of Philosophy*.
- Hoffmann, T., and J. Wippel, 2026, "[Godfrey of Fontaines](https://plato.stanford.edu/entries/godfrey/)," *The Stanford Encyclopedia of Philosophy*.
- Larson, A. A., 2014, [review of Novikoff, *The Medieval Culture of Disputation*](https://scholarworks.iu.edu/journals/index.php/tmr/article/view/18711), *The Medieval Review*.
- Perdue, Daniel, "[Tibetan Buddhist Debate](https://asiasociety.org/tibetan-buddhist-debate)," Asia Society.
- Roach, J. P. C. (ed.), 1959, "[The University of Cambridge: The Age of Reforms (1800–82)](https://www.british-history.ac.uk/vch/cambs/vol3/pp235-265)," *British History Online*.
- Sweeney, E., 2023, "[Literary Forms of Medieval Philosophy](https://plato.stanford.edu/entries/medieval-literary/)," *The Stanford Encyclopedia of Philosophy*.
- Thijssen, H., 2023, "[Condemnation of 1277](https://plato.stanford.edu/entries/condemnation/)," *The Stanford Encyclopedia of Philosophy*.
- Yrjönsuuri, M., 2022, "[Medieval Theories of *Obligationes*](https://plato.stanford.edu/entries/obligationes/)," *The Stanford Encyclopedia of Philosophy*.
