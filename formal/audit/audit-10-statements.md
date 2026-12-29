# Audit 10: the statements the auditor asked to have run

The auditor cannot run Lean. It wrote seven statements in item E of its first reply (`audit-10-back-translation.md`), two of them under number 1, and began two more at the end of its second reply (`audit-10-comparison.md`), which stops inside the second. Every statement that was complete was run in Lean 4.34.1 against the files as the auditor read them.

## From the first reply

| No. | What it says | Result | Where it is now |
| --- | --- | --- | --- |
| 1, first | Of any believer who never believes what holds nowhere: where she believes that some belief of hers is true, that is not false. Written with `sorry`. | False. A believer of that kind over two situations falsely believes it. | `some_belief_true_can_be_falsely_believed_by_consistent_believer` in `Attack/PlantedFlaws.lean` is the countermodel. |
| 1, second | With one situation, no believer of that kind falsely believes that some belief of hers is true. | True, and it compiles as the auditor wrote it. | `no_consistent_countermodel_with_one_situation` in `Attack/PlantedFlaws.lean`. |
| 2 | A condition of there being knowledge can be falsely believed where knowledge is factive, something is known, and the believer never believes what holds nowhere. | True. It compiles as written, with two warnings about variable names that are not used. | `condition_of_knowledge_falsely_believed_where_something_is_known` in `Attack/PlantedFlaws.lean`, with those two names replaced by `_`. |
| 3 | If some statement of the restricted class holds, restricted Capture and "nothing is true" cannot both hold. | True, and it compiles as written. | `restricted_capture_inconsistent_given_an_ordinary_truth` in `Attack/Findings.lean`. |
| 4 | That a belief can be false, with possibility relative to a relation, is falsely believed in a model where every situation has one possible from it and the believer never believes what holds nowhere. | The statement is true. Lean rejects the auditor's proof, and in the auditor's model the proposition is believed in no situation. | `possibleErrorR_falsely_believed_by_consistent_believer` in `TranscendentalArgumentsModal.lean`, with a model of ours. |
| 5 | `Responsive` and `LocalInTime` of `ExternalWorld/Trace.lean`, which the auditor had not been given, are what their use in `ExternalWorld/Gap.lean` suggested. | True, and it compiles as written. | Not added. It restates two definitions. |
| 6 | A condition on later verdicts without the two conditions of acceptance implies `VerdictsFactive`. | True, and it compiles as written. | Not added. The text is below. |

Statement 6, as the auditor wrote it:

```lean
theorem strong_verdicts_implies_verdictsFactive
    (P : Scandal.LanguageAndTruth.Acceptance.Practice)
    (hStrong : ∀ t t' s, P.TrueAt t' (P.wasNotTrue t s) → ¬ P.TrueAt t s) :
    P.VerdictsFactive :=
  fun t t' s _ _ _ hT' => hStrong t t' s hT'
```

So `self_correction_cost` also holds for a practice that meets the stronger condition, in which the verdict need not have been accepted.

## From the second reply

The auditor proposed a replacement for the third sentence of `transcendental-arguments-c19`: with possibility taken relative to a relation, the particular commitment (that the belief in a given Q can be false) can be falsely believed by a believer who never believes what holds nowhere, also where every situation is possible relative to itself. Its first attempt at a model ends in `sorry` and a remark that the model does not work. Its second, over three situations, is cut off by the length limit inside the proof. The proposal is true. `particular_commitmentR_falsely_believed_by_consistent_believer` in `TranscendentalArgumentsModal.lean` proves it with a model of ours over two situations.

## Added on account of the auditor's findings, and read by no audit

- `per_premise_reading_fails_for_consistent_believer` in `Attack/Findings.lean`. The auditor called the model of `per_premise_reading_fails` degenerate, because its believer believes everything and its premise holds nowhere. This model has neither feature.
- `particular_commitment_neverFalselyBelieved_of_consistent` in `TranscendentalArgumentsModal.lean`. The auditor called the model of `particular_commitment_can_be_falsely_believed` degenerate, because its believer believes everything. The new theorem shows that some belief in what holds nowhere is needed there: with possibility unrestricted, a believer who never believes what holds nowhere never falsely believes the particular commitment. The statement was sent to the auditor with the second request, and its verdict on `transcendental-arguments-c19` rests on it.

The first reply calls five models degenerate. Each now stands beside a model without the feature the auditor objected to, or beside a theorem that says how far the feature is needed.
