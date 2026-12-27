# Audit 8: second reading and comparison

A second fresh session of Claude Opus 5.6 was given the revised files in three stages and wrote the text below, one section for each stage. In the first stage it had the revised statements with every comment removed: `Obligation.lean` (35 theorems), `Order.lean` (31 theorems), and the excerpt `SomeMoment.lean` (11 theorems, four of them from earlier parts of `FitchSentential.lean`). In the second it had the same files with their comments, and the whole of `FitchSentential.lean`, of which only part 8 was in scope. In the third it had the claims and problems of the entries as worded and two passages of prose. It did not see the first reader's text. The files were corrected again after this text was written. `AUDIT.md` says what changed.

Paths that begin `/tmp/audit8b/` are the auditor's working folder. The Lean it wrote is in `audit-8-probes.md`, and the instructions it was given are in `audit-8-prompts.md`. The text is given as the auditor wrote it.

---

# Audit 8b, part 2

# Stage 1: the bare statements

Written before opening `stage2/` or `stage3/`. Labels: S = SUBSTANTIVE, I = IMMEDIATE, D = DEGENERATE WITNESS, V = VACUOUS. "Probe X" = theorem X in `stage1/probes/`; all probes named below were accepted by Lean without `sorry`.

Counts: Obligation 14 S, 21 I, 0 D, 0 V. Order 13 S, 16 I, 2 D, 0 V. SomeMoment 3 S, 7 I, 1 D, 0 V. No statement is vacuous.

## Obligation.lean

Definitions. Sentences are built from numbered atoms with not/and/or. "Consistent" = some two-valued row makes every member true. "Follows" = every row that makes the list true makes the sentence true. Both are semantic; there is no proof system. `commit`: concede adds the sentence, deny adds its negation, doubt adds nothing. `stage n` = the list after n answers, starting from [thesis]. `RespectsRelevance`: if the proposal follows, concede; if its negation follows, deny; otherwise ANY answer is allowed. `Burley K` adds: when neither follows, concede if K holds of the sentence, deny if K holds of its negation, doubt if of neither. K is any predicate on sentences at all: not required to be true, closed, or non-contradictory by the definition.

1. `sat_cons` I. A row satisfies a::Γ iff it makes a true and satisfies Γ.
2. `valuation_of_not_follows` I. If a does not follow, some row satisfies Γ and falsifies a. Classical.
3. `addition_keeps_consistency` I. If not-a does not follow from Γ, Γ plus a is satisfiable. (Γ satisfiable is implied, not assumed.)
4. `denial_keeps_consistency` I. If a does not follow, Γ plus not-a is satisfiable.
5. `step_keeps_consistency` S. From a satisfiable Γ, any answer that respects relevance gives a satisfiable list. `hc` is used only for doubt; and it is redundant (probe `local_version`: an allowed answer exists only on a satisfiable list).
6. `relevance_never_grants_contradiction` S. If [thesis] is satisfiable and answers 0..n-1 respect relevance, the list after n answers is satisfiable. Only EARLIER steps are constrained: the right form. The knowledge rule is not involved.
7. `burley_respects_relevance` I. Projection.
8. `burley_never_grants_contradiction` I. Theorem 6 with stronger hypothesis; K is idle and unrestricted, even contradictory.
9. `consistent_has_no_contradictory_pair` I. A satisfiable list does not contain both a and `not a` (literally that pair; much weaker than satisfiable).
10. `thesis_stays` I. The thesis is in every stage, for ANY answers whatever. This is by construction: nothing can be removed from the list. It is not a result about the rules.
11. `no_answer_on_inconsistent_commitments` S. On an unsatisfiable list, no answer respects relevance, whatever is proposed.
12. `endless_rule_following_implies_consistency` I (from 11). If the answer at EVERY n respects relevance, every stage is satisfiable, with no hypothesis on the thesis. Hypothesis about earlier steps is idle: rule-following AT n alone gives satisfiability at n (`local_version`).
13. `not_both_follow` I. From a satisfiable list a and not-a do not both follow.
14. `burley_answer_is_unique` S. For given K, Γ, a, at most one answer obeys the rules. No existence is claimed.
15. `burleyAnswer_follows_rules` S. If Γ is satisfiable and K does not hold of both a and not-a, the case-defined answer obeys the rules.
16. `burleyStage_is_stage` I. Bookkeeping.
17. `burleyStage_consistent` S. The rule-generated run stays satisfiable.
18. `rules_can_always_be_followed` S. For K with no pair a/not-a and satisfiable thesis, for every infinite sequence of proposals there is an infinite sequence of answers obeying the rules at every n. Order: ∀ prop ∃ ans, so as stated the answers might look ahead. In fact they do not (theorem 14 fixes them). hK cannot be deleted (probe `hK_needed`), and satisfiability of the thesis is exactly the condition (probe `endless_iff`).
19. `rules_can_be_followed_against_any_opponent` S. Same, where the proposal is a function of the current LIST of commitments. The name says "any opponent"; the statement says less. The opponent does not see earlier proposals or doubts, nor the step number. So one doubt freezes the play for ever (probe `doubt_freezes`): the opponent must repeat the same sentence. The full claim is true: probe `any_history_opponent` proves it for an opponent who sees all proposals and answers.
20. `known_disjunction_is_conceded` S. If P does not entail not-Q and K holds of (not-P or Q), then under thesis P that disjunction must be conceded.
21. `sentence_is_then_conceded` I. Given P and (not-P or Q), Q must be conceded. K idle.
22. `sentence_asked_first_is_denied` I. If P does not entail Q and K(not-Q), Q must be denied under thesis P.
23. `disjunction_is_then_denied` I. Given P and not-Q, (not-P or Q) must be denied. K idle.
24. `order_of_questions_matters` S. With hypotheses of 20 and 22, two runs that follow the rules in the first two steps and ask the two sentences in opposite orders end in [Q, not-P or Q, P] and [not(not-P or Q), not-Q, P]. Not said: each end list is satisfiable (probe `ends`). Not said: if K is true to a row, the thesis P must be false (probe `order_needs_false_thesis`); with a true thesis and true K every commitment is true, so no such conflict arises (probe `true_thesis_all_true`).
25. `rome_and_the_bishop` I. Two different atoms and the all-false row meet the conditions of 20 and 22. K is not mentioned; one must take K = truth in that row.
26. `consistent_thesis_survives` I (18, 8 and 10 conjoined). If K holds only of sentences true in some row and the thesis is satisfiable: every proposal sequence can be answered by the rules for ever; and any run whose first n answers obey the rules has a satisfiable list containing the thesis. "True in a row" is used only to show K has no pair a/not-a. The second half needs nothing about K and only the relevance rule (probe `survives_stronger`).
27. `false_thesis_survives` I (instance of 26). There are a row, a K and a thesis false in the row, with not-thesis in K and some sentence unsettled by K, for which 26's conclusion holds. Witness: K = exactly {not p}. Thin, but not degenerate, since 26 gives it for every satisfiable false thesis.
28. `thesis_only_relevance_can_lose_consistency` S. If relevance is judged against [thesis] alone, never earlier answers, obeying the rules can give an unsatisfiable list after two answers. K here is omniscient (truth in a row).
29. `consistency_from_two_conditions` S. Theorem 6 for any "Con" and "Fol" on any type with: (A) Con Γ and Fol Γ a give Con(a::Γ); (B) Con Γ and neither a nor neg a following gives both extensions Con. Sufficient only. Probe `step_iff` gives the exact condition: B plus A restricted to cases where only one of the two follows.
30. `truth_tables_meet_first_condition` I. 31. `truth_tables_meet_second_condition` I (restates 3 and 4; its two hypotheses each serve one half).
32. `stage_is_stageIn` I. Bookkeeping.
33. `three_values_meet_first_condition` I (finite check). Values 0,1,2; list value = minimum; Con3 = minimum not 0; Fol3 = minimum ≤ value; neg3 sends 0 to 2 and the rest to 0.
34. `three_values_fail_second_condition` S. B fails there.
35. `three_valued_denial_loses_consistency` S. One rule-abiding denial destroys Con3. Caution: the "sentences" are the three values themselves, so "follows" is comparison of two values, not consequence across valuations. The point survives for real sentences: probe `sentences_three_valued` (thesis not-not-p; neither p nor not-p follows; denying p is allowed and is inconsistent).

Would the main theorems survive another notion? Yes for any sound and complete classical proof system. Not in general: `step_iff` says precisely when, and Gödel three-valued consequence is a case where it fails.

K is read letter by letter. K(b) with a = not-b does not trigger denial, because the rule looks for K(not not b): probe `known_yet_doubt` gives a true K that contains b while the rules REQUIRE doubt about not-b. The definition does not capture "known to be false" unless K is closed under double negation.

Classical logic: used in 2–6 and downstream.

## Order.lean

Definitions. `Dep link a b`: a chain of one or more links from a to b. `Before a b`: b leads to a and a does not lead to b. `Joined`: connected ignoring direction. `HeldTogether`: any two are joined. `NoOrder`: nothing is Before anything. `AllDepend`: any two DIFFERENT claims lead to each other. On one claim or none all three hold (probe `one_claim`).

1. `dep_trans` I. Chains compose.
2. `link_leads_back` I. If nothing is Before anything, each link a→b has a chain back. Classical.
3. `joined_gives_mutual_dependence` S. With no order, joined claims are equal or lead to each other.
4. `no_order_only_if_all_depend` S. Connected and no order ⇒ every two different claims depend on each other. Classical logic is essential: probe `main_needs_classical` derives ¬¬p→p from it, with no axioms, already for two claims.
5. `all_depend_gives_no_order` I. Converse; connectedness not needed. No axioms.
6. `no_order_iff_all_depend` I. 4 and 5.
7. `dep_gives_joined` I. 8. `all_depend_gives_held_together` I.
9. `all_depend_iff_held_together_and_no_order` S. Mutual dependence of all = connected + no order, without hypotheses. The best form.
10. `dependence_cases` I. For two claims: mutual, one-way, or neither. A truth table on two propositions; classical.
11. `all_depend_gives_circles` I. If there are two different claims, each lies on a circle. (Implicit: a claim with a distinct companion.)
12. `before_is_a_strict_order` I. Irreflexive, transitive; standard.
13. `mutual_pair` D. Two claims, link = "different". Holds because everything is linked directly.
14. `chain_pair` S. Two claims, one link: connected, ordered, not all mutually dependent.
15. `two_separate_pairs` S. Links, no order, not connected, not all dependent: connectedness is needed in 4.
16. `circle_all_depend` I. 17. `circle_one_way` I. Finite checks.
18. `three_claim_circle` S. Every link is one-way, yet connected, no order, all depend.

Reasons. A structure of claims, arguments, `link`, and `reason g x y`. Nothing ties `link` to `reason` except hypothesis `LinksAreReasons` (some argument gives a reason one way or the other). `Asymmetric`: within one argument never both ways, hence never x for x. `before` is ANY family of relations: not required to be an order, not related to `Before`. `OneWayReasonOrders`: if g gives x for y and not y for x, then before g x y. `NothingOrdered`: `before` is empty.

19. `no_reason_is_given` I. Third premise, asymmetry, empty `before` ⇒ no reasons at all.
20. `reasons_cost` I. Adding LinksAreReasons ⇒ no links.
21. `reasons_cost_with_a_link` I. With a link, the three (links are reasons, asymmetry, nothing ordered) cannot all hold. Each premise used; no premise that claims are connected, only that one link exists (connected with two claims gives one: probe `joined_link`). The content lies wholly in the premises. No axioms.
22. `order_can_be_withheld_iff_reasons_are_returned` S. Some `before` satisfying premise 3 is empty iff every reason is returned by a DIRECT reverse reason in the same argument. "∃ before" is decorative: it can only be the empty one. Forward half is irreducibly classical (probe `withheld_needs_classical`).
23. `order_exit` S. Drop NothingOrdered: the rest is satisfiable. 24. `asymmetry_exit` S. Drop asymmetry. Here one argument gives each claim for the other.
25. `reasons_exit` D. Drop LinksAreReasons. No reasons at all; emptiness is forced by 19.
26. `third_premise_cannot_be_deleted` S. Without premise 3 all the rest hold together.
27. `no_circle_gives_asymmetry` I. 28. `reason_orders_without_circles` I. If no argument has a circle, a reason orders its two claims in the sense of `Before` in that argument.
29. `circle_free_reasons_cost` S. No circles, links are reasons, a link ⇒ some argument orders two claims. No premise 3; stronger hypothesis than asymmetry.
30. `three_step_circle` S. Reasons asymmetric, but in a circle of three: nothing ordered in the derived sense, so premise 3 fails there. Hence with derived order, asymmetry is NOT enough.
31. `order_within_arguments_is_not_order_overall` S. Two circle-free arguments ordering the claims oppositely; pooled, no order.

Findings by probe. (a) `nocircle_iff`: with derived order, premise 3 together with asymmetry is equivalent to "no argument is circular". So premise 3 is not harmless; read that way it is the ban on longer circles. (b) `nothing_ordered_iff`: derived order is absent iff every reason leads back by some chain. (c) `links_unordered_reasons_kept`: the "no order" of the first half (`NoOrder link`) is compatible with links being reasons, asymmetry, no circles and connectedness. So the reasons theorems do NOT say that giving up order in the sense of the first half costs reasons. The two halves use different notions of order, and no theorem joins them.

## SomeMoment.lean

Definitions. A Model gives each sentence a truth value at each world, with classical not and and; `acc` is unconstrained. `accAt a w t` = a accepted in world w at moment t.

1. `fitch_weak_at` S. At w: if in every world open to w acceptance is factive and distributes over "and", and every truth at w is accepted in some world open to w, then no a is true and not accepted at w. No classical logic.
2. `fitch_at` I. Classical form of 1.
3. `not_true_iff` I. 4. `and_true_iff` I.
5. `fitch_some_moment_at` I (instance of 2). With an operator k true exactly where some moment of acceptance exists, factivity and distribution in worlds open to w, and every truth at w accepted at some moment of some open world: every truth at w is accepted at some moment in w. Probe `direct`: five lines, no axioms for the ¬(a ∧ ¬accepted) form, needing the premises only for a ∧ ¬ka. The base theorem already allows this reading of `acc`; the new content is that factivity and distribution pass through "some moment". In the conjunct's parts may have different moments.
6. `fitch_some_moment` I. Global premises. Order: ∀ a ∃ moment. It does NOT give one moment at which all truths are accepted.
7. `some_moment_operator_is_truth` I. Then k a and a are true together at w.
8. `some_moment_operator_needed` D. Without k in the language the other premises hold and the conclusion fails. Moment argument is idle: acceptance is constant in t. A k cannot exist there (probe `no_k`).
9. `ne_not_self` I.
10. `some_moment_premises_have_a_model` S, with reservations. k is the identity (forced by 7). Open worlds are twins: the second coordinate affects neither truth nor acceptance, so "possible" does no work beyond irreflexivity. From moment 1 on every truth is accepted at once.
11. `some_moment_model_never_complete` S, with reservations. Truths accepted at growing moments, no moment has all, acceptance is kept. But one world, open to itself, all atoms true.

Neither model is wholly free of triviality; probe `joint_model` repairs both: many worlds, every open world differs from the first in truths, never complete at any world, acceptance kept. Factivity and distribution cannot be deleted (probes `hf_needed`, `hd_needed`).
Truth is relative to worlds, not moments; tensed sentences are outside the theorem.

# Stage 2: the comments

Written before opening `stage3/`. The code in `stage2/Obligation.lean` and `stage2/Order.lean` is the stage 1 code with comments added (checked by stripping comments and comparing).

Checked: 164 comments = 114 docstrings and section headings (Obligation 59, Order 46, Fitch Part 8: 9) plus 50 header items (Obligation 24, Order 22, Fitch header lines about Part 8: 4). **9 are not accurate.** All others: ACCURATE, apart from the NOT CHECKED parts below.
Probes: `stage1/probes/S2Ob.lean`, `S2Or.lean`; all accepted, no `sorry`.

## Not accurate

1. Obligation, reading of "exercise": "cover an opponent who chooses each proposal in view of the answers so far. Part 2 also treats such an opponent directly." **INACCURATE.** Part 2's opponent sees only the list of commitments, and the same header says a doubt "leaves no record". So he does not see all answers, and after one doubt he must repeat himself for ever (`doubt_freezes`). Also the first sentence is right for theorems about every sequence of proposals AND answers (`burley_never_grants_contradiction`), but `rules_can_always_be_followed` (∀ proposals ∃ answers) covers an adaptive opponent only with the extra fact that the answers do not look ahead. Correct: "Part 2 also treats directly an opponent who chooses each proposal from the present commitments; he is not told of doubts." Better: put in `any_history_opponent`.
2. Obligation, Contents 2: "a respondent whose knowledge contains no sentence together with its negation can always follow them". **OVERSTATED.** Only if the thesis is consistent (`endless_iff`). Add "if the thesis is consistent".
3. Obligation, Contents 3: "Asked in the other order, the same two sentences are both denied." **OVERSTATED.** Needs two hypotheses the sentence omits: Q does not follow from P, and the respondent knows not-Q. With the two conditions it does state, the rules can require doubt about Q (`other_order_not_denied`). Correct: "If moreover Q does not follow from P and he knows that Q is false, then asked in the other order both are denied."
4. Obligation, Limit 4: "Parts 1 and 2 hold for any `K`." **INACCURATE.** Part 1 does. In Part 2 only uniqueness does; that the rules can be followed fails for K holding of a sentence and its negation (`hK_needed`), as Contents 2 and the docstring say. Correct: "Part 1 and the uniqueness of the answer hold for any K; the rest of part 2 assumes that K holds of no sentence together with its negation."
5. Obligation, docstring of `rules_can_be_followed_against_any_opponent`. **OVERSTATED**: stated with no conditions. The theorem assumes a consistent thesis and K without contradictory pairs. The theorem's name also says more than it proves (item 1).
6. Order, docstring of `reasons_cost_with_a_link`: "An account with no links holds all three." **INACCURATE.** An account with no links may still offer reasons (the file itself says not every reason need be a link). Then the third premise forbids holding all three: `no_links_not_enough`. Correct: "An account with no links and no reasons holds all three" (`no_links_nor_reasons`).
7. Order, docstring of `restsOn`: "The arguments are in the order of `link` in part 1". **MISLEADING** (minor): "argument" is a technical term here; the places of the relation are meant. Correct: "The two places are in the order of `link`".
8. Fitch, Part 8 heading: "No order of moments is assumed, and none is used: nothing in the theorems depends on one moment being earlier than another." **INACCURATE** for the two model theorems: `some_moment_model_never_complete` states that acceptance is kept from t to every t' ≥ t, and the other model uses 0 < t. Correct: "The results assume no order of moments; the two models take the moments to be the natural numbers and use their order."
9. Fitch, docstring of `fitch_some_moment_at`: "whoever accepts a conjunction at a moment accepts each part at some moment". **MISLEADING.** `accAt` has no place for a subject. The hypothesis says that if a conjunction is accepted, each part is accepted at some moment, perhaps by someone else. Correct accordingly; the hypothesis is weaker than the comment.

Borderline, counted accurate: Fitch Contents 8 "Without the operator ... the result fails" (one countermodel: "can fail" is better, and "accepted at some moment" should say "of the same history"); Obligation ladder line puts all of part 4 under counter-model although `consistent_thesis_survives` is general; `burleyAnswer` "depends on the commitments and the proposal only" (and on the fixed K).

## Statements about the record and outside texts

Mathematical content proved here by me:
- Obligation Limit 5: exact condition (`exact_condition`); doubting everything adds nothing (`all_doubt`).
- Obligation Limit 6: thesis-only judgement does not always fail (`thesis_only_can_succeed`). Limit 7 (`conditions_do_not_ensure_answers`).
- Obligation Limit 9: one assignment for all commitments of an endless rule-following exercise (`endless_one_assignment`).
- `consistent_has_no_contradictory_pair`, "The converse is false" (`converse_false`).
- Order Limit 5, all three statements (`endless_series` for the first two, `fork_ok`).
NOT CHECKED: every "the statement is the auditor's (audit 8)" and "is in the record" as history; "read only by a model of the company that wrote it"; "it replaces a model with ..."; what the Stanford Encyclopedia or the new response says; that truth tables agree with derivability (a standard theorem, correctly described as not proved in the file). Remarks on what the entry says are left to stage 3.

## Axioms

All 15 "Uses excluded middle" remarks in Obligation and Order, and the three in Part 8, agree with `#print axioms` (Classical.choice appears). "And the axiom of choice" on `rules_can_always_be_followed` and `consistent_thesis_survives` is right in that sense. Lean cannot tell excluded middle from choice in this report, so the finer distinction is not machine-checked. Classical logic is also used, without remark, in: `addition_keeps_consistency`, `denial_keeps_consistency`, `step_keeps_consistency`, `burleyAnswer_follows_rules`, `rules_can_be_followed_against_any_opponent`, `false_thesis_survives`, `truth_tables_meet_second_condition`; `joined_gives_mutual_dependence`, `all_depend_iff_held_together_and_no_order`, `mutual_pair`, `two_separate_pairs`, `three_claim_circle`. A reader who takes silence for "none" is misled.

## Not mentioned, and needed

1. K is literal. "Knows its negation to be true" means K(not a). If a is not-b and K(b), the rules do not require denial and may require doubt (`known_yet_doubt`). Say so, or assume K closed under double negation.
2. The order effect with a K that is true needs a FALSE thesis (`order_needs_false_thesis`, `true_thesis_all_true`).
3. Consistency at a stage already follows from one rule-abiding answer AT that stage (`local_version`).
4. In Order, "no claim is ordered" of c9 (`NoOrder link`) is not the third statement of c10. An account can be connected, have no order in c9's sense, and keep every link a reason, asymmetric and circle-free (`links_unordered_reasons_kept`). Limit 7 hints at this but does not say it.
5. With the order of part 1, asymmetry plus the third premise is equivalent to `NoCircle` (`nocircle_iff`).
6. Excluded middle is unavoidable in c9 (`main_needs_classical`).
7. In Part 8, comments on `fitch_some_moment_at` do not state the hypotheses that negation and conjunction have their usual clauses in every history. A single model with many differing histories and no complete moment exists (`joint_model`).
8. The three-valued point holds for real sentences too (`sentences_three_valued`), which would answer the objection that the "sentences" are values.

# Stage 3: the claims

Probes for this stage: `stage1/probes/S3.lean`, accepted, no `sorry`.
Comments left open in stage 2: the headers report c2, c3, c9 and c10 correctly in substance; "the first condition is not among the premises listed for c2", "the third premise of c2", "the third premise of c9" and "that there is a link is not among the premises listed for c10" are all right. No comment changes status.

## disputation-c2: MATCHES (`burley_never_grants_contradiction`)

Premises listed.
- Burley's rules: used, as `Burley K`. The base for "follows" is the thesis, the conceded sentences and the negations of denied ones (`stage`), as worded. "According to the facts, or doubt" is rendered by what the respondent KNOWS (K), literally by sentence. Only the first two rules do any work; the third is idle.
- Thesis consistent: used (`h0`), as satisfiability.
- Third premise: not a hypothesis; proved for truth tables (`truth_tables_meet_second_condition`, `addition_`/`denial_keeps_consistency`).
Hypotheses not listed: none in the main theorem. In the abstract version there is one, that adding what follows keeps consistency (A). For an arbitrary logic it cannot be dropped (`condition_A_needed`); "classical propositional logic" supplies it. The entry should list it.
Phrases. "Never grants a contradiction" = the whole list of commitments, thesis included, is satisfiable: stronger than "never concedes both a and not-a". "Never", "however long the opponent continues" = for every finite n and every proposal sequence. For an endless exercise taken as a whole, see `endless_one_assignment` (not in the file). "Who follows the rules" = at all steps before n. "Whether or not the thesis is true" = by silence: no hypothesis mentions truth. `false_thesis_survives` shows the false case is not empty. "Consistent" = truth tables, which for this logic is harmless.
Adversarial check: the claim is a conditional and does not need `rules_can_always_be_followed`; but without it the claim could have been true for want of rule-followers, and the file rules that out for K without contradictory pairs.

## disputation-c3: WEAKER (`false_thesis_survives`, `consistent_thesis_survives`)

Supported: "the obligation is a case in which a false thesis survives every objection under the rules". "Survives" = the thesis remains in the list and the list stays consistent, at every step, for all proposals, and the rules can be followed to the end. "False" = false in the given row, and the respondent knows it. "Every objection" = every sequence of proposed sentences. "Every" false thesis is not claimed; in fact every satisfiable one survives.
Two cautions. The thesis remains in the list whatever is answered (`thesis_stays`); all the content of "survives" is consistency. And a true thesis survives too, which is why survival is no evidence.
Supported in part: "survival does not show that it is true": the example refutes the inference from survival to truth. That survival gives no degree of support is not formal.
Not supported: that the objector's ONLY weapon is what the defender grants (premise 2). No theorem has it as a hypothesis; it is how a run is built (the opponent can only propose). That it is this feature that EXPLAINS survival is not proved, since no opponent with outside evidence is modelled. Premise 3 (Mill) is not formalized.

## deleuze-guattari-c9: MATCHES (`no_order_only_if_all_depend`; best form `all_depend_iff_held_together_and_no_order`)

Premise 1 gives the definitions `Dep` and `Before`, clause by clause. Premise 2 is `HeldTogether`, used essentially (`two_separate_pairs`). Premise 3 is not assumed: it is proved from the definitions (`link_leads_back`), so the entry lists as a premise something that follows from premise 1 in classical logic. No unlisted hypothesis.
Phrases. "Held together" = every two claims joined by links in either direction. "Ordered before" = one-way dependence. "Every claim depends on every other" = on every DIFFERENT claim; not said to depend on itself. "Only if" = the implication proved; the converse is also proved. Logic: classical, and it is needed (`main_needs_classical`).

## deleuze-guattari-c10: WEAKER (`reasons_cost_with_a_link`)

What is proved: no structure with at least one link and an order meeting the third premise satisfies all three.
- Unlisted hypothesis: at least one link. Without it the statement is false: an account with no links and no reasons satisfies all three, also with the third premise (`c10_as_worded_fails`). "The links among philosophical claims" presupposes links, but "no account" does not. Mild as weakenings go, but real.
- Premise 1 (what giving a reason is) appears only as the type of `reason`; no work.
- Premise 2 is the second of the three statements itself, so the entry lists as a premise what an account is said to be able to give up. In Lean it is, rightly, only one of the three.
- Premise 3 is used and does most of the work (`third_premise_cannot_be_deleted`).
- "The links are reasons" = for each link SOME argument offers one end for the other, in either direction. A weak reading, which makes the theorem stronger.
- "Within an argument" = the index g on reasons, asymmetry and `before`. "Reason" = any three-place relation.
- "No claim is ordered before any other" = within no argument is any claim `before` another; `before` is any relation meeting premise 3.
- "Hold" = the account satisfies the statements. That an author asserts all three is a contradiction only if the author also grants premise 3.
The word "ordered before" is the serious point. c9, in the same entry and section, DEFINES it as one-way dependence. If c10 uses that sense:
  - inside one argument, premise 3 is false in general and the claim fails (`three_step_circle`). It holds if asymmetry is strengthened to "no circle of reasons" (`circle_free_reasons_cost`). Asymmetry plus premise 3 is just that (`nocircle_iff`);
  - for the account as a whole, even that does not help: all links reasons, no circle in any argument, body connected, and still no claim ordered before any other (`links_unordered_reasons_kept`; also `order_within_arguments_is_not_order_overall`).
So c10 matches only if "no claim is ordered before any other" means "not in any argument". The claim does not say so.

## Problems

- disputation-p1: MET, leaving aside the condition on the auditor. A run is defined (`stage`), under the three rules (`Burley`), for propositional sentences; consistency at every step is proved for a consistent thesis; it matches c2.
- deleuze-guattari-p2: NOT MET as c10 is now worded. Both have theorems, and c9 matches, including "depends on" and "ordered before". For c10 the match fails on the link and on "ordered before", whose sense differs from c9's. It would be met if c10 were reworded (below).

## Truth passage

1. Edgington's reading: about a text; no theorem. Part 8 says it does not treat it.
2. "The second formal version has a model of the like reply for moments": `indexed_acceptance_escapes` (part 7, looked at only for this). Supported.
3. "A truth that is not accepted at one moment is accepted at a later one, together with ...": supported by the same model, for moment 0 and the proposition True. It describes a model, not a general result; the present wording can be read as general.
4. "Indexing to moments does not remove the result": supported for the some-moment form, given sentence 5's conditions.
5. "For statements whose truth does not change with time ... every such truth is accepted at some moment of the actual history": `fitch_some_moment`. Supported, with one condition the sentence omits: the knowability principle must cover statements about acceptance at some moment, i.e. the language has that operator. Without it the result can fail (`some_moment_operator_needed`). `truth-c1` mentions the like condition; this sentence does not. It also does not say, and should not be read as saying, that all truths are accepted at one moment (`some_moment_model_never_complete`).
6. "Has been checked in Lean ... and has not been audited": the first half is true (it builds). The second half is out of date: the file reports audit 8, and this is another.
7. "A defender who grants that some truths will never be accepted therefore GAINS NOTHING by indexing": SAYS MORE THAN IS PROVED. The theorem shows such a defender cannot hold all of factivity, distribution and unrestricted some-moment knowability, for unchanging statements. Room remains: statements whose truth changes with time, and a principle restricted to statements that do not speak of acceptance at some moment. "Or one of the other replies" may cover the second; nothing covers the first. (`fitch_some_moment` is classical only for "is accepted"; the refutation of "never accepted" needs no excluded middle, probe `direct`.)

## Disputation passage

1. "Once a false positum has been admitted, the opponent can bring the respondent to concede ANY falsehood that is compatible with it": `known_disjunction_is_conceded` with `sentence_is_then_conceded`. SAYS MORE THAN IS PROVED, if it is taken as a statement of the entry: the theorems require that the respondent know "not P, or Q". For a respondent who knows exactly the truths it holds as worded (`moral_for_knower`). For one who knows nothing it is false: he never concedes anything beyond consequences of the positum (`ignorant_concedes_only_consequences`). As a report of Burley it is NOT CHECKED.
2. "In the other order, the answers would have been different": `order_of_questions_matters`, with `rome_and_the_bishop` for the example. Supported for the example. In general it needs that Q does not follow from P and that he knows Q to be false.
3. Swyneshed's new response, "from the positum alone": history, NOT CHECKED. Rendered in part 5 by judging `Burley` against `[thesis]`.
4. "He may have to concede two sentences and deny their conjunction": NOT PROVED IN THE FILE. Part 5 has a run whose commitments (thesis, a conceded disjunction, a denied sentence) are inconsistent, which is a different fact. The sentence is true: `swyneshed_price` proves that with thesis p, p false and q false, and a knower of the truths, the rules require conceding p, conceding "not p, or q" and denying their conjunction.

# What I would change, most important first

1. c10: reword. For example: "No account that finds at least one link among philosophical claims can hold all three: that the links are reasons, that within an argument reasons are asymmetric, and that within no argument is one claim ordered before another, if whatever is offered as a reason, and not the reverse, counts as ordered before what it supports." State that this is not c9's sense of "ordered before", and that in c9's sense the claim needs "no circle of reasons".
2. Order.lean: correct "An account with no links holds all three" (false), and add a model showing that no order in c9's sense is compatible with links being asymmetric, circle-free reasons (`links_unordered_reasons_kept`).
3. Obligation.lean: correct Limit 4 and Contents 2 and 3; give the docstring of `rules_can_be_followed_against_any_opponent` its hypotheses; replace its opponent by one who sees all proposals and answers (`any_history_opponent`), or rename it.
4. Disputation passage: add "that he knows ..." to the moral, and add `swyneshed_price` to the file or stop citing the file for that sentence.
5. Truth passage, last sentence: "gains nothing" → "gains nothing for statements whose truth does not change with time, unless the principle is also restricted". Drop "has not been audited". Mention the operator condition.
6. Say that K is literal (knowing b is not knowing not-not-b), or define "known to be false" so that it covers this.
7. c2: list the premise that adding what follows keeps consistency. c9: mark premise 3 as derived. c10: drop premise 2 from the premises.
8. Part 8: correct the sentence about the order of moments and "whoever accepts"; replace the two thin models by one (`joint_model`).
9. Mark classical logic in the docstrings that use it silently.
10. Use real sentences in the three-valued example (`sentences_three_valued`).
