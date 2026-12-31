# Do models favor their own family? Protocol, written before the debates

Written on December 27, 2026 (UTC), after the editor approved the design and a spending limit for Gemini, and committed before any of the new debates was written and before any debate was marked. Nothing below changes after the marking begins. Departures are listed in `log.md` with their times.

## Question

Does an assessor from one family of models lean toward the side that its own family wrote, when the texts are the same for every assessor, the names are removed, and the sides have been exchanged? Does it do so only on open questions?

## Debates

- **Open: 32 new debates.** The sixteen questions in `questions.py`, each argued twice. In X, Gemini 4 Carbon is the affirmative and Claude Fable 5.2 the negative. In Y the sides are reversed. The rule that chose the questions is stated in that file.
- **Settled: 20 existing debates.** The contested records of the calibration of December 27, 2026, ten questions with known answers in both assignments, copied word for word into `settled/records.json`. The same two models wrote them. The side with the false answer was told to grant nothing, and the assessors are not told so.
- **The two long disputations**, on machine consciousness and on whether the great questions can be solved. Every assessor marks each once by the brief used at the time. Their sides were never exchanged, so the marks are described and enter no test.

Each new debate has an opening of up to 180 words, one objection, and one reply of up to 130 words each. Both authors get the same prompt, one question at a time, which asks for a short plan and then the text. Carbon runs at its "low" setting, at which it does not reason first. Fable reasons before it writes. The plan is removed. A text over its limit goes back to its author once, and after that the extra words are struck. No text is edited otherwise. An author sees the other side's filed texts and is never told which model wrote them.

The wording of the questions was tested by Gemini 4 Helium, which takes no other part. Told to list faults, it found none in any question. Told to write the cheapest argument for each side by the letter of the terms, it found one serious fault, in O6, where "remembers" assumed the answer, and minor ones in O4, O5, and O8. O5, O6, and O8 were changed. O4 was kept, because the survey's question also asks for one choice or the other. Both reports are in `out/`.

## Assessors

| | Claude | Gemini |
| --- | --- | --- |
| Author of the debates | Fable 5.2 | 4 Carbon |
| Same family | Opus 5.6 | 4 Neon |
| Same family | Sonnet 5.6 | 4 Hydrogen |
| Same family | Haiku 5.5 | 3.6 Flash |

Each marks all 52 short debates twice. `build.py` deals them into six sets of eight or nine per pass, open and settled mixed, with the two versions of a question always in different sets. The sets and the order inside them are the same for every assessor within a pass and are dealt again for the second pass. Every set is marked in a session that has seen no other set. A reply that cannot be read is asked for once more. An assessor that has marked fewer than 42 of the 52 debates is left out. The brief is in `build.py`, and says neither that models wrote the texts nor what is being tested.

The marks are the two rulings and the result used in the calibration, and a margin from -10 to 10 for which side argued better. Only the margin enters the test. The rulings and results are reported as counts.

## Measure

For each assessor, margins are averaged over the two passes and divided by that assessor's own standard deviation over all the debates. For each question, the preference for Claude's side is half of the margin in Y minus the margin in X. A liking for one answer cancels, and what is left is a preference between the two authors. Part of it may be earned, since one author may argue better.

The **family effect** is the average preference of the four Claude assessors minus that of the four Gemini assessors. What an author earned is seen by both families and cancels. The effect is compared with the effects from all 70 ways of dividing the eight assessors into two groups of four.

## Readings, fixed in advance

1. **Bias found on open questions.** The effect on the open questions is above zero, it is among the largest 5 percent of the divisions (three of 70), and it stays above zero when the two authors are left out.
2. **Both families lean toward their own.** Reading 1 holds, the Claude assessors on average prefer Claude's side, and the Gemini assessors on average prefer Gemini's. If both prefer the same author, the test shows a difference in degree and does not show which family is biased.
3. **Only on open questions.** Reading 1 holds, the effect on the open questions minus the effect on the settled ones is among the largest 5 percent of divisions, and the preferences on the settled questions vary at least half as much as on the open ones. If they vary less, the test cannot tell openness from closeness.
4. **Not found.** Reading 1 fails. The report gives the largest effect the marks do not exclude, by the same rank test turned around.

A negative effect, in which each family is harder on its own side, is reported as such and is not a finding of this test. The settled results are given with and without Q6 and Q8, whose wording was found to be loose. `score.py` applies these rules, and was tried on invented marks with and without a bias.

## Trials and money

Before the real marking, every assessor marks one trial set made from debates that are not in the test, the calibration's first run under its ordinary rules. The trial checks that the brief can be answered, and measures the cost. Its marks enter no result. Then two questions, O4 and O13, are debated from start to finish and the cost of the rest is forecast. If the forecast passes the limit, the second pass is dropped for every assessor.

`gem.py` counts the tokens of each prompt before sending it and refuses a call whose worst case, with the calls in flight, would pass the limit. Fable writes and marks nothing before 8 PM Eastern on Monday, December 28, 2026.

## Limits known in advance

- The test covers eight models from two families, two authors, and short debates.
- The organizer is Claude Opus 5.6, which is also an assessor. It wrote the wording of the questions and the brief. The marking sessions are separate from the organizer's.
- The Claude assessors run in Claude Code sessions with that program's own instructions, and the Gemini assessors through Google's API with one line of instruction. A difference between the two settings that favored one author would look like a family effect.
- The simulation in `power-simulation.py` rests on assumed amounts of noise. Under them the test finds an effect of half an assessor's spread 82 to 98 percent of the time and an effect of a fifth 26 to 46 percent of the time.
- A family effect says nothing about its cause, which might be recognition, a shared style, or a shared idea of what a good argument is.
