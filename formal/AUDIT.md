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
- **Version audited.** The rewritten files, together with three files new since the first audit: `Nihilism.lean`, `ExternalWorld/Gap.lean`, and `LanguageAndTruth/Dependence.lean`. This version was never committed. Commit `615a32d` holds the version after the fixes listed below.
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
- `Acceptance.lean`: self-correction now matches the entry's claim, the condition on verdicts was confined to verdicts on earlier times, and the third model was replaced.
- `Dependence.lean`: a weaker second condition, models that contain a dependence, a renamed second way out, and a new theorem about endless series.
- `Nihilism.lean`: one cross-reference in a comment.
- The reports to the entry sessions were rewritten a second time.

## Audit 3

- **Date.** December 26, 2026.
- **Auditor.** A third fresh session of Claude Opus 5.6 (Anthropic), with no access to the first two audits. This is a **same-company check**.
- **Version audited.** Commit `615a32d`, without `TranscendentalArguments.lean`, which had not changed since Audit 2. The auditor also compared the files with the reports to the entry sessions, with `README.md` and this record as they stood in that commit, and with the public method essay's account of the Fitch files.
- **Auditor's texts.** `audit/audit-3-back-translation.md` and `audit/audit-3-comparison.md`.

It confirmed that the statements added after Audit 2 say what was claimed of them, with one exception, and that the report on the external world files contained no false sentence about a theorem or model. It made seventeen findings, most of them about the reports. The more serious:

1. `Dependence.lean`: the model then called `no_fact_of_use_exit` was described as the position that no vocabulary's being in use is a fact. In the model one vocabulary's being in use is a fact.
2. A report still said that the language and truth entry had not named the strong form of its clause about articulation. The entry had been repaired in the meantime.
3. `Fitch.lean`: the formal premises require factivity and distribution in every possible situation, and no report said so. With factivity in the actual situation only, the claim fails. (This item first read "must hold in every possible situation". Audit 4 showed that to be too strong, and it was reworded.)
4. `Acceptance.lean`: the condition on verdicts still covered verdicts on sentences that were never accepted, which the entry's claim does not.
5. A report said that the model `perspectivist_exit` contradicts a claim of the truth entry. The model contains no languages, so that depends on a translation the file does not make.
6. A report said that the LP result in `Nihilism.lean` needs a truth predicate with the same value as its argument. That is sufficient, and a weaker rule also suffices.

What changed after it:

- `Dependence.lean`: the model was renamed `some_use_not_a_fact_exit`, and `no_use_facts_exit` and `no_use_facts_no_dependence` were added for the position in which no vocabulary's being in use is a fact.
- `Acceptance.lean`: `VerdictsFactive` now concerns only verdicts on sentences that were accepted at the earlier time.
- `FitchPremises.lean`: a third model was added under the name `factivity_everywhere_needed`, since renamed `factivity_at_actual_not_enough`, and the opening comment of `Fitch.lean` states the premise.
- `ExternalWorld/Gap.lean`: `gap_needs_outer_on`, written by the entry's session, was added.
- Comments in `Illusion.lean`, `Acceptance.lean`, and `Gap.lean` were corrected.
- The reports and `README.md` were corrected.

## Audit 4

- **Date.** December 26, 2026.
- **Auditor.** A fourth fresh session of Claude Opus 5.6 (Anthropic). It saw this record and the earlier audits' summaries only in its second phase, after its back-translation was fixed. This is a **same-company check**.
- **Version audited.** The files of commit `98a913b`, together with three files from the entries' sessions that were new or revised: `Nihilism.lean` with a third part, `ExternalWorld/OrderedRelay.lean`, and `TranscendentalArgumentsClassical.lean`. That combined version was never committed. `LanguageAndTruth/Illusion.lean` was left out, because only a comment in it had changed since Audit 3. `Fitch.lean`, `ExternalWorld/Trace.lean`, and `TranscendentalArguments.lean` were supplied for their definitions and were not translated again in full. The auditor compared the files with the current claims of four entries, with the reports to the entry sessions, and with `README.md` and this record.
- **Auditor's texts.** `audit/audit-4-back-translation.md` and `audit/audit-4-comparison.md`. The Lean it wrote to test its findings is in `audit/audit-4-probes.md`.
- **A mistake in what the auditor was given.** For `TranscendentalArgumentsClassical.lean` the author of this record handed over a section heading in place of the file's opening comment. The auditor's finding that the file has no such comment (minor finding 6) is therefore wrong, and nobody but the author has compared that comment with the theorems.

It found no theorem that is vacuous or false to its own statement, and no serious error in a published claim or entry. It made twenty findings: one serious, ten moderate, and nine minor, of which one is the mistaken one just described. The serious finding and the more important of the others:

1. `ExternalWorld/OrderedRelay.lean`: the opening comment said that the recurrence of earlier log entries in every later log "is forced by the retention theorem". It is not. The auditor built a relay in which every recorded value is inverted at every step and a correct judgment of the same fact exists at every moment from 2 on. This was the serious finding.
2. The same file: the fact known is one yes-or-no fact, there is a different judgment for each moment and no single judgment is correct at all of them, and that nothing persists depends on counting only the numbered things. The comments disclosed these in part or not at all.
3. A report, and item 3 of Audit 3 above, said that factivity and distribution must both hold in every possible situation. The model added after Audit 3 shows this for factivity only, and only for the situations in which a truth would come to be known. For distribution the auditor proved the opposite in the unrestricted case: distribution in the actual situation is enough.
4. `TranscendentalArgumentsClassical.lean`: the five statements are equivalent to excluded middle as formal statements, because the file defines validity, and what cannot be falsely believed, in a positive form. On the negative wording that the entry's ledger uses, the corresponding results hold without classical logic. So the file does not show that the entry's claims, as worded, need classical logic.
5. `Nihilism.lean` and the problem `truth-p2`: the problem listed as open whether a principle weaker than its rule suffices. The auditor proved that the rule restricted to negated statements suffices and is strictly weaker, and that wherever nihilism holds the rule is equivalent to every statement's being assertible. A report was also out of date about what the file contains.
6. `LanguageAndTruth/Dependence.lean`: a report called the model `no_use_facts_exit` the position of Kripke's skeptic. The model keeps the first condition only because the formal relation does not mention a vocabulary's being in use, and the entry says that the skeptic's conclusion leaves nothing for facts to be relative to.
7. `FitchPremises.lean`: in the model added after Audit 3 the subject accepts contradictory propositions in the non-actual situation, which no report said, and the theorem's name claimed more than the theorem shows.
8. `LanguageAndTruth/Acceptance.lean`: the condition on verdicts still covered true verdicts that the practice never comes to accept, which the entry's claim does not.
9. `README.md` and this record did not list the two new files.

What changed after it:

- `ExternalWorld/OrderedRelay.lean`: the author of this record corrected the comments, which now list five limits. No definition or theorem of the audited file changed. Later the same day, at the request of the session that wrote the file, the auditor's relay with a changing record was added as its last part (`flipping_ordered_relay`). The definitions and that theorem's statement are the auditor's. Three small lemmas beside it and the comments are the author's.
- `FitchPremises.lean`: the third model's theorem was renamed `factivity_at_actual_not_enough`, its comment states that the subject is inconsistent in the other situation, and the comments there and in `Fitch.lean` no longer say that distribution must hold in every situation.
- `LanguageAndTruth/Acceptance.lean`: `VerdictsFactive` now concerns only verdicts that the practice accepts, in the form the auditor wrote. `no_self_correction_gives_verdicts` and `verdicts_iff_no_self_correction` were added, after a point the auditor raised.
- `LanguageAndTruth/Dependence.lean` and `ExternalWorld/Gap.lean`: comments corrected.
- The reports and `README.md` were corrected, and the sessions that wrote the entries were sent the findings that concern their ledgers and files (items 1, 2, 4, and 5).

The auditor's results cited in items 3 and 5 are in its own Lean and not in the proof files. Those of items 1 and 4 have since been put into the files: the first in the auditor's form, and the second by the session that wrote `TranscendentalArgumentsClassical.lean`, as a new Part 4 in its own wording. A result of that kind can be cited as the audit's, and it becomes a result of this collection only when someone puts it into a proof file and it is audited there.

## What has not been audited

The changes made after Audit 4 have been checked by Lean and by nobody else: `VerdictsFactive` in its new form and the models that use it, `no_self_correction_gives_verdicts`, `verdicts_iff_no_self_correction`, every comment corrected after that audit, including those of `OrderedRelay.lean`, the last part of that file, which holds the relay with a changing record, `lp_false_only_truth_capture_suffices`, which the session that wrote `Nihilism.lean` added after the audit, and Part 4 of `TranscendentalArgumentsClassical.lean`, added after the audit by the session that wrote that file. That file's opening comment was not put before the auditor, as explained above.

Each audit so far has found something to correct. The second audit counted five serious findings, the third two, and the fourth one. In the third and the fourth, the serious findings concerned sentences in reports and comments and not the theorems. That is some evidence that the files are converging on what they should say. It is not evidence that they have arrived.

No audit by another company's model has been run. No claim should be marked "checked" on the strength of this record.
