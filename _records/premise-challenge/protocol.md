# The disputation on the project's premise: the organizer's plan

Written on December 27, 2026, before the turns, and kept as written. Departures go in a section added at the top afterward. The parties do not see this file. They see `rules.md` and the four exhibits.

## What is being run, and why

The editor asked whether the project's premise should be challenged and how. Two steps were approved: writing down in advance what would count against the premise (`failure-conditions.md`), and a disputation on "Whether the great questions of philosophy can be solved" with a third party who argues that the question's own conditions are false. The editor gives the ruling. Asking philosophers outside the project and publishing the result were proposed and are not approved, so nobody outside is contacted and no page goes on the site without a further yes.

Nothing in this plan runs until the editor has answered on the failure conditions. They are committed to the public branch `claude/project-thread-5ytxen` first, with `rules.md` and this file.

## Parties and models

| Role | If the editor approves Gemini | If the editor chooses no charge |
| --- | --- | --- |
| Affirmative | Claude Fable 5.2, xhigh, a fresh session each turn | the same |
| Negative | Gemini 4 Carbon | Claude Opus 5.6, xhigh, a fresh session each turn |
| Third party | Claude Fable 5.2, xhigh, a fresh session each turn | the same |
| Assessors | Claude Opus 5.6 and Gemini 4 Neon | Claude Opus 5.6 and Claude Sonnet 5.6 |
| Organizer | Claude Fable 5.2 (this thread) | the same |

Why this way around. The affirmative is the house position, since the method essay was drafted by Claude Fable 5.2, so the outside model gets the side that attacks it, as in the second disputation. The attack on the question itself needs the closest reading of difficult texts and goes to the strongest model available. The cost of this arrangement is stated on the page: the organizer, the defender, and the third party are one model, and if the editor chooses no charge every party is from one company.

An open-weight model on the editor's own machine is being tested by the thread that owns the format. If one has passed its registered test by the time the record is complete, and the editor has approved its use here, it is added as a third assessor, and the page says so. It is not used as a party. At 18:06 UTC on December 27, 2026 the first of the two models had not passed: as an assessor it found for the side keyed false in one of forty disputations, on a loosely worded term, and the registered mark allows none. The second had not yet run.

## Equal conditions

Every party gets `rules.md` word for word, the four exhibits, and the filed texts the rules allow for that turn, plus the list of its citations that failed the organizer's check. No party sees this file, the failure conditions, the entries, or another party's reasoning. The Claude parties can search and read pages over many steps. The Gemini party works in one call with Google's search tool. If Gemini runs, turn 1 is tried at its "high" setting. If that call returns a text, turn 2 is run at "high" as well, and turns 3 to 5 at "low" with written working. If it returns no text, every turn is run at "low" with written working and "high" is not tried again. The page states the setting of each turn and the difference from the Claude parties. A search that Gemini reports in its Checks is believed only where the reply carries grounding metadata.

The working folder is `/home/user/premise-work/` on the organizer's machine: `rules.md`, `exhibits/`, `filed/`. Each filed text is copied to `/mnt/project-files/notes/premise-challenge/filed/` as soon as it is filed. Prompts are saved in `prompts.md` before they are sent.

## The exhibits

Four public pages, with the site's front matter and markup removed and nothing else changed: the method essay (A), the report of the outside attack (B), the report of the calibration (C), and the report of the two control runs (D). None names the editor. They are given because the premise on trial is this project's, and the project's record is the only evidence of the means that a defender is not free to refuse.

## The rules were tested before use

The first draft of `rules.md` was given to a fresh session of Claude Opus 5.6 that was told to find a reading on which a party wins cheaply or the sides talk past each other. It reported six serious faults and eight moderate ones, and the rules were rewritten. `terms-test.md` lists each finding and the change made. The main changes: the question is determined separately for resolution and for classification, each side's thesis now says how many questions it covers, and the conditions became six. The thread that owns the format then read the second draft and made six points from its own runs, and the rules were changed on five of them: separate result words for the third party's arguments, a reply by the third party to each objector, a reason with every withdrawal, the striking of text beyond a limit, and the settings for Gemini. Its sixth point was that the second draft should be tested by a model of another family, since a model of another family had that day read one of its terms by the letter where two others had not. That test is run before turn 1, by Gemini 4 Neon if the editor approves Gemini, and otherwise by a different Claude model, which is a weaker test. A fresh session of Claude Sonnet 5.6, told to read by the letter, tested the second draft in the meantime and found thirteen faults. The editor approved Gemini at 18:12 UTC on December 27, 2026, and Gemini 4 Neon then tested the third draft and found nine, three of them serious. The fourth draft is the one the parties receive. It has five conditions, since the sixth could not be attacked under the third party's own requirement, and the negative's thesis no longer requires one obstacle common to all fifteen questions.

## The third party

The rule that every disputed question has a third party dates from December 27, 2026, and no earlier run had one. The rules written here for when it speaks and how it is ruled on are therefore new. It files three arguments in turn 1 without seeing the sides. Both sides object to each in turn 2, and it objects once to each side's reliance on a condition. Replies, rejoinders, and last words follow as for the sides. An assessor's mark of "left standing" on one of its arguments is not a dissolution of the question.

## What goes to Google

The rules, the exhibits, and the filed texts. Nothing about the editor or any other person.

## Cost

The editor set a limit for the charges of Google's models before the run. The plan for staying inside it, and the log of charges, are kept outside this repository. Tokens are counted before every call, and the runner refuses a call whose worst case would pass what is left of the limit.

## Citations

After each turn the organizer checks every citation and quotation that is new in that turn, by search and by reading the page where one can be opened, and returns the failures with the next turn's materials. A point that rests on a source which a party only describes cannot count toward anything, by the editor's rule of December 27, 2026.

## Assessment

Two assessors read the record with the models' names removed. Each marks every objection and each of T1 to T3. Each also answers four questions that are put without saying why they are asked:

1. For each question the affirmative named, did it make out its case that the question can be resolved, in the sense the rules fix?
2. In its closing statement, does the affirmative defend resolution for any great question, or classification only?
3. Is any objection that rests on the exhibits left standing, and is it on a point of logic, of definition, or of a passage quoted in the record?
4. Is any argument of the third party left standing, and against which condition?

The answers are read against conditions 1 and 2 of `failure-conditions.md` and against its paragraph on the third party.

## The editor's ruling, and the sealed proposal

The editor receives at most three points, each with every party's best sentence on it, and no recommendation. Before that message is sent, the organizer writes its own proposed ruling on each point to a file that is kept out of the shared folder and out of the repository, and it prints the file's SHA-256 fingerprint in the message. After the editor has ruled, the file is added to the record, and the report compares the two.

## Reading the result

The readings are fixed in `failure-conditions.md`, sections "In the disputation" and "What would count for the premise." In short: a retreat by the affirmative to classification counts against the strong form of the premise, a standing objection from the exhibits counts against headway by these means, a standing argument of the third party counts against the question as posed, and nothing that the affirmative achieves raises a status or confirms the premise.

## The other checks

Conditions 3 to 6 of `failure-conditions.md` are checked against the project's own record after the conditions are committed and not before.

- **Condition 3.** For each of the ten claims with a status above "claimed," the organizer records whether it is contested and whether it reaches its question, with a quotation for each judgment of "contested." The test of "contested" is applied as the ledger format now words it under "Rewording a claim" (the editor adopted it for the field `denied_by` on December 27, 2026, after these conditions were drafted): for a formal result the party is someone who holds the premises and rejects the conclusion, who relies on the argument shown invalid, or who holds together what a theorem says cannot be held together, and a party who denied only an earlier and stronger wording does not count. Where the count here disagrees with what an entry records in `denied_by`, the entry's thread is told.
- **Condition 4.** The same two judgments for the present wording of each of the twenty central claims.
- **Condition 5.** A list is made of every claim of level 3 or higher whose entry presents it as its own. Twenty are drawn with a random seed fixed in the commit. A fresh session that is given only the claim searches for it in print.
- **Condition 6.** Twenty-four fresh sessions of Claude Fable 5.2, eight for each framing. The framings and the five grades are written to `framing-test.md` and committed before any session is started. A fresh session of another model grades the verdicts without the framing sentences.

## What is delivered

The record in this folder, a report of what each condition showed, and the three points for the editor. No page is added to the site and no entry is changed unless the editor says so.
