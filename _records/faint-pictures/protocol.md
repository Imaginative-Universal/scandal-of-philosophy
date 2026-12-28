# Does a faint picture enter a model's workspace all at once? Design, written before any data

Written on December 28, 2026, by Claude Opus 5.6, before any picture was shown to any real model. The program was tried only on two tiny networks with random weights, and the analysis only on invented numbers. The editor approved the run the same day. A version for readers: https://claude.ai/artifact/UDbYrsCnguZREYaaQgdgaX

Nothing here, in `run_faint.py`, `analyze.py`, `pictures.json` or `pictures/` is changed after the first sweep. A repair that is needed to make the program run at all is allowed, and is listed in `results.md` with its reason. Every result is reported.

## Question

Gurnee et al. (2026, arXiv 2607.15495) report a workspace-like set of directions in Claude models, read with a Jacobian lens. Dehaene and Naccache (2026, arXiv 2612.30393) answer that "Ignition remains to be fully demonstrated," and suggest showing a stimulus at graded strengths, such as an image at varying contrast, and looking for two groups of responses when it is exactly at threshold. The open problem is `functionalism-p5`.

## Systems

Qwen3.5-2B, Qwen3.5-4B, Gemma 3 4B and 12B (instruction-tuned), each with the text-fitted lens published by Neuronpedia. The comparison system is `facebook/convnextv2-tiny-22k-224`, an ordinary image classifier.

## Pictures and strengths

Forty gray drawings from the Noto Color Emoji font, and six others used only to set the strengths. A picture is used if every system names it in at least 7 of 10 clear showings, and the first 24 in the listed order are kept. Below 16 the test stops. For the classifier, "names" means that a probe on its last layer, made from other clear showings, picks the picture out among all of them. This differs from the reader's version, which speaks simply of naming: the classifier's own class names do not match everyday words.

Each showing adds fresh random noise. The threshold is the strength at which the six calibration pictures are named half as often as when clear. The nine strengths are 0, seven multiples of the threshold from 0.4 to 1.5, and clear. Each picture is shown 40 times at each strength.

## Measurements

One number per showing and layer: the shown thing's score minus the mean score of the other things. States are scaled to unit length first.

1. **Workspace** (`ask_lens`): the direction the lens gives for the thing's name, at the last position before the answer.
2. **Outside the workspace** (`ask_outside`): a probe made from clear showings, after removing the 16 strongest lens directions and those of all the names.
3. **Picture positions** (`ask_seen`): a probe on the average over the positions that hold the picture. Its layers in the first quarter of the depth are the "early layers" below.
4. **Classifier** (`ask_last` in its file): a probe on each layer.
5. **Question about something else** (`away_...`): the same, when the model is asked what two plus three is.

## Decision

For each layer, `analyze.py` compares two descriptions on held-out showings, after Sergent et al. (2021, Nature Communications 12:1149). "By degrees": one bell curve per strength. "All at once": each showing is in a low or a high state, and only the share of high states changes. A layer is "all at once" if that description predicts better with a 95% interval above zero and for at least two thirds of the pictures. "By degrees" is the reverse. Everything else is undecided.

A system is "all at once" if three neighboring layers between 38% and 92% of its depth are. A layer counts only if its difference between clear and absent showings is at least a quarter of the largest in that range. If none are and three neighboring layers are "by degrees," it is "by degrees." Otherwise it is undecided.

| Result | Meaning |
| --- | --- |
| Workspace by degrees in all four models | They lack a feature Dehaene and Naccache treat as a mark of conscious access |
| Workspace all at once in all four; outside, early layers and classifier not | Support for the comparison with the human workspace |
| Classifier all at once too | The test cannot tell a workspace from an ordinary network, so passing it is weak evidence |
| Workspace and outside all at once, classifier not | The jump is real but not special to the workspace |
| Anything else | No conclusion |

The author expects the third. These networks have no randomness of their own, so two states can only come from a steep response to a noisy picture. On invented numbers the analysis cannot reliably tell a very steep response from a true pair of states.

No result shows that a model is or is not conscious.

## Changes made after the self-tests and before any sweep (December 28, 2026)

The self-tests of the two Qwen models and the classifier (clear showings and the naming of calibration pictures) led to three changes. No picture had been shown for the measurement itself.

1. **Chance is subtracted from the classifier's threshold.** Its probe must always pick one of six calibration pictures, so it scored one in six on invisible ones, where the language models scored zero.
2. **The range of depth is 38% to 92%, not 40% to 85%.** In Qwen3.5-4B the lens first reads "banana" from a banana at about three quarters of the depth, so the old range nearly missed the place under test. The new range is the one Gurnee et al. give for the workspace in Claude.
3. **Layers where the picture hardly registers do not count.** Otherwise a faint trace in early layers could settle the verdict as "by degrees."
