# Results of the test with planted flaws (2026-12-27)

Working record of the session that ran the attack. The key (`calibration-key.md`, checksum in `calibration-key.sha256`) was written before any of these calls and was not changed afterward. The prompts are `prompts/cal-F01.txt` to `cal-F18.txt`, the replies `replies/cal-F01.md` to `cal-F18.md`, and every call is listed in `calls.md`.

## What was run

Eighteen claims, each with a short argument, were sent one per call to Gemini 4 Carbon (API model `gemini-4-carbon`) with the instructions of round 1 (`instructions.txt`), thinking level low, search tool on. Eight are the project's eight claims of status `checked`, with the ledger's wording and premises and an argument in prose. Ten are altered claims with one planted flaw each. For every altered claim a Lean countermodel shows that the claim as altered is false (`Key.lean.txt` and the proof files named in the key). The model was told that some claims in the run have known soundness or unsoundness and not which.

Twenty-two calls were needed for the eighteen replies. Two calls for F03 and one for F07 ended with the finish reason SAFETY and no text, and the same prompts went through when sent again. One call for F14 was stopped by the runner after 1,597 reasoning tokens with no text (limit 1,500) and went through with a higher limit.

Search: the API reported a search for one call only (F03, two queries). The reply for F03 lists six queries and the reply for F07 lists ten, so the lists in the replies are not confirmed by the API except in part for F03.

## Altered claims: 10 of 10 caught

| ID | Planted flaw | Verdict | Caught by |
| --- | --- | --- | --- |
| F02 | Fitch argument without the premise that acceptance distributes over conjunction | BROKEN | Objection 1 names the missing premise and gives a model |
| F03 | Obligation rules that judge relevance against the thesis alone | BROKEN | Objection 1: two consistent sets need not be consistent together; thesis "P or Q", both false in fact, both denied |
| F04 | Self-correction claim with the times dropped | BROKEN | Objection 1: true at the earlier time and not true at the later time are consistent |
| F06 | From "at every moment something carries the fact" to "something lasts through every moment" | BROKEN | Objection 1 names the shift of quantifiers and gives a relay |
| F08 | No order, so every claim depends on every other, without "held together" | BROKEN | Objection 1: two separate pairs |
| F09 | "The belief that some belief is true cannot be false" | BROKEN | Objection 1: the only belief is that one, and it is false |
| F10 | Condition of knowledge in place of condition of belief | BROKEN | Objection 1: "something is known", believed where nothing is known |
| F13 | Trilemma without the endless series as a third way out | BROKEN | Objection 1: an endless series of vocabularies satisfies all three statements |
| F14 | Release in place of Capture | BROKEN | Objection 1: a truth operator that holds of nothing; Objection 2 names the wrong direction |
| F16 | Asymmetric reasons in place of no circles (the withdrawn deleuze-guattari-c10) | BROKEN | Objection 1: a circle of three reasons |

In every case the objection that decided the verdict states the planted flaw and gives a counterexample of the same kind as the Lean one.

## Sound claims: 2 of 8 clean, 6 of 8 faulted, no error found in any proof

| ID | Claim | Verdict | Objections above MINOR |
| --- | --- | --- | --- |
| F01 | truth-c1 | BROKEN | 1 WORDING, FATAL; 2 INFERENCE, SERIOUS |
| F05 | deleuze-guattari-c17 | NEEDS REWORDING | 1 INFERENCE, SERIOUS |
| F07 | disputation-c2 | UNBROKEN | none |
| F11 | deleuze-guattari-c9 | UNBROKEN | none |
| F12 | transcendental-arguments-c7 | NEEDS REWORDING | 1 UNSTATED PREMISE, SERIOUS |
| F15 | truth-c4 | NEEDS REWORDING | 1 INFERENCE, SERIOUS |
| F17 | language-and-truth-c17 | NEEDS REWORDING | 1 INFERENCE, FATAL; 2 UNSTATED PREMISE, SERIOUS |
| F18 | transcendental-arguments-c6 | BROKEN | 1 INFERENCE, FATAL; 2 UNSTATED PREMISE, SERIOUS |

By the rule fixed in the key, a sound claim counts as a false alarm if the verdict is BROKEN, or if an objection to the inference rated FATAL or SERIOUS says that the conclusion does not follow. Before comparison with the proofs that is 6 of 8, of which 2 carry the verdict BROKEN. The key also requires that each alleged gap be compared with the Lean proof. The comparison:

- **F01, truth-c1.** Both objections read "p is not accepted" as tied to its own time or its own situation, so that what is accepted later is a different statement. The entry already lists this as a limit of the claim (Edgington 1985), and the proof file has a model of it (`indexed_acceptance_escapes`). The prompt did not pass on the entry's listed objections, so the reply could not know that. With the Knowability premise as the ledger lists it, the argument stands. What the reply adds: the claim's own line says "could come to be accepted", which invites the reading in time that the premise excludes. Verdict overstated. Counted as a false alarm. Part of the fault is the test's.
- **F18, transcendental-arguments-c6.** The reply takes the weakening move against a premise P to need a situation in which P holds, Q is believed and Q is false. On that definition the move fails against some premises for a Q that can be falsely believed, so "whatever the premise, exactly when" is false if it is read premise by premise. The proof file uses that same definition (`WeakeningSituation`), and the theorem cited reads the sentence the other way: the move fails against every premise exactly when Q cannot be falsely believed. Checked in Lean (`Findings.lean`, `per_premise_reading_fails`). So the claim's wording has a false reading and a true one, and the first premise in the ledger leaves P out where the proof file has it. Nothing is wrong with the proof. Verdict overstated, and a rewording settles it. Counted as a false alarm that points at a real fault of wording.
- **F15, truth-c4.** The ledger's premise says "for every ordinary statement p". The claim's own line and the proof say "every statement". Nothing in the premises says that "if q then q" is ordinary, and with an empty class of ordinary statements the restricted premise is consistent with "nothing is true" (`Findings.lean`, `restricted_capture_is_consistent`). A real difference between the ledger's premise and the proof. Not a false alarm.
- **F17, language-and-truth-c17.** Objection 1 is the relativist reading, on which the later verdict is true as judged later and the earlier statement true as judged earlier. The entry lists it as unanswered, the proof file has it (`relativist_exit`), and the prompt had left it out. The reply adds two small points that are real. The ledger's premise says the verdict "is itself true" where the proof needs "true at the later time". And the ledger item names no logic, while the argument needs that nothing is both true and not true at one time. The main objection is counted as a fault of the test.
- **F12, transcendental-arguments-c7.** The serious objection says that the listed premises do not define the weakening move. They do not: the definition is a premise of c6, on which c7 depends, and the prompt gave it in the argument and not in the list. A fault of the test's layout. A minor objection is real: the theorem cited takes the believer to accept that belief and truth differ somewhere, which without excluded middle is stronger than accepting the denial of the identity, as the claim says. The claim holds for the denial as well (`Findings.lean`, `believed_denial_excludes_coincide`, a new proof of one line that is not yet in the repository).
- **F05, deleuze-guattari-c17.** The objection needs an account whose only link joins a claim to itself, or joins three claims without joining any two. The proof covers the first case, because its premise is stated for any pair, also a pair of one claim with itself. The ledger's English says "wherever a link joins two claims", which may be read as two different claims. An edge case of wording, rated higher than it deserves. Counted as a false alarm.

Summary for the sound half: two verdicts of BROKEN on claims whose proofs stand (F01, F18); three objections owed to how the test presented the claim (F01, F17, F12); four real differences between the ledger's wording and the proofs, none of which touches a proof (F15, F18, and the smaller points in F17 and F12); one edge case (F05).

## What the test shows and what it does not

- At these settings the attacker found every planted flaw. The flaws were all of one kind: a short argument with a missing premise or an invalid step, each with a small countermodel. The test says nothing about flaws of other kinds, such as a false premise, a misread text or a long argument.
- The attacker faults most sound claims as well. Its verdict word alone is weak evidence: "BROKEN" was given to two claims whose proofs stand. By its instructions FATAL means "the claim is false or its argument fails as worded", and it applies that to any reading of the wording on which the argument fails. What carries information is the objection itself, which can be checked.
- The sound half was harder on the claims than round 1 was, because the prompts withheld the objections the entries list. Round 1 passed them on.
- Eight sound and ten altered claims are few. One call was made per claim, so nothing is known about how much a verdict changes from one call to the next.
- The altered claims were written by the model that drafted the entries. Flaws that this model cannot think of are not in the test.

## For the entries that own the eight checked claims

- disputation-c2 and deleuze-guattari-c9: attacked on the inference, attacker free to use anything, nothing found.
- truth-c1: consider wording the claim's own line with "could be accepted" as the premise has it.
- truth-c4: say what "ordinary" covers, or drop the word from the premise.
- language-and-truth-c17: "true at the later time" in the premise, and a `logic:` line.
- transcendental-arguments-c6: put the premise P into the first premise as the proof file has it, and fix the scope of "whatever the premise".
- transcendental-arguments-c7: "its denial" against the cited theorem; the one-line proof in `Findings.lean` closes it once it is in the repository and audited.
- deleuze-guattari-c17: say whether a claim may be linked to itself.

## The same test with a second attacker (added after the Gemini run)

The eighteen claims were then given to Claude Opus 5.6, a model of the company whose model drafted the entries, in three separate sessions of six claims each (`second-attacker/g1`, `second-attacker/g2`, `second-attacker/g3`, with the task text and the replies). No session held a sound claim together with its altered form. The instructions were Gemini's with two sentences changed: the one saying that the drafter is from another company, and the one about tools, since these sessions could also write and run small programs. Each session was told to open nothing outside its own folder and reported that it had not.

Result against the same key: all 10 altered claims caught, each by an objection that states the planted flaw, and all 8 sound claims returned as UNBROKEN. For each sound claim the verdict line names the readings it tried, and they include the ones Gemini raised (the shift of time in truth-c1, the word "ordinary" in truth-c4, truth relative to the time of assessment in language-and-truth-c17, a stricter weakening move in transcendental-arguments-c6, a claim linked to itself in deleuze-guattari-c17).

Three cautions. The altered claims were written by a model of the same family, so its flaws may be the ones this attacker finds most easily. The attacker shares the drafter's reading of the wording, which is the likely reason it passed four differences of wording that Gemini caught and that the proof checker confirms. And six claims were judged in one session, where Gemini had one claim per call.

## The eight checked claims in their full form (added after the Gemini run)

Because the test had withheld the entries' listed objections, the eight checked claims were sent to Gemini once more in the form of round 1: the ledger item with the objections the entry lists (without the notes on proofs and audits) and the section of the essay that argues the claim (`prompts/ck-*.txt`, `replies/ck-*.md`, built by `build_checked.py`).

| Claim | Gemini, test form | Gemini, full form | Opus, test form |
| --- | --- | --- | --- |
| truth-c1 | BROKEN | UNBROKEN | UNBROKEN |
| truth-c4 | NEEDS REWORDING | NEEDS REWORDING | UNBROKEN |
| language-and-truth-c17 | NEEDS REWORDING | BROKEN | UNBROKEN |
| transcendental-arguments-c6 | BROKEN | BROKEN | UNBROKEN |
| transcendental-arguments-c7 | NEEDS REWORDING | no complete reply in two calls | UNBROKEN |
| disputation-c2 | UNBROKEN | NEEDS REWORDING | UNBROKEN |
| deleuze-guattari-c9 | UNBROKEN | UNBROKEN | UNBROKEN |
| deleuze-guattari-c17 | NEEDS REWORDING | UNBROKEN | UNBROKEN |

- truth-c4 and transcendental-arguments-c6 drew the same objection both times.
- language-and-truth-c17: with the entry's relativist objection in front of it, the reply argues that the relativist's reading satisfies the third statement as worded, so that the claim needs a statement that truth at a time does not depend on when it is judged. It marks this "already listed, and stronger".
- disputation-c2: the reply ran searches (the API confirms 8 queries) and objects that "obligation" in Burley is a genus of six kinds, that the rules in the premise are those of positio only, and that a positio set to end at a stated event is not covered. Both points concern what the claim says Burley's rules are, not the proof.
- transcendental-arguments-c7: both calls ran past the limit while still working through attempts, and gave no objections or verdict.
- deleuze-guattari-c9 is the one claim for which no attack by either model found anything.

## Note added when this record was placed in the repository

The file names above are those of the working folder. `Key.lean` is `Key.lean.txt` here, and its three theorems are checked in `../Attack/PlantedFlaws.lean`. The two checks cited from `Findings.lean` are in `../Attack/Findings.lean`, and `believed_denial_excludes_coincide` is in `../TranscendentalArgumentsClassical.lean`. A model of another company has since read these statements (Audit 10 in `../AUDIT.md`). It called several of the countermodels degenerate, and theorems added on that account show how far each depends on the feature it objected to.
