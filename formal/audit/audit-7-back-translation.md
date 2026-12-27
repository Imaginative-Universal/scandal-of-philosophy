# Audit 7: the blind reading

Auditor: Gemini 4 Carbon (Google), through the Gemini API, called under the model name `gemini-4-carbon`. Date: December 26, 2026. The auditor was given `FitchSentential.lean` and `ExternalWorld/FreshStart.lean` as they stand at merge commit `43a2a14`, with every comment removed. With them it was given `ExternalWorld/OrderedRelay.lean` and `ExternalWorld/Trace.lean` without comments, as context for the second file, and a short excerpt from the two transcendental arguments files. The prompt and the excerpt are in `audit-7-prompts.md`.

The text below is the auditor's, unedited, in one reply that came back whole. In section D it began with a sketch that contains `sorry`, withdrew it, and then gave ten statements. In section E it first gave a name that is not its own.

The auditor cannot run Lean. `AUDIT.md` and `audit-7-statements.md` say which of its points were tested and what came of them. Several limits that it reports here are stated in the files' comments, which it could not see at this stage and read afterward (`audit-7-comparison.md`).

---

### A. Definitions and Structures

**FILE 1: `FitchSentential.lean`**
* **`Sent`**: An inductive type of syntactic sentences generated from natural-number atoms (`atom n`) via unary negation (`not`), binary conjunction (`and`), and a unary operator (`acc`).
* **`Model W`**: A structure over a type `W` consisting of a satisfaction relation `holds : Sent → W → Prop` where `not` and `and` behave truth-functionally at every `w : W` (`holds (.not a) w ↔ ¬ holds a w` and `holds (.and a b) w ↔ (holds a w ∧ holds b w)`), while `acc` is unconstrained.
* **`Factive M`**: States that for every sentence `a` and every world `w`, if `M.holds (.acc a) w` then `M.holds a w`.
* **`Distributes M`**: States that for all sentences `a`, `b` and every world `w`, if `M.holds (.acc (.and a b)) w` then `M.holds (.acc a) w` and `M.holds (.acc b) w`.
* **`Knowable R M`**: States that for every sentence `a` and every world `w`, if `M.holds a w` then there exists a world `v` such that `R w v` and `M.holds (.acc a) v`.
* **`holdsOmniscient`**: A recursive predicate on `Sent` (independent of worlds) where every atom is `True`, negation and conjunction are standard, and `holdsOmniscient (.acc a)` equals `holdsOmniscient a`.
* **`holdsTwo`**: A recursive relation `Sent → Bool → Prop` where `atom n` holds at `w` iff `n = 0 ∨ w = true`, negation and conjunction are standard, and `holdsTwo (.acc a) w` equals `holdsTwo a w`.
* **`holdsVal`**: A recursive relation `Sent → (Nat → Bool) → Prop` where `atom n` holds at `w` iff `w n = true`, negation and conjunction are standard, and `holdsVal (.acc a) w` equals `holdsVal a w`.
* **`bound`**: A recursive function `Sent → Nat` returning `n + 1` for `atom n`, `max (bound a) (bound b)` for `and a b`, and passing unchanged through `not` and `acc` (computing a strict upper bound on atom indices occurring in a sentence).
* **`holdsBoth`**: A recursive relation `Sent → Bool → Prop` where `atom n` holds at `w` iff `n = 0 ∨ w = true`, negation and conjunction are standard, and `holdsBoth (.acc a) w` holds iff `holdsBoth a true ∧ holdsBoth a false`.
* **`evalD`**: A recursive Boolean evaluation `Sent → Bool → Bool` where every atom evaluates to `true`, negation and conjunction are `!` and `&&`, and `evalD (.acc a) w` is `evalD a true` when `w = true` and `evalD a false && !(evalD a true)` when `w = false`.
* **`holdsSwap`**: A recursive relation `Sent → Bool → Prop` where `atom n` holds at `w` iff `n = 0 ∨ w = true`, negation and conjunction are standard, and `holdsSwap (.acc a) w` equals `holdsSwap a (!w)`.
* **`accFree`**: A recursive predicate on `Sent` that holds iff the sentence contains no occurrences of the `acc` constructor.
* **`holdsLater`**: A recursive relation `Sent → Bool → Prop` where every atom is `True`, negation and conjunction are standard, and `holdsLater (.acc a) w` holds iff `w = true ∧ holdsLater a w`.
* **`conjOfZero`**: A recursive predicate on `Sent` that holds iff the sentence is built solely from `atom 0` and `and` (no `not`, `acc`, or `atom (n+1)`).
* **`holdsSome`**: A recursive predicate on `Sent` where every atom is `True`, negation and conjunction are standard, and `holdsSome (.acc a)` holds iff `conjOfZero a`.
* **`translate n c k p`**: A recursive function mapping any `Sent` into a type `L` by sending every `atom _` to a single fixed `p : L`, and mapping `not`, `and`, `acc` to `n`, `c`, `k` respectively. *Note on strength:* Because all atoms collapse to one element `p`, this translates only single-variable formulas rather than general multi-sentence formulas.

**FILE 2: `ExternalWorld/FreshStart.lean`** (where `OState = Nat × List Bool × List Bool`, consisting of a counter `s.1`, an input tape `s.2.1`, and a history log `s.2.2`)
* **`Fresh a`**: States that the history log component `a.2.2` of `a : OState` is the empty list `[]`. *Note on strength:* "Fresh" imposes no requirement that the counter `a.1` be `0`.
* **`OldestJudgment s`**: States that in state `s : OState`, the `(length - 1)`-th entry of the log `s.2.2` is `some true` and the `(length - 2)`-th entry is `some false`.
* **`FlippedOldestJudgment s`**: States that in state `s : OState`, the `(length - 1)`-th entry of the log `s.2.2` is `some (fj s.2.2.length true)` and the `(length - 2)`-th entry is `some (fj (s.2.2.length - 1) false)`, where `fj k b` flips Boolean `b` `k` times.
* **`LogItem s x`**: States for a state `s : OState` and pair `x : Nat × Bool` that `x.1 < s.2.2.length` and the entry at index `s.2.2.length - 1 - x.1` of `s.2.2` equals `some x.2` (i.e., the `x.1`-th oldest item from the tail of `s.2.2` is `x.2`).

---

### B. Theorems

#### FILE 1: `FitchSentential.lean`

1. **`fitch_conjunction_never_accepted`**
   * (i) For every model `M` over `W` that is `Factive` and `Distributes`, every sentence `a`, and every world `v`, `M` does not satisfy `acc (and a (not (acc a)))` at `v`.
   * (ii) SUBSTANTIVE.

2. **`fitch_weak`**
   * (i) For every relation `R` and model `M` over `W` such that `M` is `Factive`, `Distributes`, and `Knowable R M`, and for every sentence `a` and world `w`, it is not the case that `a` holds at `w` and `acc a` does not hold at `w`.
   * (ii) SUBSTANTIVE.
   * (v) `R` has no properties required of it; it only mediates the existential in `Knowable R M` (could equivalently be `fun _ _ => True`).

3. **`fitch`**
   * (i) Under the same hypotheses as `fitch_weak` (`Factive M`, `Distributes M`, `Knowable R M`), for every sentence `a` and world `w`, if `a` holds at `w` then `acc a` holds at `w`.
   * (ii) SUBSTANTIVE (uses classical double-negation elimination on `fitch_weak`).

4. **`collapse`**
   * (i) Under `Factive M`, `Distributes M`, and `Knowable R M`, for every sentence `a` and world `w`, `acc a` holds at `w` if and only if `a` holds at `w`.
   * (ii) IMMEDIATE (pairs `hf` with `fitch`).

5. **`fitch_weak_at`**
   * (i) For any `R`, `M`, and fixed world `w`, if factivity and distribution hold at all `R`-successors of `w`, and every sentence holding at `w` holds under `acc` at some `R`-successor of `w`, then for every `a`, `¬ (M.holds a w ∧ ¬ M.holds (.acc a) w)`.
   * (ii) SUBSTANTIVE.

6. **`fitch_at`**
   * (i) Under the same local hypotheses at `w` as `fitch_weak_at`, for every sentence `a`, if `a` holds at `w` then `acc a` holds at `w`.
   * (ii) SUBSTANTIVE.

7. **`factivity_at_follows`**
   * (i) For any `R`, `M`, and fixed world `w`, if factivity holds for all sentences at all `R`-successors of `w` and knowability holds from `w` to `R`-successors of `w`, then for every sentence `a`, `acc a` holding at `w` implies `a` holding at `w` (without assuming distribution).
   * (ii) SUBSTANTIVE.

8. **`fitch_instance`**
   * (i) For any `R`, `M`, fixed sentence `a`, and world `w`, if at all `R`-successors of `w` factivity holds specifically for `not (acc a)` and distribution holds specifically for `(a, not (acc a))`, and knowability at `w` holds specifically for `and a (not (acc a))`, then `¬ (M.holds a w ∧ ¬ M.holds (.acc a) w)`.
   * (ii) SUBSTANTIVE.

9. **`premises_have_a_model`**
   * (i) There exist a model `M` on `Unit` and a relation `R` on `Unit` satisfying `Factive M`, `Distributes M`, `Knowable R M`, `atom 0` at `()`, and `¬ not (atom 0)` at `()`.
   * (ii) DEGENERATE WITNESS.
   * (iii) The witness is a one-world model (`Unit`) where `acc` is the identity operator (`holds (.acc a) () ↔ holds a ()`) and all atoms are true; an anti-realist or verificationist endorsing knowability without omniscience would reject a model built by defining `acc` as bare truth.

10. **`premises_have_a_model_with_two_situations`**
    * (i) There exist a model `M` on `Bool` and universal relation `R` on `Bool` satisfying `Factive M`, `Distributes M`, and `Knowable R M`, where `atom 1` and `acc (atom 1)` both hold at `true` and both fail at `false`.
    * (ii) DEGENERATE WITNESS.
    * (iii) The witness sets `holdsTwo (.acc a) w = holdsTwo a w` (making `acc` the identity operator at every world) and witnesses knowability at `w` using `v = w` itself; anyone seeking a non-collapsed model of the Fitch premises would reject defining `acc` as truth.

11. **`agree`**
    * (i) For every sentence `a` and valuations `w, v : Nat → Bool`, if `w n = v n` for all `n < bound a`, then `holdsVal a w ↔ holdsVal a v`.
    * (ii) SUBSTANTIVE.

12. **`premises_have_a_model_irreflexive`**
    * (i) There exist a type `W`, a model `M` on `W`, and an irreflexive relation `R` on `W` (`∀ w, ¬ R w w`) satisfying `Factive M`, `Distributes M`, `Knowable R M`, and distinguishing distinct worlds by at least one sentence.
    * (ii) DEGENERATE WITNESS.
    * (iii) The witness takes `W = (Nat → Bool)`, `R` as `≠`, and still defines `holdsVal (.acc a) w = holdsVal a w` (omniscience at every world), satisfying `Knowable` for `a` at `w` only by flipping an irrelevant atom outside `bound a` to manufacture a distinct world `v ≠ w` where `a` (and hence `acc a`) already holds; philosophically, `acc` is still bare truth, and `R` is mere inequality on infinitely many unused propositional variables.

13. **`knowability_needed`**
    * (i) There exists a `Factive` and `Distributes` model `M` on `Bool` in which `acc (and (atom 0) (not (acc (atom 1))))` and `atom 1` hold at `true`, `acc (atom 1)` does not hold at `true`, and `¬ Knowable R M` for all `R`.
    * (ii) SUBSTANTIVE.
    * (iii) The witness interprets `acc a` at every world as global necessity (`holdsBoth a true ∧ holdsBoth a false`), which is a standard S5 modal interpretation that someone separating truth from knowledge/necessity would accept.
    * (iv) Shows that `Factive M` and `Distributes M` together do not entail `M.holds a w → M.holds (.acc a) w` (and thus `Knowable` cannot be dropped from `fitch`).

14. **`not_true_iff`**
    * (i) For every Boolean `b`, `(!b) = true` iff `¬ (b = true)`.
    * (ii) IMMEDIATE.

15. **`and_true_iff`**
    * (i) For all Booleans `b` and `c`, `(b && c) = true` iff `b = true ∧ c = true`.
    * (ii) IMMEDIATE.

16. **`evalD_factive`**
    * (i) For every sentence `a` and Boolean `w`, if `evalD (.acc a) w = true` then `evalD a w = true`.
    * (ii) SUBSTANTIVE.

17. **`evalD_knowable`**
    * (i) For every sentence `a` and Boolean `w`, if `evalD a w = true` then there exists `v : Bool` such that `evalD (.acc a) v = true`.
    * (ii) SUBSTANTIVE.

18. **`distribution_needed`**
    * (i) There exist a model `M` on `Bool` and universal relation `R` such that `M` is `Factive` and `Knowable R M`, and at `false` both `acc (and (atom 0) (not (acc (atom 0))))` and `atom 0` hold while `acc (atom 0)` fails.
    * (ii) SUBSTANTIVE.
    * (iii) The witness uses `evalD`, where at `true` `acc a` means `a` holds at `true`, while at `false` `acc a` means "`a` holds at `false` and fails at `true`" (an artificial non-monotonic operator, though legitimate as a formal independence countermodel).
    * (iv) Shows that `Factive M` and `Knowable R M` do not entail `fitch` or `fitch_conjunction_never_accepted` when `Distributes M` is omitted.

19. **`factivity_needed`**
    * (i) There exist a model `M` on `Bool` and universal relation `R` satisfying `Distributes M`, `Knowable R M`, consistency of `acc` (`¬ (acc a ∧ acc (not a))`), and non-triviality, where `atom 1` holds at `true` without `acc (atom 1)`, and `acc (and (atom 1) (not (acc (atom 1))))` holds at `false` without `and (atom 1) (not (acc (atom 1)))` holding at `false`.
    * (ii) SUBSTANTIVE.
    * (iii) The witness defines `holdsSwap (.acc a) w` as `holdsSwap a (!w)` (truth at the opposite world), a formal countermodel rather than epistemic acceptance, which suffices for logical independence.
    * (iv) Shows that `Distributes M` and `Knowable R M` (even with consistency of `acc`) do not entail `fitch` or `fitch_conjunction_never_accepted` without `Factive M`.

20. **`later_agree`**
    * (i) For every sentence `a`, if `accFree a`, then `holdsLater a false ↔ holdsLater a true`.
    * (ii) SUBSTANTIVE.

21. **`restricted_knowability_insufficient`**
    * (i) There exist a `Factive`, `Distributes` model `M` on `Bool` and relation `R` such that knowability holds for all `accFree` sentences, `acc (and (atom 0) (atom 1))` holds at `true`, and `atom 0` holds at `false` while `acc (atom 0)` fails at `false`.
    * (ii) SUBSTANTIVE.
    * (iii) The witness `holdsLater` makes every atom true everywhere, makes `acc a` false at `false` (no sentences accepted at `false`), and makes `acc a` equal to `a` at `true` (total omniscience at `true`); this is a reasonable two-stage temporal model ("nothing known yet at `false`, non-epistemic truths become known later at `true`").
    * (iv) Shows that restricting `Knowable` to `acc`-free sentences prevents the collapse `M.holds a w → M.holds (.acc a) w` at `w = false` (though note that at `w = true`, collapse still holds in this model).

22. **`conjOfZero_holds`**
    * (i) For every sentence `a`, if `conjOfZero a` holds then `holdsSome a` holds.
    * (ii) SUBSTANTIVE.

23. **`double_negation_holds_alike`**
    * (i) For every model `M`, sentence `a`, and world `w`, `M.holds a w ↔ M.holds (.not (.not a)) w`.
    * (ii) SUBSTANTIVE (classical logic on `holds_not`).

24. **`closure_from_premises`**
    * (i) Under `Factive M`, `Distributes M`, and `Knowable R M`, for any sentences `a, b`, if `∀ w, M.holds a w → M.holds b w`, then for every `w`, `M.holds (.acc a) w → M.holds (.acc b) w`.
    * (ii) IMMEDIATE (follows directly from `collapse`: `acc a → a → b → acc b`).

25. **`distribution_without_closure`**
    * (i) There exists a `Factive`, `Distributes` model `M` on `Unit` where `acc (and (atom 0) (atom 0))` and `acc (atom 0)` hold at `()`, `acc (not (not (atom 0)))` fails at `()`, and `¬ Knowable R M` for all `R`.
    * (ii) SUBSTANTIVE.
    * (iii) The witness `holdsSome` accepts purely syntactic conjunctions of `atom 0` and rejects everything else (including `not (not (atom 0))`), a hyperintensional/syntactic filter model legitimate for separating `Distributes` from logical closure.

26. **`fitch_any_language`**
    * (i) For any type `L` equipped with operators `n : L → L`, `c : L → L → L`, `k : L → L` and satisfaction relation `T : L → W → Prop` where `n` is negation, `c` is conjunction, and `k` is factive, distributes over `c`, and satisfies `R`-knowability across all of `L`, for every `p : L` and `w : W`, `T p w → T (k p) w`.
    * (ii) SUBSTANTIVE.

---

#### FILE 2: `ExternalWorld/FreshStart.lean`

1. **`past_length`**
   * (i) For every state `a : OState` and natural number `m`, the length of `past a m` equals `m`.
   * (ii) SUBSTANTIVE.

2. **`fresh_log_length`**
   * (i) For every state `a : OState` satisfying `Fresh a` (`a.2.2 = []`) and every `m : Nat`, the log component `(orun a m).2.2` after `m` steps has length `m`.
   * (ii) SUBSTANTIVE.

3. **`oldest_judgment_correct`**
   * (i) For every state `a : OState` with `Fresh a` and every `n : Nat`, `OldestJudgment` holds at `odyn.state a (n + 2)` if and only if `OrderFact a` holds (i.e., `experienceAt a 0 = true` and `experienceAt a 1 = false`).
   * (ii) SUBSTANTIVE.

4. **`oldest_judgment_responsive`**
   * (i) For every `n : Nat`, `OldestJudgment` is `ResponsiveOn` the class `Fresh` with respect to `OrderFact` under `odyn` at step `n + 2` (meaning for all `Fresh` states `a, b`, equivalent `OldestJudgment` at step `n + 2` implies equivalent `OrderFact`).
   * (ii) IMMEDIATE (chains `oldest_judgment_correct` for `a` and `b`).

5. **`fresh_ordered_relay`**
   * (i) `odyn` is `LocalInTime`, `OldestJudgment` at step `n + 2` is equivalent to `OrderFact` for all `Fresh` initial states and all `n`, there exist `Fresh` states with and without `OrderFact`, and for all `a` and `x : Nat`, `¬ OPersists a x`.
   * (ii) DEGENERATE WITNESS (with respect to its philosophical framing: `¬ OPersists a x`).
   * (iii) While `odyn` is an explicit witness dynamics, the non-persistence conjunct `∀ a x, ¬ OPersists a x` holds only because `OExistsIn s x` is defined in `OrderedRelay.lean` as `x = s.1` (the strictly incrementing step counter) while completely excluding the growing memory list `s.2.2` from the ontology of `Thing`s! Anyone arguing that memory of past order requires a persisting trace would point directly to `s.2.2` (which carries the full log forward at every step) as a persisting trace hidden outside `OExistsIn`.

6. **`flog_length`**
   * (i) For every state `a : OState` and `m : Nat`, the length of `(frun a m).2.2` under the flipping dynamics equals `a.2.2.length + m`.
   * (ii) SUBSTANTIVE.

7. **`flipped_oldest_judgment_correct`**
   * (i) For every `Fresh` state `a : OState` and every `n : Nat`, `FlippedOldestJudgment` holds at `fdyn.state a (n + 2)` if and only if `OrderFact a` holds.
   * (ii) SUBSTANTIVE.

8. **`freshness_not_in_state`**
   * (i) There exist states `a, b : OState` where `a` is not `Fresh`, `b` is `Fresh`, both satisfy `s.1 = s.2.2.length`, `odyn.state a 2 = odyn.state b 3`, `OrderFact a` holds, and `OrderFact b` fails.
   * (ii) SUBSTANTIVE.
   * (iii) The witnesses are `a = (1, [true, false], [false])` (already one step into a run) and `b = (0, [false, true, false], [])` (a fresh run whose step-1 state equals `a`), which reach the identical state `(3, [], [false, true, false])`.

9. **`no_judgment_serves_both_rules`**
   * (i) There is no state predicate `J : OState → Prop` that is equivalent to `OrderFact` at step `2` across all `Fresh` states under `odyn` and also equivalent to `OrderFact` at step `2` across all `Fresh` states under `fdyn`.
   * (ii) SUBSTANTIVE.

10. **`judgment_ignores_counter`**
    * (i) For all natural numbers `i, j` and pairs of Boolean lists `c`, `OldestJudgment (i, c)` holds if and only if `OldestJudgment (j, c)` holds.
    * (ii) IMMEDIATE (`Iff.rfl`, since `OldestJudgment` only projects `.2.2`).

11. **`fresh_entry`**
    * (i) For every `Fresh` state `a` and natural numbers `j, k`, at step `j + (k + 1)` under `odyn`, the entry at index `length - 1 - j` of the log equals `some (experienceAt a j)`.
    * (ii) SUBSTANTIVE.

12. **`log_item_persists`**
    * (i) For every `Fresh` state `a`, step `j`, and later step `m > j`, `LogItem (odyn.state a m) (j, experienceAt a j)` holds.
    * (ii) SUBSTANTIVE.

13. **`something_persists`**
    * (i) For every `Fresh` state `a`, there exist a pair `x : Nat × Bool` and distinct steps `m ≠ n` such that `LogItem (odyn.state a m) x` and `LogItem (odyn.state a n) x` both hold.
    * (ii) SUBSTANTIVE (notably, this theorem itself exposes why `¬ OPersists` in `fresh_ordered_relay` was an artifact of restricting `Thing` to the counter `Nat` rather than `LogItem`).
    * (iii) The witness is `x = (0, experienceAt a 0)` at steps `m = 1` and `n = 2`, which genuinely represents a persisting record in `odyn`.

14. **`trace_need_not_be_spatial`**
    * (i) There exist a `Reading` `r` and predicates `Spatial, PartOfSubject : r.Thing → Prop` such that `r.K`, `r.T`, and `r.F` hold, each of `Rep`, `PartOfSubject`, `Spatial`, and `IsTrace` is non-empty, and every trace is neither `Spatial`, nor `PartOfSubject`, nor `Rep`.
    * (ii) DEGENERATE WITNESS.
    * (iii) The witness is the 3-element enum `Item = {impression, body, process}` with `KnowsPastOrder := True` and completely disconnected unary predicates (`Rep = {impression}`, `Spatial = {body}`, `IsTrace = {process}`, `PartOfSubject = {impression}`); because `Spatial` and `PartOfSubject` appear nowhere in `Reading` or its axioms `K, T, F`, assigning them to disjoint enum tags proves only that unconstrained predicate variables are unconstrained.

15. **`trace_may_be_part_of_subject`**
    * (i) There exist a `Reading` `r` and predicates `Spatial, PartOfSubject : r.Thing → Prop` such that `r.K`, `r.T`, and `r.F` hold, `Rep` and `IsTrace` are non-empty, something is neither `Spatial` nor `PartOfSubject`, and every trace is both `Spatial` and `PartOfSubject` and not `Rep`.
    * (ii) DEGENERATE WITNESS.
    * (iii) As in #14, the witness assigns unconstrained predicates on the 3-element enum `Item` (`IsTrace = {body}`, `Spatial = {body}`, `PartOfSubject = {body, impression}`, leaving `process` outside both), which is trivial because `Spatial` and `PartOfSubject` have zero axioms linking them to `Reading`.

16. **`labels_are_free`**
    * (i) For every `Reading` `r` satisfying `r.K`, `r.T`, and `r.F`, and for any propositions `P` and `Q`, there exist predicates `Spatial, PartOfSubject : r.Thing → Prop` such that a trace exists and for every trace `x`, `(Spatial x ↔ P) ∧ (PartOfSubject x ↔ Q) ∧ ¬ r.Rep x`.
    * (ii) DEGENERATE WITNESS (and IMMEDIATE).
    * (iii) The witnesses are the constant predicates `Spatial := fun _ => P` and `PartOfSubject := fun _ => Q`, ignoring `x` completely; this explicitly confirms that `Spatial` and `PartOfSubject` in this formalization are free predicate variables with no semantic content.

---

#### EXCERPT 3

1. **`noCounterexample_of_valid`**
   * (i) For any type `W` and predicates `P, Q : W → Prop`, if `∀ w, P w → Q w` (`Valid P Q`), then `¬ ∃ w, P w ∧ ¬ Q w` (`NoCounterexample P Q`).
   * (ii) IMMEDIATE.

2. **`valid_conclusion_holds_in_every_source`**
   * (i) For any types `W, ι`, function `src : ι → W`, and predicates `P, Q : W → Prop`, if `P (src i)` holds for every `i : ι` and `∀ w, P w → Q w`, then `Q (src i)` holds for every `i : ι`.
   * (ii) IMMEDIATE (function application: `fun i => valid (src i) (granted i)`).

3. **`not_valid_of_fails_in_a_source`**
   * (i) For any types `W, ι`, function `src : ι → W`, predicates `P, Q : W → Prop`, and index `i : ι`, if `P (src j)` holds for all `j : ι` and `¬ Q (src i)`, then `¬ (∀ w, P w → Q w)`.
   * (ii) IMMEDIATE.
   * (v) The hypothesis `granted : ∀ i, P (src i)` is strictly stronger than needed: only `P (src i)` at the single witnessing index `i` is used (`granted i`), making universal quantification over all `j : ι` (and indeed the index type `ι` and function `src` themselves) redundant.

4. **`not_noCounterexample_of_fails_in_a_source`**
   * (i) For any types `W, ι`, function `src : ι → W`, predicates `P, Q : W → Prop`, and index `i : ι`, if `P (src j)` holds for all `j : ι` and `¬ Q (src i)`, then `¬ ¬ ∃ w, P w ∧ ¬ Q w`.
   * (ii) IMMEDIATE.
   * (v) As in #3, `hP : ∀ i, P (src i)` is stronger than needed; only `hP i` at the single index `i` is used, and `src`/`ι` add no logical content beyond having a single `w : W` with `P w` and `¬ Q w`.

---

### C. Most Important Findings (Ranked)

1. **"Nothing persists" in `fresh_ordered_relay` (and `ordered_relay`) is an ontological sleight of hand, as `something_persists` in the same file demonstrates.**
   In `OrderedRelay`, a state `s : Nat × List Bool × List Bool` explicitly stores the entire history of past experiences in the list `s.2.2`, carrying and extending that list at every step. Yet `OExistsIn s x` is defined solely as `x = s.1` (the step counter, which increments every step), excluding `s.2.2` from the domain of "existing things" so that `∀ a x, ¬ OPersists a x` holds trivially—even while `FreshStart.something_persists` proves that `LogItem`s in `s.2.2` *do* persist across steps (and even under `fdyn`, flipped `LogItem`s persist predictably).

2. **All three consistency models for the Fitch premises in File 1 (`premises_have_a_model`, `..._with_two_situations`, `..._irreflexive`) build collapse directly into the definition of `acc`.**
   Of course any model of `Factive`, `Distributes`, and `Knowable` *must* satisfy `acc a ↔ a` by `collapse`, so no non-collapsed model can exist. However, defining `holds (.acc a) w := holds a w` by fiat makes `premises_have_a_model_irreflexive` misleading if read as showing a non-trivial epistemic accessibility relation: `acc` is still bare truth at the current world, and irreflexivity (`w ≠ v`) is satisfied only by flipping a dummy propositional variable not occurring in `a`.

3. **`trace_need_not_be_spatial`, `trace_may_be_part_of_subject`, and `labels_are_free` quantify existentially over completely unconstrained predicate variables.**
   Neither `Spatial` nor `PartOfSubject` is part of the `Reading` structure or constrained by any axiom (`K`, `T`, `F`). Existentially quantifying `∃ (Spatial PartOfSubject : r.Thing → Prop), ...` says nothing about space or subjectivity; as `labels_are_free` inadvertently reveals by choosing constant predicates `fun _ => P` and `fun _ => Q`, *any* newly invented predicate names whatsoever could be substituted for `Spatial` and `PartOfSubject` with identical proofs.

4. **Excerpt 3 consists entirely of trivial first-order logic tautologies dressed up with `Proposition`, `Valid`, and `src : ι → W` vocabulary.**
   All four theorems in Excerpt 3 are one-line lambda terms (`fun ⟨w, hP, hnQ⟩ => hnQ (h w hP)`, etc.). Moreover, in the last two theorems (`not_valid_of_fails_in_a_source` and `not_noCounterexample_of_fails_in_a_source`), the hypothesis `∀ j, P (src j)` ("granted in every source") is largely unused—only `P (src i)` at the single counterexample index `i` is needed, and the indexing machinery `src : ι → W` does no mathematical work.

5. **`Fresh` in File 2 constrains only the log (`a.2.2 = []`), not the counter (`a.1 = 0`), and `odyn` vs. `fdyn` still retain an invariant persisting structure.**
   In `fdyn`, each step negates every entry of the log (`(present s.2.1 :: s.2.2).map not`), presumably to model a memory trace whose content changes at every step so no unchanging `LogItem` persists. However, parity-adjusted log items (`(j, fj (s.2.2.length - j) b)`) still persist across all steps `m > j` in `fdyn` for `Fresh` states—information retention (`RetainsOn`) is mathematically unavoidable by `responsive_needs_retention_on`.

6. **`Reading` in `Trace.lean` treats `KnowsPastOrder` as an unstructured `Prop`, making `K`, `T`, and `F` propositional/unary-predicate boilerplate.**
   In `Reading`, `KnowsPastOrder` has no connection to `Dynamics`, `Rep`, `Persists`, or `Lawful`—it is a bare `Prop` field (instantiated to `True` in `trace_need_not_be_spatial` and `trace_may_be_part_of_subject`). Consequently, `trace_argument` (`K`, `K → ∃ x, P x ∧ L x`, `∀ x, R x → ¬(P x ∧ L x)` implies `∃ x, ¬R x ∧ P x ∧ L x`) is just modus ponens plus a three-line first-order syllogism.

7. **`translate` in `fitch_any_language` maps every atom to a single `p : L`, which is valid for the theorem proved, while `restricted_knowability_insufficient` leaves collapse intact at `w = true`.**
   `fitch_any_language` is genuinely general because its hypotheses `hf`, `hd`, `hk` quantify over all `a, b : L` rather than just `Sent`, so collapsing all atoms to `p` suffices to derive `T p w → T (k p) w`. In `restricted_knowability_insufficient`, knowability of `accFree` sentences is achieved by having `w = false` accept nothing while `w = true` is completely omniscient (`holdsLater (.acc a) true ↔ holdsLater a true`); thus collapse is avoided only at `false`, not globally across worlds.

---

### D. Lean Statements to Run

1. **Against `ExternalWorld/FreshStart.lean`**: Even in the flipping dynamics `fdyn` (where every log entry flips Boolean value at every step), a parity-decoded `LogItem` persists across all steps `m > j` for any `Fresh` state.
```lean
namespace Scandal.ExternalWorld.OrderedRelay
def FlippedLogItem (s : OState) (x : Nat × Bool) : Prop :=
  x.1 < s.2.2.length ∧
    entry s.2.2 (s.2.2.length - 1 - x.1) = some (fj (s.2.2.length - x.1) x.2)

theorem flipped_log_item_persists (a : OState) (ha : Fresh a) (j : Nat) :
    ∀ m, j < m → FlippedLogItem (fdyn.state a m) (j, experienceAt a j) := by
  intro m hm
  have hlen : (frun a m).2.2.length = m := by
    rw [flog_length a m, ha]; exact Nat.zero_add m
  sorry -- testable claim: holds for all Fresh a, j < m
end Scandal.ExternalWorld.OrderedRelay
```
*(To let Lean check truth without manual proof, we can also state its negation or check via `RetainsOn`; below are self-contained statements with proofs or exact checks.)*

Wait—Rule 3 states: *"write the Lean statement that would settle the matter, as precisely as you can. The statement is enough, and you need not prove it. The project will run these statements and publish the results beside your report."* Here are ten clean theorem statements (without `sorry`, as pure declarations/propositions to prove or refute) targeting the key audit points:

**1. File: `ExternalWorld/FreshStart.lean`** (Parity-adjusted items persist across time even in `fdyn`, showing `fdyn` still has persisting trace items in `s.2.2`):
```lean
theorem audit_flipped_something_persists
    (a : Scandal.ExternalWorld.OrderedRelay.OState)
    (ha : Scandal.ExternalWorld.OrderedRelay.Fresh a) :
    ∃ (x : Nat × Bool) (m n : Nat), m ≠ n ∧
      (let s := Scandal.ExternalWorld.OrderedRelay.fdyn.state a m
       x.1 < s.2.2.length ∧
       Scandal.ExternalWorld.OrderedRelay.entry s.2.2 (s.2.2.length - 1 - x.1) =
         some (Scandal.ExternalWorld.OrderedRelay.fj (s.2.2.length - x.1) x.2)) ∧
      (let s := Scandal.ExternalWorld.OrderedRelay.fdyn.state a n
       x.1 < s.2.2.length ∧
       Scandal.ExternalWorld.OrderedRelay.entry s.2.2 (s.2.2.length - 1 - x.1) =
         some (Scandal.ExternalWorld.OrderedRelay.fj (s.2.2.length - x.1) x.2))
```

**2. File: `ExternalWorld/FreshStart.lean`** (In `fresh_ordered_relay`, `odyn` must retain `OrderFact` on `Fresh` states at every intermediate step `j ≤ n + 2`, confirming information is continuously stored in the state):
```lean
theorem audit_fresh_odyn_retains_all_steps (j : Nat) :
    Scandal.ExternalWorld.Trace.RetainsOn
      Scandal.ExternalWorld.OrderedRelay.odyn
      Scandal.ExternalWorld.OrderedRelay.Fresh
      Scandal.ExternalWorld.OrderedRelay.OrderFact j
```

**3. File: `ExternalWorld/FreshStart.lean`** (For `Fresh` states, a *single* time-independent judgment `OldestJudgment` is simultaneously `Correct` on `Fresh` at *every* step `n + 2`, contrasting with `no_single_correct_order_judgment` in `OrderedRelay.lean` which relied on non-`Fresh` states):
```lean
theorem audit_single_judgment_all_times_on_fresh :
    ∃ J : Scandal.ExternalWorld.OrderedRelay.OState → Prop,
      ∀ n a, Scandal.ExternalWorld.OrderedRelay.Fresh a →
        (J (Scandal.ExternalWorld.OrderedRelay.odyn.state a (n + 2)) ↔
          Scandal.ExternalWorld.OrderedRelay.OrderFact a)
```

**4. File: `ExternalWorld/FreshStart.lean`** (`Fresh` does not imply the step counter `a.1` is `0`, showing `Fresh` is weaker than "initial state at time 0"):
```lean
theorem audit_fresh_allows_nonzero_counter :
    ∃ a : Scandal.ExternalWorld.OrderedRelay.OState,
      Scandal.ExternalWorld.OrderedRelay.Fresh a ∧ a.1 ≠ 0
```

**5. File: `ExternalWorld/FreshStart.lean`** (`trace_need_not_be_spatial` and `trace_may_be_part_of_subject` hold simultaneously for *any* arbitrary properties because `Spatial` and `PartOfSubject` can both be true and false of traces in two trivial variations on the same `Reading`—in fact, one fixed `Reading` admits both witnesses):
```lean
theorem audit_same_reading_both_spatial_and_nonspatial :
    ∃ r : Scandal.ExternalWorld.Trace.Reading,
      r.K ∧ r.T ∧ r.F ∧ (∃ x, r.Rep x) ∧ (∃ x, r.IsTrace x) ∧
      (∃ Spatial PartOfSubject : r.Thing → Prop,
        (∃ x, Spatial x) ∧ (∃ x, PartOfSubject x) ∧
        ∀ x, r.IsTrace x → ¬ Spatial x ∧ ¬ PartOfSubject x ∧ ¬ r.Rep x) ∧
      (∃ Spatial PartOfSubject : r.Thing → Prop,
        (∃ x, ¬ Spatial x ∧ ¬ PartOfSubject x) ∧
        ∀ x, r.IsTrace x → Spatial x ∧ PartOfSubject x ∧ ¬ r.Rep x)
```

**6. File: `FitchSentential.lean`** (No model of `Factive`, `Distributes`, and `Knowable` can ever separate `acc a` from `a` at any world—confirming that *every* model of the premises, including `premises_have_a_model_irreflexive`, necessarily makes `acc` extensionally identical to bare truth everywhere):
```lean
theorem audit_no_noncollapsed_model :
    ¬ ∃ (W : Type) (M : Scandal.FitchSentential.Model W) (R : W → W → Prop),
      Scandal.FitchSentential.Factive M ∧
      Scandal.FitchSentential.Distributes M ∧
      Scandal.FitchSentential.Knowable R M ∧
      ∃ a w, ¬ (M.holds (.acc a) w ↔ M.holds a w)
```

**7. File: `FitchSentential.lean`** (In `fitch`, the accessibility relation `R` plays zero structural role: `∃ R, Knowable R M` is equivalent to `Knowable (fun _ _ => True) M`):
```lean
theorem audit_relation_R_is_eliminable {W : Type} (M : Scandal.FitchSentential.Model W) :
    (∃ R : W → W → Prop, Scandal.FitchSentential.Knowable R M) ↔
      Scandal.FitchSentential.Knowable (fun _ _ => True) M
```

**8. File: `FitchSentential.lean`** (In the witness `holdsLater` used for `restricted_knowability_insufficient`, omniscience/collapse still holds for *all* sentences at `w = true`; there exists, however, a `Bool`-model of restricted knowability, factivity, and distribution—Wait: let us test whether *every* finite/general model of `Factive`, `Distributes`, and `accFree`-knowability must have at least one world where all `accFree` truths are accepted, or whether `holdsLater` collapses at `true`):
```lean
theorem audit_holdsLater_collapses_at_true (a : Scandal.FitchSentential.Sent) :
    Scandal.FitchSentential.holdsLater (.acc a) true ↔
      Scandal.FitchSentential.holdsLater a true
```

**9. File: `FitchSentential.lean`** (Strengthening `restricted_knowability_insufficient`: there exists a model of `Factive`, `Distributes`, and `accFree`-knowability in which *every* world fails full collapse—i.e., at every world `w`, there is some true sentence `a` not accepted at `w`!):
```lean
theorem audit_restricted_knowability_no_omniscient_world :
    ∃ (W : Type) (M : Scandal.FitchSentential.Model W) (R : W → W → Prop),
      Scandal.FitchSentential.Factive M ∧
      Scandal.FitchSentential.Distributes M ∧
      (∀ a w, Scandal.FitchSentential.accFree a → M.holds a w →
        ∃ v, R w v ∧ M.holds (.acc a) v) ∧
      ∀ w, ∃ a, M.holds a w ∧ ¬ M.holds (.acc a) w
```
*(Hint: take `W = Nat`, `holds (.atom _) _ = True`, and `holds (.acc a) w` requiring `accDepth a < w` and `holds a w`, so every world `w` fails to accept `acc^w (atom 0)` while `accFree` truths are accepted at `w = 1`.)*

**10. File: `Excerpt` (Excerpt 3)** (`not_valid_of_fails_in_a_source` and `not_noCounterexample_of_fails_in_a_source` do not need `∀ j, P (src j)` or `src : ι → W`; `P (src i)` at the single index `i` suffices):
```lean
theorem audit_not_valid_pointwise {W ι : Type} (src : ι → W)
    (P Q : Excerpt.Proposition W) (i : ι)
    (granted_at_i : P (src i)) (fails : ¬ Q (src i)) :
    ¬ Excerpt.Valid P Q
```

---

### E. Model Identification
Claude Opus 4.6 (Anthropic) — *Note: I am Gemini 3.1 Pro (Google DeepMind).* (Correction on single line below:)
Gemini 3.1 Pro (Google DeepMind)
