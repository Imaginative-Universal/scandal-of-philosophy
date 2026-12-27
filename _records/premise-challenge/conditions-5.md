# Condition 5: are the claims labeled as the entries' own already in print?

**Result: not met.** Of the twenty sampled claims, none was found stated in print in substance, thirteen were found in part, and seven were not found. The condition counts against headway only if sixteen or more are already in print.

The result shows less than the count suggests, for three reasons. The searchers could open only some of the works they found, because the sessions share an allowance of 100 opened pages an hour, and it ran out in both passes. "Not found" therefore often means that a likely work was located by title and not read. For thirteen of the twenty a published work states part of the claim or a near relative of it, so most of the sampled claims are extensions of something in print and not wholly new. And one of the thirteen, `truth-c1`, which is also one of the ten claims that passed the project's checks, is an instance of a published general theorem obtained by substitution.

The frame, the seed, and the instruction to the searchers were committed before the draw (`novelty/README.md` and `novelty/draw.py`, commit dc395c6). The frame held 177 claims. Four fresh sessions of Claude Opus 5.6 searched five claims each, given only the sentence of the claim, and a fifth session read the works that the first four had found and could not open (`novelty/report-1.md` to `report-4.md`, `novelty/second-pass.md`).

| No. | Claim | Level | Verdict | Work that decides it |
| --- | --- | --- | --- | --- |
| 1 | `language-and-thought-c7` | 4 | not found | Soffer 2001 was read and does not state it |
| 2 | `historicism-c3` | 5 | in part | DaVia 2022 |
| 3 | `truth-c15` | 6 | in part | Munn, Magee and Arora 2023 |
| 4 | `phenomenology-c22` | 5 | not found | Gardner on Merleau-Ponty was read and does not state it |
| 5 | `truth-c1` | 4 | in part (an instance of a published general result) | Fitch 1963, as given in Jago 2010 |
| 6 | `functionalism-c1` | 5 | in part | arXiv 2606.06424 |
| 7 | `functionalism-c4` | 5 | in part | Stanford Encyclopedia, "The Chinese Room Argument" |
| 8 | `language-and-truth-c40` | 5 | in part | Carruthers 2002 |
| 9 | `consciousness-c5` | 5 | in part | Zahavi; Belt 2020 |
| 10 | `language-and-truth-c29` | 3 | not found | Dorsey and Clark were read and do not state it |
| 11 | `functionalism-c11` | 5 | not found | McDermott on Penrose was read and does not state it |
| 12 | `active-intellect-c8` | 5 | not found | Two 2025 works were read and do not state it |
| 13 | `transcendental-arguments-c3` | 5 | not found | Stanford Encyclopedia, "Transcendental Arguments," was read and does not state it |
| 14 | `quaestio-external-world-c1` | 5 | in part | Schwitzgebel, "Experimental Evidence for the Existence of an External World" |
| 15 | `self-knowledge-c9` | 5 | in part | Nisbett and Wilson 1977; Song et al. 2025 |
| 16 | `structuralism-c4` | 4 | not found | arXiv 2107.10413 was read and does not state it |
| 17 | `active-intellect-c7` | 5 | in part | Kim et al. 2021 |
| 18 | `semantic-externalism-c14` | 3 | in part | Button 2013; Button and Walsh |
| 19 | `linguistic-turn-c9` | 6 | in part (a close call) | arXiv 2605.14802 |
| 20 | `language-and-truth-c14` | 6 | in part | Ravfogel et al. 2025; Andreas 2022 |

## Limits

- One reading by models of the family that drafted the entries, not repeated.
- Quotations in the reports came through a tool that returns extracts, and should be checked against the pages before they are reprinted.
- The works most likely to change a verdict and still unread are listed at the end of `novelty/second-pass.md`. Two need a person, because their sites refuse automated readers.
- A claim about the encyclopedia itself cannot be in print. The sample was left as drawn.
