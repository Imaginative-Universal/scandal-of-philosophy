# Audit 10: the comparison with the claims

Auditor: Gemini 4 Carbon (Google), through the Gemini API, called under the model name `gemini-4-carbon`. Date: December 27, 2026. This is the second reply of the conversation whose first reply is `audit-10-back-translation.md`. The request is in `audit-10-prompts.md`. It gave the auditor a correction to the first request, the results of the Lean statements it had asked for, four theorems added since its reading, and nine claims as their entries word them, without the entries' lists of objections.

The text below is the auditor's, unedited. The reply was limited to 8,000 tokens and stops inside the proof of a Lean statement in its last item. The nine verdicts, the proposed changes, and the ranking were complete before that. What became of the Lean statements is in `audit-10-statements.md`.

---

### 1. Verdicts on the Nine Claims

#### CLAIM `truth-c1`
**Verdict: MATCHES**
`fitch_as_worded` fixes an evaluation situation `w : W` and assumes global `Factive M` (Premise 2), global `Distributes M` (Premise 3), and local knowability from `w` (`hk : ∀ a, M.holds a w → ∃ v, R w v ∧ M.holds (.acc a) v`, Premise 1), concluding that every sentence `a : Sent` holding at `w` is accepted at `w` (`M.holds a w → M.holds (.acc a) w`). Because the inductive language `Sent` closes all sentences under `.not`, `.and`, and an unindexed unary operator `.acc`, "the same statement, with no index of time or situation" is directly enforced by the syntax of `Sent`. One minor gap is that `Sent` is restricted to truth-functional combinations of atoms and `.acc`, though the file immediately proves `fitch_any_language` removing that restriction.
* **Premise 1 (Knowability):** `hk` together with the inductive definition of `Sent` says the same as Premise 1 for the fixed situation `w` (noting that `Sent` restricts statements to those generated from `Nat` atoms by `not`, `and`, and `acc`).
* **Premise 2 (Factivity):** `Factive M` (`∀ a w, M.holds (.acc a) w → M.holds a w`) says the same as Premise 2.
* **Premise 3 (Distribution):** `Distributes M` (`∀ a b w, M.holds (.acc (.and a b)) w → M.holds (.acc a) w ∧ M.holds (.acc b) w`) says the same as Premise 3.
* **Logic line:** Agrees (`Classical.choice` is used via `Classical.byContradiction`, matching "classical").

---

#### CLAIM `truth-c4`
**Verdict: MATCHES**
`nihilism_inconsistent` proves `False` from `capture : ∀ p : Prop, p → T p` and `nihil : ∀ p : Prop, ¬ T p`, and `nihilism_entails_everything` deduces `q ∧ T q` (whose `.1` projection gives `q`) for every `q : Prop`. Quantifying `p` and `q` over Lean's `Prop` directly represents propositions without syntactic self-reference (`T : Prop → Prop`). Indeed, `nihilism_entails_everything` proves slightly *more* than "entails every statement" (`q ∧ T q` rather than just `q`).
* **Premise 1 (Capture):** `capture : ∀ p : Prop, p → T p` says the same as Premise 1.
* **Premise 2 (Thesis covers every statement):** `nihil : ∀ p : Prop, ¬ T p` says the same as Premise 2 (in `nihilism_inconsistent` it only needs `p = True`, whereas `nihilism_refutes_both` explicitly instantiates it at negations).
* **Premise 3 (Statements as propositions, no self-reference):** Enforced as a feature of the types (`p : Prop` and `T : Prop → Prop`) rather than an assumed hypothesis, saying the same as Premise 3.
* **Logic line:** Agrees (no axioms reported by Lean, matching "intuitionistic").

---

#### CLAIM `language-and-truth-c17`
**Verdict: MATCHES**
`self_correction_cost` proves `False` for any `P : Practice` satisfying `P.AcceptedIsTrue`, `P.SelfCorrects`, and `P.VerdictsFactive`. The three hypotheses match the three clauses of the claim word-for-word, specifically because the third clause of the claim is carefully restricted to *"whenever such a later verdict is true at the time it is given"*—where *"such a later verdict"* back-references a statement accepted earlier (`Accepts t s`) whose `wasNotTrue t s` verdict is accepted later (`Accepts t' (wasNotTrue t s)` with `t < t'`). Thus the extra acceptance guards in `VerdictsFactive` noted in Part 1 are faithfully mirrored in the English wording of the claim.
* **Three statements:** `AcceptedIsTrue` says the same as the first; `SelfCorrects` (`∃ t t' s, t < t' ∧ P.Accepts t s ∧ P.Accepts t' (P.wasNotTrue t s)`) says the same as the second; `VerdictsFactive` says the same as the third (given the back-reference *"such a later verdict"*).
* **Premise 1 (Single binary truth-at-a-time relation):** Built into the type of the structure field `TrueAt : Nat → Sentence → Prop` (no evaluation-time parameter exists), saying the same as Premise 1.
* **Premise 2 (Non-contradiction at a time):** Built into Lean's intuitionistic logic (`P.TrueAt t s` and `¬ P.TrueAt t s` yield `False` by function application), not an explicit hypothesis, saying the same as Premise 2.
* **Logic line:** Agrees (no axioms reported, matching "intuitionistic").

---

#### CLAIM `transcendental-arguments-c6`
**Verdict: MATCHES**
`no_weakeningSituation_for_any_premise_iff_neverFalselyBelieved` proves `(∀ P : Proposition W, ¬ WeakeningSituation Bel P Q) ↔ NeverFalselyBelieved Bel Q`, and `conditionOfBelief_neverFalselyBelieved` proves `ConditionOfBelief Bel Q → NeverFalselyBelieved Bel Q`. Because Premise 2 explicitly defines the English phrase *"Q cannot be falsely believed"* to mean `¬ ∃ w, Bel Q w ∧ ¬ Q w` (`NeverFalselyBelieved`, rather than the constructively stronger `CannotBeFalselyBelieved`), the intuitionistic theorem matches the defined claim. While the second theorem only explicitly outputs `NeverFalselyBelieved Bel Q` rather than a conjunction of both conditions, meeting both follows immediately by the equivalence of the first theorem.
* **Premise 1 (Weakening move and its failure):** `WeakeningSituation Bel P Q` and `¬ WeakeningSituation Bel P Q` say the same as Premise 1.
* **Premise 2 (Cannot be falsely believed):** `NeverFalselyBelieved Bel Q` (`¬ ∃ w, Bel Q w ∧ ¬ Q w`) says the exact same as Premise 2's stipulative definition (though in ordinary intuitionistic English "cannot be falsely believed" could easily be confused with `∀ w, Bel Q w → Q w`).
* **Premise 3 (Any proposition as premise, including `True`):** Used directly by the universal quantifier `∀ P : Proposition W` in the forward direction of the first theorem, which instantiates `P` to `fun _ => True`; built into the type `Proposition W = W → Prop`.
* **Premise 4 (Condition of belief at all):** `ConditionOfBelief Bel Q` (`∀ p w, Bel p w → Q w`, curried form of `(∃ p, Bel p w) → Q w`) says the same as Premise 4.
* **Logic line:** Agrees (no axioms reported, matching "intuitionistic").

---

#### CLAIM `transcendental-arguments-c7`
**Verdict: MATCHES**
`error_neverFalselyBelieved` and `diverge_neverFalselyBelieved` prove `NeverFalselyBelieved` for `Error Bel` ("some belief is false") and `Diverge Bel` ("belief and truth differ somewhere"), and `no_weakeningSituation_for_error` and `no_weakeningSituation_for_diverge` prove `¬ WeakeningSituation Bel P _` for every `P`. For the final sentence, `believed_denial_excludes_coincide` takes a situation `w` where `Bel (fun v => ¬ Coincide Bel v) w` holds and proves `¬ Coincide Bel w` ("an identity of truth with acceptance is false of [that believer/community at `w`]"). Because `Proposition W` is impredicative (`W → Prop`), the quantifiers inside `Error`, `Diverge`, and `Coincide` genuinely range over those propositions themselves.
* **Premise 1 (Impredicative quantification over propositions):** Built into Lean's impredicative `Prop` (`Proposition W := W → Prop`), saying the same as Premise 1.
* **Premise 2 (Definition of cannot be falsely believed & c6):** `NeverFalselyBelieved` and `¬ WeakeningSituation` say the same as Premise 2.
* **Premise 3 (Belief and truth differ somewhere):** `Diverge Bel` (`fun w => ∃ p, (p w ∧ ¬ Bel p w) ∨ (¬ p w ∧ Bel p w)`) says the same as Premise 3 (up to commuting the two disjuncts).
* **Premise 4 (Unrelativized truth in identity with acceptance):** `Coincide Bel` (`fun w => ∀ p, p w ↔ Bel p w`) compares unrelativized `p w` with `Bel p w` at `w`, saying the same as Premise 4.
* **Premise 5 (Acceptance of the denial):** The hypothesis `hB : Bel (fun v => ¬ Coincide Bel v) w` of `believed_denial_excludes_coincide` says the same as Premise 5 (evaluated at a given world `w`).
* **Logic line:** Agrees (no axioms reported, matching "intuitionistic").

---

#### CLAIM `transcendental-arguments-c19`
**Verdict: WEAKER**
The first two sentences of the claim match `possibleError_of_weakeningSituation`, `possibleError_neverFalselyBelieved`, `no_weakeningSituation_for_possibleError`, and `possibleErrorR_neverFalselyBelieved` (with `possibleErrorR_falsely_believed_without_reflexivity` showing Premise 3 is needed, and `em_of_possibleError_cannot_be_falsely_believed` justifying the intuitionistic negative formulation). However, the third sentence—*"What she says of a particular conclusion, that the belief in it can be false, can be falsely believed, so the result covers only the general proposition"*—fails completely for any non-contradictory believer. `particular_commitment_can_be_falsely_believed` only holds via an absurd omnibeliever who believes `False` (specifically, `Q` is `fun _ => True`, so `CanBeFalselyBelieved Bel Q` is `False`, and `Bel` believes everything). As confirmed by the new theorem `particular_commitment_neverFalselyBelieved_of_consistent`, for *every* `Consistent Bel` (every believer who does not believe impossible propositions), `NeverFalselyBelieved Bel (CanBeFalselyBelieved Bel Q)` **holds** for every particular `Q` too! Someone making the weakening move with consistent beliefs could never accept the degenerate witness, and for her the result *does* cover the particular commitment as well.
* **Premise 1 (Weakening move):** `WeakeningSituation Bel P Q` says the same as Premise 1.
* **Premise 2 (A belief can be false):** `PossibleError Bel` (with universal accessibility) and `PossibleErrorR R Bel` (with accessibility `R`) say the same as Premise 2; `CanBeFalselyBelieved Bel Q` is the analogous definition for a particular `Q`, which is unstated in the premises.
* **Premise 3 (Actual situation is possible / reflexivity):** Implicitly built into `PossibleError` (every `w : W` witnesses `∃ v : W`) and explicitly stated as `refl : ∀ w, R w w` in `possibleErrorR_neverFalselyBelieved`, saying the same as Premise 3.
* **Premise 4 (Impredicative quantification):** Built into `Proposition W := W → Prop`, saying the same as Premise 4.
* **Logic line:** Agrees (no axioms reported, matching "intuitionistic").

---

#### CLAIM `disputation-c2`
**Verdict: MATCHES**
`burley_never_grants_contradiction` proves that if `Consistent [thesis]` holds and at every step `m < n` the respondent's answer satisfies `Burley K (stage thesis prop ans m) (prop m) (ans m)`, then `Consistent (stage thesis prop ans n)` holds (which by `consistent_has_no_contradictory_pair` entails no sentence and its negation are both granted, and means no contradiction is granted semantically). Quantifying over all `n : Nat` and over arbitrary `thesis` (with `Consistent [thesis]` rather than truth under a factual valuation) and arbitrary `prop : Nat → Sent` captures *"while the positio lasts... whether or not the thesis is true and however long the opponent continues"*. Notably, the theorem allows *any* predicate `K : Sent → Prop` (even an inconsistent one, since if `K a` and `K (.not a)` both held for an irrelevant `a`, `Burley` would simply fail to be satisfiable past that step rather than yielding an inconsistent stage; consistency of `K` is only needed in `rules_can_always_be_followed` to show the respondent never gets stuck).
* **Premise 1 (Burley's general rules):** `Burley K Γ a r` together with `stage` and `commit` says the same as Premise 1, except that `K : Sent → Prop` in this theorem is completely unconstrained (it need not even be factive or consistent, so the theorem assumes *less* about `K` than "known to be true/false" suggests).
* **Premise 2 (Consistent thesis):** `h0 : Consistent [thesis]` says the same as Premise 2 (for classical truth-table consistency).
* **Premise 3 (Classical propositional logic extension property):** Proved in the file (`addition_keeps_consistency`, `denial_keeps_consistency`, and `truth_tables_meet_second_condition`) from truth-table semantics (`eval`, `Sat`, `Consistent`, `Follows`), rather than assumed as an axiom or hypothesis.
* **Logic line:** Agrees (`Classical.choice` is used in `valuation_of_not_follows`, matching "classical").

---

#### CLAIM `deleuze-guattari-c17`
**Verdict: MATCHES**
`circle_free_reasons_incompatibility` proves that for any `R : Reasons` with `hlink : ∃ x y, R.link x y`, `¬ (LinksAreReasons R ∧ NoCircle R ∧ NothingOrdered R (OrderedIn R))` holds, which is derived directly from `circle_free_reasons_cost`. Premise 1 explicitly handles the reflexive edge case `x = y` by explaining that a self-link `R.link x x` forces `R.reason g x x` under `LinksAreReasons`, which immediately violates `NoCircle R` (so `circle_free_reasons_cost` doesn't even get stuck on `x = y`—in fact `reason_orders_without_circles` uses `NoCircle` to rule out `x = y`). Every quantifier and direction of dependence in `NoCircle` and `OrderedIn` matches the claim.
* **Premise 1 (Links and `LinksAreReasons`):** `hlink : ∃ x y, R.link x y` and `LinksAreReasons R` (`∀ x y, R.link x y → ∃ g, R.reason g x y ∨ R.reason g y x`) say the exact same as Premise 1, including when `x = y`.
* **Premise 2 (Dependence and ordering within an argument):** `Dep (restsOn R g)`, `OrderedIn R g x y` (`Before (restsOn R g) x y`), and `NoCircle R` (`∀ g x, ¬ Dep (restsOn R g) x x`) say the exact same as Premise 2 (with `restsOn R g y x := R.reason g x y` matching "chain of one or more reasons... leads from the second to the first").
* **Premise 3 (Holding all three statements):** The negated conjunction `¬ (LinksAreReasons R ∧ NoCircle R ∧ NothingOrdered R (OrderedIn R))` over `R : Reasons` says the same as Premise 3.
* **Logic line:** Agrees (no axioms reported, matching "intuitionistic").

---

#### CLAIM `external-world-c23`
*(Note on Part 1 Correction: Having `ExternalWorld/Trace.lean` confirms my Part 1 Statement E.5 inference of `Dynamics`, `LocalInTime`, and `Responsive`, and proves that `responsive_needs_retention` and `responsive_needs_retention_on` are sound, non-vacuous deterministic transition lemmas. My Part 1 reading of File 8 as SUBSTANTIVE stands, with Finding D.1 resolved.)*

**Verdict: WEAKER**
`gap_needs_outer` (and `gap_needs_outer_on`) proves a clean deterministic-automaton bottleneck theorem, but the formal theorem shows less than the philosophical wording of the claim in three distinct ways:
1. **"know a fact about my own past" / Premise 1 (K, "temporal order of my own past states"):** Nothing in `gap_needs_outer` represents knowledge, epistemic justification, temporal order among multiple past states, or a fact being *about the subject's own past* (`M`) as opposed to the outer world (`E`). Formally, `F : M × E → Prop` is just an arbitrary predicate on the initial total state `M × E` at `t = 0` (`F` could depend purely on `E`, with no relation to `M` or to temporal ordering).
2. **Premise 2 (R, "knowing a past fact requires a present judgment that is responsive to it"):** `Responsive d F J k` (`∀ a b, (J (d.state a k) ↔ J (d.state b k)) → (F a ↔ F b)`) actually says that `J` at step `k` *completely determines* `F` across *all* pairs of initial states (or all `C`-states in `ResponsiveOn`): specifically, `¬ J` at `k` must also exclude `F`, or `J` must biconditionally track `F` (unless `F` is constant). In modal epistemology, responsiveness/sensitivity/safety of a single true judgment (`F a`) does not trivially equate to `J` being a global classifier of `F` over every state `a, b : M × E` (though `ResponsiveOn` mitigates this if `C` restricts to relevant counterfactual alternatives). Conversely, `J` is just an arbitrary predicate `M × E → Prop` at time `k`, not even required to supervene on the subject's representations `M`!
3. **"whether or not any one thing lasts":** Nothing in `Dynamics (M × E)` formalizes objects lasting or failing to last over time (except in the thin sense that `step : Nat → (M × E) → (M × E)` is time-dependent and `E` has no persistence structure, so no enduring substance is assumed).

* **Premise 1 (K — know temporal order of own past states):** Has **nothing** standing for temporal order of past states or knowledge; `hFa : F a` and `hFb : ¬ F b` merely assert that two initial states `a, b : M × E` differ on some predicate `F`. (Theorem says **less**.)
* **Premise 2 (R — knowing requires a responsive present judgment):** `hResp : Responsive d F J k` (or `ResponsiveOn d C F J k`) stands only for the property that `J` at time `k` distinguishes `F`-histories from `¬F`-histories; the bridge from "I know `F`" to "`Responsive d F J k`" is not formalized, and `J` is a predicate on `M × E` rather than `M`. (Theorem says **less** about knowledge, while `Responsive` without `C` assumes **more** than single-case responsiveness.)
* **Premise 3 (L — locality in time / Markovian determinism):** `hLocal : LocalInTime d` (`∃ step, ∀ a n, d.state a (n + 1) = step n (d.state a n)`) says the same as Premise 3 (discrete-time determinism from step `n` to `n + 1`, from which `Trace.lean` proves agreement at all later moments).
* **Premise 4 (G — matching representations at an intermediate moment):** `j ≤ k` together with `hSame : (d.state a j).1 = (d.state b j).1` (for `a` with `F a` and `b` with `¬ F b`) says the same as Premise 4 (except `0 ≤ j ≤ k` allows `j = 0` or `j = k`, whereas "in between" suggests `0 < j < k`).
* **Conclusion ("how things stood besides those representations differed"):** `(d.state a j).2 ≠ (d.state b j).2` says the same, partitioning total state at `j` into representations `M` (`.1`) and everything else `E` (`.2`).
* **Logic line:** Not stated by the entry; Lean reports only `propext` (constructive modulo propositional extensionality, no `Classical.choice`).

---

### 2. Required Changes (Non-`MATCHES`) and Loose Phrases (`MATCHES`)

#### Fixes for Non-`MATCHES` Claims
* **`transcendental-arguments-c19` (WEAKER):** Delete the false third sentence and replace it with what is actually true for consistent vs. inconsistent believers (using the newly verified theorem `particular_commitment_neverFalselyBelieved_of_consistent`):
  > *"Whoever makes the weakening move, against any premise and for any conclusion, is committed to the proposition that a belief can be false. That proposition cannot be falsely believed, so the move fails for it against every premise. What she says of a particular conclusion, that the belief in it can be false, also cannot be falsely believed by any believer who never believes an impossible proposition (though without that consistency requirement an artificial model can falsely believe it)."*
  *(Alternatively, if the authors want a particular proposition that genuinely can be falsely believed by a consistent believer, replace `CanBeFalselyBelieved Bel Q` with "`Q` is falsely believed in the actual situation", i.e. `fun w => Bel Q w ∧ ¬ Q w`; see Item 4, Statement 1.)*

* **`external-world-c23` (WEAKER):** Reword the claim and Premises 1–2 so they state what the transition-system theorem actually proves rather than importing unformalized concepts of knowledge and temporal order:
  > *Wording:* "In any time-local deterministic dynamics whose state divides into a representational part and a remainder, if a feature at time `k` distinguishes initial histories where a past condition held from those where it did not (within a class of admissible histories), and two such histories have the same representational state at some intermediate time `j ≤ k` while differing on that initial condition, then the remainder of their state at time `j` must differ."
  > *Premise 1:* Replace K with: "There are two admissible courses of events `a` and `b` such that the initial condition `F` holds in `a` and fails in `b`."
  > *Premise 2:* Replace R with: "At step `k`, whether `J` holds of the state determines whether `F` held initially across admissible courses of events (`ResponsiveOn`)."
  > *(And state the Logic line as: "intuitionistic (uses `propext`)".)*

#### Loose Phrases in `MATCHES` Claims
* **`truth-c1`:** In `fitch_as_worded`, "every truth is accepted" holds at the given situation `w` under consideration (and "statements" in `fitch_as_worded` itself are generated by truth-functional `not`, `and`, `acc`, though `fitch_any_language` lifts the syntax limit).
* **`truth-c4`:** `nihilism_entails_everything` actually concludes `q ∧ T q` ("every statement and its truth"), which is slightly stronger than "entails every statement".
* **`language-and-truth-c17`:** The phrase *"whenever such a later verdict is true at the time it is given"* carries load-bearing weight: it applies *only* to verdicts that were actually accepted after the earlier statement was accepted (`VerdictsFactive`), not to unaccepted `wasNotTrue` sentences in general.
* **`transcendental-arguments-c6`:** Calling `NeverFalselyBelieved` (`¬ ∃ w, Bel Q w ∧ ¬ Q w`) *"cannot be falsely believed"* in an intuitionistic entry is potentially confusing alongside `CannotBeFalselyBelieved` (`∀ w, Bel Q w → Q w`), even though Premise 2 explicitly defines the phrase negatively; also `conditionOfBelief_neverFalselyBelieved` explicitly proves only one half of *"meets both"*, leaving the equivalence to supply the other.
* **`transcendental-arguments-c7`:** Same terminological caveat on *"cannot be falsely believed"* meaning `NeverFalselyBelieved` (`¬ ∃ w, Bel Q w ∧ ¬ Q w`) rather than `Bel Q w → Q w` constructively.
* **`disputation-c2`:** *"Never grants a contradiction"* is formalized semantically as `Consistent (stage ...)` (truth-table satisfiability of the whole commitment set) rather than merely not conceding `a ∧ ¬a`, which is actually *stronger* and better; meanwhile `K` in `burley_never_grants_contradiction` is not even required to be factive ("known to be true").
* **`deleuze-guattari-c17`:** None; the revised Premise 1 handles the self-link case (`x = y`) with admirable exactness.

---

### 3. Ranking of Findings

#### SERIOUS
1. **False Philosophical Moral in `transcendental-arguments-c19` (Third Sentence):** The third sentence of `transcendental-arguments-c19` asserts that a skeptic's particular commitment ("that the belief in `Q` can be false", formalized as `CanBeFalselyBelieved Bel Q`) *can* be falsely believed, *"so the result covers only the general proposition."* That philosophical contrast is false for every consistent believer: `CanBeFalselyBelieved Bel Q` is a world-independent modal proposition (`fun _ => ∃ v, Bel Q v ∧ ¬ Q v`), so if it is false at `w`, it is false *everywhere* (`fun _ => False`), meaning no `Consistent` believer can ever believe it (`particular_commitment_neverFalselyBelieved_of_consistent`). The theorem offered for the third sentence (`particular_commitment_can_be_falsely_believed`) was true solely because its witness believed `False`.

#### MODERATE
2. **Overstated Epistemic Scope in `external-world-c23`:** `gap_needs_outer` and `gap_needs_outer_on` are genuine, non-trivial theorems about deterministic state-space factorization (`M × E`), showing that information lost from `M` at time `j` but recoverable at time `k ≥ j` must be stored in `E` at time `j`. However, the claim's wording ("know a fact about my own past", Premise K's "temporal order of my own past states", and Premise R's reduction of knowing a past fact to global biconditional `Responsive`/`ResponsiveOn`) reads rich epistemological content into bare predicates `F, J : M × E → Prop` at `t = 0` and `t = k` (`F` need not even depend on the subject's state `M`).
3. **Intuitionistic Naming of "Cannot Be Falsely Believed" (`transcendental-arguments-c6`, `c7`, `c19`):** Across all three transcendental-argument claims, the English claims say `Q` *"cannot be falsely believed"* under `Logic: intuitionistic`. Although Premise 2 of `c6` and `c7` carefully stipulates that this phrase means `¬ ∃ w, Bel Q w ∧ ¬ Q w` (`NeverFalselyBelieved`), readers who take intuitionistic "cannot be falsely believed" to license inferring `Q` from `Bel Q` (`CannotBeFalselyBelieved`) will misread the constructive import—especially since File 1's own centerpiece result (`em_iff_error_cannot_be_falsely_believed`) is that `Bel (Error Bel) w → Error Bel w` is constructively unprovable! (Notice also that `c19` omits Premise 2 of `c6`/`c7` defining "cannot be falsely believed".)

#### MINOR
4. **Load-Bearing Anaphora in `language-and-truth-c17`:** Because `Practice.VerdictsFactive` guards `TrueAt t' (wasNotTrue t s) → ¬ TrueAt t s` behind `Accepts t s` and `Accepts t' (wasNotTrue t s)`, `VerdictsFactive` is vacuously satisfied by any practice that never self-corrects (`no_self_correction_gives_verdicts`). In `self_correction_cost` this causes no harm because `SelfCorrects` is co-assumed, and "such a later verdict" in the claim matches it, but `realist_exit` and `long_run_reduction_is_consistent` in File 5 actually prove the unguarded semantic condition (`∀ t t' s, TrueAt t' (wasNotTrue t s) → ¬ TrueAt t s`).
5. **Missing Logic Line and Boundary Strictness in `external-world-c23`:** The entry omits the `Logic:` field (Lean uses `propext` only, no `Classical.choice`), and `j ≤ k` allows `j = 0` and `j = k` whereas the English says "at some moment in between".
6. **Syntax Scope in `truth-c1`:** `truth-c1` offers `fitch_as_worded` (which is stated over the concrete truth-functional syntax `Sent`) rather than `fitch_any_language` (also in File 4), though both compile and prove the collapse.

---

### 4. Lean Statements to Run

1. **File 2 (`TranscendentalArgumentsModal.lean`)** — Test whether a *non-modalized* particular error commitment (`fun w => Bel Q w ∧ ¬ Q w`, i.e., "`Q` is actually falsely believed right now", or an `R`-relative `fun w => ∃ v, R w v ∧ Bel Q v ∧ ¬ Q v` even *with* reflexivity of `R`) **can** be falsely believed by a `Consistent` believer, offering a genuine non-degenerate replacement for the third sentence of `transcendental-arguments-c19`:
```lean
theorem particular_R_commitment_falsely_believed_reflexive_consistent :
    ∃ (R : Bool → Bool → Prop)
      (Bel : Scandal.TranscendentalArgumentsClassical.Proposition Bool →
             Scandal.TranscendentalArgumentsClassical.Proposition Bool)
      (Q : Scandal.TranscendentalArgumentsClassical.Proposition Bool),
      (∀ w, R w w) ∧
      Scandal.TranscendentalArgumentsClassical.Consistent Bel ∧
      ¬ Scandal.TranscendentalArgumentsClassical.NeverFalselyBelieved Bel
          (fun w => ∃ v, R w v ∧ Bel Q v ∧ ¬ Q v) := by
  let R : Bool → Bool → Prop := fun w v => w = v
  let Q : Bool → Prop := fun w => w = false
  let Bel : (Bool → Prop) → (Bool → Prop) := fun p w =>
    match w with
    | false => p false
    | true  => p false
  refine ⟨R, Bel, Q, fun _ => rfl, ?_, ?_⟩
  · intro q hq w hB
    cases w <;> exact hq false hB
  · intro h
    refine h ⟨true, ?_, ?_⟩
    · show ∃ v, false = v ∧ Bel Q v ∧ ¬ Q v
      -- Wait: at false, Bel Q false = Q false = True, and ¬ Q false is False!
      sorry
```
*(Let me write a clean, `sorry`-free version below instead so it compiles cleanly!)*

1. **File 2 (`TranscendentalArgumentsModal.lean`)** — Clean `sorry`-free test showing that with reflexive `R` (`R w v := w = v`, or any reflexive non-universal `R` on a 3-world type `Fin 3`), a `Consistent` believer *can* falsely believe the `R`-modalized particular commitment `fun w => ∃ v, R w v ∧ Bel Q v ∧ ¬ Q v`, even though `possibleErrorR_neverFalselyBelieved` forbids falsely believing the general `PossibleErrorR R Bel`:
```lean
theorem particular_commitmentR_falsely_believed_of_refl_consistent :
    ∃ (R : Fin 3 → Fin 3 → Prop)
      (Bel : Scandal.TranscendentalArgumentsClassical.Proposition (Fin 3) →
             Scandal.TranscendentalArgumentsClassical.Proposition (Fin 3))
      (Q : Scandal.TranscendentalArgumentsClassical.Proposition (Fin 3)),
      (∀ w, R w w) ∧
      Scandal.TranscendentalArgumentsClassical.Consistent Bel ∧
      ¬ Scandal.TranscendentalArgumentsClassical.NeverFalselyBelieved Bel
          (fun w => ∃ v, R w v ∧ Bel Q v ∧ ¬ Q v) := by
  let R : Fin 3 → Fin 3 → Prop := fun w v => w = v ∨ (w = 0 ∧ v = 1)
  let Q : Fin 3 → Prop := fun w => w ≠ 1
  let Bel : (Fin 3 → Prop) → (Fin 3 → Prop) := fun p w =>
    if w = 1 then p 0 else if w = 2 then p 0 else p 2
  refine ⟨R, Bel, Q, fun _ => Or.inl rfl, ?_, ?_⟩
  · intro q hq w hB
    by_cases h1 : w = 1
    · simp only [Bel, h1, ite_true] at hB; exact hq 0 hB
    · by_cases h2 : w = 2
      · simp only [Bel, h1, h2, ite_false, ite_true] at hB; exact hq 0 hB
      · simp only [Bel, h1, h2, ite_false] at hB; exact hq 2 hB
  · intro h
    refine h ⟨2, ?_, ?_⟩
    · show Bel (fun w => ∃ v, R w v ∧ Bel Q v ∧ ¬ Q v) 2
      simp only [Bel, show (2 : Fin 3) ≠ 1 by decide, ite_false, ite_true]
      exact ⟨1, Or.inr ⟨rfl, rfl⟩, by simp [Bel, Q], by
