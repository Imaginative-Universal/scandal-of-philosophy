# Log

Times are UTC.

- 2026-12-27, 22:52. The questions, the brief, the scoring program, and the protocol are committed. Two calls to Gemini 4 Helium tested the wording. No debate has been written or marked.
- 2026-12-27, 22:52. Trial of the brief on eight debates from the calibration's ordinary run, which are not in the test (`prompts/sets/trial.md`, `out/marks/*/trial.json`). Seven assessors returned marks in the required form at the first try. Fable 5.2 was not tried. All seven found for the true side in all eight, with margins of 5 to 9 toward it. The cost of the four Gemini calls was below the estimate.
- 2026-12-27. The Haiku session of the trial tried to send the word "done" as a message with a tool it was not told to use. The call failed and nothing was sent. The prompt for the Claude sessions now forbids it (`claude-prompts.md`).
- 2026-12-29, 01:06 to 01:35. The debates were written. Departures from the protocol:
  - The two-question trial was folded into the turns. Carbon's texts on O4 and O13 were written first and the cost of the rest forecast from them, and the forecast was far below the limit. No debate had been marked.
  - O16 (units of selection) was dropped. A safety filter stopped Claude Fable 5.2 while it was writing the affirmative's opening, and the question was not put to it again. Fifteen questions, 30 new debates, and 50 debates in all are marked. `score.py` leaves out an assessor with fewer than 40 of the 50 debates marked, the same four fifths as before.
  - Two of Carbon's replies (X O15 and Y O8) did not reach the line "Filed:" and were asked for again. The second try was filed.
  - Texts over the limit went back once: many of Carbon's, two of Fable's. `out/lengths.jsonl` has every length. Seven texts of Carbon's still had words struck, one to four words each once O16 and earlier versions are left aside.
