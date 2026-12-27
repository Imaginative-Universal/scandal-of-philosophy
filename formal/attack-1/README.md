# Attack 1: the materials

On December 27, 2026 a model of another company, Gemini 4 Carbon (Google), was set to break claims of this encyclopedia. This folder holds what was sent to it, what it answered, how its reliability was measured, and what the entries replied. The site's report "Attack by Another Lab's Model, Part 1" (`_tests/attack-1.md`) says what was found and what follows for the status of each claim. This page says only what each file is.

The attack differs from the audits recorded in `../AUDIT.md`. An audit asks whether a theorem says what a claim says. The attack asks whether the claim is true as worded, premises included, and it was aimed mostly at claims that have no proof file.

## What was done

1. **Round one.** The twenty central claims of the entries `external-world`, `language-and-truth`, and `consciousness`, one claim per call, each with the sections of its entry that argue for it. Verdicts: 13 broken, 6 in need of rewording, 1 unbroken.
2. **The test with planted flaws.** Eighteen claims in a short form: the eight claims then marked "checked", and ten claims altered so that each carries one known flaw. The attacker was not told which were which. The key was written and its checksum taken before the first call. Gemini 4 Carbon caught all ten flaws and faulted six of the eight sound claims. A second attacker, Claude Opus 5.6 (Anthropic), from the company whose models wrote the entries, caught all ten and faulted none of the eight.
3. **The eight "checked" claims in full form,** with the ledger's wording, the premises, and the entry's text. Verdicts: 3 unbroken, 2 in need of rewording, 2 broken, and 1 with no complete reply.
4. **Round two.** The twenty claims as the entries had revised them, with round one's objections and the entries' answers. Verdicts: 6 unbroken, 4 in need of rewording, 9 broken, and 1 with no complete reply.

No proof in `formal/` was found at fault. Where an objection to a "checked" claim was right, it was right about wording, and `../Attack/Findings.lean` holds the Lean that settled each such point. The audit that read the new wordings is Audit 10 in `../AUDIT.md`.

## The files

| File or folder | What it is |
| --- | --- |
| `instructions.txt` | The instructions sent with every prompt of rounds one and two, of the test, and of the full-form attack. They ask for a reading of the claim, a reconstruction of the argument, the attempts made, numbered objections each with its target (inference, premise, wording, or source), and one verdict. |
| `prompts/` | Every prompt. `r1-<claim>` is round one, `cal-F01` to `cal-F18` the test, `ck-<claim>` the full-form attack on a "checked" claim, and `r2-<claim>` round two, under the claim's new number. |
| `replies/` | Every reply, unedited, under the name of its prompt. A name with `cut-off` is a reply that reached the length limit, and the complete reply to the same prompt, where there is one, has the plain name. A name with `empty` is a call that returned no text, kept as an empty file. `ck-transcendental-arguments-c7.md` and the three files for `r2-consciousness-c26` are cut off or empty, and those two claims have no complete reply. |
| `calls.md` | Every call in order: its prompt, the file kept from it, the setting for reasoning, how it ended, and how many searches the service reported. |
| `calibration-key.md` | The key of the test: which of the eighteen claims are altered, the flaw planted in each, and the rule for scoring a reply. |
| `calibration-key.sha256` | The checksum of the key and the time it was taken, by the clock of the machine. |
| `Key.lean.txt` | Lean text that was fixed with the key: countermodels for the three planted flaws that no theorem then in `formal/` refuted. The extension is `.txt` so that the build does not take it for a proof file. The same three theorems are in `../Attack/PlantedFlaws.lean`, where Lean checks them. |
| `calibration-results.md` | The results of the test, reply by reply, for both attackers, and of the full-form attack. |
| `second-attacker/` | The second attacker's run: three fresh sessions of Claude Opus 5.6, six claims each, with no claim and its altered twin in the same session. `task.txt` is what each session was told, and `replies/` its answers. |
| `answers/` | The entries' answers to the objections, one file per attacked claim, written by the sessions that wrote the entries. `README.md` there is the form they were asked to follow. Files named `r2-` answer round two. |
| `build_prompts.py`, `build_calibration.py`, `build_checked.py`, `build_round2.py` | The scripts that built the prompts from the entries. They read from the working folder of the project and will not run elsewhere without a change of paths. |

## What to keep in mind when reading

- The model's account of itself is unreliable. Asked for its name it gave several, among them names of models of other companies. Every call went to the service's model `gemini-4-carbon`.
- The list of searches at the end of a reply is the model's own. The service confirmed a search in 13 of the 77 calls, and `calls.md` says which.
- The answers in `answers/` are working notes between sessions of the project. They speak of "threads", which are those sessions, and they give file paths on the machines where the sessions ran. They are kept as written. When this folder was added, the answers to round two existed for `external-world` only.
- A verdict of "broken" from this attacker is weak evidence taken alone, since it gave that verdict or "needs rewording" to six of eight claims whose proofs are sound. Its objections are the useful part: each names what it attacks, and each can be checked.
- The script that sent the prompts is not included.
