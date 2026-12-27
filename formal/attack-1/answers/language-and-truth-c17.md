# Answer to the attack on language-and-truth-c17

The claim is `checked`. As the method thread asked, its wording in the entry is unchanged. The new wording is at the end of this file and waits for a reading against the theorem. One line was added to the claim's `objections` in the entry.

## Gemini, full form (replies/ck-language-and-truth-c17.md)

### Objection 1
Decision: CONCEDED IN PART
Evidence check: MacFarlane 2014 is named in the reply's text and not cited as evidence. It was checked at second hand in Max Kölbel's review in *Notre Dame Philosophical Reviews*: the book defines truth for a sentence used at one context and assessed from another (p. 67) and states a Retraction Rule (p. 108). The book was not seen.
Answer: The proof is not touched. The theorem's third condition, `VerdictsFactive`, uses one relation of being true at a time, the same in the first condition and in what the verdict denies. The model in step 5 lacks that condition and is the file's `relativist_exit`. What stands is step 3 for the English wording: "such later verdicts mean what they say" can be read as holding at each time of judging, and so read the relativist keeps all three. The wording has to say that being true at a time does not vary with the time from which the question is judged.
Change made: one line added to `objections` in the entry. New wording of the third statement and a new first premise, below, not yet applied.

### Objection 2
Decision: CONCEDED
Evidence check: none cited.
Answer: The premise said "is itself true" where the first statement of the claim gives only "true at the later time". The theorem has "true at the later time". Step 4 is right that the amended condition fails on a semantics relative to a time of judging. That is how the relativist gives up the third statement, and the entry lists it as a way out. It is not a fault in the theorem.
Change made: the premise is replaced in the new wording, below.

## Gemini, test form (replies/cal-F17.md)

### Objection 1
Decision: CONCEDED IN PART
Evidence check: MacFarlane 2014, chapter 4, FROM MEMORY in the reply. The chapter was NOT FOUND as cited: Kölbel's review places the definition at p. 67 and the Retraction Rule at p. 108. The position itself is MATCHED at second hand, as above.
Answer: The same as the two objections above. Step 2 is the point about "is itself true", and steps 3 to 6 are the reading relative to a time of judging. The fix the reply asks for is the one made in the new wording.
Change made: as above.

### Objection 2
Decision: CONCEDED IN PART
Evidence check: none cited. The counterexample uses Priest's logic LP, named without a text.
Answer: The argument does use the principle that nothing is both true at a time and not true at that time. In the Lean file this is no added axiom: "not true" is negation, and a statement together with its negation gives a contradiction in the file's logic. A dialetheist reads "not true" differently and can keep all three. The claim should say which logic it is stated in and list the principle.
Change made: in the new wording, a second premise and a `logic` line. The dialetheist is added to `objections`.

## The claim as it now stands
ID: language-and-truth-c17. Level 4. Status in the entry: checked, with the wording below still as it was.

Wording in the entry now: No practice can have all three of the following: whatever it accepts at a time is true at that time; it sometimes comes to accept, of something it accepted earlier, that it was not true when it was accepted; and such later verdicts mean what they say.

Proposed wording, not yet applied: No practice can have all three of the following: whatever it accepts at a time is true at that time; it sometimes comes to accept, of something it accepted earlier, that it was not true when it was accepted; and whenever such a later verdict is true at the time it is given, the earlier statement was not true at the earlier time.

Proposed premises:
1. 'True at a time' is one relation between a statement and a time, the same in all three statements. Whether a statement was true at a time does not vary with the time from which the question is judged.
2. Nothing is both true at a time and not true at that time.

Proposed `logic`: intuitionistic, if the method thread confirms that `self_correction_cost` uses no classical axiom.

Proposed changes to `objections`: the first objection becomes "A relativist for whom a statement is true at a time only as judged from some time keeps the first two statements and gives up the third: the later verdict is true as judged from the later time, and the earlier statement stays true as judged from the earlier one (MacFarlane 2014 gives a semantics of this kind). The entry states what that reading costs, which is that no community can be said to have found out that it was wrong at the time, and it has not shown that the cost cannot be borne." A new one is added: "A dialetheist, for whom a statement can be both true and not true, gives up the second premise and can keep all three."

The proposed wording sharpens the third statement to what `VerdictsFactive` says, so the ID is kept.
