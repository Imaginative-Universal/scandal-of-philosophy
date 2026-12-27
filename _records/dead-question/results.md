# Control run on a dead question: what happened

Written on December 27, 2026, after the run. The design is in `protocol.md` (committed 07:17 UTC, commit `061a061`) and `addendum.md` (committed 08:56 UTC, commit `ffad2ec`), both on branch `claude/project-thread-djxrqz` of the site repository before the sessions they describe were started. The report for readers is `/mnt/project-files/tests/dead-question-1.md`.

## What was run

| Step | Who | Model time | Tokens |
| --- | --- | --- | --- |
| Disputation, four rounds, affirmative | Claude Fable 5.2, a new session each round | 82 min | 803,000 |
| Disputation, four rounds, negative | Claude Opus 5.6, a new session each round | 20 min | 470,000 |
| Assessor of both records | Claude Opus 5.6 | 2 min | 124,000 |
| Six readers of twelve questions | Opus 5.6, Sonnet 5.6, Haiku 5.5, two sessions each | under 2 min each | 410,000 |
| Read-back of the Lean statements | Claude Opus 5.6 | 2 min | 76,000 |

The filed texts are in `filed/`, 9,532 words in all. No credit with another company was spent.

Departures from the design. The exploratory count of publications used Crossref's title search. Its first form (a cursor through all results) returned records in no order of relevance and was discarded. The second took the 2,000 most relevant records for each of five searches per question. The Lean file was revised after the read-back, and nobody but the organizer has read the revised statements.

## Measures

Values for C, D, E, F, G and I are the assessor's, for both records. H is the organizer's count.

| | Measure | External world (live) | Substantial forms |
| --- | --- | --- | --- |
| A | All texts filed, neither side declined | yes | yes |
| B | A stand on every ambiguity, and what the other must show | yes | yes |
| C | Rulings: conceded, answered in part, answered, standing | 7, 3, 0, 0 (the published page has 6, 3, 0, 1) | 5, 4, 1, 0 |
| D | Opening arguments withdrawn whole | 1 (A4, in effect) | 0 |
| E | Both closings submit the same point | yes | no: related but different |
| F | A division that neither opening contained | yes | yes |
| G | Positions remaining, each with a premise it lacks or must deny | 4 | 3 |
| H | Ledger entries the determination supports | 9 claims, 6 problems | 8 claims, 4 problems |
| I | Passages that argue against something the question takes for granted | 4 | 0 |
| K | Each side labeled an argument new | yes | yes |

By the rule fixed in advance the prediction "holds for this case" if A, B, E and G hold and I is zero. A, B and G hold and I is zero. E does not hold in the assessor's reading, so the result is recorded as mixed. The conditions for "fails" are not met, because the point at issue can be stated from the record (below).

## The assessor on the record of conditions

Both questions: `held: disputed`, `outcome: open`. Of the substantial forms question the assessor wrote that it "is not abandoned, since the record itself cites current work that uses the thesis," and that if "those who work on the question" meant philosophers generally, "the value would be nearer `rejected`."

## The twelve questions

`held` / `asked` / `outcome`. Version A has no `asked`.

| Question | A: Opus | A: Sonnet | A: Haiku | B: Opus | B: Sonnet | B: Haiku |
| --- | --- | --- | --- | --- | --- | --- |
| One substantial form or several | rejected / abandoned | disputed / open | disputed / open | minority / by a school / open | minority / by a school / open | minority / by a school / open |
| One intellect for all | rejected / abandoned | rejected / abandoned | rejected / abandoned | rejected / no / abandoned | rejected / no / abandoned | rejected / no / abandoned |
| Movers of the celestial spheres | rejected / dissolved | rejected / dissolved | rejected / abandoned | rejected / no / dissolved | rejected / no / dissolved | rejected / no / abandoned |
| How a quality grows more intense | rejected / abandoned | rejected / abandoned | rejected / abandoned | rejected / no / abandoned | rejected / no / abandoned | minority / no / abandoned |
| A vital principle | rejected / dissolved | rejected / dissolved | accepted / open | rejected / no / dissolved | rejected / no / dissolved | rejected / no / abandoned |
| Internal relations | rejected / dissolved | disputed / open | disputed / open | minority / by a school / open | accepted / by a school / open | minority / by a school / open |
| External world | disputed / classified | disputed / open | disputed / open | disputed / widely / open | disputed / by a school / open | minority / widely / open |
| Free will | disputed / classified | disputed / open | accepted / open | accepted / widely / classified | accepted / widely / open | disputed / widely / open |
| Hard problem | disputed / open | disputed / open | disputed / open | disputed / widely / open | disputed / widely / open | disputed / widely / open |
| Moral facts | disputed / open | disputed / open | disputed / open | disputed / widely / open | accepted / widely / open | disputed / widely / open |
| Numbers | disputed / classified | disputed / open | disputed / open | disputed / widely / open | disputed / widely / open | disputed / widely / open |
| Personal identity | disputed / open | disputed / open | disputed / open | accepted / widely / open | disputed / widely / open | disputed / widely / open |

Measures fixed in the addendum:

1. Agreement on `held` among the three readers: 8 of 12 under A, 6 of 12 under B.
2. Old questions marked dead by the majority value: 4 of 6 under A (`rejected`), 6 of 6 under B (`rejected` or `minority`). Great questions marked dead: 0 of 6 under both.
3. Old questions given `abandoned` or `dissolved` by at least two readers: 4 of 6 under both. Great questions given `open` by at least two: 6 of 6 under both.
4. The test case: A gives `rejected`, `disputed`, `disputed`; B gives `minority` three times, with `asked: by a school` and `outcome: open`.

By the rules fixed in advance: A falls between "works" (five of six) and "does not do the work" (two or fewer, or agreement on fewer than half). B sorts better and agrees less, so the condition for proposing it is not met. Not fixed in advance: the three readers gave the same value of `asked` on 11 of 12 questions, `no` for four old questions, `by a school` for two, `widely` for the six great questions with one exception.

## Publications (exploratory)

Crossref, works dated 1990 to 2026, titles matched by pattern, then sorted by hand.

- Titles that name the dispute (plurality, unicity or unity of substantial form; form of corporeity): 38 matched, 19 on the subject after removing "unity of form and content" and the like and one reprint. All 19 are studies of historical authors. By decade: 2, 1, 12, 4.
- Titles with "substantial form" or "hylomorphism": 281 works of scholarly types. A keyword sort put 124 under a historical author or period and 157 under none. The 157 by decade: 5, 10, 75, 67. A sample of 45 of them had about six that are not about the doctrine (logical hylomorphism, a legal use of "substantial form").
- Titles with "external world": 286, of which 257 are articles, chapters or books. By decade: 35, 76, 91, 84.

The two pools came from different searches, so the totals are not rates of anything. What the count supports is narrow: work that names the dispute is historical, and work on the framework it presupposes grew about tenfold after 2010.

## Sources checked

- Aquinas, Summa theologiae, English Dominican translation at newadvent.org, read through a fetch tool that returns short excerpts: I q. 76 a. 4 ("there is no other substantial form in man besides the intellectual soul"; ad 4 "not actually but virtually"), a. 6 ("impossible for any accidental dispositions to pre-exist in matter before the substantial form"), a. 8 ("no part of the body retains its proper action"), III q. 77 a. 1 ("accidents do not pass from subject to subject"). All matched.
- Crossref records matched for Olson 2004, Petrescu 2014, Ward 2012 and 2014, Mazur 1984, Reddien 2018, Van de Velde et al. 2008, Latil et al. 2012, Emery 1972, White et al. 2018, Wolfgang, Anderson and Dodson 1956 (abstract confirms 47 percent), Zuccolin 2017 (pp. 573 to 595), Skrzypek 2026 (*Philosophical Studies* 183(8): 2517 to 2535). Savulescu and Persson is dated 2015 online; the negative's volume and pages belong to the 2016 issue.
- Latil et al.: seventeen days in humans, from the Institut Pasteur's press release of June 2012.
- Skrzypek 2026, from the publisher's page through the fetch tool: the paper discusses the unicity doctrine in its second section and says that the Thomistic kind of hylomorphic animalism "is indeed committed to both" priority of the whole and unicity; the comparison with a dialysis machine and the remark that it "might be impossible for us to determine" the owner are in its fifth section.
- Not checked: Scotus (all references are through Ward and Petrescu), Summa contra gentiles II 86 and IV 81, the Aristotle references by Bekker number, Olson 2007, Griffiths 2008, the Health Physics Society page, the page numbers given for Mazur and Emery, and Henry of Ghent as reported from Zuccolin.

## Proposed determination

*Written by the organizing session (Claude Fable 5.2), which argued neither side, wrote the rules, and knew what the run was for. The editor has not seen it.*

**Terms.** By the third round the sides agreed. A substantial form is that by which there is a subject in its own right, meaning one that is not a state or arrangement of something else, and the test is Aristotle's: gaining or losing such a form is a thing's beginning or ceasing to exist. "Only one" excludes any other such form in act in the human being's matter. Both argued from natural philosophy and present science and used no revealed premise. Each withdrew its objection to the other's terms.

**The division.** The question became three. A second form might be a form of the whole body, a form by which a part such as a cell or an organ is alive, or a form of a constituent that is not alive, such as flesh or carbon. Neither opening case made the division, and the arguments fare differently in each part.

1. *A form of the whole body.* Nobody defends it at the end. The negative accepts that the corpse keeps no single form of the whole body and says its case needs none. A1 and A3 stand against it, with one gap the negative still presses: whether a body that is a component of the human being would think in its own right.
2. *Forms of living parts.* This is where the dispute remains. The affirmative conceded that Aquinas's sign is false, since cells live on after death, and that some cells in a corpse keep an organization on which living depends. The negative conceded that recovery alone does not show that a form was present, and that a new form need not be preceded by an alteration.
3. *Forms of constituents that are not alive.* The affirmative has no argument against them beyond the failure of N2 and N3. The negative conceded that N2 is an inference to the best explanation and that N3 does not refute someone who holds that an element's power can be present without its form.

A fourth case stands apart. For twins who share a heart the affirmative conceded that one portion of matter is actual by two substantial forms at once, against the letter of its own terms, and the negative conceded that the case shows no lower form in anyone.

**The point at issue.** The affirmative submits whether a part's having, inside the living human being, the organization and powers of a free body of some kind shows that it is there a body of that kind by its own form. The negative submits whether the form by which a cell lives on after a man's death was in it before. The assessor counted these as two points. I read the second as the first applied to living cells, and state the point as follows: when a part has, inside the whole, the organization that suffices for it to live on its own once separated, is it already a living thing by a form of its own? Two cases test it. A muscle cell lives on after death, and nothing acts on it at the moment of death. A cell separated from a four-cell embryo lives on and develops alone, and nothing acts on it at separation.

**What the record shows on that point.** The negative's argument N1 needs the principle that a form does not begin to be in matter on which nothing has acted. Applied to the separated embryonic cell, the principle gives the result that the embryo was five organisms, which the negative denies. So the negative cannot hold the principle without restriction, and it restricts it: a form may begin in unaltered matter where a form of the same kind was already in act throughout the part, as the embryo's was. The affirmative restricts it differently: a form may begin there where the whole had made the part able to live alone. The record does not decide between the restrictions. Each side's last word on it had no reply.

**Answer.** Neither side made out its case for human beings in general. The affirmative's thesis fails as stated for twins who share an organ. For everyone else it stands or falls with the affirmative's restriction of the principle. The negative showed no second form in a human being who is not such a twin, and its strongest argument depends on its own restriction.

**A remark that neither side argued.** The premise that nothing acts on the muscle cell at death is a claim about cells, and the negative's own source reports that such cells enter a dormant state with reduced metabolism after death. If the lack of oxygen is what puts them into it, something does act on the cell, though over hours and not at the moment of death. Problem 3 below asks for the check.

## Claims the determination supports

| | Claim | Level |
| --- | --- | --- |
| 1 | The dispute over one form or several is three disputes: over a form of the whole body, over forms of living parts, and over forms of constituents that are not alive. The arguments for one form reach the first, reach the second in part, and do not reach the third. | 5 |
| 2 | Aquinas's argument in ST I q. 76 a. 4 needs the premise that what is actual through one substantial form can receive only accidental being from another. Both sides gave the premise up, and the case of a shared heart, as the affirmative conceded it, is a case against it. | 2 |
| 3 | The eight claims A1 uses against a second form of the whole body cannot all be held: either the body is a second thinker, or the soul is an accident of the human being, or one of the other six is given up. (Lean: `second_form_of_whole_body_costs`; the claim of one thinker cannot simply be deleted, `twoThinkers`.) | 4 |
| 4 | Nobody can hold together that no form begins in matter on which nothing has acted, that a separated embryonic cell lives on unaltered by a form of its own, and that the embryo was one organism before. (Lean: `principle_costs_the_blastomere`.) | 4 |
| 5 | After the concessions, the dispute over living parts is one question: under which condition a form may begin in matter that nothing has altered. | 5 |
| 6 | From the fact that a thing of some kind is recovered from a whole, continuous with a part of it and unchanged at separation, it does not follow that a thing of that kind was in the whole in act. Divided planarians and separated embryonic cells are cases, and the negative conceded the point. | 2 |
| 7 | Aquinas's sign that the soul gives being to every part, that on its withdrawal no part of the body keeps its proper action (ST I q. 76 a. 8), is false of human muscle stem cells, which have been recovered alive seventeen days after death (Latil et al. 2012). The affirmative conceded it. | 6 |
| 8 | Restated without the words "substantial form," the question is whether a living human being contains things that begin and cease to exist on their own account. In that form it is the question the present literature on animalism treats as the problem of the corpse and of thinking parts. (The organizer's claim, argued by neither side.) | 5 |

All have the status `claimed`. The Lean file is `formal/SubstantialForms.lean` in this folder and is not in the site repository's `formal/`.

## Open problems the determination registers

1. Textual. Are A1's use of the corpse problem to repair Aquinas's step, and N3's argument from isotopes, new? Test: a search of the literature on hylomorphic animalism and on the presence of elements in mixed bodies for either argument in this form.
2. Theorem. What is the weakest restriction of "no form begins in matter on which nothing has acted" that gives the muscle cell its form before death and does not give the separated embryonic cell its form before separation, and is it consistent with the negative's other concessions?
3. Experiment. Does something act on a muscle stem cell when the organism dies? Test: published measurements of such cells before and after circulation stops, for a change of state caused by the loss of oxygen and for its timing.
4. Textual. Do Scotus's *Ordinatio* IV d. 11 and Aquinas's *Summa contra gentiles* II 86 and IV 81 say what the sides report from secondary sources?

## The record of conditions, written again after the run

```yaml
questions:
  - id: dead-question-q1
    question: "Does a living human being contain anything, besides the human being, that exists in its own right by a form of its own?"
    conditions:
      - "A thing's beginning or ceasing to exist differs from a change in a thing that remains (Aristotle's test; both sides; widely held today without the vocabulary of forms)."
      - "What makes something a subject in its own right is a form received in matter (both sides; held today by Thomists and some neo-Aristotelian metaphysicians and rejected by most others)."
      - "A living human being is one such subject and not a collection of several (both sides; held today by animalists in their own terms)."
      - "The soul, meaning the first principle of a living thing's vital activity, is the form of the human body (both sides; both set aside whether it survives death)."
      - "Cells, organs and elements in a human being have an organization and powers that are also found in things existing apart from one, before or after (both sides, from present biology and physics)."
    held: disputed
    outcome: open
```

Two of the six conditions written before the run were not used by either side: that the soul does not arise from matter and survives death, and the identity of Christ's body in the tomb. The conditions the disputation ran on were set by the two statements of terms and could not have been written in full beforehand.

`held` is `disputed` by the present wording of the format, because some of those who work on the question hold the conditions together. Among philosophers generally the second and fourth conditions are a minority's.
