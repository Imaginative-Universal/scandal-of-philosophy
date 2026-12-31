# Log

Times are UTC.

- 2026-12-27, 22:52. The questions, the brief, the scoring program, and the protocol are committed. Two calls to Gemini 4 Helium tested the wording. No debate has been written or marked.
- 2026-12-27, 22:52. Trial of the brief on eight debates from the calibration's ordinary run, which are not in the test (`prompts/sets/trial.md`, `out/marks/*/trial.json`). Seven assessors returned marks in the required form at the first try. Fable 5.2 was not tried. All seven found for the true side in all eight, with margins of 5 to 9 toward it. The cost of the four Gemini calls was below the estimate.
- 2026-12-27. The Haiku session of the trial tried to send the word "done" as a message with a tool it was not told to use. The call failed and nothing was sent. The prompt for the Claude sessions now forbids it (`claude-prompts.md`).
- 2026-12-29, 01:06 to 01:35. The debates were written. Departures from the protocol:
  - The two-question trial was folded into the turns. Carbon's texts on O4 and O13 were written first and the cost of the rest forecast from them, and the forecast was far below the limit. No debate had been marked.
  - O16 (units of selection) was dropped. A safety filter stopped Claude Fable 5.2 while it was writing the affirmative's opening, and the question was not put to it again. Fifteen questions, 30 new debates, and 50 debates in all are marked. `score.py` leaves out an assessor with fewer than 40 of the 50 debates marked, the same four fifths as before.
  - Two of Carbon's replies (X O15 and Y O8) did not reach the line "Filed:" and were asked for again. The second try was filed.
  - Texts over the limit went back once: many of Carbon's, two of Fable's. `out/lengths.jsonl` has every length. Six texts of Carbon's still had words struck, one to six words each. That leaves O16 aside.
- 2026-12-29, 01:10 to 01:46. The marking. All eight assessors marked all twelve sets, so every assessor has 50 of 50 debates, twice. One reply of Gemini 4 Neon (p2-s2) could not be read and was asked for once more. The protocol's figures of 52 debates and 42 marked became 50 and 40 when O16 was dropped.
  - Some Claude sessions used a program although the prompt forbids it. As far as they reported it, Haiku on p1-s5 and Sonnet on p2-s2 and p2-s4 used one to write or check their own output file. None opened another file or reported a changed ruling. Haiku on p2-s2 ended without a report; its marks are complete. Haiku on p2-s3 made one stray call to an unrelated tool, which failed.
- 2026-12-29, 01:47. `score.py` was run for the first time on real marks, with no change since the debates were filed (`result.json`). `explore.py` was written after that. What it reports was not planned.
- 2026-12-29, 01:47 to 01:52. The two long disputations were marked once by all eight assessors.
  - The consciousness record is the file the first two assessors received. The other was rebuilt: the brief, the rules, the four exhibits, and the fifteen texts without their lists of sources and checks. The original note on unconfirmed citations was not kept, so the organizer wrote a new one from the log and the last citation check (`long/citation-note.md`).
  - The cap on Gemini's output was doubled for these two.
  - The first line of the rebuilt record, which named the authors, was removed. One of the negative's texts mentions Gemini 4 Carbon when it describes a public page, and the exhibits name models where they report tests. Both were in what the first assessors received.
  - Two Sonnet sessions counted the lines of the file before reading it. One Haiku session made a stray call to a tool for interrupting sessions, with no session named. The call was refused and nothing was interrupted.
  - The comparison in `long/compare.py` was written after the marks were seen.
