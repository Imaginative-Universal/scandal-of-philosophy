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

## Audit 5

- **Date.** December 26, 2026.
- **Auditor.** Gemini 4 Carbon (Google), called through the Gemini API, which reported the model as `gemini-4-carbon` for every call. This is the first **cross-company check**. Asked for its name at the end, the model wrote "Gemini 3.1 Pro". The API's name is the one used here.
- **Version audited.** The eleven files of merge commit `bd9f301`, with every comment removed: 152 theorems.
- **How it ran, and what it did not cover.** The blind reading covers all eleven files. It took two calls, because the first reply reached the service's length limit, and the second was ended by a service error after the eleventh file and nine of ten ranked findings. The comparison did not run as the procedure above describes. The first request, which carried the entries' sections, the table in `README.md`, a passage of the method essay, three reports, and the files with their comments, returned no text: the model spent its whole output allowance reasoning. It was replaced by a narrower request that carried only the 26 claims and problems. For that request the Lean text was removed from the conversation to shorten it, so the auditor judged the claims against its own reading. **The comments, the reports, the table in `README.md`, and the essay passage have not been compared by this auditor.**
- **One change between the two steps.** The auditor's reading found a theorem in `Nihilism.lean` that held of nothing (item 1 below). It was replaced, the session that wrote the entry corrected the wording of `truth-p2`, and the auditor was given the new statements and the new wording for its comparison.
- **Auditor's texts.** `audit/audit-5-back-translation.md` and `audit/audit-5-comparison.md`. The instructions it was given are in `audit/audit-5-prompts.md`. The sixteen Lean statements it asked to have run, and what happened to each, are in `audit/audit-5-statements.md`.

In its blind reading the auditor labeled 88 of the 152 theorems substantive, 41 immediate, 17 as resting on a degenerate model, and 6 as vacuous. Two of the six are the reductio forms of `Nihilism.lean`, whose hypotheses are meant to be inconsistent. Three hold for want of instances in a way the files' comments already said, which the auditor could not see. The sixth was a defect:

1. `Nihilism.lean`: `lp_false_only_truth_capture_suffices` held of no valuation. Its two hypotheses, that every statement of the form "it is true that a" is false only and that the material conditional from a to "it is true that a" is assertible for every a, contradict each other, and its conclusion contradicted the first of them. The theorem had been added after Audit 4 and no audit had read it. Its comment, the table in `README.md`, a report, and the test of `truth-p2` all described it as showing that the conditional "is enough". The author of this record had reworded that comment and missed the point as well.

The other findings, in the auditor's order of importance, with what the files already said:

2. `ExternalWorld/Trace.lean` and the claim `external-world-c18`, which points to that file: in the relay of that file the fact known is a single value that never changes, so no order of past states is involved, and premise F holds because nothing persists. The comment on `relay_reading` says both things. In `ExternalWorld/OrderedRelay.lean` the judgment has to be told how many steps have passed. The second limit in that file's opening comment said this of correct judgments, and the auditor showed that no single judgment is even responsive to the fact at two moments. The auditor's point is that the claim is worded as if a relay could carry knowledge of an order with nothing added, and that the claim's own list of objections mentions neither limit. It ranked this as serious.
3. `LanguageAndTruth/Acceptance.lean`: `VerdictsFactive` holds for want of instances in any practice that never corrects itself, even one whose "was not true" operator returns the sentence itself. The comments on the two theorems concerned said "for want of instances". A comment on the structure said that the condition "is what gives" the operator its meaning, which is too strong. The auditor ranked this as serious for a reader of the file, and judged that the cost theorem itself matches `language-and-truth-c17`.
4. `FitchPremises.lean`: with two situations the third model needs a subject who knows a proposition and its negation together. The comment said so since Audit 4. The auditor added that with such subjects excluded the result fails for two situations and holds again for infinitely many.
5. `Fitch.lean` and `truth-c1`: because a proposition is a set of situations, distribution amounts to closure of knowledge under entailment, which is more than the claim's premise of distribution says. The file's opening comment and two of the claim's objections say so. The auditor's verdict on the claim is that the theorem assumes more than the listed premises.
6. `TranscendentalArgumentsClassical.lean`: the reversals of Part 2, which derive excluded middle from each of five steps, are proved over a single situation with a believer who believes a proposition that holds nowhere. Over a single situation a believer who never does that has no false belief, so the first of those steps then holds without excluded middle. Over two situations the reversal goes through for such believers. This was new.
7. `ExternalWorld/Trace.lean`: a responsive judgment is a correct one, or the denial of a correct one, unless the fact never varies. The comment on the definition named the two extra cases without saying that there are no others.
8. `LanguageAndTruth/Illusion.lean`: on the fifth way out no sentence is illusory. `LanguageAndTruth/Dependence.lean`: the model of the circular way out has one fact that depends on itself, and a model with two facts that depend on each other exists. `TranscendentalArguments.lean`: `measure_can_hold` holds in its model because nothing is believed there, and a model with beliefs exists. Several models are built on a one-element type where a larger one would serve as well.
9. In `ExternalWorld/Trace.lean` the predicates for lawfulness, belief in a trace, being spatial, and being part of the subject are bare labels, so the theorems that use them check only the skeleton of the entry's arguments. The entry's ledger says this of some of them.

The auditor's verdicts on the 26 claims and problems:

| Verdict | Claims and problems |
| --- | --- |
| Matches | `truth-c4`, `truth-p2` (after the replacement), `external-world-p12`, `language-and-truth-c17`, `language-and-truth-p2`, `transcendental-arguments-c4`, `-c6`, `-c7`, `-p1` (with the limit in item 6) |
| The theorem assumes more than the claim's premises | `truth-c1` |
| The theorem shows less than the claim says | `external-world-c4`, `-c7`, `-c18`, `-c19`, `-p1`, `-p4`, `-p11`; `language-and-truth-c2`, `-c12`, `-c13`, `-c19`, `-p11` |
| A different statement | `transcendental-arguments-c1`: the claim defines validity as the absence of a counterexample, and the theorems use the positive form |
| No formal counterpart | `truth-c10`, `external-world-c20`, `language-and-truth-p3` |

Of `language-and-truth-c19` the auditor wrote that the formal premise is weaker than the claim's, which makes the proof of inconsistency stronger, and that a reader who follows the claim's pointer finds a valid proof. Of the five claims that carried a `proof:` line, it found that the pointer leads to a proof of the claim as worded for `truth-c4`, `language-and-truth-c17`, and `language-and-truth-c19`, and that it does not for `truth-c1` and `external-world-c18`. The earlier audits, by a model from the author's company, had judged that all five matched.

What changed after it:

- `Nihilism.lean`: the empty theorem was replaced by `lp_capture_forces_some_glut`, `lp_false_only_truth_excludes_capture`, and `lp_false_only_nihilism_has_model`, and `lp_capture_forces_assertible_truth` was added. The opening comment records the replacement. The session that wrote the entry corrected `truth-p2` and a footnote.
- All sixteen statements that the auditor asked to have run are true, and fifteen are now theorems of the proof files under the names listed in `audit/audit-5-statements.md`. The sixteenth follows in one step from one of the fifteen.
- `ExternalWorld/OrderedRelay.lean`, `ExternalWorld/Trace.lean`, `FitchPremises.lean`, `LanguageAndTruth/Acceptance.lean`, and `TranscendentalArgumentsClassical.lean`: the comments that the findings concern were corrected or extended.
- `README.md` was corrected, and the sessions that wrote the entries were sent the verdicts on their claims.

## What has not been audited

The auditor of Audit 5 read every statement that was in the files at merge commit `bd9f301`, including all those that the same-company audits had not read. It did not read any comment. So the comments corrected after Audit 4 have still been checked by nobody but their authors, and so have the reports, the table in `README.md`, and the passage of the method essay that reports results from `Fitch.lean` and `FitchPremises.lean`.

The twenty theorems added after Audit 5 have been checked by Lean. The auditor saw the statements of three of them, in `Nihilism.lean`, before its comparison. Fifteen of the others state what the auditor itself asked to have run. The remaining two are a small lemma used by one of those and a one-line remark about the believer of `TranscendentalArgumentsClassical.lean`. None of their comments has been read by anyone but the author of this record.

Each audit so far has found something to correct. The second audit counted five serious findings, the third two, the fourth one, and the fifth three, by each auditor's own ranking. In the third and the fourth, the serious findings concerned sentences in reports and comments and not the theorems. The fifth found a theorem that showed nothing, among those added after the fourth. So an audit by another company's model found a kind of defect that four audits by the author's company had not been in a position to find, and it disagreed with them about two of the five claims they had judged to match.

On the second of the three conditions for the status "checked", an audit by another company's model has now judged that the formal statements match five claims: `truth-c4`, `language-and-truth-c17`, and `transcendental-arguments-c4`, `-c6` and `-c7`. For the first two the earlier audits agree. For the other three no other audit has compared the statements now cited. The comparison was made from the auditor's own reading of the files and not from the files. Whether a claim meets the third condition, that its quotations are matched, is for the session that wrote its entry to confirm.
