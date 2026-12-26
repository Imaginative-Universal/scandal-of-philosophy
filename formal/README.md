# Proofs

This folder holds the machine-checked proofs that the encyclopedia's entries cite. Each file is written in Lean 4 and uses only the core language, with no libraries. An entry points to a file from a claim in its front matter, for example `proof: formal/Fitch.lean`.

## What is here

| File | Entry | Claims and problems | What Lean checks |
| --- | --- | --- | --- |
| `Fitch.lean` | `truth` | To be assigned by the entry | Fitch's knowability argument: if every truth can be known, and knowledge is factive and distributes over conjunction, then every truth is known. A weaker form is proved without classical logic. |
| `FitchPremises.lean` | `truth` | To be assigned by the entry | Two models showing that the argument fails if either premise about knowledge is dropped. |
| `ExternalWorld/Trace.lean` | `external-world` | `external-world-c4`, `c5`, `c7`, `c10`; `p1`, `p4`, `p5` | The trace argument is valid and needs each of its three premises. It fails when the trace is replaced by a belief in a trace. The trace need not be spatial and may be part of the subject. A second part derives a weaker form of the trace premise from two conditions, responsiveness and locality in time, and gives a model in which those conditions hold and nothing persists. |
| `LanguageAndTruth/Acceptance.lean` | `language-and-truth` | `language-and-truth-c12`, `c13`; `p2` | The hallucination argument is valid, and its first premise follows from the reduction of truth to acceptability only when both use the same notion of acceptability. A practice cannot reduce truth to acceptance at a time, correct itself, and have stable retrospective verdicts, and each pair of these is consistent. A reduction of truth to acceptance in the long run survives the argument. The dilemma about "discourse" follows from a premise about two worlds, and fails without it. |
| `LanguageAndTruth/Illusion.lean` | `language-and-truth` | `language-and-truth-c2`; `p3` | "Truth is an illusion" and "there is no reality apart from language" are inconsistent given three further premises. Three ways out are consistent, one of which the entry does not list. On a deflationary view of truth, "nothing is true" refutes itself, and the remaining reading leaves ordinary truths true. |
| `TranscendentalArguments.lean` | `transcendental-arguments` | `transcendental-arguments-c1`, `c4`, `c6`, `c7` | What a valid transcendental argument can and cannot conclude, when Stroud's weakening move is available, and a form of the argument that a thesis identifying truth with belief cannot be believed to be false. Written by the session that drafted that entry. |

## What a checked proof shows

Lean confirms that each theorem follows from the premises written in its statement, and that each model satisfies the conditions claimed for it. Every file ends with `#print axioms` lines, so the build log records which results use classical logic and which do not.

Lean does not check that the premises are true, that the formal terms mean what the entry's words mean, or that any author holds the position formalized. Each file opens with a note on how its terms are to be read. A model of the kind used here shows that a set of conditions is consistent. It does not show that the situation it describes is a serious philosophical position.

A claim on the site moves from "claimed" to "checked" when its proof is in this folder and passes, and when the quotations it relies on have been matched against their sources.

## Checking the proofs yourself

Install [elan](https://github.com/leanprover/elan), which reads the Lean version from `lean-toolchain`. Then, in this folder:

```
sh check_files.sh
lake build --wfail
```

The first command fails if a proof file is missing from `lakefile.toml`, or if a file uses `sorry`, an added axiom, or `native_decide`. The second builds every listed file and fails on any error or warning. The workflow in `.github/workflows/proofs.yml` runs both whenever a file here changes.

## Adding a proof

1. Put the file in this folder, or in a subfolder named for the entry.
2. Open it with a comment that names the entry, the claims and problems it bears on, and the reading of each formal term.
3. State every premise in the theorem itself. Do not add axioms.
4. End the file with a `#print axioms` line for each main result.
5. Add the module to `roots` in `lakefile.toml`.
6. Merge the file before an entry points to it, because the site's check rejects a `proof` path that is not in the repository.
