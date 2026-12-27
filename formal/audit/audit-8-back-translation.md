# Audit 8: first blind reading

A fresh session of Claude Opus 5.6 read three texts with every comment removed and wrote the text below. They were the first drafts of `Disputation/Obligation.lean` (25 theorems) and `DeleuzeGuattari/Order.lean` (27 theorems), and an excerpt of `FitchSentential.lean` under the name `SomeMoment.lean`: the definitions and four earlier theorems that the new part uses, and the four theorems of the new part as first drafted. All three were revised after this reading, so several theorems criticized here have been replaced and several statements proposed here are now in the files. `AUDIT.md` says what changed.

Paths that begin `/tmp/audit8/` are the auditor's working folder. The Lean it wrote is in `audit-8-probes.md`. The text is given as the auditor wrote it.

---

# Audit of `Obligation.lean`, `Order.lean`, `SomeMoment.lean`

All three files build. No file uses `sorry` or declares an axiom. I read only the files in `/tmp/audit8/proj`. The probes are in `/tmp/audit8/proj/probes/` (`O1.lean`, `O2.lean`, `O3.lean`, `R1.lean`, `M1.lean`). Every probe named below was accepted by Lean unless the text says otherwise. A probe described as "false in general" was refuted by a counterexample that Lean accepted.

| File | Theorems audited | Substantive | Immediate | Degenerate witness | Vacuous |
|---|---|---|---|---|---|
| `Obligation.lean` | 25 | 8 | 17 | 0 | 0 |
| `Order.lean` | 27 | 8 | 17 | 2 | 0 |
| `SomeMoment.lean` (from `fitch_some_moment`) | 4 | 1 | 2 | 1 | 0 |

---

# 1. `Obligation.lean`

## 1.1 Definitions

- **`Sent`**: Sentences built from atoms numbered by natural numbers with negation, conjunction, and disjunction. There is no conditional; the file writes "not P, or Q" instead.
- **`eval v a`**: The truth value of `a` under a two-valued assignment `v` to the atoms, by the usual truth tables.
- **`Sat v Γ`**: Every sentence in the finite list `Γ` is true under `v`. Order and repetition in the list do not matter.
- **`Consistent Γ`**: Some assignment makes every sentence in `Γ` true. This is satisfiability by a truth-value assignment. It is not the absence of a derivable contradiction, since the file has no notion of derivation.
- **`Follows Γ a`**: Every assignment that makes all of `Γ` true makes `a` true. This is classical truth-table consequence. Everything follows from an unsatisfiable list.
- **`Answer`**: One of three labels: concede, deny, doubt.
- **`commit Γ a r`**: The list after answering `r` to `a`. Conceding adds `a`, denying adds the negation of `a`, and doubting leaves the list unchanged, so a doubt leaves no record.
- **`stage thesis prop ans n`**: The list after the first `n` answers, starting from the thesis alone. `prop` and `ans` are infinite sequences, one proposal and one answer for each natural number. Nothing is said about who chooses them, when, or in light of what.
- **`RespectsRelevance Γ a r`**: If `a` follows from `Γ`, then `r` is concede; and if the negation of `a` follows from `Γ`, then `r` is deny. If neither follows, every answer is allowed. If `Γ` is unsatisfiable, no answer is allowed (probe O2).
- **`Burley K Γ a r`**: The two clauses above, and a third: if neither `a` nor its negation follows, then `r` is concede if `K a`, deny if `K` holds of the negation of `a`, and doubt if `K` holds of neither. `K` is any predicate of sentences. It need not be closed under consequence, true, or jointly satisfiable, and it does not change during the run.
- **`burleyAnswer K Γ a`**: The answer found by testing in order: does `a` follow, does its negation follow, does `K a` hold, does `K` hold of the negation, else doubt. It is defined with classical choice.
- **`burleyStage K thesis prop n`**: The list after `n` steps when every answer is `burleyAnswer`.
- **`burleyRun K thesis prop n`**: The answer that `burleyAnswer` gives at step `n` of that process.
- **`newResponseProposals`**: The proposals "not atom 0, or atom 1", then atom 1, then atom 0 forever.
- **`newResponseAnswers`**: Concede, deny, then concede forever.
- **`commitIn`, `stageIn`**: The same as `commit` and `stage`, for any type `S` of sentences and any function `neg` from `S` to `S`. Nothing is assumed about `neg`.

## 1.2 Theorems

1. **`sat_cons`**. An assignment makes all of `a :: Γ` true if and only if it makes `a` true and all of `Γ` true. **IMMEDIATE**: this unpacks list membership.
2. **`valuation_of_not_follows`**. If `a` does not follow from `Γ`, some assignment makes `Γ` true and `a` false. **IMMEDIATE**: it is the negated definition.
3. **`addition_keeps_consistency`**. If the negation of `a` does not follow from `Γ`, then `a :: Γ` is satisfiable. `Γ` need not be assumed satisfiable, because the hypothesis implies it. **IMMEDIATE**: from the previous theorem.
4. **`denial_keeps_consistency`**. If `a` does not follow from `Γ`, then `Γ` with the negation of `a` is satisfiable. **IMMEDIATE**: same reason.
5. **`step_keeps_consistency`**. If `Γ` is satisfiable and `r` respects relevance for `a`, the list after answering is satisfiable. **SUBSTANTIVE**: it is the core step, and it covers any answer to an irrelevant sentence.
6. **`consistent_up_to`**. Let the thesis be satisfiable. For every `n`, if the answers before step `n` all respect relevance relative to the list at their own step, the list at stage `n` is satisfiable. **SUBSTANTIVE**: this is the strongest consistency statement in the file, since it asks nothing of answers at or after `n`.
7. **`relevance_never_grants_contradiction`**. If the thesis is satisfiable and every answer in the infinite run respects relevance, every stage is satisfiable. **IMMEDIATE**: from `consistent_up_to`. It is also weaker than it looks; see 1.3(a).
8. **`burley_respects_relevance`**. Any answer meeting `Burley` meets `RespectsRelevance`. **IMMEDIATE**: it takes two of three conjuncts.
9. **`burley_never_grants_contradiction`**. The same as theorem 7 with `Burley` in place of `RespectsRelevance`, for any `K`. **IMMEDIATE**: from 7 and 8. The name says "never", but the statement covers only runs in which the rules are followed at every step.
10. **`consistent_has_no_contradictory_pair`**. A satisfiable list does not contain both a sentence and its negation. **IMMEDIATE**. The converse is not claimed and is false: a list can lack such a pair and still be unsatisfiable.
11. **`thesis_stays`**. The thesis is in the list at every stage, for any proposals and any answers whatever. **IMMEDIATE**: nothing is ever removed. It holds even of a respondent who breaks every rule.
12. **`not_both_follow`**. From a satisfiable list, a sentence and its negation do not both follow. **IMMEDIATE**.
13. **`burleyAnswer_follows_rules`**. If `Γ` is satisfiable and `K` does not hold of both `a` and its negation, `burleyAnswer K Γ a` meets `Burley`. **IMMEDIATE**: a check of the cases from which the function was defined.
14. **`burleyStage_is_stage`**. The lists from `stage` with the answers `burleyRun` equal the lists `burleyStage`. **IMMEDIATE**: helper induction.
15. **`burleyStage_consistent`**. If `K` never holds of both a sentence and its negation and the thesis is satisfiable, every `burleyStage` is satisfiable. **IMMEDIATE**: induction with theorems 5 and 13.
16. **`rules_can_always_be_followed`**. If `K` never holds of both a sentence and its negation and the thesis is satisfiable, then for every infinite sequence of proposals there is an infinite sequence of answers that meets `Burley` at every step. **SUBSTANTIVE**: without it, theorems 7 and 9 could be empty. As stated, the answers may depend on the whole sequence, including future proposals. The proof does better (O6).
17. **`compatible_sentence_is_extracted`**. Suppose the negation of `Q` does not follow from `P`, and `K` holds of "not P, or Q". Then any `Burley` answer to "not P, or Q", when only `P` is granted, is concede. And any `Burley` answer to `Q`, when both are granted, is concede. **SUBSTANTIVE**, for the first half. The second half needs neither hypothesis (O9a). `K(not P or Q)` is a real assumption, and the name leaves it out: compatibility alone does not extract `Q`. When `K` is truth, it holds if `P` is false.
18. **`other_order_is_denied`**. Suppose `Q` does not follow from `P`, and `K` holds of the negation of `Q`. Then any `Burley` answer to `Q`, when only `P` is granted, is deny. And any `Burley` answer to "not P, or Q", when `P` and the negation of `Q` are granted, is deny. **SUBSTANTIVE**, for the first half. The second half needs neither hypothesis (O9b).
19. **`false_thesis_survives`**. There are an assignment `fact` and a sentence that is false under it such that (i) for every proposal sequence some answer sequence meets `Burley` with `K` = "true under `fact`", and (ii) in every such run, every stage is satisfiable and contains the thesis. **IMMEDIATE**: it assembles theorems 16, 9, and 11. The witness is a single atom with every atom false, but nothing depends on that choice (O10). "The thesis is in the list" holds of any run at all.
20. **`rome_and_the_bishop`**. There are an assignment and two sentences, both false under it, such that with `K` = truth: "not rome, or bishop" must be conceded first and `bishop` must then be conceded; but if `bishop` comes first it must be denied, and "not rome, or bishop" must then be denied. **SUBSTANTIVE**: the hypotheses of 17 and 18 are met together. The witness is two distinct atoms, both false. Each clause has the form "every rule-following answer is ...", and the theorem does not say such answers exist. They do (O11, O11b).
21. **`new_response_loses_consistency`**. There are an assignment, a thesis, proposals, and answers such that the thesis is satisfiable, each answer meets `Burley` relative to **the thesis alone**, and the list after two answers is unsatisfiable. **SUBSTANTIVE**: three explicit sentences conflict. It is one example, not a claim about all such runs (O12). "New response" appears only in the name; what is formalized is `Burley` with the first list held fixed at `[thesis]`.
22. **`consistency_in_any_logic`**. Let `S`, `neg`, `Con`, and `Fol` be arbitrary. Assume (A) adding a sentence that follows from a `Con` list keeps it `Con`. Assume (B) if neither `a` nor `neg a` follows from a `Con` list, then adding `a` keeps it `Con` and so does adding `neg a`. Let `[thesis]` be `Con`, and let every answer in the infinite run respect relevance in the sense of `Fol`. Then every stage is `Con`. **SUBSTANTIVE**, but the name is wrong; see 1.3(b).
23. **`truth_tables_meet_first_condition`**. Truth-table satisfiability and consequence meet condition (A). **IMMEDIATE**.
24. **`truth_tables_meet_second_condition`**. They meet condition (B); satisfiability of `Γ` is not even needed. **IMMEDIATE**: from 3 and 4.
25. **`stage_is_stageIn`**. `stage` is `stageIn` with `Sent.not` as the negation. **IMMEDIATE**: helper induction. The file does not put 22 to 25 together to recover theorem 7, but this works (P3).

## 1.3 Tests

**(a) The infinite-run hypothesis already contains consistency.** O2: if `Γ` is unsatisfiable, no answer respects relevance, because both clauses apply and demand different answers. O3: so if the rules are followed at every stage, every stage is satisfiable, with no assumption on the thesis and no induction. The hypothesis `Consistent [thesis]` in theorems 7 and 9 is therefore unused in substance. Following the rules at step `n+1` presupposes that step `n+1` was reached consistently. The informative statements are `consistent_up_to`, which assumes only the earlier answers, and `rules_can_always_be_followed`, which shows the respondent is never stuck.

**(b) "Any logic" is not any logic.**
- P1b: condition (B) fails in the three-element Heyting chain 0 < 1 < 2, where negation sends 0 to 2 and everything else to 0, `Con` means that the meet of the list is not 0, and `Fol` means that the meet is at or below the sentence. This is an algebra of truth values for a logic between intuitionistic and classical logic. (A) holds there (P1a).
- P1c: in that structure, from a consistent thesis, one denial that respects the rules at stage 0 gives an inconsistent stage 1. The middle value and its negation both fail to follow, yet adding the negation destroys consistency. So the finite form of the theorem is false there.
- The theorem as stated is not contradicted, because it demands that rules be followed forever, and after the inconsistent stage that is impossible. Q1 makes this general: if every non-`Con` list entails everything, the conclusion follows from the infinite-run hypothesis alone, without (A), (B), or a consistent thesis. For such logics the stated theorem gives no use to its two conditions.
- Q2: the finite form, which assumes the rules only below `n`, is provable from (A) and (B). It is the statement in which the conditions do work, and the file does not state it.
- P2: (A) and (B) do not ensure that the rules can be followed. If everything is `Con` and everything follows, both conditions hold and no run exists. The abstract section has no counterpart of `rules_can_always_be_followed`.
- P4: here, unlike in theorem 7, the hypothesis on the thesis is needed.

**(c) The rules are stronger than consistency needs.** O4: for a satisfiable `Γ`, the next list is satisfiable if and only if the respondent does not deny what follows and does not concede what is ruled out. O5: a respondent who doubts everything never leaves `[thesis]`, so never becomes inconsistent, while breaking the rules. Consistency is not a mark of rule-following.

**(d) Answers are unique.** O1: for any `K`, `Γ`, and `a`, at most one answer meets `Burley`. No hypotheses are needed. The file does not state this. O7: the condition on `K` cannot simply be dropped; if `K` holds of everything, some proposal sequence has no rule-following run. P6: the condition excludes only contradictory pairs. A `K` that is jointly unsatisfiable can meet it.

**(e) When `K` is truth, doubt never occurs.** O8: with `K` = "true under `fact`", doubt never meets `Burley`. So theorems 19, 20, and 21 all concern a respondent who knows the truth value of every sentence, and two answers are in play rather than three. The names do not reveal this.

**(f) Stronger statements that are true.**
- O6: there is one answering policy, a function of the current list and proposal only, that works for every satisfiable thesis and every proposal sequence. The respondent needs no foresight.
- O6b: stages also remain satisfiable against an opponent who picks each proposal from the current list.
- P5: a single assignment satisfies all the infinitely many stages at once. The file states only that each stage has some assignment.
- O10: theorem 19 holds for every assignment and every satisfiable thesis, true or false.
- Q3: once a stage is unsatisfiable, all later ones are. The loss in theorem 21 is permanent.
- Q4: as whole runs from the same thesis with the same facts, the two orders in theorem 20 force the lists `[bishop, conditional, rome]` and `[not conditional, not bishop, rome]`. The file states the four steps separately and does not connect them to `stage`.

**(g) Stronger statement that is false.** O12: answering from the thesis alone does not always lose consistency.

## 1.4 The file as a whole

The file establishes that, in classical truth-table logic, a respondent who starts from a satisfiable thesis, concedes what follows from everything granted so far, and denies what conflicts with it, never reaches an unsatisfiable list, and that such answers are always available if `K` contains no contradictory pair. It also shows that the order of the same two proposals can reverse the answers, and that judging relevance against the thesis alone can lead to conflict. A reader might wrongly think that it concerns provability, that it covers every logic, that a run is an interaction between two agents (it is a pair of infinite sequences given in advance), that keeping consistent shows the rules were followed, or that the final examples include real ignorance. A reader might also think that "every stage is consistent" is hard-won in the infinite-run theorems, when it is already implied by the rules being followed at every stage.

---

# 2. `Order.lean`

## 2.1 Direction of every relation

| Expression | Reading fixed by the definitions |
|---|---|
| `link a b` | A bare relation. In the first half, read "`a` depends directly on `b`". |
| `Dep link a b` | `a` reaches `b` by one or more links; `a` depends on `b`. |
| `Before link a b` | `b` depends on `a`, and `a` does not depend on `b`. The **first** argument is the one depended upon. |
| `A.reason g x y` | In argument `g`, `x` is a reason for `y`. This reading is fixed only by `restsOn`. |
| `restsOn A g y x` | Equal to `A.reason g x y`: `y` rests on `x`. The arguments are reversed. |
| `Before (restsOn A g) x y` | `y` rests on `x` through steps in `g`, and not conversely. |
| `A.before g x y` | A free field, with no built-in properties. Only `OneWayReasonOrders` ties it to reasons: reason first, supported claim second. |

The direction in the two notions of order agrees when both hold: a reason comes before what it supports. No theorem connects them.

## 2.2 Definitions

- **`Dep link`**: The transitive closure of `link`: at least one step. A claim depends on itself only if there is a circle or a self-link.
- **`Before link a b`**: See the table. It is a one-way dependence, not a time order.
- **`Joined link a b`**: `b` can be reached from `a` in zero or more steps, each taken along a link in either direction.
- **`HeldTogether link`**: Every two claims are joined. It holds automatically with no claims or one claim.
- **`NoOrder link`**: No claim is `Before` another. This is equivalent to dependence being symmetric. It holds automatically when there are no links.
- **`AllDepend link`**: Every claim depends on every **other** claim. It holds automatically with at most one claim.
- **`Three`**: A type with three elements: first, second, third.
- **`circle`**: The relation first to second, second to third, third to first, and nothing else.
- **`Account`**: A type of claims, a type of arguments, a relation `link` on claims, and two relations `reason` and `before` on claims for each argument. It is bare data: no conditions, and the types may be empty.
- **`LinksAreReasons A`**: For every link from `x` to `y`, some argument has `x` as a reason for `y` or `y` as a reason for `x`. The direction of the link is not respected. With no links it holds automatically, whatever the reasons. It does not say that every reason is a link.
- **`Asymmetric A`**: Within any **one** argument, `x` is not a reason for `y` while `y` is a reason for `x`. It also forbids a claim being a reason for itself. It says nothing across arguments. With no reasons it holds automatically.
- **`NoOrderIn A`**: The field `before` holds of nothing, in any argument. It does not mention reasons, links, or the defined `Before`. It is not `NoOrder`.
- **`OneWayReasonOrders A`**: If `x` is a reason for `y` in `g`, and `y` is not a reason for `x` in `g`, then `before g x y`. With no reasons it holds automatically. It gives only a sufficient condition; `before` may hold of anything else too.
- **`restsOn A g`**: The converse of `reason g`.
- **`NoCircle A`**: In no single argument does a claim depend on itself by a chain of reasons. With no reasons it holds automatically.

## 2.3 Theorems

1. **`dep_trans`**. Dependence is transitive. **IMMEDIATE**: helper induction.
2. **`link_leads_back`**. If nothing is `Before` anything and `a` links to `b`, then `b` depends on `a`. **IMMEDIATE**: otherwise `b` would be before `a`.
3. **`joined_gives_mutual_dependence`**. If nothing is `Before` anything and `a` and `b` are joined, they are equal or depend on each other. **SUBSTANTIVE**: it turns undirected connection into dependence both ways.
4. **`no_order_only_if_all_depend`**. If every two claims are joined and nothing is `Before` anything, every claim depends on every other. **SUBSTANTIVE**: the main direction, though short once 3 is given.
5. **`all_depend_gives_no_order`**. If every claim depends on every other, nothing is `Before` anything. **IMMEDIATE**.
6. **`no_order_iff_all_depend`**. If every two claims are joined, then nothing is `Before` anything if and only if every claim depends on every other. **SUBSTANTIVE**: it combines 4 and 5. Only the left-to-right half uses the hypothesis.
7. **`three_ways`**. For any two claims: each depends on the other, or the first is before the second, or the second before the first, or neither depends on the other. **IMMEDIATE**: excluded middle. The name says three; the statement has four cases. It does not say the cases exclude each other, though they do.
8. **`all_depend_gives_circles`**. If every claim depends on every other and `a` differs from `b`, then `a` depends on itself. **IMMEDIATE**: go there and back.
9. **`dep_gives_joined`**. Dependence implies being joined. **IMMEDIATE**.
10. **`all_depend_gives_held_together`**. If every claim depends on every other, every two claims are joined. **IMMEDIATE**.
11. **`mutual_pair`**. On two claims there is a relation with a link from `true` to `false` for which every two are joined, nothing is before anything, and each depends on the other. **IMMEDIATE**: the witness is "different from", so the claims link directly to each other. It is small but not empty.
12. **`chain_pair`**. On two claims there is a relation for which every two are joined, `false` is before `true`, there is some order, and not every claim depends on every other. **IMMEDIATE**: the witness is one link from `true` to `false`.
13. **`unlinked_pair`**. On two claims there is a relation with no order, not joined, and without mutual dependence. **DEGENERATE WITNESS**: the relation is empty, so "no order" holds because nothing depends on anything. The statement does not admit this. R4 supplies a better witness.
14. **`circle_all_depend`**. In the three-claim circle, each claim depends on every other. **IMMEDIATE**: finite check.
15. **`circle_one_way`**. No link of the circle is reversed by another link. **IMMEDIATE**: finite check.
16. **`three_claim_circle`**. On three claims there is a relation with no two claims directly linked both ways, all joined, nothing before anything, all depending on each other. **SUBSTANTIVE**: direct links can all be one-way while there is no order. The statement does not itself say there is a link, but this follows because there are three claims, all joined.
17. **`no_reason_is_given`**. If one-way reasons give `before`, reasons are asymmetric within each argument, and `before` is empty, there are no reasons at all. **IMMEDIATE**: one application of each hypothesis.
18. **`reasons_cost`**. If also every link is backed by a reason, there are no links. **IMMEDIATE**: from 17.
19. **`reasons_cost_with_a_link`**. If one-way reasons give `before` and there is a link, then these three do not all hold: links are backed by reasons, reasons are asymmetric, and `before` is empty. **IMMEDIATE**: 18 restated.
20. **`order_exit`**. Some account has a link and meets the one-way condition, links-are-reasons, and asymmetry, while `before` is not empty. **SUBSTANTIVE**: a two-claim model with one reason, which shows that the other conditions are compatible.
21. **`asymmetry_exit`**. The same with asymmetry failing and `before` empty. **SUBSTANTIVE**. In the witness a single argument contains both claims as reasons for each other.
22. **`reasons_exit`**. The same with links-are-reasons failing and the other three holding. **DEGENERATE WITNESS**: the witness has no reasons, so asymmetry and the one-way condition hold because nothing falls under them. This cannot be repaired: any such account has no reasons (S3).
23. **`third_premise_cannot_be_deleted`**. Some account with a link has links-are-reasons, asymmetry, and empty `before`, while the one-way condition fails. **SUBSTANTIVE**: it shows 19 needs that premise. "Third" is not explained by the statement, where it is the first hypothesis.
24. **`no_circle_gives_asymmetry`**. If no claim depends on itself by reasons within an argument, reasons are asymmetric within each argument. **IMMEDIATE**: a two-way pair is a two-step circle.
25. **`reason_orders_without_circles`**. If there are no circles and `x` is a reason for `y` in `g`, then `x` is `Before` `y` in the defined sense, for the resting relation of `g`. **IMMEDIATE**. The conclusion concerns the defined `Before`, not the field.
26. **`circle_free_reasons_cost`**. If there are no circles, links are backed by reasons, and there is a link, then in some argument some claim is `Before` another in the defined sense. **IMMEDIATE**: from 25. It says nothing about the field `before` and does not use `OneWayReasonOrders`.
27. **`three_step_circle_escapes`**. Some account has a link, backs links with reasons, has asymmetric reasons, has nothing `Before` anything in the defined sense in any argument, and has some one-way reason. **SUBSTANTIVE**: it shows that asymmetry cannot replace `NoCircle` in 26. It leaves something out; see 2.4(b).

## 2.4 Tests

**(a) What the field `before` contributes.** S1: for given claims, arguments, links, and reasons, some choice of `before` meets both `OneWayReasonOrders` and `NoOrderIn` if and only if every reason also runs the other way within its argument. So those two conditions together amount to "reasons are symmetric", and theorem 19 comes down to this: a non-empty relation cannot be both symmetric and asymmetric. S5: in an account meeting every good condition, including `NoCircle`, the field can hold of every pair, against the defined `Before` and of a claim and itself. The field deserves the word "before" only by the reader's courtesy.

**(b) What the three-step circle escapes.** It escapes theorem 26 (the defined `Before`), not theorem 19 (the field).
- S7: no account can have a link, links backed by reasons, asymmetry, the one-way condition, and an empty field. So a reader who thinks the circle evades the main incompatibility is mistaken.
- The witness in the file has an empty field and one-way reasons, so it violates `OneWayReasonOrders`. The theorem does not say so.
- S6: there is a version that meets `OneWayReasonOrders`, with the defined `Before` empty, but its field `before` then goes around in a circle.
- S8: the last clause of theorem 27 follows from its first three and adds nothing.

**(c) Conditions are per argument.** S4: with two claims and two arguments that run in opposite directions, asymmetry, `NoCircle`, the one-way condition, and links-are-reasons all hold, and each claim is before the other, in different arguments. If the two arguments are pooled, every claim depends on every other and there is no order. So "no circle" does not mean the account as a whole is free of circles, and theorem 26 does not give an order of the claims in the account.

**(d) Empty cases.**
- R3: one claim and no links meets `HeldTogether`, `NoOrder`, and `AllDepend`, with no dependence at all. So theorem 6 is trivially true there, and "all depend" does not imply that anything depends on anything.
- S2: with no links and no reasons, `OneWayReasonOrders`, `LinksAreReasons`, `Asymmetric`, `NoOrderIn`, and `NoCircle` all hold, for any claims and arguments. This is why the "there is a link" clause matters.

**(e) Stronger or cleaner statements that are true.**
- R1: `AllDepend` holds if and only if `HeldTogether` and `NoOrder` both hold, with no hypothesis.
- R2: without `HeldTogether`, `NoOrder` holds if and only if any two joined claims are equal or depend on each other.
- R4: two separate mutual pairs give a non-empty relation with no order that is not held together. This replaces the empty witness of theorem 13.
- R7: the defined `Before` is irreflexive and transitive for every relation.

**(f) Natural readings that are false.**
- R5: held together with some order does not put every two claims in order or in mutual dependence. Two claims resting on one are not related to each other.
- R6: order does not imply a first claim. On the natural numbers with each resting on the next, all are held together, and each has another before it.
- S9: `NoCircle` does not rule out an endless regress; every claim may have a further reason.
- S11: `LinksAreReasons` does not preserve direction. A one-way link may be backed only by a reason that runs the opposite way.
- S10: `Asymmetric` also forbids self-support. An account whose only reasons are self-reasons meets every other condition, so asymmetry can fail with no two distinct claims supporting each other.

## 2.5 The file as a whole

The first half establishes that, in a connected network of dependence, the absence of one-way dependence is the same as every claim depending on every other, possibly through intermediate steps. The second half establishes that asymmetric reasons, an empty `before`, and the rule that one-way reasons yield `before` leave no room for reasons, and so no room for links that need them; it then gives a model for dropping each condition. It also shows that circle-free reasons yield order in the defined sense. A reader might wrongly think that the two halves share one notion of order, that the equivalence of theorem 6 is applied to accounts (the only contact is theorem 5, used on the witness of 27), that `Account.link` is the dependence relation of the first half, that order means temporal or total order or has a first member, or that the results on circles concern an account as a whole and not one argument at a time. The incompatibility theorem is very close to its hypotheses. Its interest lies in whether one accepts `OneWayReasonOrders`, which the file assumes and does not support.

---

# 3. `SomeMoment.lean`

## 3.1 Definitions and theorems from `fitch_some_moment` on

Context used, not audited: `fitch_at` says that, at a world `w`, if accepted sentences are true and acceptance distributes over conjunction at worlds accessible from `w`, and every truth at `w` is accepted at some accessible world, then every truth at `w` is accepted at `w`. `translate` maps the small sentence language into any type `L` with three operations, sending **every** atom to one chosen `p`.

1. **`fitch_some_moment`**. Let `L`, `W`, and `Tm` be any types; `n`, `c`, and `k` operations on `L`; `T a w` a relation; `accAt a w t` a relation; `R` any relation on `W`. Assume, for all sentences, worlds, and moments: `n` behaves as negation for `T`; `c` as conjunction; `k a` is true at `w` exactly when `a` is accepted at `w` at some `t`; what is accepted at `w` at `t` is true at `w`; and accepting a conjunction at `t` brings accepting both parts at that same `t`. Let `w` be a world such that every sentence true there is, at some world `v` with `R w v`, accepted at some `t`. Then every sentence true at `w` is accepted at `w` at some `t`. **IMMEDIATE**: it is an instance of `fitch_at`.
2. **`some_moment_operator_is_truth`**. Under the same assumptions, but with the last one required at **every** world, `k a` is true at `w` if and only if `a` is, for every `a` and `w`. **IMMEDIATE**: one direction is the truth of what is accepted, and the other is theorem 1. "Is truth" means the same truth value at every world, not identity of sentences.
3. **`fitch_some_moment_has_model`**. There are relations `T`, `accAt`, and `R`, with two sentences (`true` and `false`), **one world**, and natural numbers as moments, that meet the assumptions of theorem 1, where `true` is true, is not accepted at 0, and "true and true" is accepted at 1. The operator `k` does not appear: the clause for it reads "`a` is true if and only if `a` is accepted at some `t`", so `k` is silently the identity. **DEGENERATE WITNESS**: there is one world, so "accepted at some accessible world" is "accepted here", and only one sentence is true. The third clause already states the conclusion of theorem 1, and it implies the sixth clause in this setting (M7). "true and true" is just `true` in this type.
4. **`holdsGrowing`** (definition). Every atom counts as true; negation and conjunction are classical; `acc a` counts as true exactly when `a` does.
5. **`firstMoment`** (definition). A number for each sentence: the largest atom index in it. Negation and `acc` do not change it.
6. **`some_moment_model_never_complete`**. There are relations on the sentence language, **one world**, and natural numbers as moments, that meet all the assumptions, such that for every moment some truth is not yet accepted, and whatever is accepted at a moment is accepted at every later one. **SUBSTANTIVE**: it shows that the conclusion of theorem 1 cannot be raised to a single moment at which all truths are accepted. The witness is still a one-world model in which every atom is true.

## 3.2 How `fitch_some_moment` relates to `fitch_at`

It is `fitch_at` applied to the model in which a sentence `s` holds at `w` when `T (translate s) w`, evaluated at atom 0, which translates to `a`. "Accepted" becomes "accepted at some moment". Factivity and distribution pass from each moment to "some moment", and the rest is unchanged. The generalization to an arbitrary `L` is real, but it adds no logical strength.

- M3: the theorem for any type of moments follows from its own instance with **one** moment. Moments have no structure (no order, no reference to earlier or later), so the theorem has no temporal content.
- M2: `R` does no work. The last hypothesis for any `R` implies the same hypothesis with every world accessible, and no other hypothesis mentions `R`. In `fitch_at`, by contrast, `R` limits where factivity and distribution are needed.
- M1: weaker hypotheses suffice. Factivity and distribution are needed only at worlds accessible from `w`, and the two parts of an accepted conjunction may be accepted at different moments. So the theorem asks for more than `fitch_at` would.
- M4: the operator `k` is needed. Without it there is a two-world model that meets every other assumption (including the last at every world) and has a truth never accepted at its own world. The result depends on the language being able to say "accepted at some moment", and the name does not show this.
- M8: the equivalence in theorem 2 holds at a single world if the last assumption is made only there.

## 3.3 What the two existence theorems add and leave out

The first adds only that the assumptions are not contradictory and that a truth may be accepted at one moment and not at another. The second adds that no moment need be complete even when acceptance is never lost. M6 uses it to refute the stronger reading "some moment at which all truths are accepted".

Both leave out the feature that makes the assumption about possible acceptance interesting: more than one world. In both, "accepted at some accessible world" is no different from "accepted here". M5 fills this gap: a four-world model in which some sentence is true at one world and false at another, no world is accessible from itself, all assumptions hold at every world, and some truth is not accepted at moment 0. It also takes `k` to be the identity, and by theorem 2 any such model must have `k` agree with truth. Neither theorem mentions that it has one world, except in the type `Unit`. The second does not say that every atom is true in its model, that `acc a` is accepted as soon as `a` is, or how much is accepted at any moment.

## 3.4 The file as a whole

The later part establishes that a Fitch-style collapse is not avoided by reading "accepted" as "accepted at some moment or other", provided the language can express that notion, and that the collapse does not produce a moment at which everything true is accepted. A reader might wrongly think that it says something about time, that truths are accepted at the same moment or by the same acceptance as in the accessible world, that truth itself may vary by moment (`T` has no moment argument, so truth is fixed for each world), or that the models display real alternative possibilities.

---

# 4. Probe record

| Probe | Result | Shows |
|---|---|---|
| O1 | proved | `Burley` allows at most one answer |
| O2, O3 | proved | Rule-following at every stage already implies consistency |
| O4, O5 | proved | Exact condition for consistency; constant doubt is consistent |
| O6, O6b | proved | One policy without foresight; adaptive opponent |
| O7 | proved | The condition on `K` cannot be dropped |
| O8 | proved | No doubt when `K` is truth |
| O9a, O9b | proved | Second halves of 17 and 18 need no hypotheses |
| O10, O11, O11b | proved | Theorem 19 in general; rule-following answers exist in theorem 20 |
| O12 | proved | The thesis-only rule need not lose consistency |
| P1a, P1b, P1c | proved | Condition (B) and the finite conclusion fail in a non-classical logic |
| P2, P4 | proved | (A) and (B) do not make rules followable; the thesis hypothesis is needed |
| P3 | proved | Theorem 7 recovered from the abstract theorem |
| P5 | proved | One assignment satisfies all stages |
| P6 | proved | `K` may be jointly unsatisfiable |
| Q1, Q2 | proved | (A) and (B) idle in explosive logics; finite form holds |
| Q3, Q4 | proved | Inconsistency is permanent; the two orders as whole runs |
| R1, R2, R7 | proved | Cleaner equivalences; `Before` is a strict partial order |
| R3 to R6 | proved | One-claim case, better witness, incomparable claims, no first claim |
| S1 to S11 | proved | Content of the field, empty cases, per-argument conditions |
| M1 to M8 | proved | Idle hypotheses, need for `k`, many-world model, no single moment |

No statement I set out to prove was left unproved. In the first drafts of `R1.lean`, two probes (R6 and S6) had errors in my proof scripts; the statements were unchanged and the corrected proofs were accepted. One expectation was wrong: I expected the three-element chain to refute `consistency_in_any_logic` with condition (B) removed. It does not, because the run that loses consistency cannot go on following the rules; it refutes only the finite form. That led to Q1.
