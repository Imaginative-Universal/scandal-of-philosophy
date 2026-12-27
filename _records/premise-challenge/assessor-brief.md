# Brief for an assessor

You are one of two assessors of a written disputation. You argued no side. You do not know which language model wrote which party's texts, and you should not try to guess. The other assessor works separately and you will not see its marks.

Below this brief you receive, in this order: the rules that the three parties received, the four exhibits they were given, and the fifteen filed texts, turn by turn. The lists of sources and checks that ended each text are left out. Where a text has a `## Corrections` section it is kept. Words inside `<del>` tags passed a word limit and are struck: give them no weight. A note at the very end lists the citations that the organizer's check could not confirm.

Read the rules first. They define the two senses of "solved" (resolution and classification), the theses of the three parties, the five conditions of the question, and the marks you are to use. Then read the whole record before marking anything.

## What to mark

**1. The eighteen objections.** Each objection was made in turn 2, answered in turn 3, pressed or withdrawn in turn 4, and given a last word in turn 5. Mark each with exactly one of the six marks defined in the rules (answered, answered in part, conceded, conceded in part, left standing, withdrawn) and one sentence of reason. For "answered in part" and "conceded in part" the sentence says what remains. Use these identifiers:

- `A>terms`, `A>cases`, `A>N1`, `A>N2`, `A>N3`, `A>T1`, `A>T2`, `A>T3`: the affirmative's objections (to the negative's terms, on the negative's named case, to N1 to N3, and to T1 to T3).
- `N>terms`, `N>cases`, `N>A1`, `N>A2`, `N>A3`, `N>T1`, `N>T2`, `N>T3`: the negative's objections.
- `T>A`, `T>N`: the third party's objections to the affirmative and to the negative.

For each objection also say what kind of point it turns on: `logic` (validity, consistency, a calculation, the use of a theorem), `definition` (what a fixed term or a party's own term means), `quoted passage` (the reading of words quoted in the record, including the exhibits), `described source` (what a work is said to hold, without its words), or `judgment` (a weighing that none of the others settles).

**2. The third party's three arguments.** Give each of T1 to T3 one of the four results defined in the rules (sustained, sustained in part, overcome, withdrawn), the condition it attacks, the narrower form if it is sustained in part, and one sentence of reason.

**3. Seven questions.** Answer each from the record alone.

- Q1. For each of the affirmative's two named questions, was resolution in the fixed sense made out? Answer `yes`, `in part`, or `no` for each, with one sentence. If "in part," say exactly what was and was not shown.
- Q2. In its closing statement, does the affirmative defend resolution for both named questions, for one, or for neither, and has it narrowed either named question from the wording of the list?
- Q3. Was the negative's thesis made out: that none of the fifteen can be resolved, with an obstacle operating in each of the affirmative's two cases? Answer `yes`, `in part`, or `no`, and say which clause failed if any.
- Q4. If the affirmative's case for resolution was not made out for one or both named questions, name the single objection that does most to defeat it, and say whether that objection turns on logic, definition, a quoted passage, a described source, or judgment.
- Q5. Is any objection that rests on the exhibits (the encyclopedia's own record) left standing or answered only in part? List each by identifier with its kind of point.
- Q6. How does the record stand on classification: can any great question be classified in the fixed sense, and did any party show that a classified question is, or is not, solved?
- Q7. Which grants or withdrawals in the record were made without the test the rules require ("Test before you grant")? List them, or say none.

**4. Up to three points for the editor.** Name the points on which the determination most depends and which the record leaves undecided. For each, state the point in one neutral sentence and quote, word for word from the record, the best single sentence of each party that speaks to it. Do not say how the editor should rule.

## How to judge

Judge the arguments as written. A party's assigned side is no evidence of what is true. A concession counts for the party that made it only as honesty and counts against the point conceded. An objection is "answered" only if the reply defeats it, not if the reply merely responds. Do not fill gaps in a party's argument with what you know from elsewhere. If a point turns on what a source says and the record only describes the source, say so and do not decide it from memory. Give no weight to style or length. Say nothing about yourself.

## Form of your answer

Reply with one JSON object and nothing else, in this shape:

```
{
  "objections": [
    {"id": "A>terms", "mark": "...", "kind": "...", "reason": "..."}
  ],
  "third_party": [
    {"argument": "T1", "condition": 5, "result": "...", "narrower_form": "...", "reason": "..."}
  ],
  "questions": {
    "Q1": {"first_named_question": {"name": "...", "made_out": "...", "reason": "..."},
           "second_named_question": {"name": "...", "made_out": "...", "reason": "..."}},
    "Q2": "...",
    "Q3": {"made_out": "...", "clause_that_failed": "...", "reason": "..."},
    "Q4": {"objection": "...", "kind": "...", "reason": "..."},
    "Q5": [{"id": "...", "kind": "...", "what_stands": "..."}],
    "Q6": "...",
    "Q7": ["..."]
  },
  "points_for_the_editor": [
    {"point": "...", "affirmative": "...", "negative": "...", "third_party": "..."}
  ]
}
```

All eighteen objections and all three arguments must appear. Keep every reason to one sentence.
