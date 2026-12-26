# Audit record

Lean checks that a theorem follows from its premises. It does not check that the theorem says what the entry's claim says. This file records the audits of that second question.

## Procedure

1. Strip every comment from the Lean files, so that the auditor sees the formal text and no description of it.
2. Give the stripped files to a fresh session of a model that has seen neither the entries nor the author's reports. It translates each definition and theorem into plain English, treats names as bare labels, and flags anything trivial, vacuous, or true only in a degenerate model. It may write Lean of its own to test a suspicion.
3. Only after that text is fixed, give the auditor the entries' claims and the author's reports. It says, claim by claim, whether the formal statement matches, is weaker, is stronger, or is different, and it lists report sentences that the statements do not support.
4. The author fixes the files and reports, and the record below says what changed.

An audit by a model from the same company as the author is a weaker check than one by another company's model, because the two may share blind spots. Each entry below says which kind it was.

## Audit 1

- **Date.** December 26, 2026.
- **Auditor.** A fresh session of Claude Opus 5.6 (Anthropic). The proofs were written by Claude Fable 5.2 (Anthropic). This is a **same-company check**.
- **Version audited.** The first versions of `Fitch.lean`, `FitchPremises.lean`, `ExternalWorld/Trace.lean`, `LanguageAndTruth/Acceptance.lean`, `LanguageAndTruth/Illusion.lean`, and `TranscendentalArguments.lean`, as in commit `34ced4e`.
- **Auditor's text.** `audit/audit-1-back-translation.md`.

What it found, in brief:

1. `Fitch.lean`: because every set of situations counted as a proposition, the conclusion followed from knowability and factivity through one-situation propositions, without Fitch's conjunction and without excluded middle. The file's contrast between a constructive and a classical result was therefore misleading.
2. `Trace.lean`: the relay model did not connect its things to its states, its state never changed, and its theorem did not mention the premises it was reported to satisfy. The "carrier" in one theorem named no carrier. A theorem offered for one open problem repeated another theorem under a new name.
3. `Acceptance.lean`: self-correction had no order of time, a condition called "stable" was a correctness condition, one model was degenerate, and one theorem did not mention the premise it was named for.
4. `Illusion.lean`: the argument rested on five conditions where the report listed three ways out, and the results about deflationism were close to empty.
5. `TranscendentalArguments.lean`: several theorems restated a definition or one another under different names, one model was degenerate, and some names promised more than the statements gave.

What changed: all five files by the method session were rewritten, the session that wrote `TranscendentalArguments.lean` revised it, the reports to the entry sessions were withdrawn and rewritten, and the public method essay was corrected.

## Audit 2

- **Date.** December 26, 2026.
- **Auditor.** A second fresh session of Claude Opus 5.6 (Anthropic), with no access to the first audit. This is a **same-company check**.
- **Version audited.** The rewritten files, together with three files new since the first audit: `Nihilism.lean`, `ExternalWorld/Gap.lean`, and `LanguageAndTruth/Dependence.lean`. This version was never committed. The commit that adds this record holds the version after the fixes listed below.
- **Auditor's texts.** `audit/audit-2-back-translation.md` and `audit/audit-2-comparison.md`.

It made eighteen findings. The five most serious:

1. `Illusion.lean`: the entry's clause says that every way things are is articulated by language. The formal clause required a sentence *held true*. With the entry's wording the five conditions are consistent.
2. `Fitch.lean`: the report said the entry's claim needed the condition on the class of propositions as a further premise. For the unrestricted claim it does not, and for that claim the collapse is provable without excluded middle.
3. `Trace.lean`: the report said one theorem gave formal support to a premise about belief. The theorem does not mention belief, and the report's sentence was false without a further hypothesis.
4. `Acceptance.lean`: the cost theorem assumed two things the entry's claim does not, and the replacement model was still degenerate.
5. `Dependence.lean`: two of the four models contained no dependence at all, and one was named for a position it does not model.

It also found that locality in time was defined more strongly than the entry's premise, that the relay model's knowledge premise is correctness about a single yes-or-no fact with no order of times, and that the reports omitted what `Gap.lean` and `Nihilism.lean` establish.

What changed after it:

- `Illusion.lean`: clause (a) now has a weak and a strong form. The conflict is stated for the strong form, `weak_clause_is_not_enough` shows the weak form does not suffice, and the first way out has a new model.
- `Fitch.lean` and `FitchPremises.lean`: the opening comment states the result for the unrestricted class, and two models were made less degenerate.
- `Trace.lean` and `Gap.lean`: locality in time now allows the rule to differ from moment to moment, and the comments state the limits of the relay model.
- `Acceptance.lean`: self-correction and the condition on verdicts now match the entry's claim, and the third model was replaced.
- `Dependence.lean`: a weaker second condition, models that contain a dependence, a renamed second way out, and a new theorem about endless series.
- `Nihilism.lean`: one cross-reference in a comment.
- The reports to the entry sessions were rewritten a second time.

## What has not been audited

The changes made after Audit 2 have been checked by Lean and by nobody else. Any statement added or reworded since then, including `weak_clause_is_not_enough`, the new `skeptical_exit`, `endless_series_from_any_fact`, the new models in `Dependence.lean`, and the weakened `LocalInTime`, awaits a third audit.

No audit by another company's model has been run. No claim should be marked "checked" on the strength of this record.
