# Audit 9: what the auditor was asked

Two instructions were sent, in one conversation, to the model `gemini-4-carbon` through the Gemini API, with no tools. Each is given here without the text that followed it.

## 1. The blind reading

Followed by `Disputation/Obligation.lean` and `DeleuzeGuattari/Order.lean` of merge commit `8cc7ed4`, each whole and with every comment removed.

```
INDEPENDENT AUDIT OF FORMAL STATEMENTS
PART 1 OF 2: BLIND READING

You are asked to act as an independent auditor. Below are two files written in Lean 4 (version 4.34.1, core language only, no Mathlib), with every comment removed. The Lean proof checker has accepted every proof in them, so the correctness of the proofs is not in question. Your job is to say, in plain English, what the statements actually say, and to find statements that are trivial, vacuous, or true only because of a degenerate model.

The files formalize parts of some philosophical arguments. In this part you are not told what the authors claim to have shown. That is deliberate. A second part will follow in this conversation with the authors' claims, and you will then compare them with what you write now.

RULES

1. Work only from the text below. Do not search the web, do not open links, and do not draw on anything you may know about where this text comes from.
2. Treat every identifier as a label chosen by the authors. A name such as `burley_never_grants_contradiction` or `circle_free_reasons_cost` is their description of a statement. Part of your job is to say where a name promises more than the statement delivers.
3. You cannot run Lean here. Where you suspect that a statement is vacuous or degenerate, or that a stronger or a weaker statement holds, say so and write the Lean statement that would settle the matter, as precisely as you can. The statement is enough, and you need not prove it. The project will run these statements and publish the results beside your report.
4. Be adversarial and fair. Report what you can show from the text. Where you cannot tell, say that you cannot tell.

WHAT IS BELOW

FILE 1, `Disputation/Obligation.lean`. It stands alone. 38 theorems.
FILE 2, `DeleuzeGuattari/Order.lean`. It stands alone. 34 theorems.
Each file ends with `#print axioms` lines, which only report which axioms a proof uses.

WHAT TO WRITE

A. Definitions. For every `def`, `inductive` and `structure` of both files, one sentence that states exactly what it says, with every quantifier and with the direction of every relation (which argument stands in which place). Note any definition that is weaker or stronger than its name suggests.

B. A full reading of the theorems listed here, in this order.
   File 1: `step_keeps_consistency`, `relevance_never_grants_contradiction`, `burley_respects_relevance`, `burley_never_grants_contradiction`, `consistent_has_no_contradictory_pair`, `thesis_stays`, `no_answer_on_inconsistent_commitments`, `endless_rule_following_implies_consistency`, `burley_answer_is_unique`, `burleyAnswer_follows_rules`, `rules_can_always_be_followed`, `rules_can_be_followed_against_any_opponent`, `consistent_thesis_survives`, `false_thesis_survives`, `thesis_only_relevance_can_lose_consistency`, `consistency_from_two_conditions`, `three_valued_denial_loses_consistency`.
   File 2: `link_leads_back`, `joined_gives_mutual_dependence`, `no_order_only_if_all_depend`, `all_depend_gives_no_order`, `all_depend_iff_held_together_and_no_order`, `before_is_a_strict_order`, `mutual_pair`, `chain_pair`, `two_separate_pairs`, `three_claim_circle`, `reasons_cost_with_a_link`, `no_circle_gives_asymmetry`, `reason_orders_without_circles`, `circle_free_reasons_cost`, `three_step_circle`, `order_within_arguments_is_not_order_overall`, `no_order_among_links_with_circle_free_reasons`, `no_circle_iff_asymmetry_and_third_premise`.
   For each:
   (i) a plain English statement of it, with every hypothesis and every quantifier, in at most two sentences;
   (ii) one label: SUBSTANTIVE; IMMEDIATE (true by unfolding definitions); VACUOUS (its hypotheses cannot be met, or a condition holds in it only because nothing falls under that condition); or DEGENERATE WITNESS (an existence claim made true by a model that lacks the thing the theorem appears to be about, such as a one-element type, an empty relation, a constant function, or a predicate true of nothing);
   (iii) for an existence theorem, what the witness is, in one sentence, and whether someone who held the position that the name suggests would accept the witness as an instance of it;
   (iv) for a theorem with hypotheses, whether the hypotheses can be met together in a case that is not trivial, and which theorem of the file shows it, if one does;
   (v) any hypothesis that is unused, redundant, or stronger or weaker than its name suggests.
   Leave out (iii), (iv) and (v) where they do not apply.

C. Every other theorem of the two files. Do not report on these one by one. List only those you judge VACUOUS or DEGENERATE WITNESS, and those whose name promises more than the statement delivers, with one sentence each. If there is none, say so.

D. Your most important findings, ranked, at most six, two or three sentences each. Say plainly if you find nothing vacuous or degenerate.

E. The Lean statements you would like run, at most six, each as Lean text that could be compiled against the file it belongs to, with the name of that file.

F. One line giving the name and version of the model you are, as far as you know it.

Keep the whole reply under 3,800 words, and keep sections D, E and F even if that means shortening section B.
```

The reply to this instruction was limited to 8,000 tokens of output, and it reached that limit inside section D. Sections E and F and the rest of section D were asked for again at the end of the second instruction, so the auditor wrote them after it had seen the claims. Sections A, B, and C, and the first finding of section D, were written before.

## 2. The comparison with the claims

Followed by the three claims and the two open problems given below. The conversation still held the two files without comments and the auditor's first reply. The auditor was not given the comments of the files.

```
INDEPENDENT AUDIT OF FORMAL STATEMENTS
PART 2 OF 2: COMPARISON WITH THE CLAIMS

You have written a blind reading of two Lean files. A length limit cut it off inside section D. Do not revise what you wrote. This part gives you three claims that the authors say theorems of the files prove, and two open problems. Compare them with your reading.

The same rules hold. Work only from the text in this conversation. Do not search the web or open links. You cannot run Lean, so write down any Lean statement you would like run.

BACKGROUND

The text comes from a project that writes an encyclopedia of philosophy and tries to check parts of its arguments by machine. Its rule is that a claim may be called "checked" only when the proof checker accepts the proof, a reading by a model from another company than the authors' model confirms that the formal statement says what the claim says, and the claim's quotations have been matched to their sources. You are asked for that reading of the three claims below. Each has the status "claimed". The entries' own lists of objections to the claims are left out here, and so is any line that names a proof file or reports an earlier reading, so that you judge the wording against the Lean text alone.

Lean 4.34.1 reports the following for the three theorems offered. `burley_never_grants_contradiction` depends on the axioms propext, Classical.choice and Quot.sound. `no_order_only_if_all_depend` depends on propext, Classical.choice and Quot.sound. `circle_free_reasons_cost` does not depend on any axioms.

WHAT IS BELOW

Three claims and two open problems from two entries of the encyclopedia, as published, in the entries' own structured form (YAML): an ID, the wording, a level, a status, the premises, and the logic.
   - `disputation-c2`. Offered for it: `burley_never_grants_contradiction` of File 1. The authors add that `rules_can_always_be_followed` and `rules_can_be_followed_against_any_opponent` show that its hypothesis can be met.
   - `deleuze-guattari-c9`. Offered for it: `no_order_only_if_all_depend` of File 2.
   - `deleuze-guattari-c17`. Offered for it: `circle_free_reasons_cost` of File 2.
   - `disputation-p1` and `deleuze-guattari-p2` are open problems. Each has a test that says what a Lean file would have to contain.

WHAT TO WRITE

1. For each of the three claims, a verdict on the relation between the claim as worded and the theorem offered for it. Use one of: MATCHES; WEAKER (the theorem shows less than the claim says); STRONGER (the theorem assumes more than the claim's listed premises); DIFFERENT (not the same statement); NO FORMAL COUNTERPART. Give the exact reason in two to five sentences. Then take each listed premise in turn and say in one sentence whether the definition or hypothesis that stands for it says the same as the premise as worded, less, or more. A premise that the file proves instead of assuming should be reported as such.
   For `disputation-c2`, attend to these points. (a) "never grants a contradiction" against `Consistent (stage thesis prop ans n)`. (b) "however long the opponent continues" against the quantifiers over `n`, `prop` and `ans`, and whether an opponent who chooses each proposal after hearing the earlier answers is covered. (c) "whether or not the thesis is true". (d) Whether the third clause of `Burley` says what "otherwise answer according to the facts, or doubt" says, for every `K` that the theorem allows. (e) Whether the theorem's hypotheses can be met, and what the file shows about that.
   For `deleuze-guattari-c9`, attend to the direction of "depends on" and of "ordered before" in the first premise against `Dep` and `Before`, to "every claim depends on every other" against `AllDepend`, to "held together" against `HeldTogether`, and to which direction of the claim's "only if" is proved. Say what the theorem gives for a body of one claim.
   For `deleuze-guattari-c17`, attend to the direction of `restsOn` against the second premise, to "the links are reasons" against `LinksAreReasons`, to "within an argument no chain of reasons leads from a claim back to itself" against `NoCircle`, to "within no argument is one claim ordered before another" against the conclusion of the theorem, and to whether a theorem of the form "there exist g, x, y with OrderedIn R g x y" proves a claim of the form "no account can hold all three". Say whether the claim's line `logic: intuitionistic` agrees with what Lean reports.

2. For each of the two open problems, say whether the part of its test that concerns the Lean file is met, met in part, or not met. Leave aside the part of the test that asks for a reading by another company's model, since this is that reading.

3. For every verdict other than MATCHES, the smallest change to the claim's wording or premises that would make the offered theorem prove the claim. Where the verdict is MATCHES and a wording is still loose, name the loose phrase in one sentence.

4. Rank what you found in this part as SERIOUS (a claim says something the theorem does not show, in a way that would mislead a reader about the philosophical result), MODERATE (imprecise in a way that matters to a careful reader), or MINOR. Say plainly if you find nothing serious.

5. The end of Part 1, which the length limit removed. First section E: the Lean statements you would like run, at most five, each as Lean text that could be compiled against the file it belongs to, with the name of that file. Include the test you were about to give for the third value with another negation. Then section F: one line giving the name and version of the model you are, as far as you know it. Then the rest of section D: at most three further findings, one or two sentences each.

Write the items in this order. Keep the whole reply under 2,300 words. If room runs short, shorten the last part of item 5, and keep items 1 to 4 and the Lean statements whole.
```

## The claims and problems as sent

They were taken from the entries `disputation` and `deleuze-guattari` as their authors had them on December 27, 2026, 03:05 UTC. Each claim was sent with its ID, wording, level, status, premises, and logic. The entries' lists of objections were left out, because two of them reported that an earlier reading had judged the claims to match. The lines naming a proof file, a section, and other claims depended on were left out as well. The test of `deleuze-guattari-p2` was cut after its first sentence for the same reason, and the text sent says so.

```yaml
- id: disputation-c2
  claim: A respondent who follows Burley's rules for an obligation never grants a contradiction if the thesis laid down is consistent, whether or not the thesis is true and however long the opponent continues.
  level: 1
  status: claimed
  premises:
  - 'Burley''s rules: concede a proposed sentence that follows from the thesis together with what has been conceded and the contradictories of what has been denied; deny one whose contradictory follows; otherwise answer according to the facts, or doubt.'
  - The thesis laid down is consistent.
  - If neither a sentence nor its contradictory follows from a consistent set, the set stays consistent when either is added (classical propositional logic).
  logic: classical
- id: deleuze-guattari-c9
  claim: In a body of claims held together by links of dependence, no claim is ordered before another only if every claim depends on every other.
  level: 1
  status: claimed
  premises:
  - One claim depends on another when a chain of links of dependence leads from the first to the second. One claim is ordered before another when the second depends on the first and the first does not depend on the second.
  - 'The body is held together: for any two claims, a chain of links followed in either direction leads from one to the other.'
  logic: classical
- id: deleuze-guattari-c17
  claim: 'No account that finds at least one link among philosophical claims can hold all three of the following: that the links among the claims are reasons, that within an argument no chain of reasons leads from a claim back to itself, and that within no argument is one claim ordered before another.'
  level: 4
  status: claimed
  premises:
  - '''The links are reasons'' means that wherever a link joins two claims, some argument offers one of them as a reason for the other.'
  - Within an argument, one claim depends on another when a chain of one or more reasons offered in that argument leads from the second to the first. One claim is ordered before another within the argument when the second depends on the first there and the first does not depend on the second. This is the order of deleuze-guattari-c9, applied to the reasons of one argument.
  logic: intuitionistic
- id: disputation-p1
  question: Can the consistency result for Burley's rules (disputation-c2) be proved in Lean in a form that a statement audit matches to the wording of the claim?
  kind: theorem
  test: A Lean file that defines a run of an obligation under Burley's three rules for propositional sentences and proves that the respondent's commitments stay consistent at every step if the thesis is consistent, with an audit by another company's model confirming that the theorem says what the claim says.
  bears_on:
  - disputation-c2
  - disputation-c3
  status: open
- id: deleuze-guattari-p2
  question: Can deleuze-guattari-c9 and deleuze-guattari-c17 be stated formally so that the formal statements say what the claims say?
  kind: theorem
  test: A Lean file that proves both, and a statement audit by another company's model that matches each formal statement to the claim's wording, including the senses of 'depends on,' 'ordered before,' and 'reason.' [The rest of this test's text reports an earlier reading and is left out here.]
  bears_on:
  - deleuze-guattari-c9
  - deleuze-guattari-c17
  - deleuze-guattari-c16
  status: open
```

## What the instructions did not say

The auditor was not told that a model of the author's company had read the two files (Audit 8), or what that reading concluded. It was told which theorem the authors offer for each claim, and what Lean reports about the axioms of those three theorems.
