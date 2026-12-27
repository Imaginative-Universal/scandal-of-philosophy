# Audit 9: the blind reading

Auditor: Gemini 4 Carbon (Google), through the Gemini API, called under the model name `gemini-4-carbon`. Date: December 27, 2026. The auditor was given `Disputation/Obligation.lean` and `DeleuzeGuattari/Order.lean` as they stand at merge commit `8cc7ed4`, each whole and with every comment removed. The prompt is in `audit-9-prompts.md`. It asked for every definition, for a full reading of 35 of the 72 theorems, and for a report on the other 37 only where the auditor found one vacuous, resting on a degenerate model, or named for more than it states.

The text below is the auditor's, unedited. The reply was limited to 8,000 tokens and stops in the middle of a sentence, inside the first finding of section D. The auditor wrote sections E and F and the rest of section D at the end of its second reply (`audit-9-comparison.md`), after it had seen the claims.

The auditor cannot run Lean. `AUDIT.md` and `audit-9-statements.md` say which of its points were tested and what came of them. Several limits that it reports here are stated in the files' comments, which it did not see at any stage.

---

### A. Definitions

#### FILE 1 (`Disputation/Obligation.lean`)
* **`Sent`**: An inductive type of propositional formulas built from natural-number atoms (`atom n`), unary negation (`not a`), binary conjunction (`and a b`), and binary disjunction (`or a b`).
* **`eval`**: Recursively computes the classical Boolean truth value (`Bool`) of a sentence under a valuation `v : Nat → Bool` using Boolean `!`, `&&`, and `||`.
* **`Sat`**: `Sat v Γ` holds iff for every sentence `a` in the list `Γ`, `eval v a = true`.
* **`Consistent`**: `Consistent Γ` holds iff there exists at least one valuation `v : Nat → Bool` such that `Sat v Γ`. (Note: This is semantic satisfiability, not syntactic non-contradiction.)
* **`Follows`**: `Follows Γ a` holds iff for every valuation `v : Nat → Bool`, if `Sat v Γ` then `eval v a = true`.
* **`Answer`**: A three-element inductive type with constructors `concede`, `deny`, and `doubt`.
* **`commit`**: Given list `Γ`, sentence `a`, and `Answer`, prepends `a` to `Γ` on `concede`, prepends `Sent.not a` to `Γ` on `deny`, and returns `Γ` unchanged on `doubt`.
* **`stage`**: Given initial `thesis : Sent`, proposal stream `prop : Nat → Sent`, and answer stream `ans : Nat → Answer`, returns `[thesis]` at `0`, and at `n + 1` applies `commit` to stage `n`, `prop n`, and `ans n`.
* **`RespectsRelevance`**: Holds of `(Γ, a, r)` iff `Follows Γ a` implies `r = concede` and `Follows Γ (not a)` implies `r = deny`. (Note: If `Γ` is inconsistent, both antecedents hold, making `RespectsRelevance` impossible to satisfy; if neither follows, `r` is completely unconstrained.)
* **`Burley`**: Holds of `(K, Γ, a, r)` iff `(Γ, a, r)` respects relevance, and whenever neither `a` nor `not a` follows from `Γ`, `K a` implies `r = concede`, `K (not a)` implies `r = deny`, and `¬ K a ∧ ¬ K (not a)` implies `r = doubt`. (Note: If `K a` and `K (not a)` both hold for an independent `a`, no `r` can satisfy `Burley`.)
* **`burleyAnswer`**: A noncomputable classical decision cascade for `(K, Γ, a)` checking in strict priority order: `Follows Γ a` (`concede`), `Follows Γ (not a)` (`deny`), `K a` (`concede`), `K (not a)` (`deny`), else `doubt`. (Weaker/different than `Burley` when `Γ` is inconsistent or `K` is contradictory, because the `if-then-else` cascade still returns `concede` rather than failing.)
* **`burleyStage`**: Recursively builds the commitment list starting from `[thesis]` at `0`, and at `n + 1` commits `prop n` using `burleyAnswer` evaluated against `burleyStage K thesis prop n`.
* **`burleyRun`**: At step `n`, returns `burleyAnswer K (burleyStage K thesis prop n) (prop n)`.
* **`play`**: Given `K`, an adaptive opponent `opp : List (Sent × Answer) → Sent`, and `thesis`, returns `([], [thesis])` at `0`, and at `n + 1` lets `p = opp history`, computes `r = burleyAnswer K commitments p`, prepends `(p, r)` to `history`, and updates `commitments` via `commit`.
* **`thesisOnlyProposals`**: Maps `0 ↦ (not (atom 0)) or (atom 1)`, `1 ↦ atom 1`, and `n + 2 ↦ atom 0`.
* **`thesisOnlyAnswers`**: Maps `0 ↦ concede`, `1 ↦ deny`, and `n + 2 ↦ concede`.
* **`commitIn`**: Polymorphic version of `commit` over type `S` with negation function `neg : S → S`, prepending `a` on `concede`, `neg a` on `deny`, and leaving `Γ` unchanged on `doubt`.
* **`stageIn`**: Polymorphic version of `stage` over `S` using `commitIn neg`, starting from `[thesis]` at `0`.
* **`neg3`**: Maps `x : Fin 3` to `2` if `x = 0`, and to `0` if `x = 1` or `x = 2`. (Note: This is Gödel/Heyting negation where the middle value `1` negates to `0` [false], *not* Kleene/Łukasiewicz negation where `1` negates to `1`.)
* **`meet3`**: Computes the minimum of a `List (Fin 3)`, returning `2` for the empty list.
* **`Con3`**: Holds of `Γ : List (Fin 3)` iff `meet3 Γ ≠ 0` (i.e., every element in `Γ` is `1` or `2`).
* **`Fol3`**: Holds of `(Γ, a)` iff `meet3 Γ ≤ a`.

#### FILE 2 (`DeleuzeGuattari/Order.lean`)
* **`Dep`**: Inductive transitive closure of `link : C → C → Prop`; `Dep link a b` holds iff there is a nonempty directed path of `link` steps from `a` to `b`.
* **`Before`**: `Before link a b` holds iff `Dep link b a` holds and `¬ Dep link a b`. (Note the direction reversal: `a` is `Before` `b` when `b` depends via `link` on `a`, not vice versa.)
* **`Joined`**: Inductive reflexive-symmetric-transitive closure of `link`; `Joined link a b` holds iff `a = b` or there is an undirected path of `link` edges between `a` and `b`.
* **`HeldTogether`**: Holds of `link : C → C → Prop` iff for all `a, b : C`, `Joined link a b` (the underlying undirected graph is connected).
* **`NoOrder`**: Holds of `link` iff for all `a, b : C`, `¬ Before link a b` (meaning `Dep link` is symmetric: whenever `Dep link b a`, also `Dep link a b`).
* **`AllDepend`**: Holds of `link` iff for all `a, b : C`, `a ≠ b → Dep link a b`. (Note: Uses `a ≠ b`, so on a 0- or 1-element type `C`, `AllDepend` holds vacuously even for the empty relation, and on `|C| ≥ 2` it forces `Dep link a a` via a cycle through `b`, though not on `|C| = 1`.)
* **`twoPairs`**: Relation on `Bool × Bool` where `twoPairs a b` holds iff `a.1 = b.1` and `a.2 ≠ b.2` (two disconnected 2-element symmetric edges).
* **`Three`**: Three-element inductive type (`first`, `second`, `third`).
* **`circle`**: Directed 3-cycle on `Three`: `first → second → third → first`, and `False` elsewhere.
* **`Reasons`**: A structure bundling types `Claim` and `Argument`, a binary relation `link : Claim → Claim → Prop`, and a ternary relation `reason : Argument → Claim → Claim → Prop`.
* **`LinksAreReasons`**: Holds of `R : Reasons` iff for all `x, y`, `R.link x y` implies there exists `g : R.Argument` such that `R.reason g x y ∨ R.reason g y x`. (Note: Unidirectional—`reason` does not have to imply `link`, and `link` can be oriented opposite to `reason`.)
* **`Asymmetric`**: Holds of `R` iff for all `g, x, y`, `R.reason g x y → ¬ R.reason g y x`. (Note: Asymmetric *only within each fixed argument `g`*; two different arguments `g, g'` can give opposite reasons between `x` and `y`, and `Asymmetric` forbids 1-cycles `reason g x x` and 2-cycles, but allows 3-cycles within `g`.)
* **`OneWayReasonOrders`**: Holds of `(R, before)` iff for all `g, x, y`, `R.reason g x y → ¬ R.reason g y x → before g x y`.
* **`NothingOrdered`**: Holds of `(R, before)` iff for all `g, x, y`, `¬ before g x y`.
* **`restsOn`**: Defined as `restsOn R g y x := R.reason g x y` (flips the two `Claim` arguments of `R.reason g`).
* **`OrderedIn`**: Defined as `OrderedIn R g x y := Before (restsOn R g) x y`, which unfolds to: there is a nonempty `R.reason g`-path from `x` to `y`, and no nonempty `R.reason g`-path from `y` to `x`.
* **`NoCircle`**: Holds of `R` iff for all `g : R.Argument` and `x : R.Claim`, `¬ Dep (restsOn R g) x x` (no nonempty directed cycle of `R.reason g` within any single argument `g`; cycles across multiple arguments are still permitted).

---

### B. Full Reading of Listed Theorems

#### FILE 1

1. **`step_keeps_consistency`**
   * (i) For any commitment list `Γ`, sentence `a`, and answer `r`, if `Γ` is satisfiable and `r` respects relevance for `(Γ, a)`, then `commit Γ a r` is satisfiable.
   * (ii) SUBSTANTIVE.
   * (iv) Non-trivially satisfiable, e.g. via `consistent_thesis_survives` / `false_thesis_survives`.
   * (v) `hc : Consistent Γ` is only used in the `r = doubt` branch! When `r = concede` or `r = deny`, `RespectsRelevance` alone already forces `Consistent Γ` (as shown by `no_answer_on_inconsistent_commitments`), though for `r = doubt`, `RespectsRelevance` holds even on inconsistent `Γ`, so `hc` is genuinely needed there.

2. **`relevance_never_grants_contradiction`**
   * (i) For any satisfiable `[thesis]`, proposal stream `prop`, answer stream `ans`, and step `n`, if `ans m` respects relevance at every step `m < n`, then `stage thesis prop ans n` is satisfiable.
   * (ii) SUBSTANTIVE.
   * (iv) Non-trivially met in `false_thesis_survives`.

3. **`burley_respects_relevance`**
   * (i) For any `K`, `Γ`, `a`, and `r`, if `Burley K Γ a r` holds, then `RespectsRelevance Γ a r` holds.
   * (ii) IMMEDIATE (projects the first two conjuncts of `Burley`).
   * (iv) Non-trivially met in `burleyAnswer_follows_rules`.

4. **`burley_never_grants_contradiction`**
   * (i) For any `K`, satisfiable `[thesis]`, `prop`, `ans`, and `n`, if `Burley K` holds at every step `m < n`, then `stage thesis prop ans n` is satisfiable.
   * (ii) IMMEDIATE (corollary of `relevance_never_grants_contradiction` + `burley_respects_relevance`).
   * (iv) Non-trivially met in `false_thesis_survives`.
   * (v) Notice `K` is completely unconstrained here—even if `K` is contradictory (`∀ a, K a`), *if* a run satisfying `Burley K` up to `n` exists, it is consistent (though such a run might get stuck if an independent sentence is proposed where `K a ∧ K (not a)`).

5. **`consistent_has_no_contradictory_pair`**
   * (i) For any satisfiable list `Γ` and sentence `a`, `a` and `Sent.not a` cannot both belong to `Γ`.
   * (ii) SUBSTANTIVE.
   * (iv) Non-trivially met whenever `Consistent Γ` holds (e.g., `[atom 0]`).

6. **`thesis_stays`**
   * (i) For any `thesis`, `prop`, `ans`, and `n`, `thesis` is a member of `stage thesis prop ans n`.
   * (ii) SUBSTANTIVE (simple induction).

7. **`no_answer_on_inconsistent_commitments`**
   * (i) For any unsatisfiable list `Γ` and any sentence `a`, there is no answer `r` such that `RespectsRelevance Γ a r`.
   * (ii) SUBSTANTIVE (follows from explosion of classical `Follows`).
   * (iv) Met whenever `Γ` is unsatisfiable, e.g. `stage` at step 2 in `thesis_only_relevance_can_lose_consistency`.

8. **`endless_rule_following_implies_consistency`**
   * (i) For any `thesis`, `prop`, and `ans`, if `RespectsRelevance` holds at every step `n : Nat`, then `stage thesis prop ans n` is satisfiable at every step `n` (without assuming `Consistent [thesis]`).
   * (ii) SUBSTANTIVE.
   * (iv) Met in `rules_can_always_be_followed` (via `burley_respects_relevance`).

9. **`burley_answer_is_unique`**
   * (i) For any `K`, `Γ`, `a`, and answers `r, r'`, if both `Burley K Γ a r` and `Burley K Γ a r'` hold, then `r = r'`.
   * (ii) SUBSTANTIVE.
   * (iv) Met whenever `Consistent Γ` and `¬ (K a ∧ K (not a))`, by `burleyAnswer_follows_rules`.

10. **`burleyAnswer_follows_rules`**
    * (i) For any `K`, `Γ`, and `a`, if `Γ` is satisfiable and `K` does not hold of both `a` and `not a`, then `burleyAnswer K Γ a` satisfies `Burley K Γ a`.
    * (ii) SUBSTANTIVE.
    * (iv) Met in `false_thesis_survives`.

11. **`rules_can_always_be_followed`**
    * (i) For any `K` that never holds of both `a` and `not a`, any satisfiable `[thesis]`, and any proposal stream `prop`, there exists an answer stream `ans` satisfying `Burley K` at every step `n`.
    * (ii) SUBSTANTIVE.
    * (iii) The witness is `burleyRun K thesis prop`, the deterministic step-by-step evaluation of Burley's priority rules; any proponent of Burley's obligationes would accept this as the intended respondent strategy.
    * (iv) Non-trivially met in `false_thesis_survives`.

12. **`rules_can_be_followed_against_any_opponent`**
    * (i) Under the same hypotheses on `K` and `thesis`, against any history-dependent opponent `opp : List (Sent × Answer) → Sent`, at every step `n` of `play K opp thesis`, the commitment set is satisfiable and `burleyAnswer` satisfies `Burley K` for the opponent's next proposal.
    * (ii) SUBSTANTIVE.
    * (iv) Non-trivially met for any consistent thesis and sound `K` (e.g. `K = fun _ => False` or `false_thesis_survives`).

13. **`consistent_thesis_survives`**
    * (i) If `fact : Nat → Bool` is a valuation, every sentence in `K` is true under `fact`, and `[thesis]` is satisfiable, then (1) against every `prop` there is an infinite `Burley K`-compliant `ans`, and (2) every finite `Burley K`-compliant run stays satisfiable and retains `thesis`.
    * (ii) SUBSTANTIVE (packages earlier results using truth in `fact` to discharge `K`-non-contradiction).
    * (iv) Non-trivially met in `false_thesis_survives`.

14. **`false_thesis_survives`**
    * (i) There exist `fact`, `K`, and `thesis` such that `thesis` is false in `fact`, `K` contains only sentences true in `fact`, `K (not thesis)` holds, some sentence and its negation are both unknown in `K`, and yet `Burley K` can always be followed infinitely while keeping every finite stage satisfiable and containing `thesis`.
    * (ii) SUBSTANTIVE.
    * (iii) Witness: `fact = fun _ => false`, `thesis = atom 0`, `K = (· = not (atom 0))` (with `atom 1` witnessing partial ignorance); this is a clean, non-degenerate toy instance of defending a known-false contingent atomic thesis, though `K` is syntactically rigid (`K` knows *only* `¬atom 0`, not even logical equivalents like `¬¬¬atom 0` or `¬atom 1` which is also true in `fact`).

15. **`thesis_only_relevance_can_lose_consistency`**
    * (i) There exist `fact`, satisfiable `[thesis]`, `prop`, and `ans` such that at every step `n`, `ans n` satisfies `Burley (eval fact · = true)` evaluated against `[thesis]` *alone* (rather than the accumulating stage), yet `stage thesis prop ans 2` is unsatisfiable.
    * (ii) SUBSTANTIVE.
    * (iii) Witness: `fact = fun _ => false`, `thesis = atom 0`, `prop 0 = ¬atom 0 ∨ atom 1` (conceded as true in `fact`), `prop 1 = atom 1` (denied because `¬atom 1` is true in `fact`), yielding `[¬atom 1, ¬atom 0 ∨ atom 1, atom 0]`; anyone studying medieval *nova responsio* (Swyneshed's thesis-only relevance) would recognize this exact standard counterexample! (Note, however, that in historical *nova responsio*, consistency of the *total* commitment set wasn't claimed—Swyneshed famously allowed conceding `a` and `b` while denying `a ∧ b`, as formalized right below in `two_conceded_and_their_conjunction_denied`.)

16. **`consistency_from_two_conditions`**
    * (i) Over any abstract sentence type `S` with `neg`, `Con`, and `Fol`, if (A) adding a `Fol`-consequence to a `Con` list preserves `Con`, and (B) whenever neither `a` nor `neg a` follows from a `Con` list, adding either `a` or `neg a` preserves `Con`, then starting from a `Con` singleton `[thesis]`, any run respecting `(Fol → concede) ∧ (Fol ∘ neg → deny)` stays `Con` at every step `n`.
    * (ii) SUBSTANTIVE.
    * (iv) Non-trivially met by classical propositional logic (`truth_tables_meet_first_condition`, `truth_tables_meet_second_condition`).

17. **`three_valued_denial_loses_consistency`**
    * (i) In the 3-element semantic algebra `(Fin 3, neg3, Con3, Fol3)`, there exist `thesis`, `prop`, and `ans` such that `Con3 [thesis]` holds and `ans 0` respects relevance for `(Fol3, neg3)` at step `0`, yet `Con3` fails at step `1`.
    * (ii) SUBSTANTIVE (but **NAME OVERPROMISES**; see Section D).
    * (iii) Witness: `thesis = 2` (true), `prop 0 = 1` (indeterminate/middle), `ans 0 = deny`, which commits `neg3 1 = 0` (false), making `meet3 [0, 2] = 0` (`¬Con3`). A proponent of standard three-valued logic (Kleene $K_3$, Łukasiewicz $Ł_3$, Priest $LP$) would **object** that `neg3 1 = 0` is *Heyting/Gödel* negation, not symmetric three-valued negation (`neg 1 = 1`), and furthermore `ans 0 = deny` was unforced (neither `1` nor `neg3 1 = 0` followed from `[2]`, so the respondent gratuitously denied an independent truth-value-1 sentence rather than doubting it!).

---

#### FILE 2

18. **`link_leads_back`**
    * (i) If `NoOrder link` holds and `link a b` holds, then `Dep link b a` holds.
    * (ii) IMMEDIATE (by classical double negation from definitions of `NoOrder` and `Before`).
    * (iv) Non-trivially met in `mutual_pair` and `three_claim_circle`.

19. **`joined_gives_mutual_dependence`**
    * (i) If `NoOrder link` holds and `Joined link a b` holds, then either `a = b` or both `Dep link a b` and `Dep link b a` hold.
    * (ii) SUBSTANTIVE (induction on `Joined`).
    * (iv) Non-trivially met in `three_claim_circle`.

20. **`no_order_only_if_all_depend`**
    * (i) For any `link : C → C → Prop`, if `HeldTogether link` and `NoOrder link` both hold, then `AllDepend link` holds.
    * (ii) SUBSTANTIVE (a clean graph-theoretic lemma: a weakly connected digraph whose reachability relation is symmetric is strongly connected).
    * (iv) Non-trivially met in `three_claim_circle`.

21. **`all_depend_gives_no_order`**
    * (i) For any `link`, if `AllDepend link` holds, then `NoOrder link` holds.
    * (ii) SUBSTANTIVE.
    * (iv) Non-trivially met in `three_claim_circle`.

22. **`all_depend_iff_held_together_and_no_order`**
    * (i) For any `link : C → C → Prop`, `AllDepend link` holds iff both `HeldTogether link` and `NoOrder link` hold.
    * (ii) SUBSTANTIVE (combines the previous lemmas).

23. **`before_is_a_strict_order`**
    * (i) For any `link`, `Before link` is irreflexive (`∀ a, ¬ Before link a a`) and transitive (`∀ a b c, Before link a b → Before link b c → Before link a c`).
    * (ii) SUBSTANTIVE (strict preorder quotient of reachability `Dep`).

24. **`mutual_pair`**
    * (i) There exists a relation `link` on `Bool` such that `link true false`, `HeldTogether link`, `NoOrder link`, and `AllDepend link` all hold.
    * (ii) SUBSTANTIVE.
    * (iii) Witness: `link a b := (a ≠ b)` on `Bool` (a symmetric 2-cycle `true ↔ false`), acceptable as the minimal 2-element example of mutual dependence.

25. **`chain_pair`**
    * (i) There exists a relation `link` on `Bool` such that `HeldTogether link` and `Before link false true` hold, while `NoOrder link` and `AllDepend link` fail.
    * (ii) SUBSTANTIVE.
    * (iii) Witness: `link a b := (a = true ∧ b = false)` on `Bool` (a single directed arrow `true → false`, where `false` is `Before` `true` because `true` depends on `false`), acceptable as the minimal 2-element directed chain.

26. **`two_separate_pairs`**
    * (i) For `twoPairs` on `Bool × Bool`, there is a linked pair of distinct elements and `NoOrder twoPairs` holds, while `HeldTogether twoPairs` and `AllDepend twoPairs` both fail.
    * (ii) SUBSTANTIVE.

27. **`three_claim_circle`**
    * (i) There exists a relation `link` on `Three` that is asymmetric (`link a b → ¬ link b a`), yet satisfies `HeldTogether link`, `NoOrder link`, and `AllDepend link`.
    * (ii) SUBSTANTIVE.
    * (iii) Witness: `circle` (`first → second → third → first`), a genuine, standard 3-cycle showing one-way direct links can still yield mutual transitive dependence and no strict order.

28. **`reasons_cost_with_a_link`**
    * (i) For any `R : Reasons` and ternary `before`, if `OneWayReasonOrders R before` holds and there exist `x, y` with `R.link x y`, then `LinksAreReasons R`, `Asymmetric R`, and `NothingOrdered R before` cannot all three hold.
    * (ii) IMMEDIATE (near-tautological modus ponens: a link gives a reason `r`, `Asymmetric` makes `r` one-way, `OneWayReasonOrders` turns a one-way reason into `before`, contradicting `NothingOrdered`).
    * (iv) Non-trivially met, e.g. via `order_exit`.

29. **`no_circle_gives_asymmetry`**
    * (i) For any `R : Reasons`, if `NoCircle R` holds, then `Asymmetric R` holds.
    * (ii) SUBSTANTIVE (a 2-cycle `reason g x y` and `reason g y x` gives a 2-step cycle `Dep (restsOn R g) x x`).
    * (iv) Met in `order_within_arguments_is_not_order_overall`.

30. **`reason_orders_without_circles`**
    * (i) For any `R : Reasons` satisfying `NoCircle R`, whenever `R.reason g x y` holds, `OrderedIn R g x y` holds.
    * (ii) SUBSTANTIVE.
    * (iv) Met in `order_within_arguments_is_not_order_overall`.

31. **`circle_free_reasons_cost`**
    * (i) For any `R : Reasons`, if `NoCircle R` and `LinksAreReasons R` hold and there exist `x, y` with `R.link x y`, then there exist `g, x, y` such that `OrderedIn R g x y`.
    * (ii) SUBSTANTIVE (direct corollary of `LinksAreReasons` + `reason_orders_without_circles`).
    * (iv) Met in `order_within_arguments_is_not_order_overall`.

32. **`three_step_circle`**
    * (i) There exists `R : Reasons` having at least one link such that `LinksAreReasons R`, `Asymmetric R`, and `NothingOrdered R (OrderedIn R)` all hold, while `OneWayReasonOrders R (OrderedIn R)` fails.
    * (ii) SUBSTANTIVE.
    * (iii) Witness: `Claim = Three`, `Argument = Unit` (a single argument!), and both `link x y` and `reason () x y` set to `circle y x` (a 3-cycle within that single argument); acceptable as showing pairwise asymmetry does not rule out 3-cycles, which destroy `OrderedIn`.

33. **`order_within_arguments_is_not_order_overall`**
    * (i) There exists `R : Reasons` with a link, `LinksAreReasons R`, and `NoCircle R`, such that two arguments `g, g'` order two claims `x, y` in opposite directions (`OrderedIn R g x y` and `OrderedIn R g' y x`), and the union relation `(fun y x => ∃ g, R.reason g x y)` has `NoOrder`.
    * (ii) SUBSTANTIVE.
    * (iii) Witness: `Claim = Bool`, `Argument = Bool`, `link x y := (x ≠ y)`, and `reason g x y := (x = g ∧ y ≠ g)` (argument `true` says `true → false`; argument `false` says `false → true`). Acceptable as a minimal 2-claim illustration of argument-relativized acyclicity vs. global circularity, though toy-sized (`Claim = Argument = Bool`).

34. **`no_order_among_links_with_circle_free_reasons`**
    * (i) There exists `R : Reasons` such that `HeldTogether R.link`, `NoOrder R.link`, `∃ x y, R.link x y`, `LinksAreReasons R`, `Asymmetric R`, and `NoCircle R` all hold simultaneously.
    * (ii) SUBSTANTIVE (though **borderline DEGENERATE / LOOSELY COUPLED** in how `link` relates to `reason`; see Section D).
    * (iii) Witness: The exact same 2-element `Bool` model as #33 (`link` is `x ≠ y`, `reason true` is `true → false`, `reason false` is `false → true`). Even worse, because `LinksAreReasons` only requires `link x y → ∃ g, reason g x y ∨ reason g y x` (an *undirected* disjunction!), a model with *only one* argument `Unit` and *only one* reason `true → false` would *also* satisfy every single conjunct of this theorem while `link` is symmetric `x ≠ y`! Someone expecting `link` to be generated by or directionally aligned with `reason` would object to that loose coupling, though the chosen witness at least gives reasons in both directions via two separate arguments.

35. **`no_circle_iff_asymmetry_and_third_premise`**
    * (i) For any `R : Reasons`, `NoCircle R` holds iff both `Asymmetric R` and `OneWayReasonOrders R (OrderedIn R)` hold.
    * (ii) SUBSTANTIVE (clean equivalence characterizing per-argument acyclicity).

---

### C. Other Theorems: Vacuous, Degenerate Witness, or Overpromising Names

* **`rome_and_the_bishop` (File 1)** — *DEGENERATE WITNESS / NAME OVERPROMISES*: The name evokes a rich medieval *obligationes* sophisma (e.g., "You are in Rome" / "You are the bishop"), but the statement merely asserts the existence of two distinct propositional atoms (`atom 0`, `atom 1`) both false under `fun _ => false`, logically independent of `[atom 0]`.
* **`two_conceded_and_their_conjunction_denied` (File 1)** — *DEGENERATE WITNESS (mild)*: One of the two "conceded" sentences `a` and `b` is chosen to be the thesis itself (`a = thesis = atom 0`, `b = ¬atom 0 ∨ atom 1`); the theorem is still true for two genuinely non-thesis proposals (e.g., `a = atom 0 ∨ atom 1`, `b = ¬atom 0 ∨ atom 1`), which would be a much cleaner witness of Swyneshed's conjunction anomaly.
* **`three_values_meet_first_condition` / `three_values_fail_second_condition` (File 1)** — *NAME OVERPROMISES*: "three_values" refers only to one specific 3-valued matrix (Gödel/Heyting negation `neg3 1 = 0` with single designated value `2` in `Fol3`, yet *two* non-zero values `{1, 2}` allowed in `Con3`!), not three-valued logics in general (such as Kleene $K_3$, Łukasiewicz $Ł_3$, or $LP$).
* **`order_can_be_withheld_iff_reasons_are_returned` (File 2)** — *DEGENERATE WITNESS (right-to-left direction)*: The `←` direction proves `∃ before, OneWayReasonOrders R before ∧ NothingOrdered R before` by picking the empty relation `before := fun _ _ _ => False`, which makes `OneWayReasonOrders` *vacuously* true because the right-hand hypothesis (`reason g x y → reason g y x`) ensures the antecedent `reason g x y ∧ ¬ reason g y x` can never hold.
* **`asymmetry_exit`, `reasons_exit`, `third_premise_cannot_be_deleted`, `without_links_or_reasons_all_three_hold` (File 2)** — *DEGENERATE WITNESSES*: All four independence/consistency witnesses set `before` (or `link` and `reason` in `without_links_or_reasons_all_three_hold`) to `fun _ _ _ => False`, satisfying `OneWayReasonOrders`, `LinksAreReasons`, or `Asymmetric` vacuously via false antecedents. (For independence proofs—`asymmetry_exit`, `reasons_exit`, `third_premise_cannot_be_deleted`—degenerate countermodels are mathematically standard, though `without_links_or_reasons_all_three_hold` explicitly flags its own emptiness in its name.)

*(No theorem in either file has contradictory/unsatisfiable hypotheses—i.e., none is strictly VACUOUS as a universally quantified theorem.)*

---

### D. Most Important Findings (Ranked)

1. **`three_valued_denial_loses_consistency` (File 1) tests an asymmetric Heyting/Gödel matrix with mismatched `Con3`/`Fol3` and an unforced denial, NOT standard three-valued logic.**
   In `Con3`, both `1` and `2` count as "consistent" (`meet3 Γ ≠ 0`), meaning `{1, 2}` act like designated/tolerable values, yet `neg3 1 = 0` sends the middle value to `0` (absolute falsity) rather than `1`! Moreover, in the counterexample (`thesis = 2`, `prop 0 = 1`), neither `1` nor `neg3 1 = 0` follows from `[2]`, so a Burley-style respondent who *doubted* indeterminate propositions (`ans 0 = doubt`) would never lose consistency; consistency is lost only because `RespectsRelevance` permits *gratuitously denying* an independent value-1 sentence. Even more tellingly, if one uses Kleene/Łukasiewicz negation (`negK 1 = 1`, `negK 0 = 2`, `negK 2 = 0`) with `Con3` and `Fol3`, **both** conditions of `consistency_from_two_conditions` actually **hold**! (See Lean test
