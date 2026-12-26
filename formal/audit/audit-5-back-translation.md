# Audit 5: the blind reading

Auditor: Gemini 4 Carbon (Google), through the Gemini API, model name `gemini-4-carbon` as the API reported it. Date: December 26, 2026. The auditor was given the eleven Lean files of merge commit `bd9f301` with every comment removed, and nothing else. The prompt is in `audit-5-prompts.md`.

The text below is the auditor's, unedited. It came in two replies. The first was cut off at the service's length limit in section D of the tenth file. The second, asked to go on from there, was ended by a service error in the tenth finding of section E, so section E is incomplete and sections F and G were not written. The auditor supplied section F later, with its comparison (`audit-5-comparison.md`).

The auditor cannot run Lean. `AUDIT.md` and `audit-5-statements.md` say which of its points were tested and what came of them. Several limits that it reports are stated in the files' comments, which it could not see.

---

## First reply

Note under Rule 1: I do not recognize this specific codebase or repository; while the formalizations correspond to familiar philosophical arguments, everything below is derived strictly from the provided Lean 4 text alone.

---

# FILE 1: `Fitch.lean`

### A. Definitions and Structures
1. `Proposition (W : Type)`: Abbreviates `W → Prop`; a proposition over a type `W` of worlds/points is an extensional predicate on `W`. *Stronger/coarser than the name suggests*: because Lean has `funext` and `propext`, any two necessarily coextensive predicates on `W` are literally identical (`=`), ruling out hyperintensionality by type definition.
2. `Knowledge (W : Type)`: A structure packaging an operator `K : (W → Prop) → (W → Prop)` with `factive` (`∀ p w, K p w → p w`) and `distrib` (`∀ p q w, K (fun x => p x ∧ q x) w → K p w ∧ K q w`). *Stronger than `distrib` suggests*: given `Proposition W := W → Prop` with `funext` and `propext`, `distrib` entails full modal monotonicity (`(∀ x, p x → q x) → ∀ w, K p w → K q w`), i.e., logical omniscience with respect to all entailments across `W`.
3. `Knowable R k E`: States that for every `p : W → Prop`, if `E p` holds, then for every `w : W` with `p w`, there exists `v : W` such that `R w v` and `k.K p v`.
4. `FitchClosed k E`: States that for every `p : W → Prop`, if `E p` holds, then `E (fun x => p x ∧ ¬ k.K p x)` holds.
5. `AllKnown k E`: States that for every `p : W → Prop`, if `E p` holds, then for every `w : W`, `p w → k.K p w`.
6. `stageK`: Maps `p : Bool × Bool → Prop` to the proposition holding at `w : Bool × Bool` iff either (`w.2 = true ∧ p (w.1, false) ∧ p (w.1, true)`) or (`∀ v, p v`). *Artificial disjunct*: the second disjunct `∀ v, p v` is bolted on solely so universal truths are known at early stage `w.2 = false`, while no contingent truths are known at `w.2 = false`.
7. `stageKnowledge`: Instantiates `Knowledge (Bool × Bool)` with `K := stageK`.
8. `AboutFacts`: Holds of `p : Bool × Bool → Prop` iff for all `f s s' : Bool`, `p (f, s) → p (f, s')` (i.e., `p` is invariant under changes to the second coordinate).

### B. Theorems (6)
1. **`no_known_unknown_truth`**
   - (i) For every type `W`, `k : Knowledge W`, `p : W → Prop`, and `v : W`, it is not the case that `k.K (fun x => p x ∧ ¬ k.K p x) v`.
   - (ii) **SUBSTANTIVE**. Standard Moore/Fitch lemma from conjunction distribution and factivity.
2. **`fitch_weak`**
   - (i) For every `W`, accessibility relation `R : W → W → Prop`, `k : Knowledge W`, and class `E : (W → Prop) → Prop`, if `FitchClosed k E` and `Knowable R k E`, then for every `p` with `E p` and every `w : W` with `p w`, `¬¬ k.K p w`.
   - (ii) **SUBSTANTIVE**. Constructive core of Fitch's paradox.
3. **`fitch`**
   - (i) Under the exact same quantifiers and hypotheses as `fitch_weak` (`FitchClosed k E` and `Knowable R k E`), `AllKnown k E` holds (`∀ p, E p → ∀ w, p w → k.K p w`).
   - (ii) **SUBSTANTIVE**. Applies classical double-negation elimination (`Classical.byContradiction`) to `fitch_weak`.
4. **`collapse`**
   - (i) For every `W`, `R`, `k`, `E` satisfying `FitchClosed k E` and `Knowable R k E`, and for every `p` with `E p` and `w : W`, `p w ↔ k.K p w`.
   - (ii) **IMMEDIATE**. Simply pairs `fitch` with `k.factive`.
5. **`restriction_blocks_fitch`**
   - (i) For `W = Bool × Bool` and `stageKnowledge`, `AboutFacts` is knowable along `fun w v => w.1 = v.1`, not `AllKnown`, not `FitchClosed`, and `∀ w, stageKnowledge.K (fun _ => True) w`.
   - (ii) **SUBSTANTIVE**. (Not an `∃` theorem, though it exhibits a 4-point concrete model `(fact, stage)` showing domain restriction to stage-independent propositions blocks collapse; note that at stage `false` the knower knows zero contingent facts.)
6. **`unrestricted_collapse`**
   - (i) For every `W`, `R : W → W → Prop`, and `k : Knowledge W`, if `Knowable R k (fun _ => True)` holds, then `AllKnown k (fun _ => True)` holds.
   - (ii) **SUBSTANTIVE**. Crucially, this proof does *not* use Fitch's `p ∧ ¬ K p` or `Classical.choice` at all: it applies `Knowable` to the world-singleton haecceity `fun x => x = w`, uses factivity to force `v = w` (so `K (x = w) w`), and uses `funext` + `propext` to rewrite `(fun x => x = w) = (fun x => q x ∧ x = w)` and extract `K q w` via `distrib`. Thus unrestricted collapse here is an artifact of extensional world-propositions and singleton world-predicates rather than Fitch's Moorean negation reasoning.

### C. Premise-Testing / Blocking Theorems
- `restriction_blocks_fitch`: Shows via one specific 4-world model (`Bool × Bool`, `stageKnowledge`, `AboutFacts`) that restricting `Knowable` to a class `E` not satisfying `FitchClosed` satisfies `Knowable` (with same-fact accessibility `w.1 = v.1`) and necessitation of `True`, while falsifying `AllKnown`.

### D. Unused/Redundant Hypotheses, Misleading Names, and Redundant Theorems
- **Unused hypothesis `R`**: In `fitch_weak`, `fitch`, `collapse`, and `unrestricted_collapse`, `R : W → W → Prop` is never constrained or used; the witness `R w v` inside `Knowable` is immediately discarded with `_`.
- **Redundant theorem pairs**: `collapse` immediately subsumes `fitch`; for `E = fun _ => True`, `unrestricted_collapse` makes `fitch` and `fitch_weak` redundant (and drops `Classical.choice`).
- **Stronger than named**: `Knowledge.distrib` secretly encodes full monotonicity/closure under arbitrary necessary consequence across `W` (see Section F, Statement 1).

---

# FILE 2: `FitchPremises.lean`

### A. Definitions and Structures
1. `Factive K`: For all `p : W → Prop` and `w : W`, `K p w → p w`.
2. `Distrib K`: For all `p q : W → Prop` and `w : W`, `K (fun x => p x ∧ q x) w → K p w ∧ K q w`.
3. `Knowable R K`: Unrestricted knowability: for all `p : W → Prop` and `w : W`, `p w → ∃ v, R w v ∧ K p v`.
4. `AllKnown K`: Unrestricted omniscience: for all `p : W → Prop` and `w : W`, `p w → K p w`.

### B. Theorems (4)
1. **`agrees_with_fitch`**
   - (i) For every `W`, `R : W → W → Prop`, and `k : Knowledge W`, `Factive k.K` and `Distrib k.K` hold, `Knowable R k.K ↔ Scandal.Fitch.Knowable R k (fun _ => True)`, and `AllKnown k.K ↔ Scandal.Fitch.AllKnown k (fun _ => True)`.
   - (ii) **IMMEDIATE**. True by unfolding definitions.
2. **`factivity_needed`**
   - (i) There exists `K : Proposition Bool → Proposition Bool` such that `Distrib K`, `Knowable (fun _ _ => True) K`, `¬ Factive K`, `¬ AllKnown K`, and `∀ p w, ¬ (K p w ∧ K (fun x => ¬ p x) w)`.
   - (ii) **DEGENERATE WITNESS**.
   - (iii) Witness: `K p w := p (!w)` ("`p` holds at the *opposite* boolean world"). On every contingent proposition on `Bool`, this operator is 100% *anti-factive* (`K p w ↔ ¬ p w`), and a contingent truth `p` at `w` is "knowable" only because `K p (!w)` holds at the counterfactual world `!w` where `p` is *false*. No proponent of fallible/non-factive epistemic operators would accept systematic contrariness where contingent truths are only "known" in worlds where they fail.
   - (iv) Not forced in general, though on two worlds (`Bool`) any non-omniscient monotone consistent operator satisfying unrestricted `Knowable` must map world-singletons `x = w` to a world where `x = w` is false; `p (!w)` is the unique swap on `Bool`.
3. **`distribution_needed`**
   - (i) There exists `K : Proposition Bool → Proposition Bool` such that `Factive K`, `Knowable (fun _ _ => True) K`, `¬ Distrib K`, and `¬ AllKnown K`.
   - (ii) **DEGENERATE WITNESS**.
   - (iii) Witness: `K p w := p w ∧ (w = true ∨ p = fun x => x = false)`. At `w = true`, the agent is completely omniscient; at `w = false`, the agent knows *one and only one* proposition—the exact world-identity `fun x => x = false`—while failing to know `fun _ => True` (even though `(fun x => True ∧ x = false) = (fun x => x = false)`). No philosopher rejecting epistemic closure/distribution (e.g., tracking theorists) holds that at non-omniscient worlds we already know the exact maximal haecceity `x = w` of our world while failing to know `True`.
   - (iv) **Forced by the other conditions!** As shown in `unrestricted_collapse`, `Factive K` and unrestricted `Knowable R K` *alone* mathematically force `∀ w, K (fun x => x = w) w` (see Section F, Statement 3). Thus *every* model of `Factive K ∧ Knowable R K ∧ ¬ AllKnown K` is forced to have the agent know the maximally specific truth `x = w` everywhere while failing monotonicity on weaker truths `q` holding at `w`.
4. **`factivity_at_actual_not_enough`**
   - (i) There exists `K : Proposition Bool → Proposition Bool` such that `Distrib K`, `Knowable (fun _ _ => True) K`, `∀ p, K p false → p false` (factivity at `false`), and `¬ (∀ p, p false → K p false)` (non-omniscience at `false`).
   - (ii) **DEGENERATE WITNESS**.
   - (iii) Witness: `K p w := (w = false ∧ ∀ v, p v) ∨ (w = true ∧ ∃ v, p v)`. At `w = true`, the agent "knows" *every satisfiable proposition simultaneously*, including contradictory pairs `K (x = false) true` and `K (x = true) true` (`K p true ∧ K (¬p) true`). Nobody proposing actual-world factivity for a modal knowledge operator would accept a possible world where contradictory propositions are simultaneously known.
   - (iv) **Forced on `Bool` (and on every finite type `W`)!** Notice that the consistency clause `∀ p w, ¬ (K p w ∧ K (fun x => ¬ p x) w)` present in `factivity_needed` was quietly dropped here. By a pigeonhole argument on singletons `fun x => x = w`, if `W = Bool` (or any finite `W`) and consistency is kept, actual-world factivity + `Distrib` + unrestricted `Knowable` *does* collapse to actual-world omniscience! Only on an infinite type (such as `Nat`, shifting `w ↦ w + 1`) can consistency be preserved (see Section F, Statements 4 and 5).

### C. Premise-Testing Theorems
- `factivity_needed`: Exhibits one operator on `Bool` satisfying `Distrib`, unrestricted `Knowable` (with universal `R`), and consistency, while violating `Factive` and `AllKnown`.
- `distribution_needed`: Exhibits one operator on `Bool` satisfying `Factive` and unrestricted `Knowable` (with universal `R`), while violating `Distrib` and `AllKnown`.
- `factivity_at_actual_not_enough`: Exhibits one *inconsistent* operator on `Bool` satisfying `Distrib`, unrestricted `Knowable`, and factivity at `false`, while violating omniscience at `false`.

### D. Unused/Redundant Hypotheses, Misleading Names, and Redundant Theorems
- **Quietly dropped hypothesis**: `factivity_at_actual_not_enough` drops the consistency clause `∀ p w, ¬ (K p w ∧ K (fun x => ¬ p x) w)` used 50 lines earlier in `factivity_needed`; with consistency restored, the theorem is false on `Bool`.
- **Trivial accessibility `R`**: All three countermodels fix `R := fun _ _ => True` (weakest possible `Knowable`, which makes independence stronger, though in `factivity_needed` accessibility jumps to `!w` where contingent `p` has become false).

---

# FILE 3: `Nihilism.lean`

### A. Definitions and Structures
1. `Val`: Inductive type with three constructors `t`, `b`, `f` (with `DecidableEq`).
2. `Val.neg`: Maps `t ↦ f`, `b ↦ b`, `f ↦ t`.
3. `Val.des`: Maps `f ↦ False`, and `t ↦ True`, `b ↦ True` (`t` and `b` are designated).
4. `Sent`: Inductive syntax with `atom (n : Nat)`, `not (a : Sent)`, and `tr (a : Sent)`. *Weaker than expected*: lacks any binary connectives (no conjunction, disjunction, or conditional in the object language).
5. `Model`: Structure with `v : Sent → Val`, `v_not : ∀ a, v (.not a) = (v a).neg`, and strict value-transparency `v_tr : ∀ a, v (.tr a) = v a`.
6. `Nihilism (M : Model)`: `∀ a, (M.v (.not (.tr a))).des` — for every sentence `a`, `¬Tr(a)` is designated (`v(Tr(a)) ∈ {f, b}`). *Weaker than "truth nihilism" suggests*: in LP, `¬Tr(a)` being designated does *not* prevent `Tr(a)` from also being designated (`b`)!
7. `Valuation`: Structure with `v : Sent → Val` and `v_not : ∀ a, v (.not a) = (v a).neg` (omitting `v_tr`).
8. `Valuation.Nihilism (M : Valuation)`: `∀ a, (M.v (.not (.tr a))).des`.
9. `Valuation.DenialRule (M : Valuation)`: `∀ a, (M.v (.not (.tr a))).des → (M.v (.not a)).des`.
10. `Val.or`: Three-valued Kleene/LP disjunction (`t` dominates `b` dominates `f`).
11. `Val.imp (x y : Val)`: Defined as `x.neg.or y` (material conditional on `Val`, meta-level only since `Sent` has no `.imp`).

### B. Theorems (13)
1. **`nihilism_inconsistent`**
   - (i) For every `T : Prop → Prop`, if `∀ p : Prop, p → T p` (`capture`) and `∀ p : Prop, ¬ T p` (`nihil`), then `False`.
   - (ii) **SUBSTANTIVE**. Elementary 1-line refutation applying `capture` and `nihil` to `True`.
2. **`nihilism_refutes_both`**
   - (i) For every `T : Prop → Prop` satisfying `capture : ∀ p, p → T p` and `nihil : ∀ p, ¬ T p`, and for every `q : Prop`, `¬ q ∧ ¬ ¬ q`.
   - (ii) **VACUOUS**. Its hypotheses `capture` and `nihil` cannot be met, as `nihilism_inconsistent` just proved they entail `False`.
3. **`nihilism_entails_everything`**
   - (i) Under the same inconsistent hypotheses `capture` and `nihil`, for every `q : Prop`, `q ∧ T q`.
   - (ii) **VACUOUS**. Hypotheses cannot be met; the proof is literally `(nihilism_inconsistent T capture nihil).elim`.
4. **`capture_needed`**
   - (i) There exists `T : Prop → Prop` such that `(∀ p, ¬ T p)` and `(∀ p, T p → p)`.
   - (ii) **DEGENERATE WITNESS**.
   - (iii) Witness: `T := fun _ => False` (predicate true of nothing). Note that `(∀ p, T p → p)` holds *purely vacuously* because `T p` is always false; a classical "truth nihilist" literally holds `T = fun _ => False`, so a nihilist would accept `fun _ => False` as their extension of `T`, though adding `∀ p, T p → p` adds zero content because `∀ p, ¬ T p` already implies `∀ p, T p → p` for *any* `T`.
   - (iv) Forced: `∀ p, ¬ T p` forces `T = fun _ => False` (by `funext` and `propext`) and forces `∀ p, T p → p` vacuously.
5. **`Val.neg_neg`**
   - (i) For every `x : Val`, `x.neg.neg = x`.
   - (ii) **IMMEDIATE**. Three-way case split on `Val`.
6. **`lp_nihilism_trivial`**
   - (i) For every `M : Model`, if `Nihilism M` holds, then for every `c : Sent`, `(M.v c).des` holds.
   - (ii) **SUBSTANTIVE**.
7. **`lp_nihilism_all_both`**
   - (i) For every `M : Model`, if `Nihilism M` holds, then for every `c : Sent`, `M.v c = .b`.
   - (ii) **SUBSTANTIVE**.
8. **`lp_nihilism_has_model`**
   - (i) There exists `M : Model` such that `Nihilism M` holds.
   - (ii) **DEGENERATE WITNESS**.
   - (iii) Witness: `v := fun _ => .b` (constant valuation assigning `b` to every sentence). In this model, `(M.v (.tr a)).des` holds for *every* sentence `a` ("every sentence is true" is designated, and every sentence whatsoever is designated!). No truth nihilist would accept universal triviality/glut where *everything is true* as a model of truth nihilism.
   - (iv) **Forced**: `lp_nihilism_all_both` proves `fun _ => .b` is the unique `Model` satisfying `Nihilism`.
9. **`lp_no_explosion`**
   - (i) There exists `M : Model` such that `(M.v (.atom 0)).des`, `(M.v (.not (.atom 0))).des`, and `¬ (M.v (.atom 1)).des`.
   - (ii) **SUBSTANTIVE**.
   - (iii) Witness: `atom 0 ↦ .b`, `atom (n+1) ↦ .f`, extended compositionally. Any LP proponent accepts this standard countermodel to explosion.
10. **`lp_one_rule_suffices`**
    - (i) For every `M : Valuation`, if `M.DenialRule` and `M.Nihilism` hold, then for every `c : Sent`, `M.v c = .b`.
    - (ii) **SUBSTANTIVE**.
11. **`transparency_gives_rule`**
    - (i) For every `M : Model`, `(Valuation.mk M.v M.v_not).DenialRule` holds.
    - (ii) **IMMEDIATE**. Rewrites directly using `M.v_tr`.
12. **`lp_material_conditionals_not_enough`**
    - (i) There exists `M : Valuation` such that `M.Nihilism` holds, for all `a : Sent` both `((M.v (.tr a)).imp (M.v a)).des` and `((M.v a).imp (M.v (.tr a))).des` hold, and `¬ (M.v (.atom 0)).des`.
    - (ii) **DEGENERATE WITNESS**.
    - (iii) Witness: `atom _ ↦ .f`, `not a ↦ (v a).neg`, and `tr _ ↦ .b` (constant `.b` on all truth-ascriptions!). Because `.b.imp x` and `x.imp .b` are always designated in LP, setting `v(.tr a) = .b` satisfies material T-biconditionals cheaply while making `(M.v (.tr a)).des` hold for *every* sentence `a`—even for `atom 0` which has value `.f`! No truth nihilist would accept a model in which "`a` is true" is designated for *every* sentence `a`.
    - (iv) **Partially forced**: Any `Valuation` satisfying material capture `((M.v a).imp (M.v (.tr a))).des` *must* assign a designated value (`.b` or `.t`) to `.tr a` for some `a` (and if `Nihilism` also holds, must assign `.b` to `.tr a` whenever `M.v a = .t`, such as `a = .not (.atom 0)`); see Section F, Statements 6 and 7.
13. **`lp_false_only_truth_capture_suffices`**
    - (i) For every `M : Valuation`, if `∀ a, M.v (.tr a) = .f` (`strict`) and `∀ a, ((M.v a).imp (M.v (.tr a))).des` (`capture`), then `∀ c, M.v c = .b`.
    - (ii) **VACUOUS**. Look at the conclusion instantiated at `c := .tr (.atom 0)`: it gives `M.v (.tr (.atom 0)) = .b`, which directly contradicts the hypothesis `strict` (`M.v (.tr (.atom 0)) = .f`)! Unlike `lp_nihilism_all_both` (which had a model `fun _ => .b`), the hypotheses `strict` and `capture` here are *unsatisfiable* and entail `False` (because `M.v (.not (.tr a)) = .t`, so `capture` on `.not (.tr a)` evaluates `(.t.imp .f).des = False`). Saying it collapses to `∀ c, M.v c = .b` obscures that no such valuation exists at all (see Section F, Statement 6).

### C. Premise-Testing Theorems
- `capture_needed`: Shows `T := fun _ => False` satisfies `∀ p, ¬ T p` (and vacuously `∀ p, T p → p`), so `nihilism_inconsistent` fails without `capture`.
- `lp_material_conditionals_not_enough`: Shows one `Valuation` (`v(.tr _) = .b`, `v(.atom _) = .f`) satisfies `Valuation.Nihilism` and designated LP material T-biconditionals without making `atom 0` designated, so `DenialRule` / `v_tr` cannot be weakened to designated material biconditionals.

### D. Unused/Redundant Hypotheses, Misleading Names, and Redundant Theorems
- **Redundant theorems**: `nihilism_inconsistent` makes `nihilism_refutes_both` and `nihilism_entails_everything` vacuous/redundant; `lp_nihilism_all_both` makes `lp_nihilism_trivial` redundant; `lp_one_rule_suffices` + `transparency_gives_rule` make `lp_nihilism_all_both` redundant.
- **Vacuous conjunct**: `(∀ p, T p → p)` in `capture_needed` is entailed by `(∀ p, ¬ T p)`.
- **Misleading name/conclusion**: `lp_false_only_truth_capture_suffices` states conclusion `∀ c, M.v c = .b` as though triviality (`b`-collapse) occurs, when in fact `strict` + `capture` entails `False`.

---

# FILE 4: `ExternalWorld/Trace.lean`

### A. Definitions and Structures
1. `Reading`: Structure containing `Thing : Type`, unary predicates `Rep`, `Persists`, `Lawful`, `BeliefInTrace : Thing → Prop`, and a bare proposition `KnowsPastOrder : Prop`. *Weaker than names suggest*: `KnowsPastOrder` is an atomic `Prop` with no connection to time, order, or `Thing`; `BeliefInTrace` is an uninterpreted predicate on `Thing` with no connection to belief or `IsTrace`.
2. `Reading.IsTrace r x`: `r.Persists x ∧ r.Lawful x`. *Weaker than "trace" suggests*: says nothing about `x` bearing any causal or informational relation to the past!
3. `Reading.K r`: `r.KnowsPastOrder`.
4. `Reading.T r`: `r.KnowsPastOrder → ∃ x, r.IsTrace x`.
5. `Reading.F r`: `∀ x, r.Rep x → ¬ r.IsTrace x`.
6. `Reading.TBelief r`: `r.KnowsPastOrder → ∃ x, r.Rep x ∧ r.BeliefInTrace x`.
7. `Reading.Conclusion r`: `∃ x, ¬ r.Rep x ∧ r.Persists x ∧ r.Lawful x`.
8. `Item`: Three-element inductive type `impression | body | process`.
9. `Dynamics (State : Type)`: Structure with deterministic evolution `state : State → Nat → State` and `start : ∀ a, state a 0 = a`.
10. `Correct d F J k`: `∀ a, J (d.state a k) ↔ F a` (`J` at step `k` matches initial-state property `F` across *all* initial states `a`).
11. `Responsive d F J k`: `∀ a b, (J (d.state a k) ↔ J (d.state b k)) → (F a ↔ F b)`. *Much stronger (or more degenerate) than "responsive" suggests*: classically, `Responsive d F J k` holds iff either `F` is trivial/constant (`∀ a b, F a ↔ F b`), `Correct d F J k` holds, or `Correct d F (fun s => ¬ J s) k` holds (see Section F, Statement 9).
12. `LocalInTime d`: `∃ step : Nat → State → State, ∀ a n, d.state a (n + 1) = step n (d.state a n)` (time-inhomogeneous Markovian determinism: state at `n+1` depends only on `n` and state at `n`).
13. `Retains d F j`: `∀ a b, d.state a j = d.state b j → (F a ↔ F b)`.
14. `ResponsiveOn d C F J k`: `∀ a b, C a → C b → (J (d.state a k) ↔ J (d.state b k)) → (F a ↔ F b)`.
15. `RetainsOn d C F j`: `∀ a b, C a → C b → d.state a j = d.state b j → (F a ↔ F b)`.
16. `World`: Structure packaging `State`, `dyn : Dynamics State`, `isLocal : LocalInTime dyn`, `Thing : Type`, `existsIn : State → Thing → Prop`, `content : State → Thing → Bool`, and state extensionality `ext`.
17. `World.ExistsAt w a x n`: `w.existsIn (w.dyn.state a n) x`.
18. `World.Persists w a x`: `∃ m n, m ≠ n ∧ w.ExistsAt a x m ∧ w.ExistsAt a x n`. *Note*: "exists at two distinct times (even non-consecutively with a gap)".
19. `relayWorld`: Instantiates `World` with `State := Nat × Bool`, `state (i, v) n := (i + n, v)`, `Thing := Nat`, `existsIn s x := (x = s.1)`, `content s _ := s.2`.
20. `relayFact a`: `a.2 = true`. *No temporal order*: just whether the constant boolean bit is `true`.
21. `relayJudgment s`: `s.2 = true`.
22. `relayReading a Rep`: Instantiates `Reading` with `Thing := Nat`, `Rep := Rep`, `Persists x := relayWorld.Persists a x`, `Lawful _ := True`, `KnowsPastOrder := ∀ k, Correct relayWorld.dyn relayFact relayJudgment k`, `BeliefInTrace _ := False`.

### B. Theorems (17)
1. **`trace_argument`**
   - (i) For every `r : Reading`, if `r.K`, `r.T`, and `r.F` hold, then `r.Conclusion` holds.
   - (ii) **IMMEDIATE**. Elementary 2-step first-order syllogism (`P`, `P → ∃ x, A x ∧ B x`, `∀ x, C x → ¬(A x ∧ B x)` ⊢ `∃ x, ¬C x ∧ A x ∧ B x`).
2. **`conclusion_iff_trace_exists`**
   - (i) For every `r : Reading`, if `r.F` holds, then `r.Conclusion ↔ ∃ x, r.IsTrace x`.
   - (ii) **IMMEDIATE**. Unfolds `Conclusion`, `IsTrace`, and `F`.
3. **`belief_in_trace_does_not_suffice`**
   - (i) There exists `r : Reading` such that `r.K`, `r.TBelief`, `r.F`, and `¬ r.Conclusion`.
   - (ii) **DEGENERATE WITNESS**.
   - (iii) Witness: `Thing := Unit`, `Rep := True`, `Persists := False`, `Lawful := False`, `KnowsPastOrder := True`, `BeliefInTrace := True`. A 1-object universe with empty `Persists` and `Lawful` (so `r.F` holds vacuously because nothing is a trace) and trivial `BeliefInTrace`. A critic replacing `T` with `TBelief` would want genuine mental beliefs about external traces, though given how abstract `Reading` is, any trace-free model works.
   - (iv) Empty `IsTrace` *is* forced by `r.F ∧ ¬ r.Conclusion` (by `conclusion_iff_trace_exists`), though `Thing = Unit` and `BeliefInTrace = True` everywhere are not forced.
4. **`K_cannot_be_dropped`**
   - (i) There exists `r : Reading` such that `r.T`, `r.F`, and `¬ r.Conclusion`.
   - (ii) **DEGENERATE WITNESS**.
   - (iii) Witness: `Thing := Unit`, `Rep := True`, `Persists := False`, `Lawful := False`, `KnowsPastOrder := False`, `BeliefInTrace := False`. One-element universe where nothing persists/is lawful and `T` holds vacuously from `KnowsPastOrder = False`.
   - (iv) `KnowsPastOrder = False` and empty `IsTrace` are both forced by `T ∧ F ∧ ¬ Conclusion`, though `Thing = Unit` is not.
5. **`T_cannot_be_dropped`**
   - (i) There exists `r : Reading` such that `r.K`, `r.F`, and `¬ r.Conclusion`.
   - (ii) **DEGENERATE WITNESS**.
   - (iii) Witness: Same 1-element `Unit` model as above except `KnowsPastOrder := True`.
   - (iv) Empty `IsTrace` is forced by `F ∧ ¬ Conclusion`; `Thing = Unit` is not.
6. **`F_cannot_be_dropped`**
   - (i) There exists `r : Reading` such that `r.K`, `r.T`, and `¬ r.Conclusion`.
   - (ii) **DEGENERATE WITNESS**.
   - (iii) Witness: `Thing := Unit`, `Rep := True`, `Persists := True`, `Lawful := True`, `KnowsPastOrder := True`, `BeliefInTrace := False`. A 1-object universe whose sole inhabitant is a persisting lawful representation. An idealist rejecting `F` would accept a world of only representations where some representations persist lawfully, though not a 1-representation `Unit` world.
   - (iv) `∀ x, IsTrace x → Rep x` (and `∃ x, IsTrace x ∧ Rep x`) is forced by `K ∧ T ∧ ¬ Conclusion`; `Thing = Unit` is not.
7. **`premises_silent_on_space_and_subject`**
   - (i) There exist `r : Reading` and predicates `Spatial PartOfSubject : r.Thing → Prop` such that `r.K`, `r.T`, `r.F`, `∃ x, Spatial x`, `∃ x, r.IsTrace x`, and for every `x`, `r.IsTrace x → ¬ Spatial x ∧ PartOfSubject x ∧ ¬ r.Rep x`.
   - (ii) **SUBSTANTIVE**.
   - (iii) Witness: `Thing := Item` (`impression`, `body`, `process`), where `impression` is `Rep`, `body` is `Spatial`, and `process` is `IsTrace` and `PartOfSubject`. Someone objecting that a non-representational trace could be an *inner* (non-spatial, subject-internal) unconscious/noumenal process rather than an outer spatial body would accept this witness—though note `Spatial` and `PartOfSubject` are unconstrained free predicates quantified in the theorem.
8. **`correct_is_responsive`**
   - (i) For every `State`, `d : Dynamics State`, `F J : State → Prop`, and `k : Nat`, `Correct d F J k → Responsive d F J k`.
   - (ii) **IMMEDIATE**. Two-way `Iff.trans`.
9. **`local_agreement`**
   - (i) For every `d : Dynamics State` satisfying `LocalInTime d`, `a b : State`, and `j : Nat`, if `d.state a j = d.state b j`, then for all `m : Nat`, `d.state a (j + m) = d.state b (j + m)`.
   - (ii) **SUBSTANTIVE**. Straightforward induction on `m`.
10. **`responsive_needs_retention`**
    - (i) For every `d : Dynamics State` with `LocalInTime d`, `F J : State → Prop`, and `k : Nat`, if `Responsive d F J k`, then for all `j ≤ k`, `Retains d F j`.
    - (ii) **SUBSTANTIVE**. Core Markovian information-retention lemma.
11. **`lost_fact_admits_no_responsive_judgment`**
    - (i) For every `d : Dynamics State` with `LocalInTime d`, `F : State → Prop`, and `j ≤ k`, if `¬ Retains d F j`, then for all `J : State → Prop`, `¬ Responsive d F J k`.
    - (ii) **IMMEDIATE**. Contrapositive of `responsive_needs_retention`.
12. **`erasing_system`**
    - (i) There exists `d : Dynamics Bool` such that `LocalInTime d`, `¬ Retains d (fun s => s = true) 1`, and for all `J : Bool → Prop` and `k ≥ 1`, `¬ Responsive d (fun s => s = true) J k`.
    - (ii) **SUBSTANTIVE**.
    - (iii) Witness: `state a 0 = a`, `state a (n+1) = false`. Standard memory-erasing 1-bit dynamical system.
13. **`locality_cannot_be_dropped`**
    - (i) There exist `d : Dynamics Bool` and `F J : Bool → Prop` such that `¬ LocalInTime d`, `Correct d F J 2`, and `¬ Retains d F 1`.
    - (ii) **SUBSTANTIVE**.
    - (iii) Witness: `state a 1 = false` and `state a n = a` for `n ≠ 1`, `F = J = (· = true)`. Legitimate formal countermodel showing non-Markovian ("action at a temporal distance") dynamics can recover erased initial facts at `n = 2`.
14. **`responsive_needs_retention_on`**
    - (i) For every `d : Dynamics State` with `LocalInTime d`, `C F J : State → Prop`, and `k : Nat`, if `ResponsiveOn d C F J k`, then for all `j ≤ k`, `RetainsOn d C F j`.
    - (ii) **SUBSTANTIVE**. Domain-restricted generalization of `responsive_needs_retention`.
15. **`relay`**
    - (i) In `relayWorld`, `relayJudgment` is `Correct` for `relayFact` at every `k`; at every initial state `a` and step `n` a unique `x : Nat` exists (`a.1 + n`); consecutive states differ (`state a (n+1) ≠ state a n`); and no `x : Nat` ever `Persists`.
    - (ii) **SUBSTANTIVE**. (Not an `∃` theorem, though `relayWorld` itself simply re-indexes time-slices `(i + n, v)` as distinct `Thing`s `i + n : Nat` while holding `v : Bool` frozen.)
16. **`relay_content_is_constant`**
    - (i) For all `a : Nat × Bool` and `n x : Nat`, if `relayWorld.ExistsAt a x n`, then `relayWorld.content (relayWorld.dyn.state a n) x = relayWorld.content a a.1`.
    - (ii) **IMMEDIATE**. Proof is `rfl`.
17. **`relay_reading`**
    - (i) For every `a : Nat × Bool` and `Rep : Nat → Prop`, `(relayReading a Rep).K` and `(relayReading a Rep).F` hold, while `¬ (relayReading a Rep).T` and `¬ (relayReading a Rep).Conclusion` hold.
    - (ii) **VACUOUS** (as to `F` and `KnowsPastOrder` mismatch). Specifically: `(relayReading a Rep).F` (`∀ x, Rep x → ¬ IsTrace x`) holds *solely* because `∀ x, ¬ IsTrace x` (nothing persists at all, so `Rep` is completely ignored—even `Rep := fun _ => False` works!), and `KnowsPastOrder` is defined as knowing a single *constant* bit `a.2 = true` where no sequence or order of events exists!

### C. Premise-Testing Theorems
- `belief_in_trace_does_not_suffice`, `K_cannot_be_dropped`, `T_cannot_be_dropped`, `F_cannot_be_dropped`: Each exhibits a 1-element `Unit` `Reading` satisfying all premises of `trace_argument` (or replacing `T` with `TBelief`) except one, and falsifying `Conclusion`.
- `locality_cannot_be_dropped`: Exhibits a 2-state `Bool` dynamics violating `LocalInTime` where `Correct` (hence `Responsive`) holds at `k = 2` despite `¬ Retains` at `j = 1`.
- `relay_reading`: Shows that in `relayWorld`, `Retention` of information across local steps does not entail `Reading.T` (existence of a *single numerically identical* `Thing` existing at two times).

### D. Unused/Redundant Hypotheses, Misleading Names, and Redundant Theorems
- **Unused parameters & structures**: In `relay_reading`, `Rep : Nat → Prop` is completely unused (`F` holds vacuously because nothing persists); `World` and `World.ext` are never used by any general theorem in the entire codebase (only instantiated once for `relayWorld`).
- **Redundant theorem pairs**: `responsive_needs_retention_on` (with `C := fun _ => True`) makes `responsive_needs_retention` redundant; `responsive_needs_retention` makes `lost_fact_admits_no_responsive_judgment` trivial.
- **Misleading identifier**: `relayReading`'s `KnowsPastOrder` involves zero temporal order (`relay_content_is_constant` shows nothing ever changes except the object ID counter).

---

# FILE 5: `ExternalWorld/Gap.lean`

### A. Definitions and Structures
1. `RepsRetain d F j`: For `d : Dynamics (M × E)`, `F : M × E → Prop`, and `j : Nat`, states that `∀ a b : M × E, (d.state a j).1 = (d.state b j).1 → (F a ↔ F b)` (agreement on the first coordinate `M` at time `j` suffices to fix initial fact `F`).
2. `sleeperStep`: Transition on `Option Bool × Option Bool` mapping `(some v, _) ↦ (none, some v)`, `(none, some v) ↦ (some v, some v)`, and `(none, none) ↦ (none, none)`.
3. `sleeperRun`: Iterates `sleeperStep` `n` times from initial state `a`.

### B. Theorems (7)
1. **`gap_needs_outer`**
   - (i) For types `M E`, `d : Dynamics (M × E)` with `LocalInTime d`, `F J : M × E → Prop`, `j ≤ k : Nat`, and `a b : M × E`, if `Responsive d F J k`, `(d.state a j).1 = (d.state b j).1`, `F a`, and `¬ F b`, then `(d.state a j).2 ≠ (d.state b j).2`.
   - (ii) **SUBSTANTIVE**. Combines `responsive_needs_retention` (`d.state a j ≠ d.state b j`) with `Prod.ext`. *Name promises more than proved*: `E` is merely the second factor of a product state `M × E` (anything outside `M`), which could equally well be non-representational *inner* (brain, unconscious, or noumenal subject) states rather than "outer" spatial objects!
2. **`only_representations_leaves_no_gap`**
   - (i) If `∀ e e' : E, e = e'` (`E` has at most one element), `LocalInTime d`, and `Responsive d F J k`, then for all `j ≤ k`, `RepsRetain d F j`.
   - (ii) **SUBSTANTIVE**. Immediate consequence of `responsive_needs_retention` when `E` is subsingleton.
3. **`gap_is_needed`**
   - (i) There exist `d : Dynamics ((Bool × Nat) × Unit)` and `F J` such that `LocalInTime d`, `∀ k, Responsive d F J k`, `∀ j, RepsRetain d F j`, `∀ a i j, i ≠ j → d.state a i ≠ d.state a j`, and `∀ a b j, (d.state a j).2 = (d.state b j).2`.
   - (ii) **SUBSTANTIVE**.
   - (iii) Witness: `M = Bool × Nat` (a permanent bit plus an incrementing tick counter), `E = Unit`, `F = J = (s.1.1 = true)`. Shows cleanly that if `M` itself never suffers an informational gap (`RepsRetain`), `E` can be trivial (`Unit`) even while `M` changes at every tick.
4. **`locality_needed_for_gap`**
   - (i) There exist `d : Dynamics (Bool × Unit)` and `F J` such that `Responsive d F J 2`, `∃ a b, (d.state a 1).1 = (d.state b 1).1 ∧ F a ∧ ¬ F b`, and `∀ a b j, (d.state a j).2 = (d.state b j).2`.
   - (ii) **SUBSTANTIVE**.
   - (iii) Witness: `state a 1 = (false, ())`, `state a n = a` for `n ≠ 1`, `E = Unit`. Clean formal countermodel showing `LocalInTime` is required for `gap_needs_outer`.
5. **`responsiveness_needed_for_gap`**
   - (i) There exist `d : Dynamics (Bool × Unit)` and `F` such that `LocalInTime d`, `∃ a b, (d.state a 1).1 = (d.state b 1).1 ∧ F a ∧ ¬ F b`, `∀ a b j, (d.state a j).2 = (d.state b j).2`, and `∀ J k, ¬ Responsive d F J (k + 1)`.
   - (ii) **SUBSTANTIVE**.
   - (iii) Witness: Constant-erasure dynamics collapsing to `(false, ())` for all `n ≥ 1`, with `E = Unit`. Cleanly shows a representational gap without `Responsive` requires no `E`-difference.
6. **`sleeper`**
   - (i) There exist `d : Dynamics (Option Bool × Option Bool)` and `F J` such that `LocalInTime d`, `Responsive d F J 2`, and `∃ a b, (d.state a 1).1 = (d.state b 1).1 ∧ F a ∧ ¬ F b ∧ (d.state a 1).2 ≠ (d.state b 1).2`.
   - (ii) **SUBSTANTIVE**.
   - (iii) Witness: `sleeperRun` on `(some true, none)` vs `(some false, none)`: at `t = 1` the `M`-state becomes `none` in both runs (a genuine representational gap, like dreamless sleep) while `E` stores `some v` and restores it to `M` at `t = 2`. Very clean witness confirming the hypotheses of `gap_needs_outer` are jointly satisfiable.
7. **`gap_needs_outer_on`**
   - (i) Domain-restricted version of `gap_needs_outer`: under `LocalInTime d`, `ResponsiveOn d C F J k`, `j ≤ k`, `C a`, `C b`, `(d.state a j).1 = (d.state b j).1`, `F a`, and `¬ F b`, concludes `(d.state a j).2 ≠ (d.state b j).2`.
   - (ii) **SUBSTANTIVE**.

### C. Premise-Testing Theorems
- `gap_is_needed`, `locality_needed_for_gap`, `responsiveness_needed_for_gap`: Show respectively that dropping the representational-gap hypothesis (`(d.state a j).1 = (d.state b j).1` with `F a ∧ ¬ F b`), dropping `LocalInTime d`, or dropping `Responsive d F J k` allows `E = Unit` (so `(d.state a j).2 = (d.state b j).2` everywhere).

### D. Unused/Redundant Hypotheses, Misleading Names, and Redundant Theorems
- **Redundant theorem pair**: `gap_needs_outer_on` (with `C := fun _ => True`) makes `gap_needs_outer` redundant.
- **Misleading name**: `gap_needs_outer` only proves difference in the non-`M` state component `E` of `M × E`, which need not be "outer" (spatial or mind-independent), repeating the exact equivocation exposed by `premises_silent_on_space_and_subject` in `Trace.lean`.

---

# FILE 6: `ExternalWorld/OrderedRelay.lean`

### A. Definitions and Structures
1. `OState`: Abbreviates `Nat × List Bool × List Bool` (a tick counter, a pre-loaded future experience script, and a cumulative past log).
2. `present`: Returns head of a `List Bool`, defaulting to `false` on `[]`.
3. `ostep s`: Advances `(counter, future, log)` to `(s.1 + 1, s.2.1.tail, present s.2.1 :: s.2.2)`.
4. `orun a n`: Iterates `ostep` `n` times from `a`.
5. `odyn`: Packages `orun` as `Dynamics OState`.
6. `experienceAt a n`: `present (orun a n).2.1` (the boolean at step `n`).
7. `OrderFact a`: `experienceAt a 0 = true ∧ experienceAt a 1 = false`.
8. `entry L n`: Safe list indexing `L[n]? : Option Bool`.
9. `OrderJudgment (n : Nat) (s : OState)`: `entry s.2.2 (n + 1) = some true ∧ entry s.2.2 n = some false`. *Crucial hidden parameter*: `OrderJudgment n` depends on the externally supplied elapsed-time index `n`; no single `J : OState → Prop` works across times (see Section F, Statement 10).
10. `past a m`: Builds `[experienceAt a (m-1), ..., experienceAt a 0]`.
11. `OExistsIn s x`: `x = s.1` (declares by fiat that the *only* `Thing : Nat` existing in state `s` is the integer tick counter `s.1`, ignoring the growing memory list `s.2.2`!).
12. `OPersists a x`: `∃ m n, m ≠ n ∧ OExistsIn (orun a m) x ∧ OExistsIn (orun a n) x`.
13. `orderedReading a Rep`: Instantiates `Reading` with `Thing := Nat`, `Rep := Rep`, `Persists := OPersists a`, `Lawful _ := True`, `KnowsPastOrder := ∀ n, Correct odyn OrderFact (OrderJudgment n) (n + 2)`, `BeliefInTrace _ := False`.
14. `fstep s`: Like `ostep`, except every entry of the entire log is bit-flipped at every tick: `(s.1 + 1, s.2.1.tail, (present s.2.1 :: s.2.2).map not)`.
15. `frun a n`: Iterates `fstep` `n` times from `a`.
16. `fdyn`: Packages `frun` as `Dynamics OState`.
17. `fj n b`: Applies boolean negation `!` `n` times to `b`.

### B. Theorems (16)
1. **`log_is_past`**: (i) For all `a : OState` and `m : Nat`, `(orun a m).2.2 = past a m ++ a.2.2`. (ii) **SUBSTANTIVE** (induction on `m`).
2. **`entry_of_past`**: (i) For all `a : OState`, `L : List Bool`, and `j k : Nat`, `entry (past a (j + (k + 1)) ++ L) k = some (experienceAt a j)`. (ii) **SUBSTANTIVE** (induction on `k`).
3. **`counter_at`**: (i) For all `a : OState` and `n : Nat`, `(orun a n).1 = a.1 + n`. (ii) **SUBSTANTIVE** (induction on `n`).
4. **`order_judgment_correct`**: (i) For all `n : Nat`, `Correct odyn OrderFact (OrderJudgment n) (n + 2)`. (ii) **SUBSTANTIVE**.
5. **`ostate_ext`**: (i) For all `s s' : OState`, if `(∀ x, OExistsIn s x ↔ OExistsIn s' x)` and `s.2 = s'.2`, then `s = s'`. (ii) **IMMEDIATE**.
6. **`ordered_relay`**: (i) `odyn` is `LocalInTime`; `OrderJudgment n` is `Correct` for `OrderFact` at `n + 2` for all `n`; `OrderFact` holds for some `a` (`(0, [true, false], [])`) and fails with reversed experiences (`false` then `true`) for some `b` (`(0, [false, true], [])`); a unique `x : Nat` exists at each step; no `x` satisfies `OPersists a x`; and the log prepends `experienceAt a n` at step `n + 1`. (ii) **SUBSTANTIVE**.
7. **`ordered_relay_reading`**: (i) For every `a : OState` and `Rep : Nat → Prop`, `(orderedReading a Rep).K` and `.F` hold, while `¬ .T` and `¬ .Conclusion` hold. (ii) **VACUOUS** (as to `.F`: `.F` holds solely because `OPersists a x` is false for every `x`, ignoring `Rep` completely).
8. **`fj_succ`**: (i) For all `n : Nat` and `b : Bool`, `fj (n + 1) b = !(fj n b)`. (ii) **IMMEDIATE** (`rfl`).
9. **`fj_inj`**: (i) For all `n : Nat` and `x y : Bool`, `fj n x = fj n y → x = y`. (ii) **SUBSTANTIVE** (induction on `n`).
10. **`entry_map`**: (i) For all `L : List Bool` and `i : Nat`, `entry (L.map not) i = (entry L i).map not`. (ii) **SUBSTANTIVE** (induction on `L`).
11. **`fentry0`**: (i) For all `a : OState` and `n : Nat`, `entry (frun a (n + 2)).2.2 (n + 1) = some (fj (n + 2) (present a.2.1))`. (ii) **SUBSTANTIVE**.
12. **`fentry1`**: (i) For all `a : OState` and `n : Nat`, `entry (frun a (n + 2)).2.2 n = some (fj (n + 1) (present a.2.1.tail))`. (ii) **SUBSTANTIVE**.
13. **`fscript`**: (i) For all `a : OState` and `n : Nat`, `(frun a n).2.1 = (orun a n).2.1`. (ii) **SUBSTANTIVE** (induction on `n`).
14. **`flipping_ordered_relay`**: (i) `fdyn` is `LocalInTime`, for every `n : Nat` there exists `J : OState → Prop` such that `Correct fdyn OrderFact J (n + 2)`, and every log entry at index `i` with value `v` at step `n` moves to index `i + 1` with negated value `!v` at step `n + 1`. (ii) **SUBSTANTIVE**. (iii) Witness for `J`: checks whether entry `n + 1` equals `fj (n + 2) true` and entry `n` equals `fj (n + 1) false`. Again requires knowing the external step count `n` to know both *where* in the list to look and *which parity* to decode!
15. **`fcounter_at`**: (i) For all `a : OState` and `n : Nat`, `(frun a n).1 = a.1 + n`. (ii) **SUBSTANTIVE** (induction on `n`).
16. **`flipping_relay_nothing_persists`**: (i) For all `a : OState` and `x : Nat`, `¬ ∃ m n, m ≠ n ∧ OExistsIn (frun a m) x ∧ OExistsIn (frun a n) x`. (ii) **SUBSTANTIVE**.

### C. Premise-Testing Theorems
- `ordered_relay_reading` (and `flipping_ordered_relay` + `flipping_relay_nothing_persists`): Aim to show that even genuine knowledge of *temporal order* (`true` before `false` vs `false` before `true`) under `LocalInTime` dynamics does not require `Reading.T` (a persisting `Thing`), because momentary states indexed by `s.1 : Nat` can pass along an append-only (or parity-flipping) log list `s.2.2`.

### D. Unused/Redundant Hypotheses, Misleading Names, and Redundant Theorems
- **Unused theorems and parameters**: `ostate_ext` and `fscript` are proved and never used anywhere; in `ordered_relay_reading`, `Rep : Nat → Prop` is completely unused.
- **Hidden external clock oracle**: Neither `odyn` nor `fdyn` supports a single state-based judgment `J : OState → Prop` that is `Correct` at `k = 2` and `k = 3`; `OrderJudgment n` relies on the meta-level parameter `n` because `Correct` quantifies over arbitrary initial states `a` with arbitrary pre-existing logs `a.2.2` (Section F, Statement 10).

---

# FILE 7: `LanguageAndTruth/Acceptance.lean`

### A. Definitions and Structures
1. `Practice`: Structure with `Sentence : Type`, `Accepts : Nat → Sentence → Prop`, `TrueAt : Nat → Sentence → Prop`, and an operator `wasNotTrue : Nat → Sentence → Sentence`.
2. `Practice.AcceptedIsTrue P`: `∀ t s, P.Accepts t s → P.TrueAt t s`.
3. `Practice.Reduction P`: `∀ t s, P.TrueAt t s ↔ P.Accepts t s`.
4. `Practice.SelfCorrects P`: `∃ t t' s, t < t' ∧ P.Accepts t s ∧ P.Accepts t' (P.wasNotTrue t s)`.
5. `Practice.Revises P`: `∃ t t' s, t < t' ∧ P.Accepts t s ∧ ¬ P.Accepts t' s ∧ P.Accepts t' (P.wasNotTrue t s)`.
6. `Practice.VerdictsFactive P`: `∀ t t' s, t < t' → P.Accepts t s → P.Accepts t' (P.wasNotTrue t s) → P.TrueAt t' (P.wasNotTrue t s) → ¬ P.TrueAt t s`. *Much weaker than "verdicts are factive" suggests*: it bakes the entire witness condition of `SelfCorrects` (`t < t'`, `Accepts t s`, and `Accepts t' (wasNotTrue t s)`) into its antecedent, making `VerdictsFactive` *automatically vacuous* whenever `¬ SelfCorrects`!
7. `Sent`: Inductive type `base | wasNot (t : Nat) (s : Sent)`.
8. `realTrue`: `realTrue .base = False`, `realTrue (.wasNot _ s) = ¬ realTrue s` (ignores the time index completely).
9. `revises t s`: `(t = 0 ∧ s = .base) ∨ (0 < t ∧ s = .wasNot 0 .base)`.
10. `EventuallyAccepted Accepts s`: `∃ n, ∀ m, n ≤ m → Accepts m s`.
11. `FixedBy IsTrue disc`: `∀ w w' s, disc w = disc w' → (IsTrue w s ↔ IsTrue w' s)`.
12. `SettledBySaid said disc`: `∃ f : Record → α, ∀ w, disc w = f (said w)`.

### B. Theorems (17)
1. **`hallucination_argument`**: (i) For any `Sentence`, `IsTrue Acceptable : Sentence → Prop`, if `∃ s, Acceptable s ∧ ¬ IsTrue s`, then `¬ ∀ s, IsTrue s ↔ Acceptable s`. (ii) **IMMEDIATE**.
2. **`premise_one_exactly`**: (i) If `∀ s, IsTrue s ↔ D s`, then `(∀ s, A s → IsTrue s) ↔ (∀ s, A s → D s)`. (ii) **IMMEDIATE**.
3. **`acceptable_falsehood_iff`**: (i) If `∀ s, IsTrue s ↔ D s`, then `(∃ s, A s ∧ ¬ IsTrue s) ↔ (∃ s, A s ∧ ¬ D s)`. (ii) **IMMEDIATE**.
4. **`reduction_gives_accepted_is_true`**: (i) For every `P : Practice`, `P.Reduction → P.AcceptedIsTrue`. (ii) **IMMEDIATE**.
5. **`revises_gives_self_correction`**: (i) For every `P : Practice`, `P.Revises → P.SelfCorrects`. (ii) **IMMEDIATE** (drops one conjunct).
6. **`self_correction_cost`**: (i) For every `P : Practice`, `P.AcceptedIsTrue → P.SelfCorrects → P.VerdictsFactive → False`. (ii) **SUBSTANTIVE** (though 2 lines once definitions are set up).
7. **`no_self_correction_gives_verdicts`**: (i) For every `P : Practice`, `¬ P.SelfCorrects → P.VerdictsFactive`. (ii) **VACUOUS**. Holds *only* because `SelfCorrects` was baked into the antecedent of `VerdictsFactive`; `wasNotTrue` need not be semantically factive at all (see Section F, Statement 11).
8. **`verdicts_iff_no_self_correction`**: (i) For every `P : Practice`, if `P.AcceptedIsTrue`, then `P.VerdictsFactive ↔ ¬ P.SelfCorrects`. (ii) **IMMEDIATE** (combines `self_correction_cost` with the vacuous `no_self_correction_gives_verdicts`).
9. **`timeless_reduction_forbids_change`**: (i) For any `IsTrue : Sentence → Prop` and `Accepts : Nat → Sentence → Prop`, if `∀ t s, IsTrue s ↔ Accepts t s`, then `∀ t t' s, Accepts t s ↔ Accepts t' s`. (ii) **IMMEDIATE**.
10. **`revises_corrects_itself`**: (i) `0 < 1 ∧ revises 0 .base ∧ ¬ revises 1 .base ∧ revises 1 (.wasNot 0 .base)`. (ii) **SUBSTANTIVE** (helper lemma verifying the concrete schedule `revises`).
11. **`realist_exit`**
    - (i) There exists `P : Practice` such that `P.Revises ∧ P.VerdictsFactive ∧ ¬ P.AcceptedIsTrue`.
    - (ii) **SUBSTANTIVE**.
    - (iii) Witness: `Sentence := Sent`, `Accepts := revises`, `TrueAt _ := realTrue`. Accepts a falsehood `.base` at `t = 0` and corrects to `.wasNot 0 .base` at `t ≥ 1`; a realist would accept this minimal model of fallible inquiry and genuine self-correction.
12. **`relativist_exit`**
    - (i) There exists `P : Practice` such that `P.Reduction ∧ P.Revises ∧ ¬ P.VerdictsFactive`.
    - (ii) **SUBSTANTIVE**.
    - (iii) Witness: `Sentence := Sent`, `Accepts := revises`, `TrueAt := revises`. Here `.base` was "true at `0`" AND "`.base` was not true at `0`" is "true at `1`"; a thoroughgoing relativist reducing truth-at-`t` to acceptance-at-`t` accepts losing cross-temporal factivity of retrospective verdicts.
13. **`unrevising_exit`**
    - (i) There exists `P : Practice` such that `P.Reduction ∧ P.VerdictsFactive ∧ ¬ P.SelfCorrects ∧ ∃ s, ¬ P.Accepts 0 (P.wasNotTrue 0 s) ∧ P.Accepts 1 (P.wasNotTrue 0 s)`.
    - (ii) **DEGENERATE WITNESS**.
    - (iii) Witness: `Accepts t s := (0 < t ∧ s = .wasNot 0 .base)`, `TrueAt := Accepts`. At `t = 0`, *nothing whatsoever is accepted or true* (so `.base` is untrue at `0`, yet "`.base` was not true at `0`" is *also* untrue at `0`, and magically *becomes* true at `t = 1` when accepted!), and no other sentence is ever accepted. A defender of `Reduction + VerdictsFactive` would hardly accept an initially mute community whose sole belief is that a sentence they never accepted wasn't true when they accepted nothing.
    - (iv) Not fully forced (the community could accept persistent truths at `t = 0`), though `Reduction + ¬ SelfCorrects` does force that they can never accept `wasNotTrue 0 s` at `t = 1` for any `s` they *did* accept at `t = 0`, and forces `TrueAt = Accepts` so newly accepted retrospective truths at `t = 1` had to be "untrue" at `t = 0`!
14. **`long_run_reduction_is_consistent`**
    - (i) There exists `P : Practice` such that `(∀ t s, P.TrueAt t s ↔ EventuallyAccepted P.Accepts s) ∧ P.Revises ∧ P.VerdictsFactive ∧ ¬ P.AcceptedIsTrue`.
    - (ii) **SUBSTANTIVE**.
    - (iii) Witness: `Accepts 0 s := (s = .base)`, `Accepts (n+1) s := realTrue s`, `TrueAt _ := realTrue`. While jumping to instant full omniscience at `t = 1` (including accepting `.wasNot 500 .base` at `t = 1`) is stylized, a Peircean/long-run convergence theorist would accept this as demonstrating formal consistency of eventual-acceptance truth with initial error and revision.
15. **`fixed_by_something_said_iff`**: (i) `(∃ (α : Type) (disc : World → α), FixedBy IsTrue disc ∧ SettledBySaid said disc) ↔ FixedBy IsTrue said`. (ii) **SUBSTANTIVE** (elementary function factoring; witness for right-to-left is `α := Record`, `disc := said`, `f := id`).
16. **`discourse_dilemma`**: (i) If `¬ FixedBy IsTrue said` and `FixedBy IsTrue disc`, then `¬ SettledBySaid said disc`. (ii) **IMMEDIATE** (contrapositive of left-to-right of `fixed_by_something_said_iff`).
17. **`two_worlds_refute_fixed_by_said`**: (i) If `∃ w w' s, said w = said w' ∧ IsTrue w s ∧ ¬ IsTrue w' s`, then `¬ FixedBy IsTrue said`. (ii) **IMMEDIATE** (unfolds `FixedBy`).

### C. Premise-Testing / Exit Theorems
- `realist_exit`, `relativist_exit`, `unrevising_exit`: Show the three ways out of `self_correction_cost` (`AcceptedIsTrue ∧ SelfCorrects ∧ VerdictsFactive → False`), dropping `AcceptedIsTrue`, `VerdictsFactive`, or `SelfCorrects` respectively.
- `long_run_reduction_is_consistent`: Shows replacing current-time `Reduction` with `EventuallyAccepted` avoids `self_correction_cost` (since it drops `AcceptedIsTrue`).

### D. Unused/Redundant Hypotheses, Misleading Names, and Redundant Theorems
- **Rigged definition**: `VerdictsFactive` includes `t < t' → P.Accepts t s → P.Accepts t' (P.wasNotTrue t s)` in its antecedent, manufacturing the vacuous theorem `no_self_correction_gives_verdicts` and the right-to-left half of `verdicts_iff_no_self_correction`.

---

# FILE 8: `LanguageAndTruth/Illusion.lean`

### A. Definitions and Structures
1. `Frame`: Structure with `Sentence : Type`, `Way : Type`, `IsHowThingsAre : Way → Prop`, `FallsShort : Sentence → Way → Prop`, `HeldTrue : Sentence → Prop`, `Articulates : Sentence → Way → Prop`.
2. `Frame.Illusory fr s`: `∃ w, fr.IsHowThingsAre w ∧ fr.FallsShort s w`. *Weaker than "illusory" suggests when multiple `Way`s exist*: `s` counts as `Illusory` if it falls short of *some* way things are, even if it perfectly articulates another way things are!
3. `Frame.TruthIsIllusion fr`: `∀ s, fr.HeldTrue s → fr.Illusory s`. *Note*: applies only to `HeldTrue` sentences, and says nothing about truth if nothing is `HeldTrue`.
4. `Frame.NoRealityApart fr`: `∀ w, fr.IsHowThingsAre w → ∃ s, fr.Articulates s w`.
5. `Frame.NoRealityApartFromHeld fr`: `∀ w, fr.IsHowThingsAre w → ∃ s, fr.HeldTrue s ∧ fr.Articulates s w`.
6. `Frame.Fit fr`: `∀ s w, fr.Articulates s w → ¬ fr.FallsShort s w`.
7. `Frame.OneWay fr`: `∀ w w', fr.IsHowThingsAre w → fr.IsHowThingsAre w' → w = w'`.
8. `Frame.SomethingHeld fr`: `∃ s, fr.HeldTrue s`.
9. `Frame.IllusoryByEveryMeasure fr s`: `∀ w, fr.IsHowThingsAre w → fr.FallsShort s w`.
10. `Frame.TruthIsIllusionByEveryMeasure fr`: `∀ s, fr.HeldTrue s → fr.IllusoryByEveryMeasure s`.
11. `TruthTalk`: Separate structure with `Sentence : Type`, `Holds`, `T`, `HeldTrue : Sentence → Prop`.

### B. Theorems (13)
1. **`strong_clause_gives_weak`**: (i) For every `fr : Frame`, `fr.NoRealityApartFromHeld → fr.NoRealityApart`. (ii) **IMMEDIATE**.
2. **`illusion_conflict`**: (i) For every `fr : Frame`, `fr.TruthIsIllusion → fr.NoRealityApartFromHeld → fr.Fit → fr.OneWay → fr.SomethingHeld → False`. (ii) **SUBSTANTIVE**.
3. **`weak_clause_is_not_enough`**
   - (i) There exists `fr : Frame` satisfying `TruthIsIllusion`, `NoRealityApart`, `Fit`, `OneWay`, `SomethingHeld`, and `¬ NoRealityApartFromHeld`.
   - (ii) **SUBSTANTIVE**.
   - (iii) Witness: `Sentence = Bool`, `Way = Unit`, `IsHowThingsAre = True`, `HeldTrue = FallsShort = (· = true)`, `Articulates = (· = false)`. Reality is articulated by an *unheld* sentence `false` while the *held* sentence `true` falls short; cleanly distinguishes articulability in principle from articulation by our actual beliefs.
4. **`skeptical_exit`**
   - (i) There exists `fr : Frame` satisfying `TruthIsIllusion`, `Fit`, `OneWay`, `SomethingHeld`, and `¬ NoRealityApart`.
   - (ii) **SUBSTANTIVE**.
   - (iii) Witness: `Sentence = Unit`, `Way = Bool`, `IsHowThingsAre = FallsShort = (· = true)`, `Articulates = (· = false)`, `HeldTrue = True`. The actual way `true` is unarticulated by any sentence and all held sentences fall short of it; a Kantian/Nietzschean noumenal skeptic would accept this minimal schema.
5. **`idealist_exit`**
   - (i) There exists `fr : Frame` satisfying `NoRealityApartFromHeld`, `Fit`, `OneWay`, `SomethingHeld`, and `¬ TruthIsIllusion`.
   - (ii) **SUBSTANTIVE**.
   - (iii) Witness: `Sentence = Bool`, `Way = Unit`, `HeldTrue = Articulates = (· = true)`, `FallsShort = (· = false)`. Held-true sentence articulates reality without falling short; acceptable minimal schema for rejecting `TruthIsIllusion`.
6. **`perspectivist_exit`**
   - (i) There exists `fr : Frame` satisfying `TruthIsIllusion`, `NoRealityApartFromHeld`, `Fit`, `SomethingHeld`, and `¬ OneWay`.
   - (ii) **DEGENERATE WITNESS** (trading on `∃ w` in `Illusory`).
   - (iii) Witness: `Sentence = Bool`, `Way = Bool`, `IsHowThingsAre = True`, `HeldTrue = True`, `Articulates := (s = w)`, `FallsShort := (s ≠ w)`. Here *every* held-true sentence accurately articulates a genuine way things are without falling short of it (`s = w`), and is called "illusory" (`TruthIsIllusion`) *solely* because it is not identical to the *other* perspective (`!s`)! A perspectivist holds that perspectives are partial, not that accurate articulation of a genuine perspective means "truth is an illusion"—indeed `illusion_by_every_measure_conflict` immediately refutes this exit when `Illusory` requires falling short of *all* ways things are.
   - (iv) **Forced**: Under `NoRealityApartFromHeld ∧ Fit`, for *every* way `w` things are, some held-true sentence `s` *must* articulate `w` and *not* fall short of `w`; thus `TruthIsIllusion` can only hold by having `s` fall short of some *second* way `w' ≠ w`.
7. **`falling_short_exit`**
   - (i) There exists `fr : Frame` satisfying `TruthIsIllusion`, `NoRealityApartFromHeld`, `OneWay`, `SomethingHeld`, and `¬ Fit`.
   - (ii) **DEGENERATE WITNESS**.
   - (iii) Witness: `Sentence = Unit`, `Way = Unit`, all four predicates (`IsHowThingsAre`, `FallsShort`, `HeldTrue`, `Articulates`) identically `True`. While someone rejecting `Fit` holds that human articulation of reality simultaneously simplifies/falls short of it, a 1-sentence, 1-way universal-`True` model lacks any distinction between sentences that articulate reality and sentences that do not.
   - (iv) Not forced (`Sentence = Bool` could easily distinguish articulating from non-articulating sentences while both fall short).
8. **`nothing_held_leaves_no_way_things_are`**: (i) For every `fr : Frame`, `fr.NoRealityApartFromHeld → ¬ fr.SomethingHeld → ∀ w, ¬ fr.IsHowThingsAre w`. (ii) **SUBSTANTIVE** (short but crucial).
9. **`nothing_held_exit`**
   - (i) There exists `fr : Frame` satisfying `TruthIsIllusion`, `NoRealityApartFromHeld`, `Fit`, `OneWay`, and `¬ SomethingHeld`.
   - (ii) **DEGENERATE WITNESS**.
   - (iii) Witness: `Sentence = Unit`, `Way = Unit`, all four predicates identically `False`! Nothing is held true, there is no way things are, and *no sentence is illusory*. Nobody advocating suspending all belief because "truth is an illusion" would accept a world in which *zero sentences are illusory* and *there is no way things are at all*.
   - (iv) **Forced!** By `nothing_held_leaves_no_way_things_are`, *every* model of `NoRealityApartFromHeld ∧ ¬ SomethingHeld` has `∀ w, ¬ IsHowThingsAre w`, which mathematically forces `∀ s, ¬ fr.Illusory s` (zero illusory sentences!) and forces `TruthIsIllusion`, `NoRealityApartFromHeld`, and `OneWay` to hold *purely vacuously* (see Section F, Statement 12).
10. **`illusion_by_every_measure_conflict`**: (i) For every `fr : Frame`, if `fr.TruthIsIllusionByEveryMeasure`, `fr.NoRealityApartFromHeld`, `fr.Fit`, and `∃ w, fr.IsHowThingsAre w`, then `False`. (ii) **SUBSTANTIVE** (eliminates `OneWay` and `SomethingHeld`).
11. **`nothing_is_true_does_not_hold`**: (i) For every `tt : TruthTalk` with `∀ s, tt.Holds s → tt.T s`, and every `θ : tt.Sentence`, if `tt.Holds θ → ∀ s, ¬ tt.T s`, then `¬ tt.Holds θ`. (ii) **SUBSTANTIVE** (self-application at `θ`).
12. **`error_theory_does_not_hold_if_held`**: (i) For every `tt : TruthTalk` with `∀ s, tt.Holds s → tt.T s`, and `θ` with `tt.HeldTrue θ`, if `tt.Holds θ → ∀ s, tt.HeldTrue s → ¬ tt.T s`, then `¬ tt.Holds θ`. (ii) **SUBSTANTIVE**.
13. **`unheld_error_theory_is_consistent`**
    - (i) There exist `tt : TruthTalk` and `θ : tt.Sentence` such that `(∀ s, tt.T s ↔ tt.Holds s)`, `(tt.Holds θ ↔ ∀ s, tt.HeldTrue s → ¬ tt.T s)`, `tt.Holds θ`, `¬ tt.HeldTrue θ`, and `∃ s, tt.HeldTrue s`.
    - (ii) **SUBSTANTIVE**.
    - (iii) Witness: `Sentence = Bool`, `Holds = T = (· = true)`, `HeldTrue = (· = false)`, `θ = true`. Cleanly and accurately witnesses that "every held-true sentence is untrue" can hold provided nobody holds *that* sentence true.

### C. Premise-Testing / Exit Theorems
- `weak_clause_is_not_enough`, `skeptical_exit`, `idealist_exit`, `perspectivist_exit`, `falling_short_exit`, `nothing_held_exit`: Test all five premises of `illusion_conflict` (dropping or weakening `NoRealityApartFromHeld`, `TruthIsIllusion`, `OneWay`, `Fit`, and `SomethingHeld` respectively).
- `unheld_error_theory_is_consistent`: Shows `hHeld : tt.HeldTrue θ` cannot be dropped from `error_theory_does_not_hold_if_held`.

### D. Unused/Redundant Hypotheses, Misleading Names, and Redundant Theorems
- **Unused field**: `TruthTalk.HeldTrue` is unused in `nothing_is_true_does_not_hold` (and `nothing_is_true_does_not_hold` is just `error_theory_does_not_hold_if_held` specialized to `HeldTrue := fun _ => True`).

---

# FILE 9: `LanguageAndTruth/Dependence.lean`

### A. Definitions and Structures
1. `Setting`: Structure with `Fact : Type`, `Vocabulary : Type`, `RelativeTo : Fact → Vocabulary → Prop`, and `useFact : Vocabulary → Option Fact` (a partial function assigning at most one "fact that `v` is used" to each vocabulary `v`).
2. `Setting.EveryFactRelative S`: `∀ x : S.Fact, ∃ v : S.Vocabulary, S.RelativeTo x v`.
3. `Setting.UseIsFact S`: `∀ x v, S.RelativeTo x v → ∃ y, S.useFact v = some y`.
4. `Setting.DependsOn S x y`: `∃ v, S.RelativeTo x v ∧ S.useFact v = some y`.
5. `Setting.Grounded S`: `WellFounded (fun y x => S.DependsOn x y)` (no infinite chain `x₀ DependsOn x₁ DependsOn x₂ ...`).
6. `partialUse`: Maps `false ↦ some true` and `true ↦ none`.

### B. Theorems (9)
1. **`every_fact_depends`**: (i) For every `S : Setting`, `S.EveryFactRelative → S.UseIsFact → ∀ x, ∃ y, S.DependsOn x y`. (ii) **SUBSTANTIVE** (chains `h1` and `h2`).
2. **`dependence_conflict`**: (i) For every `S : Setting`, `S.EveryFactRelative → S.UseIsFact → S.Grounded → S.Fact → False`. (ii) **SUBSTANTIVE** (well-founded induction on `x : S.Fact`; note `x : S.Fact` is essential because on `Fact = Empty` the three conditions are vacuously consistent).
3. **`endless_series_from_any_fact`**
   - (i) For every `S : Setting` satisfying `EveryFactRelative` and `UseIsFact`, and every `x : S.Fact`, there exists `f : Nat → S.Fact` with `f 0 = x` and `∀ n, S.DependsOn (f n) (f (n + 1))`.
   - (ii) **SUBSTANTIVE** (uses `Classical.choose` / Dependent Choice).
   - (iii) Witness: Iterates `Classical.choose (every_fact_depends ...)`. *Note*: "endless series" does *not* imply infinitely many distinct facts—if `DependsOn x x`, `f` is just the constant function `fun _ => x`.
4. **`exception_exit`**
   - (i) There exists `S : Setting` with `S.UseIsFact ∧ S.Grounded ∧ ¬ S.EveryFactRelative ∧ ∃ x y, S.DependsOn x y`.
   - (ii) **SUBSTANTIVE**.
   - (iii) Witness: `Fact = Bool`, `Vocabulary = Unit`, `false` is relative to `()`, `useFact () = some true`, `true` is unrelative (foundational fact). Foundationalists would accept this minimal 2-tier model.
5. **`some_use_not_a_fact_exit`**
   - (i) There exists `S : Setting` with `S.EveryFactRelative ∧ S.Grounded ∧ ¬ S.UseIsFact ∧ ∃ x y, S.DependsOn x y`.
   - (ii) **SUBSTANTIVE**.
   - (iii) Witness: `Fact = Vocabulary = Bool`, `RelativeTo = (=)`, `useFact = partialUse` (`false` depends on `true`; `true` is relative to vocabulary `true` whose use is not a fact). Acceptable minimal 2-level model.
6. **`no_use_facts_no_dependence`**: (i) For every `S : Setting`, `(∀ v, S.useFact v = none) → ∀ x y, ¬ S.DependsOn x y`. (ii) **IMMEDIATE**.
7. **`no_use_facts_exit`**
   - (i) There exists `S : Setting` with `S.EveryFactRelative ∧ S.Grounded ∧ ¬ S.UseIsFact ∧ (∀ v, S.useFact v = none) ∧ ∃ _ : S.Fact, True`.
   - (ii) **DEGENERATE WITNESS**.
   - (iii) Witness: `Fact = Unit`, `Vocabulary = Unit`, `RelativeTo = True`, `useFact _ = none`. `DependsOn` is completely empty (`Grounded` holds vacuously with zero dependence relations) on a 1-fact world. Someone holding that *no* vocabulary-use is a fact might accept empty `DependsOn`, though `Fact = Unit` is trivial and `some_use_not_a_fact_exit` already tested `¬ UseIsFact` non-vacuously.
   - (iv) Empty `DependsOn` is forced by `∀ v, useFact v = none`; `Fact = Unit` is not.
8. **`circle_exit`**
   - (i) There exists `S : Setting` with `S.EveryFactRelative ∧ S.UseIsFact ∧ ¬ S.Grounded ∧ ∃ x, S.DependsOn x x`.
   - (ii) **DEGENERATE WITNESS**.
   - (iii) Witness: `Fact = Unit`, `Vocabulary = Unit`, `RelativeTo = True`, `useFact _ = some ()`. A 1-fact universe where the single fact depends *immediately on itself*. Coherentists/holists typically reject immediate self-dependence (`DependsOn x x`) in favor of mutual/holistic cycles across distinct facts.
   - (iv) Not forced (unless `∃ x, S.DependsOn x x` is explicitly demanded as in the last conjunct!): `EveryFactRelative ∧ UseIsFact ∧ ¬ Grounded` is easily satisfied on `Bool` with `∀ x, ¬ S.DependsOn x x` via a 2-cycle `x ↦ !x` (see Section F, Statement 13).
9. **`regress_exit`**
   - (i) There exists `S : Setting` with `S.EveryFactRelative ∧ S.UseIsFact ∧ ¬ S.Grounded ∧ ∃ num : S.Fact → Nat, ∀ x y, S.DependsOn x y → num x < num y`.
   - (ii) **SUBSTANTIVE**.
   - (iii) Witness: `Fact = Vocabulary = Nat`, `n` is relative to `n + 1`, `useFact v = some v`, `num = id`. Clean, standard infinite-regress model.

### C. Premise-Testing / Exit Theorems
- `exception_exit`, `some_use_not_a_fact_exit` / `no_use_facts_exit`, and `circle_exit` / `regress_exit`: Test dropping each of the three main hypotheses (`EveryFactRelative`, `UseIsFact`, `Grounded`) of `dependence_conflict` on inhabited `Fact`.

### D. Unused/Redundant Hypotheses, Misleading Names, and Redundant Theorems
- **Overlapping exit theorems**: `some_use_not_a_fact_exit` and `no_use_facts_exit` both demonstrate dropping `UseIsFact` (`some_use_not_a_fact_exit` is strictly more informative as `DependsOn` is non-empty); `circle_exit` and `regress_exit` both demonstrate dropping `Grounded`.
- **Unused quantifier parameter**: In `Setting.UseIsFact` (`∀ x v, S.RelativeTo x v → ∃ y, S.useFact v = some y`), `useFact v` does not depend on `x` beyond `v` being related to *some* `x`.

---

# FILE 10: `TranscendentalArguments.lean`

### A. Definitions and Structures
1. `Proposition (W : Type)`: Abbreviates `W → Prop`.
2. `Valid P Q`: `∀ w : W, P w → Q w`.
3. `WeakeningSituation Bel P Q`: `∃ w : W, P w ∧ Bel Q w ∧ ¬ Q w`.
4. `CannotBeFalselyBelieved Bel Q`: `∀ w : W, Bel Q w → Q w`.
5. `ConditionOfBelief Bel Q`: `∀ (p : W → Prop) (w : W), Bel p w → Q w`.
6. `Error Bel`: `fun w => ∃ p : W → Prop, ¬ p w ∧ Bel p w` (at least one false belief at `w`).
7. `Diverge Bel`: `fun w => ∃ p : W → Prop, (p w ∧ ¬ Bel p w) ∨ (¬ p w ∧ Bel p w)` (truth and belief fail to coincide on at least one proposition at `w`).
8. `Infallible Bel`: `fun w => ∀ p : W → Prop, Bel p w → p w`.
9. `Coincide Bel`: `fun w => ∀ p : W → Prop, p w ↔ Bel p w`.
10. `Measure Bel`: For `Bel : A → Proposition W → Proposition W`, `fun w => ∀ (a : A) (p : W → Prop), Bel a p w → p w` (every agent's every belief at `w` is true at `w`).

### B. Theorems (19)
1. **`valid_conclusion_holds_in_every_source`**: (i) For any index type `ι`, `src : ι → W`, and `P Q : W → Prop`, `(∀ i, P (src i)) → Valid P Q → ∀ i, Q (src i)`. (ii) **IMMEDIATE**.
2. **`not_valid_of_fails_in_a_source`**: (i) Given `∀ i, P (src i)`, `i : ι`, and `¬ Q (src i)`, concludes `¬ Valid P Q`. (ii) **IMMEDIATE**.
3. **`no_valid_argument_separates`**: (i) Given `a b : W` with `P a`, `P b`, `F a`, `¬ F b`, concludes `¬ Valid P F ∧ ¬ Valid P (fun w => ¬ F w)`. (ii) **IMMEDIATE**.
4. **`valid_excludes_weakeningSituation`**: (i) For any `Bel`, `P`, `Q`, `Valid P Q → ¬ WeakeningSituation Bel P Q`. (ii) **IMMEDIATE**.
5. **`valid_iff_no_weakeningSituation`**: (i) If `Valid P (Bel Q)`, then `Valid P Q ↔ ¬ WeakeningSituation Bel P Q`. (ii) **IMMEDIATE** (trivial classical first-order tautology `(P → B) → ((P → Q) ↔ ¬(P ∧ B ∧ ¬Q))`).
6. **`modest_does_not_entail_ambitious`**
   - (i) There exist `Bel : Proposition Bool → Proposition Bool` and `P Q : Proposition Bool` with `Valid P (Bel Q)`, `WeakeningSituation Bel P Q`, `∃ w, Q w`, `∃ w, ¬ Q w`, and `∀ w, ¬ Bel (fun _ => False) w`.
   - (ii) **SUBSTANTIVE**.
   - (iii) Witness: `Bel p _ := p true`, `P := True`, `Q := (· = true)`. At `w = false`, the agent's beliefs reflect world `true` (a skeptical deception/envatment scenario); any defender of the gap between modest (`P → Bel Q`) and ambitious (`P → Q`) transcendental arguments would accept this witness.
7. **`conditionOfBelief_cannot_be_falsely_believed`**: (i) `ConditionOfBelief Bel Q → CannotBeFalselyBelieved Bel Q`. (ii) **IMMEDIATE** (instantiates `p := Q`).
8. **`no_weakeningSituation_of_cannot_be_falsely_believed`**: (i) `CannotBeFalselyBelieved Bel Q → ¬ WeakeningSituation Bel P Q`. (ii) **IMMEDIATE**.
9. **`no_weakeningSituation_for_any_premise_iff`**: (i) `(∀ P, ¬ WeakeningSituation Bel P Q) ↔ CannotBeFalselyBelieved Bel Q`. (ii) **SUBSTANTIVE** (short classical equivalence setting `P := fun _ => True`).
10. **`weakeningSituation_has_error`**: (i) `WeakeningSituation Bel P Q → ∃ w, Error Bel w`. (ii) **IMMEDIATE** (witnesses `p := Q`).
11. **`error_not_falsely_believed`**: (i) For all `Bel` and `w`, `Bel (Error Bel) w → ¬¬ Error Bel w`. (ii) **SUBSTANTIVE** (diagonal self-reference: if `¬ Error Bel w`, then `Error Bel` itself is a false belief witnessing `Error Bel w`).
12. **`error_cannot_be_falsely_believed`**: (i) For all `Bel`, `CannotBeFalselyBelieved Bel (Error Bel)`. (ii) **SUBSTANTIVE** (`Classical.byContradiction` on `error_not_falsely_believed`).
13. **`believed_error_has_another_witness`**
    - (i) For all `Bel` and `w`, if `Bel (Error Bel) w`, there exists `p : W → Prop` such that `¬ p w ∧ Bel p w ∧ p ≠ Error Bel`.
    - (ii) **SUBSTANTIVE**.
    - (iii) Witness: Any `p` witnessing `Error Bel w` (which holds by `error_cannot_be_falsely_believed`), since `¬ p w` while `Error Bel w` holds, forcing `p ≠ Error Bel`. Genuinely non-trivial structural insight: believing "I have a false belief" cannot be one's *only* false belief (indeed it is true, so some *other* belief must be false).
14. **`no_weakeningSituation_for_error`**: (i) For all `Bel` and `P`, `¬ WeakeningSituation Bel P (Error Bel)`. (ii) **SUBSTANTIVE** (immediate corollary of `error_not_falsely_believed`).
15. **`infallible_excludes_believed_error`**: (i) For all `Bel` and `w`, `Infallible Bel w → ¬ Bel (Error Bel) w`. (ii) **SUBSTANTIVE**.
16. **`diverge_cannot_be_falsely_believed`**: (i) For all `Bel`, `CannotBeFalselyBelieved Bel (Diverge Bel)`. (ii) **SUBSTANTIVE**.
17. **`coincide_excludes_believed_divergence`**: (i) For all `Bel` and `w`, `Coincide Bel w → ¬ Bel (Diverge Bel) w`. (ii) **SUBSTANTIVE** (note: purely constructive).
18. **`measure_fails_if_disbelieved`**: (i) For all `Bel : A → Proposition W → Proposition W`, `w : W`, and `a : A`, `Bel a (fun v => ¬ Measure Bel v) w → ¬ Measure Bel w`. (ii) **SUBSTANTIVE** (clean formalization of Plato's *peritrope* against Protagoras).
19. **`measure_can_hold`**
    - (i) There exist `Bel : Unit → Proposition Unit → Proposition Unit` and `w : Unit` such that `Measure Bel w` holds.
    - (ii) **DEGENERATE WITNESS**.
    - (iii) Witness: `A = Unit`, `W = Unit`, `Bel := fun _ _ _ => False`! A 1-agent, 1-world model in which the lone agent *believes nothing whatsoever*, satisfying `Measure` ("every belief of every agent is true") purely vacuously via `False.elim`! No relativist or Protagorean would accept universal suspension of all belief on `Unit` as showing `Measure` can hold.
    - (iv) **Not forced**: `Measure Bel w` easily holds non-vacuously with multiple agents and inhabited consistent beliefs (e.g., `Bel _ p w := p w` on `Bool`; see Section F, Statement 14).

### C. Premise-Testing Theorems
- `modest_does_not_entail_ambitious`: Shows `Valid P (Bel Q)` (even with non-trivial `Q` and `∀ w, ¬ Bel False w`) does not entail `Valid P Q`.

### D. Unused/Redundant Hypotheses, Misleading Names, and Redundant Theorems
- **Unused parameters**: `Bel` is unused in `valid_excludes_weakeningSituation`; `P` is unused in `no_weakeningSituation_of_cannot_be_falsely_believed` and `weakeningSituation_has_error` and `no_weakeningSituation_for_error`.
- **Redundant theorem pairs**: `no_weakeningSituation_for_any_premise_iff` + `error_cannot_be_fals

---

## Second reply

ely_believed` makes `no_weakeningSituation_for_error` redundant; `valid_iff_no_weakeningSituation` makes `valid_excludes_weakeningSituation` redundant; `no_weakeningSituation_for_any_premise_iff` makes `no_weakeningSituation_of_cannot_be_falsely_believed` redundant; `error_cannot_be_falsely_believed` makes `error_not_falsely_believed` redundant classically.

---

# FILE 11: `TranscendentalArgumentsClassical.lean`

### A. Definitions and Structures
1. `Proposition (W : Type)`, `Valid`, `WeakeningSituation`, `CannotBeFalselyBelieved`, `Error`, `Diverge`, `Coincide`, `ConditionOfBelief`: Identical to their definitions in `TranscendentalArguments.lean` (with `{W : Type}` implicit).
2. `believer (p : Prop)`: Defines a belief operator on `Proposition Unit` (`(Unit → Prop) → (Unit → Prop)`) by `fun q _ => (p ∧ ¬ q ()) ∨ (q () ↔ p) ∨ (q () ↔ (p ∨ ¬ p))`. *Degenerate as a belief operator*: whenever `p` holds, the first disjunct `p ∧ ¬ q ()` causes `believer p` to believe `fun _ => False` (every impossible proposition)!
3. `NoCounterexample P Q`: `¬ ∃ w : W, P w ∧ ¬ Q w` (classically equivalent to `Valid P Q`, constructively weaker: `∀ w, P w → ¬¬ Q w`).
4. `NeverFalselyBelieved Bel Q`: `¬ ∃ w : W, Bel Q w ∧ ¬ Q w` (constructively weaker counterpart of `CannotBeFalselyBelieved Bel Q`, equivalent to `∀ w, Bel Q w → ¬¬ Q w`).

### B. Theorems (31)
1. **`no_weakeningSituation_iff_not_false`**
   - (i) For every `W`, `Bel : Proposition W → Proposition W`, and `P Q : Proposition W`, if `Valid P (Bel Q)` holds, then `¬ WeakeningSituation Bel P Q ↔ ∀ w, P w → ¬¬ Q w`.
   - (ii) **IMMEDIATE**. Constructive unfolding of `WeakeningSituation` given `Valid P (Bel Q)`.
2. **`no_weakeningSituation_for_any_premise_iff_not_false`**
   - (i) For every `W`, `Bel`, and `Q`, `(∀ P : Proposition W, ¬ WeakeningSituation Bel P Q) ↔ ∀ w, Bel Q w → ¬¬ Q w`.
   - (ii) **SUBSTANTIVE** (short constructive equivalence instantiating `P := fun _ => True`).
3. **`error_not_false_where_believed`**
   - (i) For every `W`, `Bel`, and `w : W`, `Bel (Error Bel) w → ¬¬ Error Bel w`.
   - (ii) **SUBSTANTIVE** (identical to `error_not_falsely_believed` in File 10).
4. **`no_weakeningSituation_for_error`**
   - (i) For every `W`, `Bel`, and `P : Proposition W`, `¬ WeakeningSituation Bel P (Error Bel)`.
   - (ii) **SUBSTANTIVE** (identical to `no_weakeningSituation_for_error` in File 10).
5. **`diverge_not_false_where_believed`**
   - (i) For every `W`, `Bel`, and `w : W`, `Bel (Diverge Bel) w → ¬¬ Diverge Bel w`.
   - (ii) **SUBSTANTIVE**. Constructive counterpart of `diverge_cannot_be_falsely_believed`.
6. **`no_weakeningSituation_for_diverge`**
   - (i) For every `W`, `Bel`, and `P : Proposition W`, `¬ WeakeningSituation Bel P (Diverge Bel)`.
   - (ii) **SUBSTANTIVE** (corollary of `diverge_not_false_where_believed`).
7. **`believed_divergence_excludes_coincide`**
   - (i) For every `W`, `Bel`, and `w : W`, `Bel (Diverge Bel) w → ¬ Coincide Bel w`.
   - (ii) **SUBSTANTIVE** (contrapositive of `coincide_excludes_believed_divergence` in File 10).
8. **`em_of_not_false_implies_true`**
   - (i) If `∀ p : Prop, ¬¬ p → p`, then `∀ p : Prop, p ∨ ¬ p`.
   - (ii) **SUBSTANTIVE**. Standard intuitionistic proof that double-negation elimination implies Excluded Middle (`EM`).
9. **`em_of_valid_of_no_weakeningSituation`**
   - (i) If for all `Bel : Proposition Unit → Proposition Unit` and `P Q : Proposition Unit`, `Valid P (Bel Q) → ¬ WeakeningSituation Bel P Q → Valid P Q`, then `∀ p : Prop, p ∨ ¬ p`.
   - (ii) **SUBSTANTIVE** (instantiates `Bel := fun _ _ => True`, `P := fun _ => True`, `Q := fun _ => p` to derive double-negation elimination; note `Bel` here believes `fun _ => False`).
10. **`em_of_cannot_be_falsely_believed_of_no_weakeningSituation`**
    - (i) If for all `Bel : Proposition Unit → Proposition Unit` and `Q : Proposition Unit`, `(∀ P, ¬ WeakeningSituation Bel P Q) → CannotBeFalselyBelieved Bel Q`, then `∀ p : Prop, p ∨ ¬ p`.
    - (ii) **SUBSTANTIVE** (same instantiation `Bel := fun _ _ => True`, `Q := fun _ => p`).
11. **`error_believer_iff`**
    - (i) For every `p : Prop`, `Error (believer p) () ↔ (p ∨ ¬ p)`.
    - (ii) **SUBSTANTIVE**. Clever Diaconescu-style constructive reduction: if `p` holds, `fun _ => False` is falsely believed; if `¬ p` holds, `fun _ => p` is falsely believed; and any false belief in `believer p` decides `p ∨ ¬ p`.
12. **`believer_believes_error`**
    - (i) For every `p : Prop`, `believer p (Error (believer p)) ()` holds.
    - (ii) **SUBSTANTIVE** (uses `error_believer_iff` in the third disjunct `q () ↔ (p ∨ ¬ p)` of `believer p`).
13. **`em_of_error_cannot_be_falsely_believed`**
    - (i) If for every `Bel : Proposition Unit → Proposition Unit`, `CannotBeFalselyBelieved Bel (Error Bel)` holds, then `∀ p : Prop, p ∨ ¬ p`.
    - (ii) **SUBSTANTIVE**. However, *crucial model-degeneracy caveat*: proving `EM` from `W = Unit` relies essentially on `believer p` being allowed to believe manifestly impossible propositions (`∀ v, ¬ q v`). On `W = Unit`, if `Bel` is required never to believe an impossible proposition (`∀ q, (∀ v, ¬ q v) → ∀ w, ¬ Bel q w`—compare `∀ w, ¬ Bel (fun _ => False) w` in File 10's `modest_does_not_entail_ambitious`), then `CannotBeFalselyBelieved Bel (Error Bel)` holds *constructively without EM*! By contrast, on `W = Bool` (two worlds), `EM` still follows even for consistent believers (see Section F, Statements 13 and 14).
14. **`em_of_believed_error_has_another_witness`**
    - (i) If for every `Bel : Proposition Unit → Proposition Unit` and `w : Unit`, `Bel (Error Bel) w → ∃ p, ¬ p w ∧ Bel p w ∧ p ≠ Error Bel`, then `∀ p : Prop, p ∨ ¬ p`.
    - (ii) **SUBSTANTIVE** (reduces directly to `em_of_error_cannot_be_falsely_believed`; same `W = Unit` impossible-belief caveat applies).
15. **`diverge_believer_iff`**
    - (i) For every `p : Prop`, `Diverge (believer p) () ↔ (p ∨ ¬ p)`.
    - (ii) **SUBSTANTIVE**.
16. **`em_of_diverge_cannot_be_falsely_believed`**
    - (i) If for every `Bel : Proposition Unit → Proposition Unit`, `CannotBeFalselyBelieved Bel (Diverge Bel)` holds, then `∀ p : Prop, p ∨ ¬ p`.
    - (ii) **SUBSTANTIVE**.
17. **`valid_of_no_weakeningSituation_of_em`**
    - (i) Assuming `em : ∀ p : Prop, p ∨ ¬ p`, for every `W`, `Bel`, `P`, `Q`, `Valid P (Bel Q) → ¬ WeakeningSituation Bel P Q → Valid P Q`.
    - (ii) **IMMEDIATE** (case-splits on `em (Q w)`).
18. **`cannot_be_falsely_believed_of_no_weakeningSituation_of_em`**
    - (i) Assuming `em : ∀ p : Prop, p ∨ ¬ p`, for every `W`, `Bel`, `Q`, `(∀ P, ¬ WeakeningSituation Bel P Q) → CannotBeFalselyBelieved Bel Q`.
    - (ii) **IMMEDIATE** (case-splits on `em (Q w)` with `P := fun _ => True`).
19. **`diverge_cannot_be_falsely_believed_of_em`**
    - (i) Assuming `em : ∀ p : Prop, p ∨ ¬ p`, for every `W` and `Bel`, `CannotBeFalselyBelieved Bel (Diverge Bel)`.
    - (ii) **SUBSTANTIVE** (explicit-`em`, choice-free version of `diverge_cannot_be_falsely_believed`).
20. **`error_cannot_be_falsely_believed_of_em`**
    - (i) Assuming `em : ∀ p : Prop, p ∨ ¬ p`, for every `W` and `Bel`, `CannotBeFalselyBelieved Bel (Error Bel)`.
    - (ii) **SUBSTANTIVE** (explicit-`em`, choice-free version of `error_cannot_be_falsely_believed`).
21. **`believed_error_has_another_witness_of_em`**
    - (i) Assuming `em : ∀ p : Prop, p ∨ ¬ p`, for every `W`, `Bel`, and `w : W`, if `Bel (Error Bel) w`, then `∃ p : Proposition W, ¬ p w ∧ Bel p w ∧ p ≠ Error Bel`.
    - (ii) **SUBSTANTIVE**.
    - (iii) Witness: Any `p` witnessing `Error Bel w` obtained from `error_cannot_be_falsely_believed_of_em` (same sound witness as in File 10, now avoiding `Classical.choice` by taking `em` as an explicit hypothesis).
22. **`em_iff_error_cannot_be_falsely_believed`**
    - (i) `(∀ p : Prop, p ∨ ¬ p) ↔ ∀ Bel : Proposition Unit → Proposition Unit, CannotBeFalselyBelieved Bel (Error Bel)`.
    - (ii) **IMMEDIATE** (pairs `error_cannot_be_falsely_believed_of_em` and `em_of_error_cannot_be_falsely_believed`).
23. **`noCounterexample_of_valid`**
    - (i) For every `W` and `P Q : Proposition W`, `Valid P Q → NoCounterexample P Q`.
    - (ii) **IMMEDIATE**.
24. **`neverFalselyBelieved_of_cannotBeFalselyBelieved`**
    - (i) For every `W`, `Bel`, and `Q`, `CannotBeFalselyBelieved Bel Q → NeverFalselyBelieved Bel Q`.
    - (ii) **IMMEDIATE**.
25. **`em_iff_valid_of_noCounterexample`**
    - (i) `(∀ p : Prop, p ∨ ¬ p) ↔ ∀ P Q : Proposition Unit, NoCounterexample P Q → Valid P Q`.
    - (ii) **SUBSTANTIVE** (constructively equates `EM` with turning `¬ ∃ w, P w ∧ ¬ Q w` into `∀ w, P w → Q w` on `Unit`, applying it to `Q _ := p ∨ ¬ p`).
26. **`noCounterexample_iff_no_weakeningSituation`**
    - (i) For every `W`, `Bel`, `P`, `Q`, if `Valid P (Bel Q)`, then `NoCounterexample P Q ↔ ¬ WeakeningSituation Bel P Q`.
    - (ii) **IMMEDIATE**.
27. **`noCounterexample_iff_no_weakeningSituation_of_negative_modest`**
    - (i) For every `W`, `Bel`, `P`, `Q`, if `NoCounterexample P (Bel Q)` holds, then `NoCounterexample P Q ↔ ¬ WeakeningSituation Bel P Q`.
    - (ii) **SUBSTANTIVE** (neat constructive refinement weakening the modest premise itself from `Valid P (Bel Q)` to `NoCounterexample P (Bel Q)`).
28. **`no_weakeningSituation_for_any_premise_iff_neverFalselyBelieved`**
    - (i) For every `W`, `Bel`, and `Q`, `(∀ P : Proposition W, ¬ WeakeningSituation Bel P Q) ↔ NeverFalselyBelieved Bel Q`.
    - (ii) **IMMEDIATE** (restatement of `no_weakeningSituation_for_any_premise_iff_not_false` using negated-existential form).
29. **`conditionOfBelief_neverFalselyBelieved`**
    - (i) For every `W`, `Bel`, and `Q`, `ConditionOfBelief Bel Q → NeverFalselyBelieved Bel Q`.
    - (ii) **IMMEDIATE**.
30. **`error_neverFalselyBelieved`**
    - (i) For every `W` and `Bel`, `NeverFalselyBelieved Bel (Error Bel)`.
    - (ii) **IMMEDIATE** (restates `error_not_false_where_believed`).
31. **`diverge_neverFalselyBelieved`**
    - (i) For every `W` and `Bel`, `NeverFalselyBelieved Bel (Diverge Bel)`.
    - (ii) **IMMEDIATE** (restates `diverge_not_false_where_believed`).

### C. Premise-Testing Theorems
- `em_of_valid_of_no_weakeningSituation`, `em_of_cannot_be_falsely_believed_of_no_weakeningSituation`, `em_of_error_cannot_be_falsely_believed`, `em_of_believed_error_has_another_witness`, `em_of_diverge_cannot_be_falsely_believed`, and `em_iff_valid_of_noCounterexample`: Show that the positive conclusions of File 10 cannot be proved constructively without Excluded Middle (`∀ p : Prop, p ∨ ¬ p`).

### D. Unused/Redundant Hypotheses, Misleading Names, and Redundant Theorems
- **Whole-file duplication**: `TranscendentalArgumentsClassical.lean` re-declares `Proposition`, `Valid`, `WeakeningSituation`, `CannotBeFalselyBelieved`, `Error`, `Diverge`, `Coincide`, and `ConditionOfBelief` from scratch instead of importing `TranscendentalArguments.lean`, and duplicates `error_not_false_where_believed` / `no_weakeningSituation_for_error` and the explicit-`em` versions of five theorems proved via `Classical.byContradiction` in File 10.
- **Internal near-duplicates**: `noCounterexample_iff_no_weakeningSituation_of_negative_modest` + `noCounterexample_of_valid` make `noCounterexample_iff_no_weakeningSituation` redundant; Theorems 26, 28, 30, 31 are simply negated-existential repackagings (`¬ ∃ w, ... ∧ ¬ ...` vs `∀ w, ... → ¬¬ ...`) of Theorems 1, 2, 3, 5.

---

# E. TEN MOST IMPORTANT FINDINGS (RANKED)

1. **Quietly dropped consistency in `factivity_at_actual_not_enough` (`FitchPremises.lean`)**: `factivity_at_actual_not_enough` drops the consistency clause `∀ p w, ¬ (K p w ∧ K (fun x => ¬ p x) w)` used 50 lines earlier in `factivity_needed` and witnesses its claim with an operator that simultaneously "knows" contradictory propositions at `w = true`. If consistency is restored, `factivity_at_actual_not_enough` is **provably false on `Bool`** (and on any finite world-type), surviving only on infinite types like `Nat` (Section F, Statements 3–4).
2. **Extensional haecceity trick in `unrestricted_collapse` and `distribution_needed` (`Fitch.lean`, `FitchPremises.lean`)**: Because `Proposition W` is `W → Prop` under `funext` and `propext`, `Knowledge.distrib` secretly implies full logical omniscience/monotonicity (Statement 1), and `unrestricted_collapse` bypasses Fitch's `p ∧ ¬ K p` entirely by applying `Knowable` to singleton world-identities `fun x => x = w`. Consequently, *every* countermodel for `distribution_needed` is forced to have the agent know the exact maximal identity `x = w` of every world while failing to know `True` (Statement 2).
3. **Vacuous antecedents manufacture `no_self_correction_gives_verdicts` (`LanguageAndTruth/Acceptance.lean`)**: `Practice.VerdictsFactive` bakes the entire witness condition of `SelfCorrects` (`t < t'`, `Accepts t s`, and `Accepts t' (wasNotTrue t s)`) into its antecedent rather than stating semantic factivity of `wasNotTrue`. As a result, `VerdictsFactive` holds purely vacuously whenever `¬ SelfCorrects`—even if `wasNotTrue t s` is defined to be the identity `s` itself (Statement 9)—and `unrevising_exit` uses a community that accepts *nothing at all* at `t = 0`.
4. **Unsatisfiable premises disguised as `b`-collapse in `lp_false_only_truth_capture_suffices`, and designated truth-ascriptions in LP "nihilism" (`Nihilism.lean`)**: `lp_false_only_truth_capture_suffices` states conclusion `∀ c, M.v c = .b`, hiding the fact that its hypotheses (`∀ a, M.v (.tr a) = .f` and material capture) are outright inconsistent (`False`, since `M.v (.tr a)` cannot equal both `.f` and `.b`; Statement 5). Conversely, both `lp_nihilism_has_model` and `lp_material_conditionals_not_enough` set `v(.tr a) = .b` for *every* sentence `a`, meaning "`a` is true" is designated for *every* sentence in these supposed models of "truth nihilism" (and material capture mathematically forces `(M.v (.tr a)).des` for some `a`; Statement 6).
5. **External step-counter oracle in `OrderedRelay` (`ExternalWorld/OrderedRelay.lean`)**: Neither `odyn` nor `fdyn` admits a single state-predicate `J : OState → Prop` that is `Correct`—or even `Responsive`—for `OrderFact` at both `k = 2` and `k = 3`, because distinct trajectories with opposite `OrderFact` values collide at different times (`orun a 2 = orun b 3`; Statement 8). `order_judgment_correct` and `flipping_ordered_relay` work only because `OrderJudgment n` is handed the exact external elapsed-step count `n` from outside the state.
6. **`nothing_held_exit` forces zero illusory sentences, and `perspectivist_exit` trades on existential `Illusory` (`LanguageAndTruth/Illusion.lean`)**: Every model of `NoRealityApartFromHeld ∧ ¬ SomethingHeld` forces `∀ w, ¬ IsHowThingsAre w` and hence `∀ s, ¬ Illusory s`, so `nothing_held_exit` makes `TruthIsIllusion` hold only by eliminating all illusion and all reality (Statement 10). Meanwhile, `perspectivist_exit` satisfies `TruthIsIllusion` only because `Illusory` uses `∃ w` rather than `∀ w`, calling accurate articulations of one genuine perspective "illusory" solely because a second perspective exists.
7. **`Unit`-world impossible-belief artifact in `TranscendentalArgumentsClassical.lean`**: All six reverse-mathematics derivations of Excluded Middle (`EM`) over `Proposition Unit` rely on belief operators (such as `believer p`) that believe manifestly impossible propositions (`fun _ => False`) whenever `p` holds. On `W = Unit`, imposing modal consistency (`∀ q, (∀ v, ¬ q v) → ∀ w, ¬ Bel q w`) makes `CannotBeFalselyBelieved Bel (Error Bel)` constructively *trivial* without `EM`, though `EM` is genuinely recovered once `Unit` is replaced by two worlds `Bool` (Statements 13–14).
8. **Equivocation on "outer" in `gap_needs_outer` and vacuous `.F` in `relay_reading` (`ExternalWorld/Gap.lean`, `Trace.lean`, `OrderedRelay.lean`)**: `gap_needs_outer` proves only that the second coordinate `E` of a product state `M × E` must differ across a representational gap in `M`, which need not be spatial or external to the subject (the exact point `Trace.lean`'s own `premises_silent_on_space_and_subject` makes). Furthermore, in both `relay_reading` and `ordered_relay_reading`, premise `F` ("no representation is a trace") holds vacuously for *arbitrary* `Rep` solely because nothing persists, and `relayReading` defines `KnowsPastOrder` as tracking a single frozen boolean with zero temporal order.
9. **`Responsive` is nearly equivalent to `Correct` (`ExternalWorld/Trace.lean`, `Gap.lean`)**: Despite sounding like a weak counterfactual sensitivity condition, `Responsive d F J k` is classically equivalent to the disjunction of `Correct d F J k`, `Correct d F (fun s => ¬ J s) k`, or `F` being completely trivial/constant (`∀ a b, F a ↔ F b`; Statement 7). Thus replacing `Correct` by `Responsive` adds no partial-information generality beyond bit-inversion of `J` and degenerate constant facts `F`.
10. **Avoidable degenerate `Unit` / empty-predicate witnesses (`
