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

## Audit 6

- **Date.** December 26, 2026.
- **Auditor.** Four fresh sessions of Claude Opus 5.6 (Anthropic), two for each file. This is a **same-company check**. No model of another company has read either file.
- **Version audited.** Two new files that were in no commit when audited. `FitchSentential.lean` was written by the session that wrote the entry `truth`, after Audit 5 judged that `Fitch.lean` assumes more than `truth-c1` lists. Before the audit the author of this record added six statements to it: the forms of the result for one situation, a model with two situations, and models for the premises about distribution, factivity, and knowability. `ExternalWorld/FreshStart.lean` was written by the session that wrote the entry `external-world`, as a proposal in answer to Audit 5's finding about `ExternalWorld/OrderedRelay.lean`. For that file `ExternalWorld/Trace.lean` and `ExternalWorld/OrderedRelay.lean` were supplied without comments, for their definitions, and were not audited again.
- **Auditor's texts.** `audit/audit-6-back-translation.md` and `audit/audit-6-comparison.md`. The Lean the auditors wrote is in `audit/audit-6-probes.md`.
- **How it differed from the procedure.** Each file was revised between the blind reading and the comparison, so the comparison was made by a second session and covered some statements that no blind reader had seen. That session was given the revised file without comments first, was told which statements were new, and wrote its own statement of each before it opened the comments.

The blind readings found no theorem that is vacuous or false to its own statement. In `FitchSentential.lean`, of 17 theorems, the auditor labeled five as models that show less than their statements suggest. In `ExternalWorld/FreshStart.lean`, of 9 theorems, it labeled none so. The serious finding and the more important of the others:

1. `FitchSentential.lean`, `distribution_without_closure`: the model was offered to show that distribution can hold where acceptance is not closed under entailment, and distribution held in it only because its subject accepted no conjunction. This was the serious finding. The theorem was the entry session's.
2. The same file: in `knowability_needed` the subject accepted nothing, so factivity and distribution held for want of cases. That theorem was the entry session's. In the model with two situations each situation was possible relative to itself only, which makes knowability the same statement as the conclusion, and in `factivity_needed` the subject accepted every sentence in one situation and none in the other. Those two were added by the author of this record.
3. The same file: under the three premises acceptance and truth coincide, so every model of the premises has a subject who accepts, of each sentence, either it or its negation. The file did not say so.
4. `ExternalWorld/FreshStart.lean`: "no numbered thing exists at two moments" concerns the number of a state, which the judgment does not read. If entries of the log are counted as things, the entries that the judgment reads exist at every later moment.
5. The same file: whether a history began with an empty log cannot be read from a state alone. Two histories, one fresh and one not, reach the same state with opposite facts.
6. The same file: the judgment fits one rule for handing the record on. The auditor proved that no judgment is correct under both of the file's relays, even on fresh starts.

What changed after the blind readings:

- `FitchSentential.lean`: the three weak models were replaced, two by the auditor's models and one by a model already in the file that the auditor pointed to. The model with two situations now has every situation possible relative to every situation. Six statements from the auditor's Lean were added: `collapse`, `factivity_at_follows`, `fitch_instance`, `premises_have_a_model_irreflexive`, `restricted_knowability_insufficient`, and `double_negation_holds_alike`.
- `ExternalWorld/FreshStart.lean`: seven statements from the auditor's Lean were added, among them `freshness_not_in_state`, `no_judgment_serves_both_rules`, `log_item_persists`, and `labels_are_free`, and the statements of the two models for `external-world-p4` were made stronger as the auditor proposed.

The comparisons:

7. `truth-c1`: **matches**. `fitch_at` proves the claim on any reading of its premises, and `fitch` proves it if knowability is taken of every situation. The auditor's answer to whether a reader who follows a pointer from the claim to the file finds a proof of the claim as worded was yes. It asked that the pointer name `fitch_at`, because the claim's premise about knowability does not say "in every possible situation" and `fitch` assumes that. It noted that the claim's premises do not say that sentences about acceptance are among the truths meant, on which the argument turns, and that "to accept a conjunction is to accept each conjunct" reads as an equivalence where the theorem needs one direction.
8. Of 57 comments in `FitchSentential.lean`, the auditor judged 47 accurate. Four said more than their theorems, four said less in a way that hides something, and two were unclear. The more important: the comment on `Knowable` could be read as a rival principle on which what is accepted is a fact about the first situation; and the file did not say that under all three premises acceptance is closed under entailment here too, or that knowability fails in the model of part 5.
9. One sentence of the entry `truth` goes beyond the theorem. The entry says that given the premises the distance between what is true and what any community has accepted disappears. The theorem identifies truth with the acceptance that the premises are about, which in the entry's argument is ideal acceptance.
10. `external-world-c18`: **no proof of the claim**. The file answers part of the claim's last objection and proves, for the ordered relay, the last clause of its third. `external-world-p4`: the stated test is met for the premises as formalized, with space and the subject as free labels and K stipulated. `external-world-p11`: neither half of the test is met, because whether anything persists in the relay depends on what is counted as a thing, and the second definition of persistence is not stated in any file.
11. Of 32 comments in `ExternalWorld/FreshStart.lean`, the auditor judged 16 accurate. Ten said more than their theorems, four said less, and two were unclear. The more important: one paragraph read as if a single judgment were correct in both relays; the header named the claim without saying that the file does not prove it; and the file did not say that on fresh starts the length of the log is the moment, so that the assumption of a fresh start supplies what being told the moment supplied.

What changed after the comparisons:

- Both files: the comments were corrected, mostly in the auditors' wording.
- `FitchSentential.lean`: `closure_from_premises` and `fitch_any_language` were added from the second auditor's Lean. `distribution_needed` and `factivity_needed` now state that every situation is possible relative to every situation, and `distribution_without_closure` now states that knowability fails in its model.
- The sessions that wrote the two entries were sent items 7, 9, and 10.

Other statements that the auditors proved are in `audit/audit-6-probes.md` and not in a proof file.

Under the rule in force since Audit 5, an audit by the author's company does not count toward the status "checked". `truth-c1` stays "claimed", and the session that wrote the entry has said that it will add no pointer to `FitchSentential.lean` before another company's model has audited the file.

## Audit 7

- **Date.** December 26, 2026.
- **Auditor.** Gemini 4 Carbon (Google), called through the Gemini API under the model name `gemini-4-carbon`, with no tools and so without web search. This is the second **cross-company check**, and the first in which another company's model read the files' comments. Asked for its name, the model first wrote "Claude Opus 4.6 (Anthropic)" and then corrected itself to "Gemini 3.1 Pro (Google DeepMind)". Neither is the name of the model that was called. That the auditor is another company's model rests on the service that was called and not on what the model says of itself.
- **Version audited.** The files of merge commit `43a2a14`: `FitchSentential.lean` (26 theorems) and `ExternalWorld/FreshStart.lean` (16 theorems). `ExternalWorld/OrderedRelay.lean` and `ExternalWorld/Trace.lean` were supplied without comments, for their definitions, and were not audited again. A short excerpt was added: three definitions and four theorems from `TranscendentalArguments.lean` and `TranscendentalArgumentsClassical.lean`, among them `not_noCounterexample_of_fails_in_a_source`, which no audit had compared with `transcendental-arguments-c1`.
- **How it ran.** Two requests in one conversation, as the procedure describes. The blind reading had the Lean text with every comment removed. The comparison had three claims and two open problems as published, and then the two files in full with their comments. Before the second request was sent, the text of the two files in the first was replaced by a one-line note, because the second request gave them again. Both replies came back whole.
- **Auditor's texts.** `audit/audit-7-back-translation.md` and `audit/audit-7-comparison.md`. The instructions it was given are in `audit/audit-7-prompts.md`. The fifteen Lean statements it asked to have run, and what became of each, are in `audit/audit-7-statements.md`.

In its blind reading the auditor labeled, of the 26 theorems of `FitchSentential.lean`, 19 substantive, 4 immediate, 3 as resting on a degenerate model, and none vacuous. Of the 16 of `ExternalWorld/FreshStart.lean` it labeled 10 substantive, 2 immediate, and 4 as resting on a degenerate model. It labeled all four theorems of the excerpt immediate. It found no theorem that is vacuous or false to its own statement. The seven labels of degeneracy concern limits that the files' comments already stated, which the auditor could not yet see: every model of the three premises makes acceptance the same as truth, "nothing persists" counts only the numbers of the states, and space and the subject are free labels in the models for `external-world-p4`. After reading the comments the auditor wrote that nearly every limit it had found blind was stated in them.

The comparisons:

1. `truth-c1`: **matches**. The auditor took the three premises in turn. The hypothesis of `fitch_at` about knowability says the same as the premise as worded. Its hypotheses about factivity and distribution say less than the premises as worded, because they speak only of the situations possible relative to the one in question, and a theorem that assumes less proves the claim all the more. Its answer to whether a reader who follows a pointer from the claim to the file finds a proof of the claim as worded was yes. It then wrote the statement whose premises have exactly the scope of the claim's wording, and that statement is now the theorem `fitch_as_worded`. It noted two things that the claim's wording leaves open. "Whoever accepts a conjunction" speaks of persons, and the file has no persons in it. And the file's knowability has the same sentence accepted in the second situation, which is not the same as a principle on which the truth to be accepted is indexed to its own situation.
2. `transcendental-arguments-c1`: the first half **matches** and the second half does not. This was the first of the auditor's two serious findings. The first half, that the argument cannot establish anything false in one of the situations, is `not_noCounterexample_of_fails_in_a_source`. The second half says that the argument establishes at most what is common to every source. The entry gives validity in the negative form, "there is no possible situation in which P holds and Q does not", and lists the claim's logic as intuitionistic. From that form, without excluded middle, it follows only that the conclusion is not false in any source. The auditor wrote the statement that the stronger reading is equivalent to the rule that what is not false is true, and it is proved, without axioms (`common_to_every_source_iff_dne`). The file already had the general fact (`em_iff_valid_of_noCounterexample`). No audit, and no objection recorded in the entry, had applied it to this claim. The auditor added that nothing in the excerpt formalizes "experience" or "source", which the claim's second objection concedes.
3. `external-world-c18`: **weaker**, as the entry says. The auditor found no sentence in the claim's objections that its reading contradicts, and judged that the third, fourth, and fifth objections state the gaps it found.
4. `external-world-p4`: the test as stated **is met**, by `trace_need_not_be_spatial` and `trace_may_be_part_of_subject`. The auditor ranked it a moderate concern that the test is met only because space and the subject are labels that no premise constrains, and said that the entry should say so if it treats the problem as answered. The file says so. The auditor's statement that one reading gives both answers is now `one_reading_both_answers`.
5. `external-world-p11`: **met in part**. For the first definition of persistence there are models, relative to what is counted as a thing. The second definition, a series of momentary stages each fixed by the one before, had no formal counterpart. The auditor wrote one. With total states as the stages, every history of a system that is local in time is such a series (`stage_series_from_locality_alone`), so on that reading persistence follows from locality alone. Whether the entry intends that reading is for the entry to say.

The comments. The auditor judged 61 comments, 38 in `FitchSentential.lean` and 23 in `ExternalWorld/FreshStart.lean`, and found 53 accurate. The eight it listed:

6. `FitchSentential.lean`, limit 4, said that leaving out words for time "loses nothing for the argument", because `fitch_any_language` covers any language that has the three operations. This was the second serious finding. That theorem assumes that negation has its usual clause in every situation and that knowability has the same sentence accepted in the second situation. For a language with tenses, or with a word for the actual situation, the second is a strong demand, and a principle that indexes the truth to its situation is not covered. The auditor's model of acceptance indexed by moments is now `indexed_acceptance_escapes`.
7. The same file said that `acc a` may be read "someone at some time accepts `a`". On that reading factivity is false of any sentence whose truth changes with time.
8. The same file, `premises_have_a_model_irreflexive`: the comment said that what holds in a situation is accepted in a different one, and did not say that it is accepted in the situation itself as well.
9. The same file, `restricted_knowability_insufficient`: in one of the model's two situations the subject accepts everything that holds. The auditor described a model with no such situation, and it is now `restricted_knowability_no_complete_situation`.
10. The same file: the comments on `fitch` and `fitch_at` each called the theorem "`truth-c1` with" a certain scope for its premises, and neither scope is the claim's.
11. `ExternalWorld/FreshStart.lean`: `Fresh` requires an empty log and nothing of the number that a state carries, so the length of the log gives the number of steps taken and not that number.
12. The same file, limit 1, said that the subject "is given no less than before". The auditor pointed out a real difference: the judgment is now one predicate of states and takes no moment as input.
13. The same file: "no numbered thing exists at two moments" is proved of every history, fresh or not, and the number is a bare counter that nothing else in the model reads.

What changed:

- The comments named in items 6 to 13 were corrected.
- All fifteen statements proved true as the auditor wrote them. It wrote statements and no proofs, as it had been asked to. Fourteen are now theorems of the files, two of them in a slightly different form that `audit/audit-7-statements.md` describes. With seven lemmas that the proofs needed, that makes 21 new theorems: twelve in `FitchSentential.lean`, seven in `ExternalWorld/FreshStart.lean`, and two in `TranscendentalArgumentsClassical.lean`.
- One statement that the auditor sketched and then withdrew has not been proved: that in the flipping relay every entry persists once its inversions are undone. `something_persists_under_flipping` proves it for the oldest entry.
- The sessions that wrote the three entries were sent the items that concern them.

Under the rule for the status "checked", `truth-c1` now meets the second condition. It can carry a pointer to `FitchSentential.lean`, and it can be marked "checked" once this record is in the public repository and the session that wrote the entry has confirmed that the claim rests on no unmatched quotation. `transcendental-arguments-c1` gets no pointer as it is worded.

## Audit 8

- **Date.** December 27, 2026.
- **Auditor.** Two fresh sessions of Claude Opus 5.6 (Anthropic), one after the other. This is a **same-company check**. No model of another company has read the two new files or part 8 of `FitchSentential.lean`.
- **Version audited.** Two new files and one new part, none of them in a commit when the first session read them. `Disputation/Obligation.lean` is offered for `disputation-c2`, `disputation-c3`, and `disputation-p1`. `DeleuzeGuattari/Order.lean` is offered for `deleuze-guattari-c9`, `deleuze-guattari-c10`, and `deleuze-guattari-p2`. Part 8 of `FitchSentential.lean` treats acceptance at some moment. The session that wrote the entry `truth` proposed it after Audit 7, and the author of this record revised it before the audit. The author of this record wrote the two new files.
- **Auditors' texts.** `audit/audit-8-back-translation.md` is the first session's and `audit/audit-8-comparison.md` the second's. What they were asked is in `audit/audit-8-prompts.md`. The Lean they wrote is in `audit/audit-8-probes.md`.
- **How it differed from the procedure.** The files were revised between the two sessions, as in Audit 6. The second session did not see the first session's text. It read the revised statements without comments and wrote its own reading of every theorem before it opened the comments, and it opened the claims last. So each statement that was in the files when the second session began was read blind by one session, and each first draft by the other. The wording of the instruction to the first session was not kept.

The first reading labeled, of the 25 theorems then in `Disputation/Obligation.lean`, 8 substantive and 17 immediate. Of the 27 then in `DeleuzeGuattari/Order.lean` it labeled 8 substantive, 17 immediate, and 2 as resting on a degenerate model. Of the four then in the new part of `FitchSentential.lean` it labeled 1 substantive, 2 immediate, and 1 as resting on a degenerate model. It found no theorem that is vacuous or false to its own statement. The more important of its findings:

1. `Disputation/Obligation.lean`: the theorems about an endless exercise assumed that the rules are followed at every step. That assumption already gives consistency at every step, because on inconsistent commitments the first two rules demand opposite answers and no answer meets both. So the hypothesis that the thesis is consistent did no work, and the theorems said less than they appeared to. The statement in which that hypothesis works assumes the rules only for the steps before the one in question.
2. The same file: a theorem named for any logic stated the induction from two conditions on consistency and consequence. In a logic where everything follows from an inconsistent list its conclusion followed from rule-following alone, as in item 1, and the two conditions were idle. The auditor gave a three-valued logic in which the second condition fails and one denial that respects the rules makes consistent commitments inconsistent.
3. The same file did not state that the rules allow at most one answer, that the answers need no knowledge of later proposals, or that the four steps of the example about the order of questions belong to two whole exercises. Where the respondent knows exactly the truths, he never doubts, and the examples that were offered for a false thesis all had such a respondent.
4. `DeleuzeGuattari/Order.lean`: the structure for an account had a field for "ordered before" that no theorem constrained, so the result about reasons held for any relation put there. The model offered to show that the body must be held together had no links at all.
5. The same file: the two halves use different notions of order, and a reader could take them for one. The draft's theorem about three reasons in a circle did not say plainly what it shows: with order taken as one-way dependence within an argument, the circle meets all three statements of `deleuze-guattari-c10`, so on that reading the claim's third premise is false.
6. `FitchSentential.lean`, the new part: the theorem is `fitch_at` with "accepted at some moment" in the place of "accepted". The moments and the relation of possibility did no work in it. Weaker premises suffice, the result depends on the language having an operator for "accepted at some moment", and the model offered for the premises had a single history.

What changed after the first reading:

- `Disputation/Obligation.lean` grew from 25 theorems to 35. The results are now stated for the steps before the one in question (`relevance_never_grants_contradiction`, `burley_never_grants_contradiction`). The theorem named for any logic became `consistency_from_two_conditions`, in the same form, and the three-valued logic was added. Statements from the auditor's Lean were added and say so in their comments: `no_answer_on_inconsistent_commitments`, `endless_rule_following_implies_consistency`, `burley_answer_is_unique`, and `order_of_questions_matters` for whole exercises. An opponent who chooses each proposal from the commitments so far was added. `false_thesis_survives` now has a respondent who knows one sentence only.
- `DeleuzeGuattari/Order.lean` grew from 27 theorems to 31. "Ordered before" is now a parameter of the theorems and not a field. The model with no links was replaced by two separate pairs (`two_separate_pairs`). From the auditor's Lean: `all_depend_iff_held_together_and_no_order`, `before_is_a_strict_order`, `order_can_be_withheld_iff_reasons_are_returned`, and `order_within_arguments_is_not_order_overall`. `three_step_circle` now states that the third premise fails in its model.
- `FitchSentential.lean`: the result is now also stated from the weaker premises (`fitch_some_moment_at`), and `some_moment_operator_is_truth` is stated for one history. `some_moment_operator_needed` was added from the auditor's Lean, and the model with one history was replaced by the auditor's model with four.

The second session read the revised statements. Of the 35 theorems of `Disputation/Obligation.lean` it labeled 14 substantive and 21 immediate. Of the 31 of `DeleuzeGuattari/Order.lean` it labeled 13 substantive, 16 immediate, and 2 as resting on a degenerate model. Of the eleven of the excerpt from `FitchSentential.lean`, four of them from earlier parts, it labeled 3 substantive, 7 immediate, and 1 as resting on a degenerate model. It found none vacuous. Two points from this reading that the first had not made:

7. `Disputation/Obligation.lean`: the theorem named for any opponent had an opponent who saw the list of commitments only. A doubt leaves no record there, so after one doubt that opponent must propose the same sentence forever.
8. The knowledge of the respondent is read sentence by sentence. A respondent who knows `b` is not taken to know "not not b", so the rules can require him to doubt "not b".

The comparisons:

9. `disputation-c2`: **matches**, by `burley_never_grants_contradiction`. No hypothesis of the theorem is missing from the claim's premises. The claim's third premise is proved for truth tables and not assumed. "Never" and "however long the opponent continues" are rendered as every step of every sequence of proposals, and "whether or not the thesis is true" by the absence of any hypothesis about truth. Consistency is satisfiability by a truth table. Only the first two rules do any work.
10. `disputation-c3`: **weaker**. `false_thesis_survives` supports the clause that an obligation is a case in which a false thesis survives every objection under the rules. All the content of "survives" is consistency, because the thesis stays among the commitments whatever is answered, and a true thesis survives in the same way. That the objector's only weapon is what the defender grants is how an exercise is built here and is not a hypothesis of any theorem. No objector with evidence from outside is modeled, and the premise about Mill is not formal.
11. `deleuze-guattari-c9`: **matches**, by `no_order_only_if_all_depend`. The claim's third premise follows from its first in classical logic (`link_leads_back`), so the claim lists as a premise something that the definitions give. Excluded middle cannot be avoided: the auditor proved that the statement implies the rule "not not p, so p".
12. `deleuze-guattari-c10`: **weaker**, by `reasons_cost_with_a_link`. The theorem assumes that the account has at least one link, which the claim does not list, and without links or reasons all three statements hold together. The auditor called the reading of "ordered before" the serious point. `deleuze-guattari-c9`, in the same section of the entry, defines the phrase as one-way dependence. In that sense the claim fails within one argument unless "asymmetric" is strengthened to "no circle of reasons", and for the account as a whole it fails even then. The theorem matches the claim only if "no claim is ordered before any other" means "within no argument", which the claim does not say.
13. `disputation-p1`: the test is met, apart from its condition that the auditor be another company's model. `deleuze-guattari-p2`: not met while `deleuze-guattari-c10` is worded as it is.
14. The passage of the entry `truth` on acceptance at some moment: its sentences are supported by `indexed_acceptance_escapes` and `fitch_some_moment`, with two reservations. The passage does not say that the principle must cover statements about acceptance at some moment. And its last sentence, that a defender who grants that some truths will never be accepted gains nothing by indexing to moments, says more than is proved, because statements whose truth changes with time are not covered.
15. The passage of the entry `disputation` on Burley's moral and on the later rules: "any falsehood that is compatible with it" needs a condition on what the respondent knows. The file did not prove that a respondent who judges relevance against the thesis alone may have to concede two sentences and deny their conjunction. The auditor proved it.

The comments. The second session judged 164 comments: 59 docstrings and headings and 24 header items in `Disputation/Obligation.lean`, 46 and 22 in `DeleuzeGuattari/Order.lean`, and 9 and 4 for part 8 of `FitchSentential.lean`. It found nine not accurate: four it called inaccurate, three overstated, and two misleading. Of the four, one said that parts 1 and 2 of `Disputation/Obligation.lean` hold for any state of the respondent's knowledge, where most of part 2 assumes that he knows no sentence together with its negation. One said that an account with no links holds all three statements of `deleuze-guattari-c10`, which fails if the account still offers a reason. One said that part 2 treats an opponent who chooses in view of the answers so far (item 7). One said that nothing in part 8 of `FitchSentential.lean` depends on the order of moments, where its two models used that order. The other five left out hypotheses or suggested more than the statements say. Every remark that a proof uses excluded middle agreed with Lean's report, and twelve theorems used it without a remark. What the comments say about the earlier reading, and about texts outside the files, the auditor did not check.

What changed after the second session:

- The nine comments were corrected, and the twelve theorems now carry the remark.
- `Disputation/Obligation.lean`: `rules_can_be_followed_against_any_opponent` now has an opponent who sees every earlier proposal and answer. Three statements from the auditor's Lean were added: `false_thesis_yields_any_compatible_sentence`, `one_who_knows_nothing_grants_only_consequences`, and `two_conceded_and_their_conjunction_denied`.
- `DeleuzeGuattari/Order.lean`: three statements from the auditor's Lean were added: `without_links_or_reasons_all_three_hold`, `no_order_among_links_with_circle_free_reasons`, and `no_circle_iff_asymmetry_and_third_premise`.
- `FitchSentential.lean`: the auditor's proof of the weak form without axioms was added (`no_truth_is_never_accepted`). The model with four histories and a second model with one history were replaced by the auditor's model, in which every history possible relative to another differs from it in some truth and no history has a moment at which every truth is accepted (`some_moment_premises_have_a_model`).
- The sessions that wrote the three entries were sent the items that concern them.

Other statements that the auditors proved are in `audit/audit-8-probes.md` and not in a proof file. Among them: one assignment makes true all the commitments of an endless exercise in which the rules are followed, which both sessions proved; and factivity and distribution cannot simply be deleted from the result about acceptance at some moment.

Under the rule for proof pointers, `disputation-c2` and `deleuze-guattari-c9` can carry a pointer to their files once the files are in the public repository, and they stay "claimed". An audit by the author's company does not count toward the status "checked". `disputation-c3` and `deleuze-guattari-c10` get no pointer as they are worded.

## Audit 9

- **Date.** December 27, 2026.
- **Auditor.** Gemini 4 Carbon (Google), called through the Gemini API under the model name `gemini-4-carbon`, with no tools and so without web search. This is the third **cross-company check**. Asked for its name, the model wrote "Gemini 3.1 Pro (Google)", which is not the name of the model that was called. That the auditor is another company's model rests on the service that was called and not on what the model says of itself.
- **Version audited.** `Disputation/Obligation.lean` (38 theorems) and `DeleuzeGuattari/Order.lean` (34 theorems) as they stand at merge commit `8cc7ed4`, each whole and with every comment removed. These are the two files of Audit 8.
- **How it ran.** Two requests in one conversation. The first asked for a reading of every definition, a full reading of 35 of the 72 theorems, and a report on the other 37 only where the auditor judged one vacuous, resting on a degenerate model, or named for more than it states. The second gave three claims and two open problems and asked for a comparison. The claims are `disputation-c2`, `deleuze-guattari-c9`, and `deleuze-guattari-c17`, and the problems are `disputation-p1` and `deleuze-guattari-p2`. `deleuze-guattari-c17` is the claim that the entry put in the place of `deleuze-guattari-c10` after Audit 8, and no audit had compared it with a theorem.
- **How it differed from the procedure.** The auditor did not read every theorem in full. It did not see the comments of the files at any stage. The claims were sent without the entries' lists of objections, because two of those lists reported that Audit 8 had judged the claims to match, and the auditor was not told of Audit 8. The first reply was limited in length and stops inside its section of findings. The auditor wrote its Lean statements, its name, and three further findings at the end of the second reply, after it had seen the claims. The readings of the definitions and of the 35 theorems were complete before that.
- **Auditor's texts.** `audit/audit-9-back-translation.md` and `audit/audit-9-comparison.md`. The instructions and the claims as sent are in `audit/audit-9-prompts.md`. The Lean statements it wrote, and what became of each, are in `audit/audit-9-statements.md`.

In its blind reading the auditor labeled, of the 17 theorems of `Disputation/Obligation.lean` that it read in full, 15 substantive and 2 immediate. One of the two is `burley_never_grants_contradiction`, which it called a corollary of `relevance_never_grants_contradiction`. Of the 18 of `DeleuzeGuattari/Order.lean` it labeled 16 substantive and 2 immediate. Among the other 37 it named nine that rest on a small or empty model or whose names promise more than they state, and none that is vacuous. Its readings of `Dep`, `Before`, `restsOn`, and `OrderedIn` give the same directions as the comments of the file, which it did not see.

The comparisons:

1. `disputation-c2`: **matches**, by `burley_never_grants_contradiction`. The first premise says what `Burley` says, and the theorem holds for whatever the respondent takes to be the facts. The second premise is the hypothesis that the thesis alone is consistent. The third is proved in the file and not assumed. "However long the opponent continues" is covered because the theorem speaks of every sequence of proposals and answers, which includes those an opponent produces who chooses each proposal after the earlier answers. The auditor ranked one point as moderate: the theorem says that answers which follow the rules keep the commitments consistent, and that the rules can always be followed is a second result, which needs a respondent who takes no sentence together with its negation for a fact (`rules_can_always_be_followed`).
2. `deleuze-guattari-c9`: **matches**, by `no_order_only_if_all_depend`. The directions of "depends on" and "ordered before" in the claim's first premise are those of `Dep` and `Before`. "Every other" is the condition that the two claims differ. The auditor noted that a body of one claim with no links counts as held together, so that the claim holds of it emptily. The header of the file says the same.
3. `deleuze-guattari-c17`: **matches**, by `circle_free_reasons_cost`. The theorem concludes that some argument orders one claim before another, and the claim says that no account holds three statements together. The auditor wrote out the step between the two forms, which needs no axiom, and gave the claim's own form as a Lean statement. It found the direction of `restsOn` to agree with the claim's second premise, and the claim's line `logic: intuitionistic` to agree with Lean's report that the theorem uses no axioms.
4. `disputation-p1` and `deleuze-guattari-p2`: the auditor judged the part of each test that concerns the Lean file met. The other part of each test asks for a reading by another company's model, and this audit is that reading.

By its own ranking the auditor found nothing serious in the comparison.

What it found in the files:

5. The three-valued logic of `Disputation/Obligation.lean`. The file showed that one denial which respects the first two rules makes consistent commitments inconsistent there. The auditor pointed out that no rule requires that denial, since neither the proposal nor its negation follows, and that the negation used is the one that sends the middle value to the lowest. It wrote two statements, and both are true as written: a respondent who doubts whenever neither follows keeps the commitments consistent in that logic, and with the negation that leaves the middle value in place the second of the two conditions holds. So the file had shown less than a reader might take from it. What fails in that logic is the result for the first two rules alone. With all three rules the commitments stay consistent if the respondent takes no sentence of the lowest value for a fact, and they can be lost if he does. The entry `disputation` said that in at least one three-valued logic the result fails, and the session that wrote it has narrowed the sentence.
6. `no_order_among_links_with_circle_free_reasons`, added after Audit 8, shows less than its name suggests. Its model has two arguments that run in opposite directions. The auditor observed that one argument with one reason satisfies the same statement, because the condition that the links are reasons does not use the direction of a link. That is true, and the proof is in the record. `order_within_arguments_is_not_order_overall`, which the entry relies on, does not have this weakness, since its conclusion speaks of the reasons and not of the links.
7. In `two_conceded_and_their_conjunction_denied`, also added after Audit 8, one of the two conceded sentences is the thesis itself. The auditor gave another pair, and the statement is true of it, though the first sentence of that pair still follows from the thesis.
8. The names `rome_and_the_bishop`, `three_values_meet_first_condition`, and `three_values_fail_second_condition` say more than the statements: the first is about two atoms, and the other two about one logic with three values. The comments say what the statements are. The names are unchanged.

What changed:

- `DeleuzeGuattari/Order.lean` grew from 34 theorems to 35. `circle_free_reasons_incompatibility` is the auditor's statement of `deleuze-guattari-c17` in the claim's form, with its proof. The header now names `deleuze-guattari-c17` and says that `deleuze-guattari-c10` was withdrawn. The comment on `no_order_among_links_with_circle_free_reasons` reports item 6.
- `Disputation/Obligation.lean` grew from 38 theorems to 43. From the auditor's Lean: `negK` and `kleene_neg_meets_second_condition`. Ours, written because of its findings and read by no audit: `three_valued_sound_knowledge_keeps_consistency`, of which the auditor's statement about a respondent who doubts is a case; `kleene_negation_keeps_consistency`; `two_irrelevant_conceded_and_their_conjunction_denied`, in which neither conceded sentence is relevant to the thesis; and a small lemma. The comment on `three_valued_denial_loses_consistency` reports item 5.
- The sessions that wrote the two entries were sent the verdicts and the items that concern them.

Under the rule for the status "checked", this audit supplies the second condition for `disputation-c2`, `deleuze-guattari-c9`, and `deleuze-guattari-c17`. For the first two, Audit 8 had reached the same verdict. Whether a claim meets the third condition is for the session that wrote its entry to confirm. The session that wrote `deleuze-guattari` has confirmed that neither of its two claims rests on a quotation. The first premise of `disputation-c2` attributes the rules to Burley, and the session that wrote that entry reports that it has matched them against a published English translation of his text.

## What has not been audited

The auditor of Audit 5 read every statement that was in the files at merge commit `bd9f301`, including all those that the same-company audits had not read. It did not read any comment. So the comments corrected after Audit 4 have still been checked by nobody but their authors, and so have the reports, the table in `README.md`, and the passage of the method essay that reports results from `Fitch.lean` and `FitchPremises.lean`.

The twenty theorems added after Audit 5 have been checked by Lean. The auditor saw the statements of three of them, in `Nihilism.lean`, before its comparison. Fifteen of the others state what the auditor itself asked to have run. The remaining two are a small lemma used by one of those and a one-line remark about the believer of `TranscendentalArgumentsClassical.lean`. None of their comments has been read by anyone but the author of this record.

Each audit so far has found something to correct. The second audit counted five serious findings, the third two, the fourth one, the fifth three, the sixth one, the seventh two, the eighth one, and the ninth none, by each auditor's own ranking. In the third and the fourth, the serious findings concerned sentences in reports and comments and not the theorems. The fifth found a theorem that showed nothing, among those added after the fourth. So an audit by another company's model found a kind of defect that four audits by the author's company had not been in a position to find, and it disagreed with them about two of the five claims they had judged to match.

The two files of Audit 6 have now been read by another company's model as well, with their comments (Audit 7). They are the only files whose comments an outside model has read. The 21 theorems added after Audit 7 have been checked by Lean, and fourteen of them state what the auditor itself asked to have run. Their comments, and the comments corrected after Audit 7, have been read by nobody but the author of this record.

On the second of the three conditions for the status "checked", an audit by another company's model has now judged that the formal statements match five claims: `truth-c4`, `language-and-truth-c17`, and `transcendental-arguments-c4`, `-c6` and `-c7`. For the first two the earlier audits agree. For the other three no other audit has compared the statements now cited. The comparison was made from the auditor's own reading of the files and not from the files. Whether a claim meets the third condition, that its quotations are matched, is for the session that wrote its entry to confirm. Four of the five are marked "checked" in their entries since December 26, 2026, after those sessions confirmed that they rest on no quotation. `transcendental-arguments-c4` stays "claimed": it attributes a position to an author on a quotation matched only where another writer quotes it, and its last clause is not formal. Audit 7 judged that a sixth claim, `truth-c1`, matches, and it is marked "checked" in its entry since December 27, 2026.

The statements of the two files of Audit 8 have now been read by another company's model as well (Audit 9): every definition, 35 of the 72 theorems in full, and the other 37 only for defects. Their comments have been read by one session of a model of the author's company and by no outside model. Part 8 of `FitchSentential.lean` has been read only by a model of the author's company. After the second session of Audit 8, seven statements from its Lean were added, one theorem was restated, and two models were replaced by one. After Audit 9, six theorems were added, two of them the auditor's and four the author's. Lean has checked all of these. The comments written or corrected after Audit 8 and after Audit 9 have been read by nobody but the author of this record.

Audit 9 judged that the formal statements match three more claims: `disputation-c2`, `deleuze-guattari-c9`, and `deleuze-guattari-c17`. For the last of them no other audit has made the comparison.
