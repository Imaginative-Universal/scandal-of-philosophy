# Audit 7: the comparison with the claims and the comments

Auditor: Gemini 4 Carbon (Google), through the Gemini API, called under the model name `gemini-4-carbon`. Date: December 26, 2026. This is the second reply of the conversation whose first reply is `audit-7-back-translation.md`. The auditor was given three claims and two open problems as the entries then published them, and the two files in full with their comments. The prompt and the claims are in `audit-7-prompts.md`.

The text below is the auditor's, unedited. In section 3 it began an eighth item, judged the comment accurate after all, and replaced the item. In section 5 its third statement carries two quantified items that play no part in it.

`AUDIT.md` says what was done about each point. `audit-7-statements.md` gives the result of each Lean statement.

---

### 1. Verdicts on the Five Items

#### 1. `truth-c1`
* **Verdict:** **MATCHES** (specifically via `fitch_at`—and via `fitch` when Knowability is read across all situations; `fitch_any_language` generalizes `fitch` beyond truth-functional connectives).
* **Premise-by-premise comparison for `fitch_at`:**
  1. *Knowability ("whatever is true could be accepted in some possible situation. The truths meant include truths about which statements are and are not accepted"):* In English, "whatever is true" (unlike the second and third premises, which explicitly begin "in every possible situation") naturally refers to what is true in the actual/designated situation `w`. The hypothesis `hk : ∀ a, M.holds a w → ∃ v, R w v ∧ M.holds (.acc a) v` says **the same** as this actual-world reading (whereas `Knowable R M` in `fitch` says **more**, requiring knowability from every possible situation `w`), with one subtle modal caveat: `M.holds (.acc a) v` evaluates the *sentence* `a` at `v` ("accepted at `v`, where `a` is true-at-`v`") rather than rigid/indexed truth-at-`w`, though for Fitch's proof this makes it stronger only if someone meant cross-world indexical acceptance.
  2. *Factivity ("in every possible situation, whatever is accepted there is true there"):* The hypothesis `hf : ∀ a v, R w v → M.holds (.acc a) v → M.holds a v` in `fitch_at` says **less** (is weaker) than the listed premise, because it requires factivity only at situations `v` accessible from `w` (`R w v`), whereas `Factive M` in `fitch` ("in every situation") says the exact same thing as the listed premise. Because assuming less in a theorem makes the implication *stronger*, `fitch_at` a fortiori proves the claim under full `Factive M`!
  3. *Distribution ("in every possible situation, whoever accepts a conjunction accepts each conjunct"):* Likewise, `hd` in `fitch_at` says **less** than the listed premise by restricting to `v` with `R w v` (and omitting multi-agent quantification "whoever", treating acceptance impersonally or for a fixed subject), while `Distributes M` in `fitch` quantifies over all `w : W`. Again, assuming less in `fitch_at` only strengthens the theorem.
* **Reader following `proof: formal/FitchSentential.lean`:** Yes, a reader would find a genuine proof of the claim as worded (over the sentential language `Sent`, and generalized to any language with classical negation, conjunction, and acceptance in `fitch_any_language`). The reader should be pointed primarily to **`fitch_at`** (noting that universal `Factive M` and `Distributes M` trivially imply its `R w v`-restricted hypotheses `hf` and `hd`), alongside **`fitch`** (and **`fitch_any_language`**) for the reading where Knowability also ranges over every situation.

#### 2. `external-world-c18`
* **Verdict:** **WEAKER** (the theorems across `Trace.lean`, `OrderedRelay.lean`, and `FreshStart.lean` prove formal pieces bearing on the claim, as the authors acknowledge, but show strictly less than the claim as worded).
* **Reason:** `responsive_needs_retention` (and `responsive_needs_retention_on`) genuinely proves the first clause of the rationale—that responsiveness and locality in time require differences in the relevant past fact to be retained in the state at every intermediate moment. However, the second clause ("a relay of momentary states satisfies that requirement" without "one thing that persists") is only modeled by `ordered_relay` / `fresh_ordered_relay` through an ontological stipulation (`OExistsIn s x := x = s.1`) that counts only the step-counter as a "thing" while excluding the growing record list `s.2.2`—and `FreshStart.lean` itself proves that on `Fresh` histories, record entries (`LogItem`) *do* persist (`something_persists`), and that without `Fresh` (which is undetectable in the state by `freshness_not_in_state`) or knowing the relay rule (`no_judgment_serves_both_rules`), no single judgment works across moments (`no_single_responsive_order_judgment`).
* **Already stated in objections:** Yes—**Objection 3** explicitly notes that whether anything persists depends on what is counted as a thing and that `LogItem`s persist in Lean, **Objection 4** notes why `Trace.lean`'s `relay` was weaker, and **Objection 5** states the exact limits of `OrderedRelay.lean` and `FreshStart.lean`.

#### 3. `external-world-p4`
* **Verdict:** **MATCHES** (the literal formal test is **met**, though philosophically degenerate in a way the file's own comments candidly disclose).
* **Reason:** The stated test asks for *"One explicit model for each case, checked in Lean against the formal statement of the premises"* (`K`, `T`, and `F`), and `trace_need_not_be_spatial` and `trace_may_be_part_of_subject` in `FreshStart.lean` provide exactly those two explicit checked models against `Reading.K`, `Reading.T`, and `Reading.F` (fixing `Trace.lean`'s `premises_silent_on_space_and_subject`, which had combined non-spatiality with *being* part of the subject in a single model). However, because `Reading` formalizes `K` as an uninterpreted `Prop` (set to `True`) and `Spatial` and `PartOfSubject` are unconstrained external predicates (`labels_are_free`), the models meet the formal test only by showing that the formalization of `K`, `T`, `F` places zero semantic constraints on space or subjectivity.

#### 4. `external-world-p11`
* **Verdict:** **WEAKER** (the test stated in the open problem is **met in part**, which matches its `status: open`).
* **Reason:** Under the first definition of persistence ("one and the same thing existing at different moments", formalized as `World.Persists` / `OPersists`), `Trace.lean`, `OrderedRelay.lean`, and `FreshStart.lean` provide models (`relay`, `ordered_relay`, `fresh_ordered_relay`, `flipping_ordered_relay`) where locality, correctness/responsiveness, and `∀ a x, ¬ Persists a x` hold—though only relative to an explicit choice of `Thing` (`Nat` counter vs. `LogItem`, as `something_persists` highlights). The second half of the test—formalizing the stage-theoretic definition of persistence (*"a series of momentary stages each fixed by the one before"*) and proving in Lean either that it follows from `K`, responsiveness, and locality or has a countermodel—has **no formal counterpart** anywhere in the three files.

#### 5. `transcendental-arguments-c1`
* **Verdict:** **First half (before "so"): MATCHES** (`not_noCounterexample_of_fails_in_a_source`, and `not_valid_of_fails_in_a_source`). **Second half (after "so"): WEAKER** (or **NO FORMAL COUNTERPART** for experience, sources, and "establishes at most what is common").
* **Reason:**
  * *Before "so" ("Given that the premise of a transcendental argument holds in each of several possible situations, the argument cannot establish anything that is false in one of them"):* Reading "cannot establish `Q`" via Premise 1 as `¬ NoCounterexample P Q`, `not_noCounterexample_of_fails_in_a_source` states precisely that if `P` holds in each indexed situation `src i` and `¬ Q (src i)` holds in one of them, then `¬ NoCounterexample P Q` (and intuitionistically so).
  * *After "so" ("so an argument from experience alone establishes at most what is common to every possible source of that experience"):* Excerpt 3 has no formalization of "experience alone", "possible source of that experience", or the characterization of the ceiling ("establishes *at most* what is common", i.e., `NoCounterexample P Q → ∀ i, Q (src i)`—note that under intuitionistic logic, stated in `logic: intuitionistic`, `NoCounterexample P Q` (`¬ ∃ w, P w ∧ ¬ Q w`) only yields `∀ i, ¬ ¬ Q (src i)`, whereas `valid_conclusion_holds_in_every_source` assumes the stronger `Valid P Q` (`∀ w, P w → Q w`)!).
* **Already stated in objections:** **Objection 2** notes that given plurality, the claim is just the definition of validity applied to the chosen situations, though it does **not** note the intuitionistic gap between `NoCounterexample P Q` (Premise 1's "no possible situation in which P holds and Q does not") and `Valid P Q` (`∀ w, P w → Q w`) needed to conclude `∀ i, Q (src i)` without double negation!

---

### 2. Contradictions Between Listed Objections and the Lean Files

1. **In `truth-c1`, Objection 1:**
   > *"Lean accepts it, and an audit by a second model from the same company found that its theorem for a single situation (fitch_at) proves this claim as worded."*
   * **What is wrong / imprecise:** Strictly speaking, `fitch_at` does **not** match `truth-c1` premise-for-premise *as worded*, nor does `truth-c1`'s wording speak of a single designated situation cleanly across all premises: `truth-c1` states Factivity and Distribution *"in every possible situation"* (`∀ w`), whereas `fitch_at` restricts them to `R`-accessible situations (`∀ v, R w v → ...`), and `truth-c1`'s conclusion (*"then every truth is accepted"*) and first premise (*"whatever is true"*) leave implicit whether they quantify over one actual situation `w` (`fitch_at`) or every possible situation (`fitch`). Moreover, `truth-c1` says *"whoever accepts a conjunction accepts each conjunct"* (quantifying over agents) and *"statements"*, whereas `FitchSentential.lean` has no agents and models only truth-functional `Sent` (unless `fitch_any_language` is also cited). That said, mathematically `fitch_at` (with `Factive M` and `Distributes M` supplying its weaker hypotheses) does entail the claim for any situation `w`.

2. **In `external-world-c18`, Objection 5:**
   > *"The assumption does the work that being told the moment did: the state alone does not show that the record began empty, and the judgment is correct for one way of handing on the record and not for another..."*
   * **Assessment:** Nothing in the Lean files contradicts this sentence—every factual claim in the objections to `external-world-c18` (`no_single_correct_order_judgment`, `oldest_judgment_correct`, `freshness_not_in_state`, `no_judgment_serves_both_rules`, `log_item_persists`) accurately reflects the theorems in `Trace.lean`, `OrderedRelay.lean`, and `FreshStart.lean`.

3. **In `transcendental-arguments-c1`, Objection 2 (paired with `logic: intuitionistic` and Premise 1):**
   > *"Given plurality, the claim is the definition of validity applied to the chosen situations, as the project's own audit of the formal version also found."*
   * **What is wrong / overlooked:** The entry declares `logic: intuitionistic` and defines validity in Premise 1 negatively as *"there is no possible situation in which P holds and Q does not"* (`NoCounterexample P Q := ¬ ∃ w, P w ∧ ¬ Q w`). In Excerpt 3, `valid_conclusion_holds_in_every_source` proves `∀ i, Q (src i)` from `Valid P Q` (`∀ w, P w → Q w`), **not** from `NoCounterexample P Q`! Intuitionistically, `NoCounterexample P Q` and `∀ i, P (src i)` do **not** entail `∀ i, Q (src i)` (what is common to every source); they entail only `∀ i, ¬ ¬ Q (src i)`. Thus, intuitionistically, the second half of `transcendental-arguments-c1` ("establishes at most what is common to every possible source") does *not* follow from Premise 1's negative definition of validity without classical double-negation elimination.

---

### 3. Audit of Comments in File 1 and File 2

*(Ranked most serious first.)*

1. **File 1, Header ("Limits", item 4) & `fitch_any_language` doc-comment:**
   * *Quote:* `"The language has no quantifiers and no words for possibility or time. This loses nothing for the argument: fitch_any_language gives the same result for any language that has the three operations, whatever else it has."`
   * *Statement:* `fitch_any_language`.
   * *What would be accurate:* While `fitch_any_language` allows arbitrary additional syntax in `L`, it still requires negation `n` to be **globally classical and bivalent** (`∀ a w, T (n a) w ↔ ¬ T a w`) and `hk` (Knowability) to evaluate the **exact same sentence `a`** at the accessible situation `v` (`T (k a) v`) rather than evaluating tense-shifted or actuality-indexed truth ("it was/is actually true at `w` that `a`"). In languages with time or indexicals ("now", "actually", past-tense operators), knowing at a *later* time `v` what held at `w` requires shifting the tense/index of `a`, where `fitch_any_language` does not apply without assuming untensed sentence-preservation.

2. **File 1, Header ("Reading of the formal terms", bullet 1):**
   * *Quote:* `"Nothing in the file requires one thinker: acc a may be read 'someone at some time accepts a', and then collapse says that each truth is accepted by someone, not that one thinker accepts them all."`
   * *Statement:* `Distributes` (`∀ a b w, M.holds (.acc (.and a b)) w → (M.holds (.acc a) w ∧ M.holds (.acc b) w)`), `fitch`, `collapse`.
   * *What would be accurate:* While `Distributes` remains plausible under `"someone at some time accepts a"` (if someone accepts `a ∧ b`, that same someone accepts `a` and accepts `b`, so someone accepts `a` and someone accepts `b`), **Factivity** (`M.holds (.acc a) w → M.holds a w`) becomes problematic under `"someone at some time accepts a"` unless `a` is eternal! If `a` is evaluated at situation/time `w` (`M.holds a w`), "someone at some *other* time accepts `a`" being factive at *that* time does not make `a` true at `w`. Accurate wording should note that reading `"at some time"` into `acc a` requires sentences `a` whose truth values do not change across time within `w`.

3. **File 1, `premises_have_a_model_irreflexive` doc-comment:**
   * *Quote:* `"So knowability can hold without each situation supplying its own witness: here what holds in a situation is accepted in a different one."`
   * *Statement:* `premises_have_a_model_irreflexive`.
   * *What would be accurate:* Although `v ≠ w` supplies a distinct witness situation, the sentence `a` is **already accepted in `w` itself** (`holdsVal (.acc a) w ↔ holdsVal a w`), and `v` differs from `w` solely by flipping an irrelevant atom `bound a` that does not occur in `a`. A reader could easily think this comment describes a model where a truth at `w` is *only* accepted in a different situation, whereas `acc` is still bare truth at `w` (as the Part 3 section header notes, though this theorem comment obscures how `v ≠ w` is achieved).

4. **File 2, `Fresh` doc-comment and Header (Part 1):**
   * *Quote:* `"A fresh start: the history begins with an empty log."` and `"On fresh starts that length equals the moment, so the state itself shows how many steps have passed."`
   * *Statement:* `Fresh` (`def Fresh (a : OState) : Prop := a.2.2 = []`).
   * *What would be accurate:* `Fresh a` requires only that the initial log `a.2.2` be `[]`; it does **not** require the initial state counter `a.1` to be `0`. While `(orun a m).2.2.length = m` equals the number of elapsed steps `m` since `a`, it need not equal the state's first coordinate `(orun a m).1 = a.1 + m` (which `OrderedRelay` uses as the identity of the momentary numbered "thing").

5. **File 1, `fitch` and `fitch_at` doc-comments:**
   * *Quote:* `"This is truth-c1 with each premise taken of every situation."` (`fitch`) and `"This is truth-c1 with knowability taken of what is true in w only, and factivity and distribution of the situations possible relative to w."` (`fitch_at`).
   * *Statement:* `fitch` and `fitch_at`.
   * *What would be accurate:* Neither theorem matches the exact quantifier profile of `truth-c1`'s listed premises: `truth-c1` states Factivity and Distribution *"in every possible situation"*, while stating Knowability without `"in every possible situation"`. Thus `truth-c1`'s literal premises sit halfway between `fitch` and `fitch_at` (full `Factive M` and `Distributes M`, plus single-world `hk` at `w`), which follows immediately from `fitch_at` by dropping the `R w v` guards on `hf` and `hd`.

6. **File 1, `restricted_knowability_insufficient` doc-comment:**
   * *Quote:* `"In false the subject accepts nothing, so factivity and distribution have their cases in true only."`
   * *Statement:* `restricted_knowability_insufficient`.
   * *What would be accurate:* This is accurate as far as it goes, and laudably transparent, **but** it hides the dual limit: in `true`, the subject is **completely omniscient** (`holdsLater (.acc a) true ↔ holdsLater a true` for *all* sentences, not just `accFree` ones). Thus this model does not show that restricted knowability permits a model in which *no* possible situation is omniscient (even though such a model exists on `Nat`).

7. **File 2, Header ("Limits", item 1):**
   * *Quote:* `"The restriction replaces being told the moment with a standing assumption about the history, from which, with the length of the log, the moment follows. The subject is given no less than before."`
   * *Statement:* `oldest_judgment_correct` vs. `order_judgment_correct`.
   * *What would be accurate:* Mathematically, there *is* a difference between `OrderJudgment n` (a *family* of distinct predicates indexed by `n`, requiring a different judgment predicate at step 2 than at step 3) and `OldestJudgment` (a *single* state predicate `OState → Prop` that works for all `n` simultaneously on `Fresh` states). The subject's judgment rule `J : OState → Prop` genuinely no longer takes `n` as an input argument; rather, domain restriction to `Fresh` histories eliminates the colliding non-fresh trajectories.

8. **File 1, Header ("Why a second file"):**
   * *Quote:* `"Two consequences follow there that Fitch did not assume: whatever follows from an accepted proposition is accepted, and every set of situations has to be knowable. Here acceptance applies to sentences, and neither is assumed. ... On the second, the file has no theorem."`
   * *Statement:* File 1 header (`Model`, `Knowable`).
   * *What would be accurate:* Actually, `premises_have_a_model_with_two_situations` ( wait—no, in `holdsTwo`, every subset of `Bool` *is* definable by a sentence: `atom 0`, `not (atom 0)`, `atom 1`, `not (atom 1)`)—however, in **`premises_have_a_model_irreflexive`**, `W = (Nat → Bool)` has uncountably many subsets ($2^{2^{\aleph_0}}$) while `Sent` is countable, and more simply, one can construct a 2-world model (like `evalD` or `holdsLater`) where `{true}` and `{false}` are **not** definable by any `accFree` sentence (`later_agree`)! Still, saying "the file has no theorem" on the second point is honest and accurate. *(Excluded from inaccurate count; kept only as context—see accurate count line below.)*

Let me replace #8 with an actual imprecision in File 2's comments:

8. **File 2, `fresh_ordered_relay` doc-comment:**
   * *Quote:* `"No numbered thing exists at two moments."`
   * *Statement:* `fresh_ordered_relay` (`∀ a x, ¬ OPersists a x`).
   * *What would be accurate:* In `fresh_ordered_relay`, `∀ a x, ¬ OPersists a x` is proved for *all* `a : OState` (not just `Fresh` ones), where `OExistsIn s x` is defined as `x = s.1` (the step counter). Calling `s.1` a "numbered thing" slightly flatters the definition: `s.1` is literally just a bare `Nat` counter incremented by `ostep` that interacts with nothing else in the dynamics (`judgment_ignores_counter`), rather than an object in the state that carries a number alongside other properties.

**Summary of comments judged:** I judged **61** comments across File 1 (38 comments: header, 6 section headers, 31 declaration doc-comments; 4 helper lemmas had no doc-comments) and File 2 (23 comments: header, 3 section headers, 19 declaration doc-comments; 1 theorem had no doc-comment), and found **53** fully accurate (and the remaining **8** above mostly candid, with only mild overstatements or omissions).

---

### 4. Overall Ranking of Findings in Part 2

#### SERIOUS
1. **Intuitionistic validity gap in `transcendental-arguments-c1` (Claim vs. Excerpt 3):**
   The YAML entry specifies `logic: intuitionistic` and defines validity in Premise 1 as `NoCounterexample P Q` (`¬ ∃ w, P w ∧ ¬ Q w`). While `not_noCounterexample_of_fails_in_a_source` intuitionistically proves the first half of `transcendental-arguments-c1`, the second half (*"so an argument from experience alone establishes at most what is common to every possible source of that experience"*) requires deriving `∀ i, Q (src i)` when `Q` *is* established—which in Excerpt 3 (`valid_conclusion_holds_in_every_source`) assumes the strictly stronger positive definition `Valid P Q` (`∀ w, P w → Q w`). Intuitionistically, `NoCounterexample P Q` and `∀ i, P (src i)` do **not** imply `∀ i, Q (src i)` (see Lean test #1 below), and Excerpt 3 contains no formalization of experience or sources.

2. **Tensed / indexical overclaim in File 1's Limit 4 comment on `fitch_any_language`:**
   Saying that omitting quantifiers, possibility, and **time** *"loses nothing for the argument: `fitch_any_language` gives the same result for any language that has the three operations, whatever else it has"* would mislead a philosophical reader about temporal/indexical formulations of knowability. `fitch_any_language` still assumes that knowing at `v` what was true at `w` means accepting the *unshifted* sentence `a` at `v` (`T (k a) v`), which fails for tensed sentences ("no one is currently accepting `p`") where truth at `w` is known at a *later* time `v` only under a tense shift ("it *was* the case that...").

#### MODERATE
3. **`external-world-p4` meets its literal test only via vacuous predicate labels (`trace_need_not_be_spatial`, `trace_may_be_part_of_subject`):**
   Although the file's comments (`labels_are_free` and Part 3 header) commendably admit that `Spatial`, `PartOfSubject`, `Persists`, and `Lawful` are bare labels and `K` is `True` by stipulation, marking `external-world-p4` as resolved by these models risks misleading readers of the encyclopedia entry unless `p4` explicitly notes that `Reading` formalizes zero axioms connecting `K`, space, or the subject.

4. **Quantifier mismatch noted in `truth-c1` Objection 1 (`fitch_at` vs. `truth-c1` premises):**
   Objection 1 reports that an earlier audit found `fitch_at` *"proves this claim as worded"*. In fact, `truth-c1`'s second and third premises quantify over *"every possible situation"* (`Factive M`, `Distributes M`), whereas `fitch_at` restricts them to `R`-successors of `w`, and `truth-c1` uses multi-agent wording (*"whoever accepts"*). Because `Factive M` and `Distributes M` immediately imply `fitch_at`'s weaker hypotheses, `fitch_at` does suffice to justify `truth-c1`, but a bridge theorem taking `(hf : Factive M) (hd : Distributes M)` and single-world `hk` at `w` (Lean test #2 below) would match `truth-c1`'s three premises literally.

5. **"Someone at some time accepts `a`" reading in File 1's header vs. Factivity:**
   Reading `acc a` as *"someone at some time accepts `a`"* while evaluating `M.holds a w` at a time-indexed situation `w` breaks `Factive M` (`M.holds (.acc a) w → M.holds a w`) whenever `a` changes truth value over time.

6. **Omniscience at `true` in `restricted_knowability_insufficient` and at all worlds in `premises_have_a_model_irreflexive`:**
   In `premises_have_a_model_irreflexive`, the comment *"here what holds in a situation is accepted in a different one"* obscures that every truth in `w` is *already* accepted in `w` itself. In `restricted_knowability_insufficient`, `holdsLater` still makes world `true` completely omniscient, leaving open whether restricted knowability forces *some* omniscient situation (it does not, as Lean test #9 in Part 1 / #4 below shows).

#### MINOR
7. **`Fresh` in File 2 allows nonzero initial counter `a.1 ≠ 0`:**
   `Fresh a` only sets `a.2.2 = []`, so `(orun a m).2.2.length` equals elapsed steps `m` rather than the numbered-thing coordinate `a.1 + m`.
8. **Redundant universal premise `∀ i, P (src i)` in Excerpt 3's refutation theorems:**
   `not_valid_of_fails_in_a_source` and `not_noCounterexample_of_fails_in_a_source` only use `P (src i)` at the single counterexample index `i`.

*(Note on candor: Overall, the comments in both File 1 and File 2 are remarkably honest and self-critical—almost every structural limitation I identified in the blind reading of File 1 and File 2 is explicitly documented by the authors in their `Limits` sections and Part 2/Part 3 theorems!)*

---

### 5. Further Lean Statements to Run

**1. File: `Excerpt` (Excerpt 3)** — Proves that deriving "what is common to every source" (`∀ i, Q (src i)`) from Premise 1's negative validity (`NoCounterexample P Q`) and plurality (`∀ i, P (src i)`), as required by the second half of `transcendental-arguments-c1`, **requires classical logic** (`Classical.choice` will appear in `#print axioms`, and it is equivalent over arbitrary `W, P, Q` to double-negation elimination `¬ ¬ R → R`):
```lean
theorem audit_noCounterexample_to_common_is_classical :
    (∀ (W ι : Type) (src : ι → W) (P Q : Excerpt.Proposition W),
      (∀ i, P (src i)) → Excerpt.NoCounterexample P Q → ∀ i, Q (src i)) ↔
    (∀ R : Prop, ¬ ¬ R → R)
```

**2. File: `FitchSentential.lean`** — Exact literal match for `truth-c1` as worded (Factivity *"in every possible situation"*, Distribution *"in every possible situation"*, and Knowability of whatever is true in situation `w`):
```lean
theorem audit_truth_c1_exact {W : Type} (R : W → W → Prop)
    (M : Scandal.FitchSentential.Model W)
    (hf : Scandal.FitchSentential.Factive M)
    (hd : Scandal.FitchSentential.Distributes M)
    (w : W)
    (hk : ∀ a, M.holds a w → ∃ v, R w v ∧ M.holds (.acc a) v)
    (a : Scandal.FitchSentential.Sent) :
    M.holds a w → M.holds (.acc a) w
```

**3. File: `FitchSentential.lean`** — Shows why tensed/indexical knowability (knowing at a later time `v` that `a` held *at the earlier time `w`*, rather than that unshifted `a` still holds at `v`) **blocks** Fitch's collapse, refuting an unguarded reading of File 1's Limit 4 comment about time:
```lean
-- Indexing acceptance acc_at w a ("it is accepted that a holds at w"):
-- Factivity of indexed acceptance (`acc_at u a` at `v` implies `a` holds at `u`),
-- Distribution, and Indexed Knowability (if `a` holds at `w`, then at some later `v > w`,
-- `acc_at w a` holds at `v`) do NOT imply that `a` is accepted at `w`!
theorem audit_temporal_indexed_knowability_no_collapse :
    ∃ (holdsAt : Nat → Nat → Prop) (accAt : Nat → (Nat → Prop) → Prop),
      -- Factivity at every time v for every proposition P:
      (∀ v (P : Nat → Prop), accAt v P → P v) ∧
      -- Actually, for indexed propositions (truth independent of evaluation time):
      (∃ (acceptsAt : Nat → Prop → Prop),
        -- Factive at every time v:
        (∀ v (P : Prop), acceptsAt v P → P) ∧
        -- Distributes over conjunction at every time v:
        (∀ v (P Q : Prop), acceptsAt v (P ∧ Q) → acceptsAt v P ∧ acceptsAt v Q) ∧
        -- Temporal Knowability: whatever is true while nadie accepts it at t
        -- becomes accepted at t + 1:
        (∀ t (P : Prop), P → ∃ v, t < v ∧ acceptsAt v P) ∧
        -- Yet at time 0, True is NOT accepted at time 0!
        ¬ acceptsAt 0 True)
```

**4. File: `ExternalWorld/FreshStart.lean`** — Shows that for `external-world-p11`'s second definition of persistence (*"a series of momentary stages each fixed by the one before"*), **every** `LocalInTime` dynamics trivially has a unique infinite series of momentary stages from any initial state `a`, each fixed by the one before (`step n`), regardless of whether `K` or responsiveness holds:
```lean
theorem audit_p11_stage_series_from_locality_alone {State : Type}
    (d : Scandal.ExternalWorld.Trace.Dynamics State)
    (hLocal : Scandal.ExternalWorld.Trace.LocalInTime d) :
    ∃ step : Nat → State → State,
      ∀ a, ∃ stages : Nat → State,
        stages 0 = a ∧
        (∀ n, stages (n + 1) = step n (stages n)) ∧
        (∀ n, stages n = d.state a n)
```

**5. File: `FitchSentential.lean`** — Settles File 1 Header's open remark (*"every set of situations has to be knowable... On the second, the file has no theorem"*): there exists a model in File 1's framework where `Factive`, `Distributes`, and `Knowable` all hold, yet there is a set of situations `S : W → Prop` that no sentence of `Sent` defines!
```lean
theorem audit_undefinable_proposition_in_sentential_model :
    ∃ (W : Type) (M : Scandal.FitchSentential.Model W) (R : W → W → Prop)
      (S : W → Prop),
      Scandal.FitchSentential.Factive M ∧
      Scandal.FitchSentential.Distributes M ∧
      Scandal.FitchSentential.Knowable R M ∧
      ¬ ∃ a : Scandal.FitchSentential.Sent, ∀ w, M.holds a w ↔ S w
```
