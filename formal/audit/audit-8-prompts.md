# Audit 8: what the auditors were asked

Two fresh sessions of Claude Opus 5.6 were started by the session that wrote the proofs, one after the other. Each could run Lean and could read only a working folder prepared for it.

## 1. The first blind reading

The wording of the instruction to the first session was not kept, so it is described here and not quoted. The session was given a small Lake project that held the three texts with every comment removed. It was told not to read the repository or the project's shared files. It was asked to translate every definition and theorem into plain English from the definitions alone, to label each theorem substantive, immediate, a degenerate witness, or vacuous, to test its reading with Lean of its own, and to write its report to a file. It was given no claim of any entry and no comment.

## 2. The second reading and the comparison

The instruction to the second session, word for word. It says that the first five theorems of `SomeMoment.lean` are the base that the later ones use. That was a miscount: four of the eleven are from earlier parts of `FitchSentential.lean`.

````
You are an independent auditor of three Lean 4 files. Lean has already accepted every proof in them, so nobody needs you to check proofs. Your job is to find out whether the STATEMENTS say what the authors' comments and an encyclopedia's claims say they say. A mismatch you find is the valuable result. Agreeing is worth nothing unless you tried hard to disagree first. The author of the files is a language model from the same company as you, so assume you share its blind spots and push against your first reading.

## Hard rules

- Work only inside `/tmp/audit8b/`. Do NOT read anything under `/home/user/scandal-of-philosophy`, `/mnt/project-files`, `/tmp/audit8`, `/tmp/round8`, `/tmp/audit6`, or any other `/tmp` folder. Do not search the web. Do not use subagents.
- To run Lean: `export PATH=/home/user/lean-pilot/toolchain/lean-4.34.1-linux/bin:$PATH`. Use only that `bin` folder from `/home/user/lean-pilot`; read nothing else there. Lean 4.34.1, core library only (no Mathlib, no Std imports).
- Do the three stages strictly in order. Do not open `stage2/` before you have written your stage 1 section to the report file, and do not open `stage3/` before you have written your stage 2 section. The order matters because the point of stage 1 is a reading that the comments have not influenced.
- Write your report to `/tmp/audit8b/part2.md`, appending one section per stage as you finish it. Never edit an earlier section after opening a later stage; if you change your mind, say so in the later section.
- Never use `sorry` or `axiom` in a probe you report as proved. If a probe fails, say that it failed and what Lean said.

## Stage 1: the statements with all comments removed

`/tmp/audit8b/stage1/` is a small Lake project (`lake build` works there) with three files from which every comment has been removed: `Obligation.lean` (35 theorems), `Order.lean` (31 theorems), `SomeMoment.lean` (11 theorems; an excerpt of a longer file: the first five theorems and the definitions are the base the later ones use).

For EVERY theorem in the three files:
1. Translate the statement into plain English from the definitions alone (unfold the definitions; do not go by the theorem's name, which may mislead).
2. Label it exactly one of: SUBSTANTIVE (says something a careful reader would not grant at sight), IMMEDIATE (follows at once from a definition or from a hypothesis, or restates another theorem), DEGENERATE WITNESS (an existence claim or model that works only because something is empty, constant, or trivial), VACUOUS (a hypothesis can never hold, or the conclusion holds regardless of the hypotheses in a way that empties the statement).
3. Note any hypothesis that is not used in an essential way, any quantifier whose order matters, and anything the name suggests that the statement does not say.

Then test your reading with Lean. Put probe files in `/tmp/audit8b/stage1/probes/` and run each with `lake env lean probes/<file>.lean` from `/tmp/audit8b/stage1`. Useful probes: prove a stronger statement, prove the statement with a hypothesis deleted, build a countermodel to a nearby statement, show that a definition is equivalent to something simpler. Say for each probe what it shows and whether Lean accepted it.

Pay special attention to: what "consistent" and "follows" mean in `Obligation.lean` and whether the main theorems would survive a different notion; whether the theorems about runs constrain all steps or only earlier ones; what the opponent may do; what the knowledge predicate is allowed to be; in `Order.lean`, which theorems need classical logic, what each structure field contributes, and whether the theorems about reasons need each of their hypotheses; in `SomeMoment.lean`, whether the "some moment" theorems have any content beyond the base theorems, and whether the models avoid triviality.

## Stage 2: the comments

`/tmp/audit8b/stage2/` has the same files with their comments: `Obligation.lean`, `Order.lean`, and the whole of `FitchSentential.lean`. In `FitchSentential.lean` only Part 8 (from the heading "Part 8" to the end of the file) and the header lines that describe Part 8 are in scope; the earlier parts were audited before.

For every docstring and every sentence of the file headers that makes a claim about a theorem, a definition, a limit, or about what is or is not proved, decide: ACCURATE, INACCURATE (say what is wrong and give a corrected sentence), or OVERSTATED / MISLEADING (same). Statements of the form "an earlier audit proved X and it is in the record" cannot be checked from the files: for each, either prove X yourself in a probe and say so, or mark it NOT CHECKED. Also check each remark about axioms ("uses excluded middle", "no axioms") against `#print axioms`.
Report the count of comments checked and list every one that is not ACCURATE, with the theorem name or the header item number. Also list anything important about a statement that the comments do not mention and a reader would need (compare with your stage 1 notes).

## Stage 3: the claims

`/tmp/audit8b/stage3/claims.yaml` has the encyclopedia's claims as worded, with their listed premises, two open problems with their tests, and two prose passages.

For each claim (disputation-c2, disputation-c3, deleuze-guattari-c9, deleuze-guattari-c10) give one verdict: MATCHES (some theorem proves the claim as worded from the premises listed, in the listed logic), WEAKER (the theorem proves less than the claim says), STRONGER, DIFFERENT, or NOT FORMALIZED, and name the theorem or theorems. Be exact about: every premise the claim lists and whether the theorem uses it; every hypothesis the theorem has that the claim does not list; every phrase of the claim ("never", "however long the opponent continues", "whether or not the thesis is true", "held together", "ordered before", "reason", "within an argument") and how the formal statement renders it. Where a claim is not a purely formal statement (disputation-c3 concerns what survival shows), say which part a theorem can support and which part it cannot.
For each problem (disputation-p1, deleuze-guattari-p2) say whether its test is met, leaving aside the condition that the auditor be from another company, which you cannot meet.
For the truth passage and the disputation passage, say sentence by sentence which theorem supports it, and whether any sentence says more than the theorems prove. truth-c1 itself is not under audit; it is there so you can see which derivation the passage refers to.

End with a short list, most important first, of what you would change in the files, the comments, or the wording of the claims.

## What to send back

Your final message to me: the path of the report, the label counts per file from stage 1, the number of comments checked and how many were not accurate, the verdict per claim and problem in one line each, and the list of probe files with one line each on what was proved. Keep it under 500 words; the detail belongs in the report file.
````

## 3. The claims file of the third stage

The file `claims.yaml` that the second session opened in its third stage. The claims and problems are copied from the front matter of the entries `disputation`, `deleuze-guattari`, and `truth` as they stood on December 27, 2026, without the entries' lists of objections. The second passage is an abridgment of the entry's prose, with the omissions marked.

````yaml
# Claims and problems as worded in the project's encyclopedia entries (ledger fields:
# id, claim, level, premises, logic, section; for problems: question, kind, test).
# The entries' own lists of objections are left out.
disputation:
  claims:
  - id: disputation-c2
    claim: A respondent who follows Burley's rules for an obligation never grants a contradiction if the
      thesis laid down is consistent, whether or not the thesis is true and however long the opponent
      continues.
    level: 1
    premises:
    - 'Burley''s rules: concede a proposed sentence that follows from the thesis together with what has
      been conceded and the contradictories of what has been denied; deny one whose contradictory follows;
      otherwise answer according to the facts, or doubt.'
    - The thesis laid down is consistent.
    - If neither a sentence nor its contradictory follows from a consistent set, the set stays consistent
      when either is added (classical propositional logic).
    logic: classical
    section: consistency
  - id: disputation-c3
    claim: 'That a thesis has survived every objection does not show that it is true when the objector''s
      only weapon is what the defender grants: the obligation is a case in which a false thesis survives
      every objection under the rules.'
    level: 2
    premises:
    - disputation-c2.
    - In an obligation the opponent may use only the thesis and the respondent's own answers.
    - Mill's principle that a belief is warranted by surviving a standing invitation to refute it assumes
      that objectors may bring evidence the believer cannot refuse and that the believer is free to give
      the belief up (*On Liberty*, ch. 2, as this entry reads it).
    section: survival
  problems:
  - id: disputation-p1
    question: Can the consistency result for Burley's rules (disputation-c2) be proved in Lean in a form
      that a statement audit matches to the wording of the claim?
    kind: theorem
    test: A Lean file that defines a run of an obligation under Burley's three rules for propositional
      sentences and proves that the respondent's commitments stay consistent at every step if the thesis
      is consistent, with an audit by another company's model confirming that the theorem says what the
      claim says.
deleuze-guattari:
  claims:
  - id: deleuze-guattari-c9
    claim: In a body of claims held together by links of dependence, no claim is ordered before another
      only if every claim depends on every other.
    level: 1
    premises:
    - One claim depends on another when a chain of links of dependence leads from the first to the second.
      One claim is ordered before another when the second depends on the first and the first does not
      depend on the second.
    - 'The body is held together: for any two claims, a chain of links followed in either direction leads
      from one to the other.'
    - If no claim is ordered before another, then whenever a link runs from one claim to a second, a chain
      leads back from the second to the first.
    logic: classical
    section: reply
  - id: deleuze-guattari-c10
    claim: 'No account can hold all three of the following: that the links among philosophical claims
      are reasons, that within an argument reasons are asymmetric, and that no claim is ordered before
      any other.'
    level: 4
    premises:
    - To give a reason is to offer one claim in support of another.
    - Within one argument, to offer a premise as a reason for a conclusion is not to offer the conclusion
      as a reason for the premise.
    - If one claim is offered as a reason for a second and not the reverse, then within that argument
      the first is ordered before the second.
    section: reply
  problems:
  - id: deleuze-guattari-p2
    question: Can deleuze-guattari-c9 and deleuze-guattari-c10 be stated formally so that the formal statements
      say what the claims say?
    kind: theorem
    test: A Lean file that proves both, and a statement audit that matches each formal statement to the
      claim's wording, including the senses of 'depends on,' 'ordered before,' and 'reason.'
truth:
  claims:
  - id: truth-c1
    claim: If every truth could come to be accepted, and acceptance is factive and distributes over conjunction,
      then every truth is accepted.
    level: 4
    premises:
    - 'Knowability: whatever is true could be accepted in some possible situation. The truths meant include
      truths about which statements are and are not accepted.'
    - 'Factivity: in every possible situation, whatever is accepted there is true there.'
    - 'Distribution: in every possible situation, if a conjunction is accepted there, each conjunct is
      accepted there.'
    logic: classical
    section: knowability
  problems: []

# Passage of the entry `truth` (section "The retreat to ideal agreement") that
# part 8 of FitchSentential.lean is meant to support. It is prose of the entry,
# not a ledger claim:
truth_passage: >
  Edgington reads the principle as saying that each actual truth could be known, in some other
  situation, to hold in the actual one (Edgington 1985). The second formal version has a model of
  the like reply for moments of time. A truth that is not accepted at one moment is accepted at a
  later one, together with the statement that it was not accepted earlier, and both properties of
  acceptance hold at every moment. Indexing to moments does not remove the result, however. For
  statements whose truth does not change with time, the derivation can be run again for the
  property of being accepted at some moment or other, and it yields that every such truth is
  accepted at some moment of the actual history. That derivation has been checked in Lean for this
  entry and has not been audited. A defender who grants that some truths will never be accepted
  therefore gains nothing by indexing to moments, and needs Edgington's indexing to the situation
  or one of the other replies.

# Passages of the entry `disputation` that Obligation.lean is meant to support, besides the claims:
disputation_passage: >
  Burley drew the general moral himself: once a false positum has been admitted, the opponent can
  bring the respondent to concede any falsehood that is compatible with it. [...] Had the opponent
  asked in the other order, the answers would have been different. [...] Roger Swyneshed [...]
  proposed what came to be called the new response: relevance is to be judged from the positum
  alone, without regard to earlier answers. [...] The price is that he may have to concede two
  sentences and deny their conjunction, which Swyneshed accepted.
````
