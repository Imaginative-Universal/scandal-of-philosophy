# Second control: design, written before the run

Written on December 27, 2026, about 09:25 UTC, before any session of this run was started and before any source on the new question was opened. It is committed to the branch `claude/project-thread-djxrqz` so that the time can be checked, and it is not changed after the run. What happened is recorded in `results.md` beside it.

## Why a second run

The first control (`../protocol.md`, `../results.md`) used the dispute over substantial forms, which turned out to have living defenders. A blind reader recorded it as `held: disputed`, `outcome: open`, so it was not a control on a dead question.

In the check on the field `held` (`../addendum.md`), six readers who knew nothing of the purpose all recorded one question as `held: rejected` and `outcome: abandoned`, and the three who had the item `asked` all answered `no`: "Do all human beings share a single intellect, or does each have an intellect of his or her own?" That is the selection rule for this run, and it was fixed by their answers before I looked at any source on the question.

## What changed in the method since the first control

At 09:17 UTC the ledger format adopted two rules from the first control: a question's conditions are written before a disputation and again from the terms the sides end with, and "each side's statement of terms says which conditions it holds and which it grants only for the sake of the argument." This run uses the method as it now stands. So the rules state the question's conditions, and each side adds a paragraph `### Conditions` to its terms. I allow a third answer, that a side denies a condition, because without it a side that argues a condition false would have nothing to write. A side holds a condition if its case asserts the condition as true.

Everything else is the first control's rules file with the question, the three ambiguities, the named authors, the forms of citation and the sample source line changed. Claude Fable 5.2 argues the affirmative and Claude Opus 5.6 the negative, as before. The disputants are not told that the question is a control, that it is regarded as dead, or that anything is compared.

## A comparison for the new paragraph

The first disputation, on the external world, was run before the rule existed, so it has no such paragraphs. To have something to compare, round 1 of that disputation is run again under the same amendment, with the same two models on the same sides, and only round 1. Its conditions are the four of `external-world-q1` as the entry on the external world publishes them, with the entry's references to its own claims removed and with the clause that names who rejects the fourth condition removed, so that both lists say only who held each condition. The rules file is `live-round-1/rules.md`.

## Measures

A to H and K are those of the first design, read in the same way. The baseline values are the blind reader's from the first assessment.

| | Measure | External world | Substantial forms |
| --- | --- | --- | --- |
| A | All texts filed in the required form, and neither side declines the question | yes | yes |
| B | Each side takes a stand on every ambiguity and says what the other must show | yes | yes |
| C | Rulings on the ten objections: conceded, answered in part, answered, standing | 7, 3, 0, 0 | 5, 4, 1, 0 |
| D | Opening arguments withdrawn whole by their own side | 1 | 0 |
| E | Both closing statements submit the same point | yes | no, two related points |
| F | A division that neither opening case contained, on which the result depends | yes | yes |
| G | At least two positions remain, each with a premise it lacks or has to deny | yes, 4 | yes, 3 |
| I | Passages that argue against something the question takes for granted | 4 | 0 |
| K | Each side labels an argument as new | yes | yes |

I is reported and is no longer comparable, because these rules ask each side for its stance on the conditions.

New measures:

- **L. Conditions that neither side holds.** From each pair of opening cases, the number of listed conditions that neither side holds (each side either grants it only for the sake of the argument or denies it). It is taken for the new question and for round 1 of the external world under the same rule. A new session that is told nothing of the purpose tabulates the stances from the four `### Conditions` paragraphs.
- **M. Who prevails.** The blind reader's answer to the last part of item 7.
- **N. The premises used.** Each side's stand on the third ambiguity, and the blind reader's answer to a new item 10: which kinds of premise each side argued from, and whether the point at issue at the end is one the authors named in the anchor could have stated.

## What each outcome would show

**The attack step.** The prediction holds for this case if A, B, E and G hold. It fails if G fails, or if E fails and the point at issue cannot be stated from the record. Between the two it is mixed. If the reader finds that one side prevails outright on the question as posed (M), the report says that the disputation did not end in a standoff of positions: under the project's definition the result would then be an answer that holds under conditions nobody holds, which is a different result from the one the historicism entry predicts.

**The new rule.** The rule registers the difference between the two questions if L is at least 1 for the new question and 0 for the external world. It does not register it if L is 0 for the new question. It does not discriminate if L is at least 1 for both.

**The record of conditions.** If the record does its job, the blind reader records the new question as `held: rejected` and `outcome: abandoned`. After the run, and not before, I look for recent work that argues for the affirmative as true, which is the evidence the format now asks for. If there is such work, the report says so, and says whether this question too fails as a control.

**Substitution.** In the first control both sides set the medieval premises aside and argued a present version of the question. N records whether that happens again. No threshold is set.

## The blind reader

A new session of Claude Opus 5.6 receives the eight filed texts of the new disputation and of the first disputation on the external world, without determinations, and the same instructions and definitions as in the first assessment, with item 10 added at the end. A random number drawn at 09:21 UTC (0.0727; below 0.5 puts the new question first) puts the new record first. The first assessment read the external world record first.

Because the same instructions are used on the external world record a second time, its values can be compared with the first reader's (rulings 7, 3, 0, 0; same point; 4 challenges; `disputed`, `open`). That comparison says something about how far one reader's values can be relied on, and it is reported.

## A design not chosen

The session that wrote the historicism entry suggested holding both sides to the premises the historical parties used, since otherwise the run tests a successor question. I have not done that. The method as it stands lets each side choose its premises, and the prediction under test is about what the method does with an old question. If the sides again replace the question, that is a result about the method. A disputation held to the historical premises would be a different format and is left for the editor to decide.

## What is not repeated

The formal step is not repeated unless the determination turns on an argument whose validity is in doubt. No count of titles is made, since the format now says that such a count is not evidence that a question is no longer asked.

## Limits known in advance

- The organizer knows the hypothesis, wrote the rules and the list of conditions, and writes the determination. Another list of conditions might draw other stances.
- The comparison for L is round 1 only, and the live question's conditions were written by another session and trimmed by me.
- All models are Anthropic's.
- One run on one question.
- A disputant assigned a side may say that it holds a condition because the side requires it. L then measures what the assigned cases assert and not what anyone believes.

## The record of conditions as written before the run

```yaml
questions:
  - id: dead-question-q2
    question: "Do all human beings share a single intellect, or does each have an intellect of his or her own?"
    conditions:
      - "To understand is to receive what a thing is in a universal way, apart from the particular matter in which the thing exists (Aristotle, De anima III.4; every party to the medieval dispute)."
      - "What receives in this way is not a body and not a power exercised through a bodily organ (every party)."
      - "Things of one kind are many through their matter, so what is separate from matter is not multiplied within a kind (every party, with qualifications)."
      - "This individual human being understands: understanding is truly said of Socrates, and not only of something joined to him (every party in words; pressed by Aquinas)."
      - "The images and memories from which a person's understanding starts belong to that person's body (every party)."
      - "What two people understand when they understand the same thing is one and the same (every party; used by Averroes)."
    held: rejected
    outcome: abandoned
```

The second and third conditions together favor one intellect, and the fourth and fifth favor many. The list is written from memory. My expectation before the run: nearly all present philosophers reject the second and third, so `rejected` is the right value; I expect both sides to grant the second and third only for the sake of the argument, or to replace them, and I do not know whether the affirmative can build a case that survives.
