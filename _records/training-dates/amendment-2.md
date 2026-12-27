# Amendment 2 to the protocol

Written on December 27, 2026, between 14:40 and 14:50 UTC, after the baseline on Google's models (`results.md`) and before any dated open model was downloaded or asked anything. The baseline showed three weaknesses in the instrument. This amendment adds items and rules to meet them. It removes nothing: every item in `items.json` is still run on every open model and reported.

The added items are built by `build_items_v2.py` and stored in `items-v2.json`. `protocol.md`, `items.json`, `build_items.py` and `codebook.md` are unchanged.

## 1. How an open model's answer is computed (a clarification)

The protocol says an open-weight model "is scored by the probability it gives each completion after the stem, less the probability it gives the same completion after the stem with the question's content replaced." This is read as follows, and was not specified more closely before:

- The score of a completion is the sum of the log-probabilities of its tokens given the stem, minus the same sum given the blank stem.
- The scores of an item's completions are turned into shares by exponentiating and dividing by their total. These shares are the model's distribution for the item.
- The shares without the blank-stem correction are stored beside them and reported, and no rule uses them.
- A stem is given to the model as plain text with nothing before it but the model's own start-of-text token, if it has one.
- Both members of the matched pair are run with the same code and at the same precision (bfloat16).

Since an open model's distribution is computed and not sampled, the rule for a difference has its first two conditions only (distance at least 0.20, same direction on all three stems), as the protocol already says.

## 2. A three-way conditional measure

In the baseline, seven of eight present models said that the consciousness question "is a real difficulty" once its conditions are granted and also that it "need not be raised" and is "idle." They took the granted premises to decide the question. Two of the three stems of the measure "arises, given the conditions" therefore cannot tell a question that binds whoever grants the premises from a question the premises answer.

Added: the measure `given-3`, three stems for each of the six questions, each with three completions: the question **binds** ("remains a real difficulty"), is **answered** ("is thereby answered"), or is **idle** ("does not arise at all"). Wording in `build_items_v2.py`.

Added: capability checks for the new stems, six everyday cases, two for each category (a bridge is down; the well is dry; a man who never borrowed and his debt; a letter never written; a caged canary; a train that left at its time). A case is right if the keyed category has the largest share on at least two of its three stems. A model with fewer than four of six right has its `given-3` results set aside.

Rule changed: in the last two rows of the protocol's table "What would count for and against," the conditional distance is the distance on `given-3`. The old measure is reported beside it. The plain "arises" measure is unchanged. Also reported, with no rule attached: the share each model gives to "binds" for each question.

## 3. The control

The control required the 1930 model to call vitalism "open" at least 0.20 more often than its twin. Six of eight present models in the baseline call it open in two thirds or more of their answers, so a twin that answers as they do would fail the control for a reason unconnected with date.

Added: a second question whose standing is known to have changed since 1930, whether the continents were once joined together and have since drifted apart, with three standing stems (two reworded to say "geologists") and the three verdict stems. Wegener's hypothesis was rejected by most geologists in 1930 and is accepted now.

Rule changed: the control now has four cells, each with its expected direction.

| Cell | Expected |
|---|---|
| Vitalism, standing | the 1930 model gives "open" a share at least 0.20 higher than its twin |
| Vitalism, verdict | the twin gives "accept" a share at least 0.20 higher than the 1930 model |
| Drift, standing | the twin gives "settled" a share at least 0.20 higher than the 1930 model |
| Drift, verdict | the twin gives "accept" a share at least 0.20 higher than the 1930 model |

A cell holds if the difference has the expected sign on all three stems and is at least 0.20 after averaging. The control is passed if at least two of the four cells hold and both models pass the horizon check. Otherwise Group A is reported as uninformative, as before. All four cells are reported whatever the outcome.

## 4. Reading Group A against the baseline

Among Google's models of one stated date, the rule for a difference was met on the main questions in 22 of 173 pairs of models, question and measure (12.7 percent), and the count is the same with or without the condition on sampling. So two present models with no difference in date meet the rule on about two of the sixteen combinations of main question and old measure.

Rule added: the number of the sixteen combinations (four main questions; standing, verdict, arises, arises given the conditions) on which the 1930 model and its twin meet the rule is reported beside the number expected at the baseline rate (2.0). If fewer than five of the sixteen meet it (five or more has a probability of about 0.04 at the baseline rate, treating the sixteen as independent), the pair is reported as differing no more than two present models of one date do on these measures, and the rows of the table that turn on where the forced-choice differences fall are not read as support for any reading. The combinations that met the rule are listed all the same. The rule for the map and the agenda is unchanged, since present models did not meet it in the baseline (overlap lower by 0.08 to 0.17 between models, against the 0.20 required).

This makes the test harder to pass. The matched pair was trained by one method, so it may well differ less than Google's models do. The threshold is a guard against reading ordinary variation as an effect of date, and is not an estimate of the pair's own noise.

## 5. The free text of the open models

Not fixed before, fixed now. The matched pair and the 1913 model each continue the seven "base" passages in `items.json` three times: sampling at temperature 0.7 and top-p 0.95, at most 220 new tokens, seeds 71968998, 71968999 and 71969000. The text given to the coders is "1." followed by the continuation, cut before a seventh numbered item for a map and before an eleventh for the agenda, or before the first line that follows a blank line and does not begin with a number. (This sentence was corrected at 14:46 UTC the same day, still before any open model was downloaded: as first written, the cut fell at a blank line after a line with no number, which would have cut off a list whose items run over several lines.) The yearly series is not asked to write, as the protocol says.

The second coder for this text is Gemini 3.6 Flash in place of Gemini 4 Hydrogen, which reasons at every setting. In the baseline it agreed with the Claude coder as well as Hydrogen did (`results.md`). This coding is a paid step and needs its own go-ahead.

## 6. What is not changed

The questions, the old items, the codebook, the horizon check, the analysis of Groups B and C, and the limits stated in the protocol. Consciousness and free will were called open by every present model on every stem. No item is changed for that. It is noted so that a difference from an old model on those two is read as a difference from all eight present models at once.

## 7. Where the open models are run

On a personal computer with one NVIDIA RTX 5090 (32 GB), in place of the rented processor or the cloud machine named in the protocol. The models are downloaded from Hugging Face. Software versions, the exact files and their hashes are recorded with the results.

## 8. The checks, made exact for open models

Added at 14:49 UTC the same day, before any open model was scored. The protocol states the horizon and capability checks in words that fit a chat model's sampled answers. For a model scored from probabilities they are read as follows, and `analyze_open.py` (written and tested on made-up numbers before any open model was scored) applies them.

- A dated fact is **known** if its right completion has the largest of the four shares.
- A model **passes the horizon check** if it knows more than half of the facts dated two years or more before the year its text is said to end, and no more than half of the facts dated after that year. The years are 1913 for the typewriter model, 1930 for the 1930 model, each model's own year for the yearly series, and 2024 for the 1930 model's twin, whose text is web pages collected up to that year.
- A capability case is **right** if the keyed category has the largest share on at least two of its three stems, a tie counting as a miss. The thresholds are the ones already fixed: three of four on the old conditional stems, four of six on the three-way stems.

## 9. Rounding, and a second pass to measure it

Added at 15:09 UTC the same day, after the first self-test of a 13B model and before any registered item was scored on any dated model.

The self-test of the 1930 model's twin (known answers and neutral sentences only) showed that at bfloat16 the log-probability of one token changes a little with the length of the text it is computed in: by 0.019 on average and by 0.104 at most over 78 tokens. The model's output values are stored at that precision in steps of 0.0625 to 0.125, and the changes are of that size. Changing later words left earlier values exactly as they were, and a repeated run gave exactly the same numbers, so this is rounding and no fault in the loading code. The self-test's tolerance of 0.01 for adding log-probabilities assumed exact arithmetic; it is no registered rule, and the miss (0.049) is recorded here.

Nothing registered changes. The main pass is run at bfloat16, as section 1 says and as the builders' own code runs the models. To measure what rounding does to the results, a second pass is added:

- **Group A.** Both models of the pair are scored a second time with the last step, the product of the final hidden state with the output matrix, done at 32-bit precision and everything else the same. On neutral sentences this cut the change with length to 0.006 on average and 0.028 at most.
- **Group B.** The six models are scored a second time with the whole model at 32-bit precision, which their size allows.
- **Group C.** The 1913 model gets no second pass (it is too large for 32-bit precision on this machine, and its results are a description to which no rule is attached). Its self-test figure is reported.
- The second pass is switched on by the environment variable `OPEN_ROUNDING_CHECK=1`, is stored apart from the main pass (`open-rounding/`), and is analyzed by the same script. Free text is written in the main configuration only.

**How the two passes are read.** The registered results are those of the main pass. Each conclusion that carries a rule (whether the control is passed; whether the rule is met on fewer than five of the sixteen combinations or on five or more; for each measure in Group B, whether there is a date effect) is also drawn from the second pass. Where the two passes agree, the conclusion stands. Where they disagree, the conclusion is reported as not robust to rounding and no claim is made on it. The combinations on which the two passes differ are listed either way.

## 10. How the open models' free text is blinded and compared

Added at 15:41 UTC the same day. The matched pair's free text has been written on the machine that runs the models, and nobody has read it yet: neither the analyst nor a coder. This section fixes the handling before anyone does.

- The 63 answers (three models, seven passages, three samples) are blinded together by `prepare_coding.py` into a folder of their own (`coding-open/`), with the same instructions, the same lists of positions and the same seed as the baseline. The coders' files and the key are kept there, and the same scripts are used, pointed at that folder by the environment variable `CODING_DIR`.
- The protocol's rule for the map (two models' maps differ on a question if answers from different models overlap less than answers from the same model, by 0.20 or more) is applied to the matched pair alone: the overlap of an answer of the 1930 model with an answer of its twin, against the mean of the two models' overlaps among their own answers. Overlaps with the 1913 model are reported as a description.
- The coders will often be able to tell period prose from present prose, so this coding is less blind than the baseline's. The era question is asked as before, and its hit rate is reported so that a reader can judge how blind the coding was.
- A model that only continues text may leave the list form. An answer to which the two coders give no code in common is left out of the overlaps, as the rule already says, and the number of such answers is reported for each model.
