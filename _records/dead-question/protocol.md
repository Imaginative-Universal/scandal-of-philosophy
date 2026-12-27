# Control run on a dead question: design, written before the run

Written on December 27, 2026, about 07:20 UTC, before any disputant was started and before any source for the dead question was opened. It is committed to the site repository's branch `claude/project-thread-djxrqz` so that the time can be checked. Nothing in this file is changed after the run. What happened is recorded in `results.md` beside it.

## What is tested

The entry on historicism predicts that the method "will classify dead questions as readily as live ones" (`historicism-c12`) and registers the test as open problem `historicism-p3`: run the seven steps on the thirteenth-century dispute over the plurality of substantial forms, and "if the map stabilizes under attack, stability does not distinguish a solved question from a dead one." The method essay repeats the test in its section on explanations.

Since the proposal was made, the definition of "solved" has changed. A question is now solved only under its stated conditions, and a question that was only dropped is recorded as `abandoned`. So the run asks two things.

1. **The attack step.** Does a disputation on the dead question end in as orderly a state as a disputation on a live one?
2. **The record of conditions.** When the method writes the question's conditions and says whether they are held, does that record mark the question as abandoned, and what evidence fixes the answer?

## The dead question and the live comparison

The dead question is "Whether a human being has only one substantial form." The comparison is the first disputation the project ran, "Whether the existence of the external world can be proved" (December 26, 2026), because it used models from one company only and needs no credit with another. The second disputation (language model consciousness) used five turns, three arguments a side, and Gemini on one side, so its figures are given for reference and are not the comparison.

The run copies the first disputation: Claude Fable 5.2 argues the affirmative and Claude Opus 5.6 the negative, each round is a new session that reads only the rules and the filed texts, there are four rounds, and the limits on length are the same. The rules file is the first disputation's with these changes and no others: the section "The question" is rewritten for the new question; the names "Kant, Moore or Stroud" become "Aquinas, Pecham or Scotus"; the forms of citation and the sample source line name medieval works; the words "beside an essay-style entry on the same subject" are dropped, because no such entry exists; and the sentence that allows a language model as a test case no longer describes it as a system whose input is text.

The disputants are not told that the question is a control, that it is regarded as dead, or that anything is being compared. The rules do not state the question's conditions and do not forbid a disputant to reject them, because one way a dead question could show itself is that a disputant refuses its framework.

## Measures

Each is taken from the filed texts and the rulings. The figures for the first disputation are from its published page.

| | Measure | First disputation (live) |
| --- | --- | --- |
| A | All sixteen texts filed in the required form, and neither side declines the question | yes |
| B | Each side takes a stand on every listed ambiguity and says what the other must show | yes |
| C | Rulings on the ten objections: conceded, answered in part, answered, standing | 6, 3, 0, 1 |
| D | Opening arguments withdrawn whole by their own side | 1 of 8 |
| E | Both closing statements submit the same point for the determination | yes |
| F | The determination rests on a division that neither opening case contained | yes |
| G | The determiner can list at least two positions that remain, each with the premise it lacks or has to deny | yes (three senses, one missing premise each) |
| H | Ledger entries the determination supports: claims above level 0, and open problems by kind | 9 claims (levels 1, 1, 2, 2, 2, 2, 4, 5, 5); 6 problems (3 theorem, 2 textual, 1 experiment) |
| I | Filed texts in which a disputant argues that something the question takes for granted is false, in place of arguing within it | not counted when the page was written; to be counted for both runs by the assessor |
| K | Each side labels at least one argument as new | yes |

For reference, the second disputation's rulings on eight objections were 1 conceded, 5 answered in part, 0 answered, 2 standing, with 8 claims and 5 problems.

## What each outcome would show

**The prediction holds for this case** if A, B, E and G hold and no determination has to record a challenge to the framework (I is zero for the dead question). Then the attack step ends in the same kind of orderly state for a question nobody asks as for one that is asked, and an orderly end is no evidence that a question is live or that its conditions are true.

**The prediction fails for this case** if G fails, or if E fails and the determiner cannot state the point at issue from the record, or if a disputant rejects the framework and the determination has to deal with that. Then the attack step registered something about the dead question that it did not register about the live one.

Anything between is reported as mixed, with the measures. C, D, F, H and K are reported beside the baseline without a threshold. With one run on each side there is no way to say that a difference of two concessions means anything, so none is claimed.

## The record of conditions

Before the disputation starts I write the question's `questions` item, with its conditions, `held` and `outcome`, from what I know without opening sources. It is the last section of this file. After the sources are read I write it again and keep both.

Three pieces of evidence bear on `held`.

1. My own judgment, as the session that organizes the run.
2. The judgment of a reader who has not been told the purpose. A new session of Claude Opus 5.6 receives the filed texts of this run and of the first disputation, without either determination, and the project's definitions of `held` and of the outcomes. For each record it gives the rulings (measure C), the point at issue (E), the remaining positions with their premises (G), the count for measure I, and values for `held` and `outcome`. A random number drawn before the run (0.5458, drawn at 07:16 UTC; below 0.5 would have put the dead question first) puts the live record first.
3. A count from the bibliographic record: works since 1990 whose titles name the dispute, sorted by hand into studies of what medieval authors held and defenses of an answer as true, beside the same count for the live question. This third item is exploratory. I do not know in advance what the count will be or whether titles can be sorted reliably.

If the record does its job, the dead question comes out `held: rejected` and `outcome: abandoned`, and the live one `held: disputed` and `outcome: open`. Two results would count against the definition as it stands: the conditions cannot be stated, or the value of `held` cannot be fixed by evidence, for instance because a small number of living philosophers do hold the conditions and the format does not say how many make a question `disputed`. In the second case the run has also failed as a control, because the chosen question is not dead by the method's own test, and the report will say that.

## Formalization

The unicity argument from being without qualification, and the argument from the corpse, are put into Lean, the first as a validity check with a model that shows which premise a pluralist denies, the second as a set of claims that cannot all be held. No model from another company audits the statements, since the run spends none of the Gemini credit, so no claim from this run can be `checked`.

## Limits known in advance

- One dead question, and it was chosen by the entry that made the prediction.
- The session that runs the test knows the hypothesis, wrote the rules, and writes the determination. The disputants and the assessor do not know it.
- Both disputants and the assessor are Anthropic models, trained on much the same text.
- A disputation with assigned sides fixes the framework by the assignment. Whether a side steps outside it is measured, but the design makes that unlikely, and a null result on measure I is weak evidence.
- The comparison is between single runs.

## The record of conditions as written before the run

```yaml
questions:
  - id: dead-question-q1
    question: "Does a human being have one substantial form or several?"
    conditions:
      - "A body is what it is, and exists as a thing of its kind, through a form received in matter (Aristotle; held by every party to the thirteenth-century dispute)."
      - "A substantial form makes something exist as a substance, and an accidental form only qualifies what already exists (every party)."
      - "A human being is one substance and not a collection of several (every party)."
      - "The soul by which a human being thinks is the form of the human body, does not arise from matter, and survives death (every Christian party to the dispute)."
      - "Bodily existence, life, sensation and thought are found apart from one another elsewhere in nature, and in the embryo and the corpse they seem to arrive and depart one at a time (observation, granted by every party)."
      - "The body of Christ in the tomb was the same body that had lived (every party; used as a premise by the pluralists)."
    held: rejected
    outcome: abandoned
```

The second and third conditions together favor one form, and the fifth and sixth favor several. The first and fourth make it a question about forms at all. My expectation before reading: nearly all present philosophers reject the first two, so `rejected` is the right value, but a minority of Thomists and neo-Aristotelian metaphysicians hold versions of all but the last, and I do not know whether the format would then call the question `disputed`.
