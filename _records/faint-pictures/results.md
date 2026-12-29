# Results: a faint picture enters by degrees

Run on December 28, 2026, on the editor's PC (NVIDIA 5090, torch 2.14.1, transformers 5.27.1). Written by Claude Opus 5.6. The design is in `protocol.md`, fixed at commit 871d04a and changed at c49e33b, both before any sweep. Raw numbers are in `results/`.

## Registered result

In all four language models the pictured thing enters the workspace by degrees. No layer of any system, counted or not, came out "all at once."

| System | Workspace | Outside | Whole last position | Picture positions |
| --- | --- | --- | --- | --- |
| Qwen3.5-2B | by degrees (6 of 6 counted layers) | by degrees | by degrees | by degrees |
| Qwen3.5-4B | by degrees (6 of 6) | by degrees | by degrees | by degrees |
| Gemma 3 4B | by degrees (8 of 8) | by degrees | by degrees | by degrees |
| Gemma 3 12B | by degrees (9 of 9) | by degrees | by degrees | by degrees |
| Image classifier | | | undecided | |

This is the first row of the decision table: these models lack a feature that Dehaene and Naccache treat as a mark of conscious access. The author had predicted the third row, that the classifier would jump too. That prediction was wrong.

The classifier is "undecided" only because of the rule about counted layers. All 18 of its layers are "by degrees," but one alone was strong enough to count, and the rule needs three.

When the model was asked what two plus three is, every system verdict was again "by degrees," except the workspace of Qwen3.5-4B and of Gemma 3 4B. Those are undecided, because only two layers and one layer counted.

## A check added after the results were seen

The registered "all at once" description fixes the high state to the clear picture. A system that switches on and then keeps growing with clarity would be called "by degrees" by mistake, and on invented data of that kind the registered analysis does make this mistake (6 of 6 sets). `check_growing.py` therefore lets the high state have its own level at every strength. On the same invented data it finds the switch in 6 of 6 sets. It also wrongly reports a switch in 1 of 3 sets that follow a straight line, so its errors lean toward finding one.

In the real data it finds no switch. Of the 29 counted workspace layers, 27 are "by degrees" and 2 (in Gemma 3 12B) are undecided. A sample of the counted layers outside the workspace gave "by degrees" or undecided, never a switch. This check was not registered, and should be read as support for the registered result, not as a second test.

## What the result does not show

- It does not show that these models are not conscious. It bears on one mark that one theory proposes.
- It says nothing about Claude models, where Gurnee et al. found the workspace and where a mixture of two concepts gave a sharp change. These are smaller open models, read with a lens fitted on text.
- One signal was measured, at one position, in a single pass through the network. A switch that appears only over several generated words would be missed.
- The rule tests for two states. It does not compare how steeply the average signal rises inside and outside the workspace, which is another form of the experiment that Dehaene and Naccache describe.
- The size of a lens reading is not a calibrated measure of how much the model uses what is read. "Gathered, Not Admitted" (arXiv 2608.15022) reports nearly equal readings whose effects on the answer differed 7.4 times. So the result concerns what the lens reads, not how far the model relies on it.
- No system known to jump was tested, so the ability of the method to find a jump rests on invented data.
- In the two Gemma models the workspace signal is weak: 0.015 to 0.041 between clear and absent, against 0.060 to 0.238 in the Qwen models.

## Departures and details

1. **One repair to `run_faint.py`.** Gemma 3 12B overfilled the card and its self-test timed out twice. The word table and the lenses are now kept in their stored precision and expanded when used. Every measurement in the self-test of Qwen3.5-2B was the same before and after. That test does not compare the "outside" measurement for all 24 names. The self-tests of Qwen3.5-4B, Gemma 3 4B and the classifier ran before the repair, and those of Qwen3.5-2B and Gemma 3 12B, and all five sweeps, ran after it.
2. **Exactly 24 pictures qualified.** Gemma 3 4B was the limit.
3. **The Gemma models needed clearer pictures.** The thresholds were 0.340 and 0.363 for Qwen3.5-2B and 4B, 0.654 and 0.675 for Gemma 3 4B and 12B, and 0.529 for the classifier. The strongest faint level in the Gemma models is therefore nearly or exactly the clear picture (0.98 and 1.0).
4. **`ask_named` is empty for the classifier.** The program does not fill it in, and nothing uses it.
5. Gemma 3 12B ran in batches of 8, the others in batches of 16.
6. The reports for the classifier and Qwen3.5-2B were computed again from the raw numbers on a second machine and came out identical.

The two limits on steepness and on the size of a lens reading were added on December 29, 2026, while the result was being added to the minds and machines entry. The figures from arXiv 2608.15022 were read for that entry, not for this record.
