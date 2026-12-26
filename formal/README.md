# Proofs

This folder holds the machine-checked proofs that the encyclopedia's entries cite. Each file is written in Lean 4 and uses only the core language, with no libraries. An entry points to a file from a claim in its front matter, for example `proof: formal/Fitch.lean`.

No claim on the site has the status "checked" yet. Lean accepts every file here, and that is the first of three conditions. The second is an audit of what the formal statements say, described below and recorded in `AUDIT.md`. The third is that the quotations a claim relies on are matched against their sources. Four audits have been run so far, each found something to correct, and the latest corrections have not been audited.

## What is here

| File | Entry | Claims and problems | What Lean checks |
| --- | --- | --- | --- |
| `Fitch.lean` | `truth` | `truth-c1` | Fitch's knowability argument for a stated class of propositions. If the class contains "p, and p is not known" for each member p, knowability for the class gives that no truth in it is unknown, and with excluded middle that every truth in it is known. A model shows that the condition on the class cannot simply be deleted. For the class of all sets of situations the conclusion follows by a shorter route, without excluded middle. A proposition is a set of situations, which makes knowledge closed under entailment, more than Fitch assumed. |
| `FitchPremises.lean` | `truth` | `truth-c1` | Three models. Each of the first two keeps knowability and one of the two premises about knowledge, lacks the other, and has an unknown truth. The third shows that factivity in the actual situation alone is not enough. No model shows where distribution has to hold. |
| `Nihilism.lean` | `truth` | `truth-c4`; `truth-p2` | "Nothing is true" is inconsistent with the principle that whatever is so is true. Without that principle it is consistent, and the only model is a truth predicate that holds of nothing. In the three-valued logic LP, for a language with atoms, negation, and a truth predicate that always has the same value as its argument, it holds only where every statement is both true and false. One rule is enough for that result: "not p" is assertible whenever "it is not true that p" is. The material conditionals between p and "it is true that p" are not enough, unless every "it is true that p" is false only, in which case one of them is. Written by the session that drafted the entry. |
| `ExternalWorld/Trace.lean` | `external-world` | `external-world-c4`, `c7`, `c18`; `p1`, `p4`, `p11` | The trace argument with its terms uninterpreted: it is valid, and no premise can simply be deleted. Under locality in time, a judgment that settles a past fact requires the total state to determine that fact at every moment in between. A relay model in which a judgment is correct about a past fact and no thing exists at two moments. |
| `ExternalWorld/OrderedRelay.lean` | `external-world` | `external-world-c18`; `p11` | A second relay model, whose state holds a log of earlier experiences in their order. At every moment from 2 on, a judgment for that moment is correct about whether one kind of experience came at moment 0 and the other at moment 1, and no numbered thing exists at two moments. No single judgment is correct at every moment, and that nothing persists depends on counting only the numbered things. In a variant every recorded value is inverted at every step and a correct judgment still exists for each moment, so no recorded value has to stay the same. Written by the session that drafted the entry, with the variant taken from the fourth audit. |
| `ExternalWorld/Gap.lean` | `external-world` | `external-world-c19`; `p12` | If two histories are alike in one component of the state at some moment and unlike in a past fact, and a later judgment settles the fact under locality in time, they differ in the other component at that moment. The same holds for a restricted class of alternatives. Models show that none of the three conditions can simply be deleted. Written by the session that drafted the entry. |
| `LanguageAndTruth/Acceptance.lean` | `language-and-truth` | `language-and-truth-c12`, `c13`, `c17`; `p2` | The core of the hallucination argument, and the condition under which its first premise binds a defender. No practice can have all of these: what it accepts is true, it corrects itself, and the later verdicts it accepts on what it accepted earlier mean what they say, so that if such a verdict is true the earlier sentence was not. Each pair is consistent. For a practice in which what is accepted is true, the third holds exactly when the practice never corrects itself. One reading of the dilemma about "discourse". |
| `LanguageAndTruth/Illusion.lean` | `language-and-truth`, `truth` | `language-and-truth-c2`; bears on `truth-c10` | Five conditions cannot hold together, among them "every sentence held true falls short of some way things are" and "every way things are is articulated by a sentence held true". For each there is a model in which it fails and the rest hold. With the weaker "articulated by some sentence" the five are consistent. |
| `LanguageAndTruth/Dependence.lean` | `language-and-truth` | `language-and-truth-c19`; `p11` | Three conditions on facts and vocabularies cannot hold together when there is at least one fact: every fact holds relative to a vocabulary, a vocabulary's being in use is a fact, and dependence is well-founded. Five models: one in which the first condition fails, two in which the second fails, and two in which the third fails, by a circle and by a regress. In the model where no vocabulary's being in use is a fact, nothing depends on anything, and it does not represent the skeptical position that the entry discusses. Refusing to speak of dependence at all is not modeled, and the file does not show that these are the only ways out. |
| `TranscendentalArguments.lean` | `transcendental-arguments` | `transcendental-arguments-c1`, `c4`, `c6`, `c7`; `p1` | What a valid argument from premises about experience can conclude, when Stroud's weakening move is available, and a form of the result that a thesis identifying truth with belief cannot be believed to be false. Written by the session that drafted the entry. |
| `TranscendentalArgumentsClassical.lean` | `transcendental-arguments` | `transcendental-arguments-p1` | For the five theorems of the file above whose proofs use classical logic: a weaker form of each holds without it, with "Q is not false" in place of "Q holds", and each of the five, asserted of every belief operator, is equivalent to excluded middle. The equivalence concerns the formal statements, which define validity as "wherever P holds, Q holds". With validity stated as "there is no situation in which P holds and Q does not", which is the wording of the entry's claims, the corresponding results need no classical logic, and the step from that form to the positive one is itself equivalent to excluded middle (Part 4). Written by the session that drafted the entry. |

Each file opens with a comment that says how its formal terms are to be read and what the file does not show. Read that comment before citing a result.

## What a checked proof shows

Lean confirms that each theorem follows from the premises written in its statement, and that each model satisfies the conditions claimed for it. Every file ends with `#print axioms` lines, so the build log records which proofs use classical logic or the axiom of choice. A proof that uses excluded middle does not show that the result needs it.

Lean does not check that the premises are true, that the formal terms mean what the entry's words mean, or that any author holds the position formalized. A model of the kind used here shows that a list of formal conditions is consistent. It does not show that the situation it describes is a serious philosophical position. A model that shows a premise "cannot be dropped" shows only that the premise cannot simply be deleted. A weaker premise might still do.

## The statement audit

Lean accepting a proof says nothing about whether the theorem is the claim. The first versions of six of these files were accepted by Lean, and an audit then found that several statements said less than the reports written about them, or something else.

In an audit, the comments are stripped from the files and a model that has seen neither the entries nor the author's reports translates every definition and theorem back into plain English. It flags statements that are trivial, vacuous, or satisfied by degenerate models. Only then is it given the entries' claims, and it compares the two.

`AUDIT.md` records each audit: who ran it, on which version, what it found, and what changed. The auditors' own texts are in `audit/`. All four audits so far were run by a model from the same company as the model that wrote the proofs, and none counts as the independent check by another company's model that the project's method calls for.

## Checking the proofs yourself

Install [elan](https://github.com/leanprover/elan), which reads the Lean version from `lean-toolchain`. Then, in this folder:

```
sh check_files.sh
lake build --wfail
```

The first command fails if a proof file is missing from `lakefile.toml`, or if a file uses `sorry`, an added axiom, or `native_decide`. The second builds every listed file and fails on any error or warning. The workflow in `.github/workflows/proofs.yml` runs both whenever a file here changes.

## Adding a proof

1. Put the file in this folder, or in a subfolder named for the entry.
2. Open it with a comment that names the entry, the claims and problems it bears on, the reading of each formal term, and what the file does not show.
3. State every premise in the theorem itself. Do not add axioms.
4. End the file with a `#print axioms` line for each main result.
5. Add the module to `roots` in `lakefile.toml`.
6. Have the statements audited, and record the audit in `AUDIT.md`.
7. Merge the file before an entry points to it, because the site's check rejects a `proof` path that is not in the repository.
