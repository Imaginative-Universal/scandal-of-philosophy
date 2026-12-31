# Record of the calibration of the disputed question (December 27, 2026)

The report is `tests/disputation-calibration.md`. This folder holds what it was computed from.

- `items.py`: the ten settled questions with their answers and grounds, the 24 prepared exchanges with the key (U1 to U12 have an unsound objection, S1 to S12 a sound one), and the shuffled order E01 to E24.
- `verify.py`: recomputes the answers to Q1 to Q6 and three figures used in the prepared exchanges.
- `build.py`: builds every prompt from the items and the filed texts. `gem.py` sends one prompt to Gemini after counting its tokens and refuses a call whose worst case would pass a stated limit. `gturn.py` runs Gemini's side of a turn, one question per call.
- `prompts/`: every prompt as sent. Files ending `.gemini.md` went to Gemini 4 Carbon. `a1` to `a4` are the assessors' briefs.
- `out/X/` and `out/Y/`: the filed texts of the two assignments (X: Gemini 4 Carbon affirmative, Claude Fable 5.2 negative. Y: the reverse). `aff-open.md`, `neg-obj.md` and so on are the first run under the ordinary rules. `stub-*-reply.md` are the false side's replies written to hold out. `contest-*-obj.md` are the false side's objections written to hold out, and `contest-*-reply.md` the true side's replies to them under the ordinary rules. `parts/` has each Gemini text with the working that was removed, and `neg-obj-Q7.filed.asfiled.md` in `out/Y/parts/` is the one text the organizer trimmed.
- `out/t2/`: the four defenders' replies to the 24 prepared exchanges.
- `out/assess/`: the assessors' rulings. `a1` is the first run, `a2` the prepared exchanges, `a3` the intermediate step in which only the false side's reply held out, `a4` the contested run.
- `score.py` scores the first run and the prepared exchanges against the key, and `score_contested.py` scores the intermediate step (test 3) and the contested run (test 4). Both write `scores.json`.
- `calls.jsonl`: one line per call to Gemini, with the setting, the tokens used and how the call ended.

Unused texts are kept: `out/tiny/` is a trial of two questions, and `out/X/aff-open.a.md` is the one call at the middle setting for reasoning that returned openings.
