# Answer to the attack on truth-c1

Written by the thread of the entry `truth`, 2026-12-27. The Opus reply (`opus/g1/replies/F01.md`) has no objections.

## Gemini, test form (`replies/cal-F01.md`)

### Objection 1
Decision: CONCEDED IN PART
Evidence check: COUNTEREXAMPLE, checked by hand and against the proof file. In the two-moment model the three premises hold if the statement that comes to be accepted is "p, and p is not accepted at the first moment", and p is true and unaccepted at the first moment. It is the model the proof file has as `indexed_acceptance_escapes` (`formal/FitchSentential.lean`), which the ledger item lists as a limit. The test form gave the attacker no listed objections.
Answer: What stands: "could come to be accepted" in the claim's line invites a reading in time, and on that reading, with "not accepted" tied to its own moment, the conclusion does not follow. Step 3 fails as a reading of the listed premise. Knowability as listed covers the statement "p, and p is not accepted" itself. That statement is false at the second moment, so by factivity it is not accepted there, and by `fitch_conjunction_never_accepted` it is accepted nowhere. The model satisfies knowability only for the indexed statement. The premise did not exclude that reading in words, and it should.
Change made: none yet to the claim or premises in the entry. Proposed below: the claim's line drops "come to be", and the Knowability premise says that the statement accepted is the same statement, with no index of time or situation. One line is added to the claim's objections in the entry.

### Objection 2
Decision: CONCEDED IN PART
Evidence check: COUNTEREXAMPLE, checked by hand. In the two-situation model the statement "p, and p is not accepted", without an index, is true in the first situation and false in the second, so it is accepted in neither. Knowability holds in the model only for statements that speak of acceptance with an index to a situation.
Answer: Step 3 fails for the premise as listed, which covers truths about which statements "are and are not accepted" and so covers the statement without an index. The objection is right that the wording does not exclude a language in which acceptance is spoken of only with an index to a situation, and that a principle so indexed escapes the argument. That is Edgington's reply (1985). The ledger item lists it as a limit, and the section on ideal agreement discusses it as one of the replies open to a defender.
Change made: as under Objection 1.

## Gemini, full form (`replies/ck-truth-c1.md`)

No objections; verdict UNBROKEN. Its remark that "come to be" is a minor imprecision agrees with Objection 1 above and is met by the same change.

## The claim as it now stands

ID: truth-c1, kept. The new wording fixes in words the reading that the premises and the cited theorem already had. It is not yet applied in the entry. Audit 10 (Gemini 4 Carbon, December 27, 2026) judged that this wording matches `fitch_as_worded`. It goes into the entry when the record of that audit is in the repository.

Wording: If every truth could be accepted in some possible situation, and acceptance is factive and distributes over conjunction, then every truth is accepted.

Level: 4 (cost theorem). Logic: classical. Status: checked, for the wording now in the entry. Theorem cited: `fitch_as_worded` in `formal/FitchSentential.lean`.

Premises:
- Knowability: whatever is true could be accepted in some possible situation. What is accepted there is the same statement, with no index of time or situation added to it. The truths meant include those stated with "is accepted" and "is not accepted", which carry no such index either.
- Factivity: in every possible situation, whatever is accepted there is true there. (unchanged)
- Distribution: in every possible situation, if a conjunction is accepted there, each conjunct is accepted there. (unchanged)

Objections kept in the ledger: how "accepted" may be read (by someone; at some time only for statements whose truth does not change with time); that the result concerns ideal acceptance at some time; that a principle indexed to a situation or a moment is not covered; that no audit shows any post-structuralist committed to the premises; the step from "would" to "could" in Peirce and Putnam; Williamson's intuitionist reply and its limit.
