# Audit 5: the statements the auditor asked to have run

The auditor cannot run Lean. With its comparison it wrote sixteen statements, numbered 1 to 15 with an 8b, each with a proof (`audit-5-comparison.md`, section 3). Every one was run in Lean 4.34.1 against the files of merge commit `bd9f301`, with the replacement in `Nihilism.lean` described in `AUDIT.md`. Only namespace paths were changed: the auditor wrote, for example, `Scandal.ExternalWorld.Dynamics` where the files have `Scandal.ExternalWorld.Trace.Dynamics`.

All sixteen statements are true. Ten of the auditor's proofs compiled as written. Five did not, and those statements were proved by the session that keeps the proof files. For statement 14 the auditor wrote three versions, of which the first two contain `sorry` and the third compiled.

| No. | What it says | The auditor's proof | Where it is now |
| --- | --- | --- | --- |
| 1 | With propositions as sets of situations, distribution makes knowledge closed under entailment. | Compiled. | `Fitch.lean`, `distrib_gives_closure` |
| 2 | Factivity and knowability force the subject to know, in each situation, the proposition true in that situation alone. | Compiled. | `FitchPremises.lean`, `factive_knowable_knows_singleton` |
| 3 | With two situations and a subject who never knows a proposition together with its negation, factivity in the actual situation is enough for the collapse. | Failed with a type error. Proved here. | `FitchPremises.lean`, `factivity_at_actual_suffices_on_bool` |
| 4 | With infinitely many situations it is not enough, even for such a subject. | Compiled. | `FitchPremises.lean`, `factivity_at_actual_not_enough_consistent` |
| 5 | The two hypotheses of `lp_false_only_truth_capture_suffices` yield a contradiction. | Compiled. | Not kept as a theorem. `Nihilism.lean`, `lp_false_only_truth_excludes_capture` states the instance that fails, and statement 5 follows from it in one step. |
| 6 | The material conditional from a statement to the statement that it is true, held for every statement, makes some statement of the second kind assertible. | Failed at a rewrite. Proved here. | `Nihilism.lean`, `lp_capture_forces_assertible_truth` |
| 7 | A judgment is responsive to a fact exactly when the fact never varies, or the judgment is correct, or its denial is correct. | Failed with a type error. Proved here, with excluded middle. | `ExternalWorld/Trace.lean`, `responsive_classification` |
| 8 | In the ordered relay no single judgment is responsive to the order at moments 2 and 3 together. | Failed in two places. Proved here, with excluded middle. | `ExternalWorld/OrderedRelay.lean`, `no_single_responsive_order_judgment` |
| 8b | Nor is any single judgment correct at both. | Failed at a cast. Proved here. | `ExternalWorld/OrderedRelay.lean`, `no_single_correct_order_judgment` |
| 9 | The condition on verdicts holds of a practice whose "was not true" operator returns the sentence itself. | Compiled. | `LanguageAndTruth/Acceptance.lean`, `verdicts_condition_with_idle_operator` |
| 10 | Where nothing is held true and there is no reality apart from what is held true, no sentence is illusory. | Compiled. | `LanguageAndTruth/Illusion.lean`, `nothing_held_nothing_illusory` |
| 11 | The circular way out has a model with two facts that depend on each other and none that depends on itself. | Compiled, after one unused variable was renamed. | `LanguageAndTruth/Dependence.lean`, `mutual_circle_exit` |
| 12 | The measure thesis has a model in which every agent believes something and none believes the impossible. | Compiled. | `TranscendentalArguments.lean`, `measure_can_hold_with_beliefs` |
| 13 | With one situation, a believer who believes nothing impossible cannot falsely believe that some belief of hers is false, with no excluded middle. | Compiled. | `TranscendentalArgumentsClassical.lean`, `error_cannot_be_falsely_believed_of_consistent_unit` |
| 14 | With two situations, the same principle for such believers yields excluded middle. | The third version compiled. | `TranscendentalArgumentsClassical.lean`, `em_of_error_cannot_be_falsely_believed_consistent` |
| 15 | If a premise holds in every situation of a family and the conclusion fails in one, it is not the case that there is no counterexample. | Compiled. | `TranscendentalArgumentsClassical.lean`, `not_noCounterexample_of_fails_in_a_source` |

Before the auditor's list existed, the session that keeps the files had tested eight of the points in its reading with statements of its own. Those agree with statements 1, 2, 5, 7, 9, 10, 12, 13 and 14 and are not kept separately.

The comments on these theorems in the proof files were written by the session that keeps the files, and nobody else has read them.
