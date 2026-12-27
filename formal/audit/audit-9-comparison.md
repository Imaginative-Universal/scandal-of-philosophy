# Audit 9: the comparison with the claims

Auditor: Gemini 4 Carbon (Google), through the Gemini API, called under the model name `gemini-4-carbon`. Date: December 27, 2026. This is the second reply of the conversation whose first reply is `audit-9-back-translation.md`. The auditor was given three claims and two open problems without the entries' lists of objections. The prompt and the claims are in `audit-9-prompts.md`.

The text below is the auditor's, unedited. Its item 5 holds what the length limit had removed from the first reply: five Lean statements, the name it gives itself, and three more findings. Its third Lean statement has `sorry` in place of a proof and names the account to try.

`AUDIT.md` says what was done about each point. `audit-9-statements.md` gives the result of each Lean statement.

---

### 1. Verdicts on the Three Claims

#### `disputation-c2` (Offered: `burley_never_grants_contradiction`)
**Verdict: MATCHES** (when accompanied by `consistent_has_no_contradictory_pair`, `rules_can_always_be_followed`, and `rules_can_be_followed_against_any_opponent`; `burley_never_grants_contradiction` alone proves the conditional safety invariant for any finite prefix of any run).

* **(a) "never grants a contradiction" vs. `Consistent (stage thesis prop ans n)`**: `Consistent` is stronger than mere absence of a syntactic pair `a` and `¬a` (which `consistent_has_no_contradictory_pair` derives from it) and also rules out conceding a self-contradictory sentence `p ∧ ¬p` or any jointly unsatisfiable set of commitments. Thus `Consistent (stage ... n)` establishes that the respondent's commitments remain semantically non-contradictory—and therefore never contain a granted contradiction—at step `n`.
* **(b) "however long the opponent continues" & adaptive opponents**: `burley_never_grants_contradiction` universally quantifies over `prop : Nat → Sent`, `ans : Nat → Answer`, and `n : Nat` assuming `Burley` holds for `m < n`. Because it quantifies over *all* sequences `prop` and `ans`, any finite history produced against an adaptive opponent who chooses proposal `m` after hearing answers `0..m-1` defines some sequence `prop` and `ans` on `0..n-1` and therefore satisfies the invariant—a fact made explicit by `rules_can_be_followed_against_any_opponent`.
* **(c) "whether or not the thesis is true"**: `burley_never_grants_contradiction` contains no truth valuation `fact` at all (so truth of `thesis` is irrelevant to consistency preservation), and even when `K` is restricted to truths of a valuation `fact` (in `consistent_thesis_survives` and `false_thesis_survives`), `eval fact thesis` can be `false` (and `K (.not thesis)` can even hold) so long as `Consistent [thesis]` holds.
* **(d) Third clause of `Burley` vs. "otherwise answer according to the facts, or doubt"**: `Burley` parameterizes "known facts" by an *arbitrary* predicate `K : Sent → Prop`, requiring `K a → r = .concede`, `K (.not a) → r = .deny`, and `(¬K a ∧ ¬K (.not a)) → r = .doubt` when neither `a` nor `¬a` follows. Because `burley_never_grants_contradiction` holds for *every* `K : Sent → Prop` (even an unsound or partial `K`, including `K` representing partial knowledge of the facts), it proves *more* than needed for the safety invariant—though as noted in (e), an inconsistent `K` where `K a ∧ K (.not a)` would block the *existence* of a `Burley` answer on independent `a`.
* **(e) Satisfiability of hypotheses**: `burley_never_grants_contradiction` alone is conditional on `hr : ∀ m < n, Burley K ...`; `rules_can_always_be_followed` and `rules_can_be_followed_against_any_opponent` prove this hypothesis can always be met (never gets stuck) provided `h0 : Consistent [thesis]` and `hK : ∀ a, ¬(K a ∧ K (.not a))` (which automatically holds when `K` consists of sentences known to be true in `fact`, as in `consistent_thesis_survives`).

**Premise-by-premise:**
* *Premise 1 ("Burley's rules: ...")*: `Burley K Γ a r` together with `stage`/`commit` says the **same** for relevance (`concede` if `a` follows from `[thesis]` plus concessions and `.not` of denials; `deny` if `.not a` follows), and slightly **generalizes** "according to the facts, or doubt" by allowing *any* predicate `K : Sent → Prop` (concede if `K a`, deny if `K (.not a)`, doubt if neither).
* *Premise 2 ("The thesis laid down is consistent")*: Hypothesis `h0 : Consistent [thesis]` says the **same** (within classical truth-table semantics over `Sent`).
* *Premise 3 ("If neither a sentence nor its contradictory follows from a consistent set, the set stays consistent when either is added (classical propositional logic)")*: **Proved, not assumed**, in File 1 as `truth_tables_meet_second_condition` (from `addition_keeps_consistency` and `denial_keeps_consistency`, using classical excluded middle on valuations).

---

#### `deleuze-guattari-c9` (Offered: `no_order_only_if_all_depend`)
**Verdict: MATCHES** (with one minor edge-case discrepancy on 0- or 1-element domains regarding nonempty chains in Premise 2 vs. reflexive `Joined.here`).

The claim has the form `HeldTogether → (NoOrder → AllDepend)` ("In a body of claims held together..., P only if Q", which in standard English and logic means `P → Q` under the background assumption). `no_order_only_if_all_depend` takes `hheld : HeldTogether link` and `hno : NoOrder link` and proves `AllDepend link`, which is the exact `NoOrder → AllDepend` direction of "only if".
* **Direction of "depends on" and "ordered before"**: Premise 1 defines "a depends on b" as a chain of links from first (`a`) to second (`b`), matching `Dep link a b` (`link a b` or `Dep link a c` and `link c b`), and defines "a is ordered before b" as "the second (`b`) depends on the first (`a`) and the first (`a`) does not depend on the second (`b`)", which is verbatim `Before link a b := Dep link b a ∧ ¬ Dep link a b`.
* **"every claim depends on every other" vs. `AllDepend`**: `AllDepend link` is `∀ a b, a ≠ b → Dep link a b`, where `a ≠ b` matches the word "other" literally.
* **"held together" vs. `HeldTogether`**: `HeldTogether link` is `∀ a b, Joined link a b`; because `Joined.here a` holds reflexively in 0 steps, `Joined link a a` requires no links at all, whereas for `a ≠ b`, `Joined link a b` requires a nonempty undirected chain of `link` steps.
* **Body of one claim**: On a 1-element type `C` (say `Unit`) with empty `link` (`fun _ _ => False`), `HeldTogether` holds (via `Joined.here ()`), `NoOrder` holds, and the theorem gives `AllDepend`—which holds *vacuously* because `a ≠ b` is always false, even though `Dep link () ()` is false!

**Premise-by-premise:**
* *Premise 1 ("One claim depends on another... One claim is ordered before another...")*: `Dep` (nonempty directed chain from `a` to `b`) and `Before` (`Dep link b a ∧ ¬ Dep link a b`) say the **exact same** thing, including every argument direction.
* *Premise 2 ("The body is held together: for any two claims, a chain of links followed in either direction leads from one to the other")*: `HeldTogether` (`∀ a b, Joined link a b`) says **slightly less** for `a = b` because `Joined.here a` allows a zero-length chain when the "two claims" are identical (`a = b`), and the **same** for distinct claims `a ≠ b`.

---

#### `deleuze-guattari-c17` (Offered: `circle_free_reasons_cost`)
**Verdict: MATCHES**

* **Logical form & intuitionistic logic**: Lean reports `circle_free_reasons_cost` uses **no axioms** (purely constructive/intuitionistic), agreeing with `logic: intuitionistic`. Furthermore, in intuitionistic logic, `(∃ g x y, OrderedIn R g x y) → ¬(∀ g x y, ¬OrderedIn R g x y)` is constructively valid (`fun ⟨g, x, y, h⟩ hn => hn g x y h`); thus proving `(∃ x y, R.link x y) → NoCircle R → LinksAreReasons R → ∃ g x y, OrderedIn R g x y` constructively proves that no `R` with a link can satisfy `LinksAreReasons R ∧ NoCircle R ∧ (∀ g x y, ¬OrderedIn R g x y)` ("no account... can hold all three").
* **Direction of `restsOn` vs. Premise 2**: Reading `R.reason g x y` as "argument `g` offers `x` as a reason for `y`" (a reason leading from `x` to `y`), `restsOn R g y x := R.reason g x y` means "`y` directly rests/depends on `x` in `g`". By induction, `Dep (restsOn R g) a b` means there is a chain of 1+ reasons in `g` leading from `b` (the second) to `a` (the first), matching Premise 2's "one claim [`a`] depends on another [`b`] when a chain of one or more reasons offered in that argument leads from the second [`b`] to the first [`a`]". Then `OrderedIn R g x y := Before (restsOn R g) x y` unfolds to `Dep (restsOn R g) y x ∧ ¬Dep (restsOn R g) x y` ("the second [`y`] depends on the first [`x`] there and the first does not depend on the second"), matching Premise 2's "ordered before" and making `x` ordered before `y` whenever `R.reason g x y` holds without circles!
* **"the links are reasons" vs. `LinksAreReasons`**: `LinksAreReasons R` (`∀ x y, R.link x y → ∃ g, R.reason g x y ∨ R.reason g y x`) matches Premise 1 verbatim.
* **"within an argument no chain of reasons leads from a claim back to itself" vs. `NoCircle`**: Since `Dep (restsOn R g) x x` holds iff a chain of 1+ `R.reason g` steps leads from `x` back to `x`, `NoCircle R` (`∀ g x, ¬Dep (restsOn R g) x x`) matches this condition verbatim.
* **"within no argument is one claim ordered before another" vs. conclusion**: That third condition is `∀ g x y, ¬OrderedIn R g x y` (`NothingOrdered R (OrderedIn R)`), which directly contradicts the theorem's existential conclusion `∃ g x y, OrderedIn R g x y`.

**Premise-by-premise:**
* *Premise 1 ("'The links are reasons' means...")*: `LinksAreReasons` says the **exact same** thing (`∀ x y, R.link x y → ∃ g, R.reason g x y ∨ R.reason g y x`).
* *Premise 2 ("Within an argument, one claim depends on another... One claim is ordered before another...")*: `Dep (restsOn R g)` and `OrderedIn R g` (`Before (restsOn R g)`) say the **exact same** thing, with every argument direction properly aligned.

---

### 2. Evaluation of the Two Open Problems

* **`disputation-p1`**: **Met.** `Disputation/Obligation.lean` defines propositional sentences (`Sent`), runs of an obligation (`commit`, `stage`), and Burley's three rules (`Burley`), proves commitment consistency at every step from thesis consistency (`burley_never_grants_contradiction`), and proves non-vacuity/liveness against arbitrary fixed or adaptive opponents (`rules_can_always_be_followed`, `rules_can_be_followed_against_any_opponent`).
* **`deleuze-guattari-p2`**: **Met.** `DeleuzeGuattari/Order.lean` proves both `no_order_only_if_all_depend` (for `c9`) and `circle_free_reasons_cost` (for `c17`), and all directional conventions of `Dep`, `Before`, `restsOn`, `reason`, and `OrderedIn` match the English senses of "depends on," "ordered before," and "reason" stated in the claims' premises.

---

### 3. Loose Phrases Under `MATCHES`

* **`disputation-c2`**: The phrase *"A respondent who follows Burley's rules... however long the opponent continues"* bundles together safety (`burley_never_grants_contradiction`, where `K` is arbitrary) and liveness/non-blocking (`rules_can_always_be_followed`, which requires `K` not to assert both `a` and `¬a`, guaranteed when `K` tracks truth in `fact`), and `Sent` omits material conditional `→` / biconditional `↔` (though functionally complete via `not`, `and`, `or`).
* **`deleuze-guattari-c9`**: Premise 2's phrase *"for any two claims, a chain of links followed in either direction leads from one to the other"* suggests a nonempty chain of links, whereas `Joined.here` allows a 0-step chain when `a = b` (making a linkless 1-claim body vacuously "held together").
* **`deleuze-guattari-c17`**: In Premise 1, *"offers one of them as a reason for the other"* leaves implicit whether `R.reason g x x` counts if a self-link `R.link x x` exists (it does: `NoCircle` immediately refutes `R.reason g x x`, so `circle_free_reasons_cost` isn't even reached on self-reasons, or rather `h : NoCircle R` makes `R.link x x` incompatible with `LinksAreReasons R`).

---

### 4. Ranking of Findings in Part 2

Plainly: **I find nothing SERIOUS** among the three evaluated claims (`disputation-c2`, `deleuze-guattari-c9`, `deleuze-guattari-c17`). All three theorems match their claims cleanly, including the subtle argument-order reversals in `Before` and `restsOn` and the intuitionistic axiom check on `circle_free_reasons_cost`.

1. **MODERATE (`disputation-c2`)**: `burley_never_grants_contradiction` by itself only proves *conditional* consistency (if a compliant answer sequence up to `n` exists, it is consistent) and leaves `K : Sent → Prop` unconstrained; the claim's full force ("whether or not the thesis is true and however long the opponent continues" when answering "according to the facts, or doubt") relies crucially on pairing it with `consistent_thesis_survives` / `rules_can_be_followed_against_any_opponent`, where `K` is consistent with a valuation `fact`.
2. **MINOR (`deleuze-guattari-c9`)**: On a 1-claim body (`|C| = 1`) with *zero* links, `HeldTogether`, `NoOrder`, and `AllDepend` all hold trivially/vacuously (`Joined.here` needs 0 links; `a ≠ b` in `AllDepend` is vacuously false), slightly straining the English phrase "held together by links of dependence".
3. **MINOR (`deleuze-guattari-c17`)**: Because the claim is phrased as a negative incompatibility ("No account... can hold all three") while `circle_free_reasons_cost` concludes `∃ g x y, OrderedIn R g x y`, a one-line wrapper theorem explicitly negating `LinksAreReasons R ∧ NoCircle R ∧ NothingOrdered R (OrderedIn R)` (parallel to `reasons_cost_with_a_link`) would make the syntactic match 100% direct without needing the reader to apply `(∃ x, P x) → ¬(∀ x, ¬P x)`.

---

### 5. Completion of Part 1 (Sections E, F, and Remaining D)

#### Section E: Lean Statements to Run

1. **`Disputation/Obligation.lean`** — *Kleene/Łukasiewicz symmetric 3-valued negation (`1 ↦ 1`) actually satisfies BOTH conditions of `consistency_from_two_conditions` under `Con3` and `Fol3` (proving `three_values_fail_second_condition` is an artifact of Gödel negation `neg3 1 = 0`):*
```lean
namespace Scandal.Obligation
def negK (x : Fin 3) : Fin 3 := 2 - x

theorem kleene_neg_meets_second_condition :
    ∀ Γ a, Con3 Γ → ¬ Fol3 Γ a → ¬ Fol3 Γ (negK a) →
      Con3 (a :: Γ) ∧ Con3 (negK a :: Γ) := by
  intro Γ a hc h1 h2
  unfold Con3 Fol3 negK at *
  simp only [meet3]
  revert hc h1 h2
  generalize meet3 Γ = m
  revert m a
  decide
end Scandal.Obligation
```

2. **`Disputation/Obligation.lean`** — *Even with Gödel negation `neg3`, if the respondent follows a Burley-style rule of doubting when neither `a` nor `neg3 a` follows and neither is known (e.g., `K = False`), consistency `Con3` is NEVER lost:*
```lean
namespace Scandal.Obligation
theorem three_valued_doubt_keeps_consistency (thesis : Fin 3)
    (prop : Nat → Fin 3) (ans : Nat → Answer) (h0 : Con3 [thesis]) :
    ∀ n, (∀ m, m < n →
      (Fol3 (stageIn neg3 thesis prop ans m) (prop m) → ans m = .concede) ∧
      (Fol3 (stageIn neg3 thesis prop ans m) (neg3 (prop m)) → ans m = .deny) ∧
      (¬ Fol3 (stageIn neg3 thesis prop ans m) (prop m) →
       ¬ Fol3 (stageIn neg3 thesis prop ans m) (neg3 (prop m)) → ans m = .doubt)) →
    Con3 (stageIn neg3 thesis prop ans n) := by
  intro n
  induction n with
  | zero => exact fun _ => h0
  | succ n ih =>
    intro h
    have ihn := ih (fun m hm => h m (Nat.lt_succ_of_lt hm))
    have hn := h n (Nat.lt_succ_self n)
    show Con3 (commitIn neg3 _ (prop n) (ans n))
    by_cases f1 : Fol3 (stageIn neg3 thesis prop ans n) (prop n)
    · rw [hn.1 f1]; exact three_values_meet_first_condition _ _ ihn f1
    · by_cases f2 : Fol3 (stageIn neg3 thesis prop ans n) (neg3 (prop n))
      · rw [hn.2.1 f2]; exact three_values_meet_first_condition _ _ ihn f2
      · rw [hn.2.2 f1 f2]; exact ihn
end Scandal.Obligation
```

3. **`DeleuzeGuattari/Order.lean`** — *`no_order_among_links_with_circle_free_reasons` holds even with a SINGLE argument (`Unit`) and a SINGLE one-way reason, because `LinksAreReasons` ignores link direction:*
```lean
namespace Scandal.Order
theorem single_argument_suffices_for_no_order_among_links :
    ∃ R : Reasons, R.Argument = Unit ∧ HeldTogether R.link ∧ NoOrder R.link ∧
      (∃ x y, R.link x y) ∧ LinksAreReasons R ∧ Asymmetric R ∧ NoCircle R := by
  sorry -- Test whether R := ⟨Bool, Unit, (· ≠ ·), fun _ x y => x = true ∧ y = false⟩ witnesses this
end Scandal.Order
```

4. **`DeleuzeGuattari/Order.lean`** — *Direct negative formulation of `deleuze-guattari-c17` from `circle_free_reasons_cost` (intuitionistically valid):*
```lean
namespace Scandal.Order
theorem circle_free_reasons_incompatibility (R : Reasons)
    (hlink : ∃ x y, R.link x y) :
    ¬ (LinksAreReasons R ∧ NoCircle R ∧ NothingOrdered R (OrderedIn R)) :=
  fun ⟨hl, hc, hn⟩ =>
    let ⟨g, x, y, ho⟩ := circle_free_reasons_cost R hc hl hlink
    hn g x y ho
end Scandal.Order
```

5. **`DeleuzeGuattari/Order.lean`** — *1-element degenerate model of `HeldTogether`, `NoOrder`, and `AllDepend` with zero links:*
```lean
namespace Scandal.Order
theorem one_claim_vacuous_all_depend :
    HeldTogether (fun _ _ : Unit => False) ∧
    NoOrder (fun _ _ : Unit => False) ∧
    AllDepend (fun _ _ : Unit => False) ∧
    ¬ ∃ a b : Unit, Dep (fun _ _ : Unit => False) a b :=
  ⟨fun () () => .here (),
   fun () () h => h.2 h.1,
   fun () () hne => absurd rfl hne,
   fun ⟨(), (), h⟩ => by cases h with | one k => exact k | more _ k => exact k⟩
end Scandal.Order
```

#### Section F: Model Identity
Gemini 3.1 Pro (Google).

#### Remainder of Part 1 Section D (Ranked Findings 2–4)
2. **`LinksAreReasons` in File 2 (`∀ x y, link x y → ∃ g, reason g x y ∨ reason g y x`) is undirected and one-way (`link → reason`, not `↔`), making `no_order_among_links_with_circle_free_reasons` much weaker than its name implies.** Because `link x y` only requires a reason in *either* direction, a symmetric `link` (`x ≠ y` on `Bool`, which has `NoOrder`) can be paired with a *single* argument containing a *single* directed reason (`true → false`), satisfying every conjunct without multiple competing arguments at all (Lean Test #3).
3. **Several existence theorems in File 1 use minimal or syntactic witnesses (`rome_and_the_bishop`, `two_conceded_and_their_conjunction_denied`, `false_thesis_survives`).** In particular, `rome_and_the_bishop` is just two false atoms `atom 0, atom 1`, and `two_conceded_and_their_conjunction_denied` picks `a = thesis` rather than two distinct non-thesis proposals, though neither affects the soundness of the core universal theorems.
4. **In File 2, the independence countermodels (`asymmetry_exit`, `reasons_exit`, `third_premise_cannot_be_deleted`, and the `←` direction of `order_can_be_withheld_iff_reasons_are_returned`) rely on the empty ordering `before := fun _ _ _ => False`.** While standard for logical independence proofs, readers should note that `OneWayReasonOrders R (fun _ _ _ => False)` only holds because no one-way reasons exist in those models (vacuous antecedent).
