# Audit 6: the auditors' Lean

The four auditors wrote the Lean below to test their findings. Each file compiled with Lean 4.34.1 against the audited file as it stood when the probe was written. They are kept here as a record. They are not among the proof files, and the workflow does not build them. Some of these statements have since been put into the proof files under the same or another name, so a probe may no longer compile unchanged beside the current files.

## First stage, `FitchSentential.lean`

### Axioms.lean

```lean
import FitchSentential
open Scandal.FitchSentential
#print axioms fitch_conjunction_never_accepted
#print axioms fitch_weak
#print axioms fitch
#print axioms fitch_weak_at
#print axioms fitch_at
#print axioms premises_have_a_model
#print axioms premises_have_a_model_with_two_situations
#print axioms knowability_needed
#print axioms conjOfZero_holds
#print axioms knowability_needed_with_acceptance
#print axioms not_true_iff
#print axioms and_true_iff
#print axioms evalD_factive
#print axioms evalD_knowable
#print axioms distribution_needed
#print axioms factivity_needed
#print axioms distribution_without_closure
```

### Better.lean

```lean
import FitchSentential
open Scandal.FitchSentential

/- distribution without closure, with real accepted conjunctions,
   and with the equivalence stated over all models -/
theorem distribution_without_closure' :
    (∀ (W : Type) (M : Model W) w, M.holds (.atom 0) w ↔ M.holds (.not (.not (.atom 0))) w) ∧
    ∃ M : Model Unit, Factive M ∧ Distributes M ∧
      M.holds (.acc (.and (.atom 0) (.atom 0))) () ∧ M.holds (.acc (.atom 0)) () ∧
      ¬ M.holds (.acc (.not (.not (.atom 0)))) () := by
  constructor
  · intro W M w
    rw [M.holds_not, M.holds_not]; exact Classical.not_not.symm
  · exact ⟨⟨fun a _ => holdsSome a, fun _ _ => Iff.rfl, fun _ _ _ => Iff.rfl⟩,
      fun a _ h => conjOfZero_holds a h, fun _ _ _ h => h, ⟨rfl, rfl⟩, rfl, fun h => h⟩

/- factivity needed, with a subject who is consistent and complete everywhere:
   at each situation the subject accepts exactly what is true at the other -/
def holdsSwap : Sent → Bool → Prop
  | .atom n, w => n = 0 ∨ w = true
  | .not a, w => ¬ holdsSwap a w
  | .and a b, w => holdsSwap a w ∧ holdsSwap b w
  | .acc a, w => holdsSwap a (!w)

theorem factivity_needed_consistent :
    ∃ (M : Model Bool) (R : Bool → Bool → Prop),
      Distributes M ∧ Knowable R M ∧
      (∀ a w, ¬ (M.holds (.acc a) w ∧ M.holds (.acc (.not a)) w)) ∧
      M.holds (.acc (.and (.atom 0) (.atom 1))) false ∧
      M.holds (.atom 1) true ∧ ¬ M.holds (.acc (.atom 1)) true ∧
      M.holds (.acc (.and (.atom 1) (.not (.acc (.atom 1))))) false ∧
      ¬ Factive M := by
  have hno : ¬ holdsSwap (.atom 1) false := by intro h; simp [holdsSwap] at h
  refine ⟨⟨holdsSwap, fun _ _ => Iff.rfl, fun _ _ _ => Iff.rfl⟩, fun _ _ => True,
    fun _ _ _ h => h, ?_, fun _ _ h => h.2 h.1, ⟨Or.inl rfl, Or.inr rfl⟩, Or.inr rfl, hno,
    ⟨Or.inr rfl, hno⟩, fun hf => hno (hf (.atom 1) false (Or.inr rfl))⟩
  intro a w h
  refine ⟨!w, trivial, ?_⟩
  show holdsSwap a (!(!w))
  rw [Bool.not_not]; exact h

/- knowability needed, two situations, acceptance = truth at both -/
def holdsBoth : Sent → Bool → Prop
  | .atom n, w => n = 0 ∨ w = true
  | .not a, w => ¬ holdsBoth a w
  | .and a b, w => holdsBoth a w ∧ holdsBoth b w
  | .acc a, _ => holdsBoth a true ∧ holdsBoth a false

theorem knowability_needed_two :
    ∃ M : Model Bool, Factive M ∧ Distributes M ∧
      M.holds (.acc (.and (.atom 0) (.not (.acc (.atom 1))))) true ∧
      M.holds (.atom 1) true ∧ ¬ M.holds (.acc (.atom 1)) true ∧
      ∀ R, ¬ Knowable R M := by
  have hno : ¬ holdsBoth (.atom 1) false := by intro h; simp [holdsBoth] at h
  have hf : Factive ⟨holdsBoth, fun _ _ => Iff.rfl, fun _ _ _ => Iff.rfl⟩ := by
    intro a w h; cases w; exact h.2; exact h.1
  have hd : Distributes ⟨holdsBoth, fun _ _ => Iff.rfl, fun _ _ _ => Iff.rfl⟩ :=
    fun _ _ _ h => ⟨⟨h.1.1, h.2.1⟩, ⟨h.1.2, h.2.2⟩⟩
  have hna : ¬ holdsBoth (.acc (.atom 1)) true := fun h => hno h.2
  exact ⟨_, hf, hd, ⟨⟨Or.inl rfl, hna⟩, ⟨Or.inl rfl, fun h => hno h.2⟩⟩, Or.inr rfl, hna,
    fun R hk => fitch_weak R _ hf hd hk (.atom 1) true ⟨Or.inr rfl, hna⟩⟩

/- the three premises hold with an R that never relates a situation to itself -/
def holdsVal : Sent → (Nat → Bool) → Prop
  | .atom n, w => w n = true
  | .not a, w => ¬ holdsVal a w
  | .and a b, w => holdsVal a w ∧ holdsVal b w
  | .acc a, w => holdsVal a w
def bound : Sent → Nat
  | .atom n => n + 1 | .not a => bound a | .and a b => max (bound a) (bound b) | .acc a => bound a
theorem agree : ∀ (a : Sent) (w v : Nat → Bool), (∀ n, n < bound a → w n = v n) →
    (holdsVal a w ↔ holdsVal a v)
  | .atom n, w, v, h => by simp [holdsVal, h n (Nat.lt_succ_self n)]
  | .not a, w, v, h => not_congr (agree a w v h)
  | .and a b, w, v, h => and_congr
      (agree a w v fun n hn => h n (Nat.lt_of_lt_of_le hn (Nat.le_max_left _ _)))
      (agree b w v fun n hn => h n (Nat.lt_of_lt_of_le hn (Nat.le_max_right _ _)))
  | .acc a, w, v, h => agree a w v h
theorem premises_have_a_model_irreflexive :
    ∃ (W : Type) (M : Model W) (R : W → W → Prop), (∀ w, ¬ R w w) ∧
      Factive M ∧ Distributes M ∧ Knowable R M ∧
      (∀ w v, w ≠ v → ∃ a, ¬ (M.holds a w ↔ M.holds a v)) := by
  refine ⟨Nat → Bool, ⟨holdsVal, fun _ _ => Iff.rfl, fun _ _ _ => Iff.rfl⟩, fun w v => w ≠ v,
    fun _ h => h rfl, fun _ _ h => h, fun _ _ _ h => h, ?_, ?_⟩
  · intro a w h
    refine ⟨fun n => if n = bound a then !(w n) else w n, ?_, ?_⟩
    · intro e
      have := congrFun e (bound a)
      simp at this
    · refine (agree a w _ fun n hn => ?_).mp h
      simp [Nat.ne_of_lt hn]
  · intro w v h
    refine Classical.byContradiction fun hn => h (funext fun n => ?_)
    have : holdsVal (.atom n) w ↔ holdsVal (.atom n) v :=
      Classical.byContradiction fun h' => hn ⟨.atom n, h'⟩
    simp only [holdsVal] at this
    exact Bool.eq_iff_iff.mpr this

/- knowability restricted to acc-free sentences does not give the conclusion -/
def accFree : Sent → Prop
  | .atom _ => True | .not a => accFree a | .and a b => accFree a ∧ accFree b | .acc _ => False
def holdsLater : Sent → Bool → Prop
  | .atom _, _ => True
  | .not a, w => ¬ holdsLater a w
  | .and a b, w => holdsLater a w ∧ holdsLater b w
  | .acc a, w => w = true ∧ holdsLater a w
theorem later_agree : ∀ a, accFree a → (holdsLater a false ↔ holdsLater a true)
  | .atom _, _ => Iff.rfl
  | .not a, h => not_congr (later_agree a h)
  | .and a b, h => and_congr (later_agree a h.1) (later_agree b h.2)
  | .acc _, h => h.elim
theorem restricted_knowability_insufficient :
    ∃ (M : Model Bool) (R : Bool → Bool → Prop), Factive M ∧ Distributes M ∧
      (∀ a w, accFree a → M.holds a w → ∃ v, R w v ∧ M.holds (.acc a) v) ∧
      M.holds (.acc (.and (.atom 0) (.atom 1))) true ∧
      M.holds (.atom 0) false ∧ ¬ M.holds (.acc (.atom 0)) false := by
  refine ⟨⟨holdsLater, fun _ _ => Iff.rfl, fun _ _ _ => Iff.rfl⟩, fun _ _ => True,
    fun _ _ h => h.2, fun _ _ _ h => ⟨⟨h.1, h.2.1⟩, ⟨h.1, h.2.2⟩⟩, ?_,
    ⟨rfl, trivial, trivial⟩, trivial, fun h => (by cases h.1)⟩
  intro a w ha h
  refine ⟨true, trivial, rfl, ?_⟩
  cases w
  · exact (later_agree a ha).mp h
  · exact h
#print axioms distribution_without_closure'
#print axioms factivity_needed_consistent
#print axioms knowability_needed_two
#print axioms premises_have_a_model_irreflexive
#print axioms restricted_knowability_insufficient
```

### Universal.lean

```lean
import FitchSentential
open Scandal.FitchSentential
variable {W : Type}

/- the premises used, cut down to the instances used -/
theorem fitch_instance (R : W → W → Prop) (M : Model W) (a : Sent) (w : W)
    (hf : ∀ v, R w v → M.holds (.acc (.not (.acc a))) v → M.holds (.not (.acc a)) v)
    (hd : ∀ v, R w v → M.holds (.acc (.and a (.not (.acc a)))) v →
      (M.holds (.acc a) v ∧ M.holds (.acc (.not (.acc a))) v))
    (hk : M.holds (.and a (.not (.acc a))) w →
      ∃ v, R w v ∧ M.holds (.acc (.and a (.not (.acc a)))) v) :
    ¬ (M.holds a w ∧ ¬ M.holds (.acc a) w) := by
  intro h
  obtain ⟨v, hr, hv⟩ := hk ((M.holds_and _ _ _).mpr ⟨h.1, (M.holds_not _ _).mpr h.2⟩)
  have h12 := hd v hr hv
  exact (M.holds_not _ _).mp (hf v hr h12.2) h12.1

/- factivity at w itself is a consequence of the hypotheses of fitch_at (no distribution used) -/
theorem factive_at_derived (R : W → W → Prop) (M : Model W) (w : W)
    (hf : ∀ a v, R w v → M.holds (.acc a) v → M.holds a v)
    (hk : ∀ a, M.holds a w → ∃ v, R w v ∧ M.holds (.acc a) v) (a : Sent) :
    M.holds (.acc a) w → M.holds a w := by
  intro h
  refine Classical.byContradiction fun hn => ?_
  obtain ⟨v, hr, hv⟩ := hk (.and (.acc a) (.not a))
    ((M.holds_and _ _ _).mpr ⟨h, (M.holds_not _ _).mpr hn⟩)
  have h2 := (M.holds_and _ _ _).mp (hf _ v hr hv)
  exact (M.holds_not _ _).mp h2.2 (hf a v hr h2.1)

theorem collapse_at (R : W → W → Prop) (M : Model W) (w : W)
    (hf : ∀ a v, R w v → M.holds (.acc a) v → M.holds a v)
    (hd : ∀ a b v, R w v → M.holds (.acc (.and a b)) v →
      (M.holds (.acc a) v ∧ M.holds (.acc b) v))
    (hk : ∀ a, M.holds a w → ∃ v, R w v ∧ M.holds (.acc a) v) (a : Sent) :
    M.holds (.acc a) w ↔ M.holds a w :=
  ⟨factive_at_derived R M w hf hk a, fitch_at R M w hf hd hk a⟩

theorem collapse (R : W → W → Prop) (M : Model W) (hf : Factive M)
    (hd : Distributes M) (hk : Knowable R M) (a : Sent) (w : W) :
    M.holds (.acc a) w ↔ M.holds a w := ⟨hf a w, fitch R M hf hd hk a w⟩

/- every subject satisfying the premises decides every sentence -/
theorem decides (R : W → W → Prop) (M : Model W) (hf : Factive M)
    (hd : Distributes M) (hk : Knowable R M) (a : Sent) (w : W) :
    M.holds (.acc a) w ∨ M.holds (.acc (.not a)) w := by
  by_cases h : M.holds a w
  · exact .inl (fitch R M hf hd hk a w h)
  · exact .inr (fitch R M hf hd hk _ w ((M.holds_not _ _).mpr h))

/- the _at versions really do contain the global ones -/
theorem weak_from_at (R : W → W → Prop) (M : Model W) (hf : Factive M)
    (hd : Distributes M) (hk : Knowable R M) (a : Sent) (w : W) :
    ¬ (M.holds a w ∧ ¬ M.holds (.acc a) w) :=
  fitch_weak_at R M w (fun a v _ => hf a v) (fun a b v _ => hd a b v) (fun a => hk a w) a

/- conclusion gives knowability back, for reflexive R -/
theorem converse (R : W → W → Prop) (hr : ∀ w, R w w) (M : Model W)
    (h : ∀ a w, M.holds a w → M.holds (.acc a) w) : Knowable R M :=
  fun a w ha => ⟨w, hr w, h a w ha⟩

/- with R identity, Knowable IS the conclusion of fitch -/
theorem knowable_eq (M : Model W) :
    Knowable (fun w v => w = v) M ↔ ∀ a w, M.holds a w → M.holds (.acc a) w :=
  ⟨fun h a w ha => by obtain ⟨v, e, hv⟩ := h a w ha; cases e; exact hv,
   fun h a w ha => ⟨w, rfl, h a w ha⟩⟩

/- on one situation, Knowable entails it for every R -/
theorem knowable_unit (R : Unit → Unit → Prop) (M : Model Unit) (h : Knowable R M) :
    ∀ a w, M.holds a w → M.holds (.acc a) w :=
  fun a w ha => by obtain ⟨_, _, hv⟩ := h a w ha; exact hv

/- Knowable forces every situation to reach something -/
theorem knowable_serial (R : W → W → Prop) (M : Model W) (hk : Knowable R M) (w : W) :
    ∃ v, R w v := by
  by_cases h : M.holds (.atom 0) w
  · obtain ⟨v, hv, _⟩ := hk _ w h; exact ⟨v, hv⟩
  · obtain ⟨v, hv, _⟩ := hk _ w ((M.holds_not _ _).mpr h); exact ⟨v, hv⟩

/- last conjunct of premises_have_a_model is redundant in every model -/
theorem redundant (M : Model W) (a : Sent) (w : W) (h : M.holds a w) :
    ¬ M.holds (.not a) w := fun h' => (M.holds_not a w).mp h' h

/- an unaccepted truth plus the other two premises refutes Knowable, for every R -/
theorem not_knowable (M : Model W) (hf : Factive M) (hd : Distributes M) (a : Sent) (w : W)
    (h : M.holds a w) (hn : ¬ M.holds (.acc a) w) : ∀ R, ¬ Knowable R M :=
  fun R hk => fitch_weak R M hf hd hk a w ⟨h, hn⟩

/- p and not-not-p agree in every model -/
theorem dn (M : Model W) (a : Sent) (w : W) :
    M.holds a w ↔ M.holds (.not (.not a)) w := by
  rw [M.holds_not, M.holds_not]; exact Classical.not_not.symm

#print axioms fitch_instance
#print axioms factive_at_derived
#print axioms collapse_at
#print axioms collapse
#print axioms knowable_eq
#print axioms not_knowable
```

### Vacuity.lean

```lean
import FitchSentential
open Scandal.FitchSentential

/- knowability_needed: the witness accepts nothing -/
example (a : Sent) : ¬ holdsIgnorant (.acc a) := id
/- distribution_without_closure: the witness accepts no conjunction -/
theorem narrow_no_conj (a b : Sent) : ¬ holdsNarrow (.acc (.and a b)) := by
  intro h; have h' : Sent.and a b = Sent.atom 0 := h; cases h'
/- ... so "distribution" with ANY conclusion holds there -/
theorem narrow_anything (P : Prop) (a b : Sent) : holdsNarrow (.acc (.and a b)) → P :=
  fun h => (narrow_no_conj a b h).elim
/- the "for all situations" equivalence there holds between unrelated truths too -/
example : ∀ _ : Unit, (holdsNarrow (.atom 0) ↔ holdsNarrow (.atom 7)) :=
  fun _ => Iff.rfl
/- factivity_needed: at true it accepts everything, contradictions included; at false nothing -/
example (a : Sent) : evalF (.acc a) true = true := rfl
example (a : Sent) : evalF (.acc a) false = false := rfl
example : evalF (.acc (.and (.atom 0) (.not (.atom 0)))) true = true := rfl
/- distribution_needed: at false no atom is accepted, and acceptance respects truth sets -/
example (n : Nat) : evalD (.acc (.atom n)) false = false := rfl
example (a b : Sent) (h : ∀ w, evalD a w = evalD b w) (w : Bool) :
    evalD (.acc a) w = evalD (.acc b) w := by
  cases w <;> simp [evalD, h]
/- distribution_needed: the other conjunct IS accepted -/
example : evalD (.acc (.not (.acc (.atom 0)))) false = true := rfl
/- two-situation model works with the universal relation too -/
theorem two_total : ∃ (M : Model Bool),
    Factive M ∧ Distributes M ∧ Knowable (fun _ _ => True) M ∧
    M.holds (.acc (.atom 1)) true ∧ ¬ M.holds (.acc (.atom 1)) false :=
  ⟨⟨holdsTwo, fun _ _ => Iff.rfl, fun _ _ _ => Iff.rfl⟩, fun _ _ h => h, fun _ _ _ h => h,
   fun _ w h => ⟨w, trivial, h⟩, Or.inr rfl, by intro h; simp [holdsTwo] at h⟩

def holdsAll : Sent → Prop
  | .atom _ => True | .not a => ¬ holdsAll a | .and a b => holdsAll a ∧ holdsAll b
  | .acc _ => True
/- conclusion true though a "needed" premise fails -/
theorem conclusion_without_factivity : ∃ M : Model Unit,
    (∀ a w, M.holds a w → M.holds (.acc a) w) ∧ ¬ Factive M :=
  ⟨⟨fun a _ => holdsAll a, fun _ _ => Iff.rfl, fun _ _ _ => Iff.rfl⟩,
    fun _ _ _ => trivial, fun hf => hf (.not (.atom 0)) () trivial trivial⟩

def holdsOdd : Sent → Prop
  | .atom _ => True | .not a => ¬ holdsOdd a | .and a b => holdsOdd a ∧ holdsOdd b
  | .acc a => holdsOdd a ∨ a = .and (.atom 0) (.not (.atom 0))
theorem conclusion_without_distribution : ∃ M : Model Unit,
    (∀ a w, M.holds a w → M.holds (.acc a) w) ∧ ¬ Distributes M :=
  ⟨⟨fun a _ => holdsOdd a, fun _ _ => Iff.rfl, fun _ _ _ => Iff.rfl⟩,
    fun _ _ h => Or.inl h, by
      intro hd
      have h := (hd (.atom 0) (.not (.atom 0)) () (Or.inr rfl)).2
      cases h with
      | inl h => exact h trivial
      | inr h => cases h⟩
```

## Second stage, `FitchSentential.lean`

### Part2.lean

```lean
import FitchSentential
open Scandal.FitchSentential

/-- Under all three premises acceptance IS closed under entailment. -/
theorem closure_from_premises {W : Type} (R : W → W → Prop) (M : Model W) (hf : Factive M)
    (hd : Distributes M) (hk : Knowable R M) (a b : Sent)
    (h : ∀ w, M.holds a w → M.holds b w) (w : W) :
    M.holds (.acc a) w → M.holds (.acc b) w :=
  fun ha => fitch R M hf hd hk b w (h w (hf a w ha))

/-- So in any model like that of part 5 knowability fails, for every R. -/
theorem part5_not_knowable {W : Type} (M : Model W) (hf : Factive M) (hd : Distributes M) (w : W)
    (h1 : M.holds (.acc (.atom 0)) w) (h2 : ¬ M.holds (.acc (.not (.not (.atom 0)))) w) :
    ∀ R, ¬ Knowable R M := fun R hk =>
  h2 (closure_from_premises R M hf hd hk _ _
    (fun v => (double_negation_holds_alike M _ v).mp) w h1)

/-- `fitch` is `fitch_at` applied to each situation. -/
theorem fitch_from_at {W : Type} (R : W → W → Prop) (M : Model W) (hf : Factive M)
    (hd : Distributes M) (hk : Knowable R M) (a : Sent) (w : W) :
    M.holds a w → M.holds (.acc a) w :=
  fitch_at R M w (fun a v _ => hf a v) (fun a b v _ => hd a b v) (fun a => hk a w) a

def h1 : Sent → Bool → Prop
  | .atom _, w => w = false
  | .not a, w => ¬ h1 a w
  | .and a b, w => h1 a w ∧ h1 b w
  | .acc a, w => w = true ∧ h1 a w

/-- The hypotheses of `fitch_at` can hold at a situation while the premise of `fitch`
(knowability in every situation) fails. -/
theorem at_weaker : ∃ (M : Model Bool) (R : Bool → Bool → Prop),
    (∀ a v, R true v → M.holds (.acc a) v → M.holds a v) ∧
    (∀ a b v, R true v → M.holds (.acc (.and a b)) v →
      (M.holds (.acc a) v ∧ M.holds (.acc b) v)) ∧
    (∀ a, M.holds a true → ∃ v, R true v ∧ M.holds (.acc a) v) ∧ ¬ Knowable R M := by
  refine ⟨⟨h1, fun _ _ => Iff.rfl, fun _ _ _ => Iff.rfl⟩, fun _ v => v = true,
    fun _ _ _ h => h.2, fun _ _ _ _ h => ⟨⟨h.1, h.2.1⟩, ⟨h.1, h.2.2⟩⟩,
    fun _ h => ⟨true, rfl, rfl, h⟩, fun hk => ?_⟩
  cases hk (.atom 0) false rfl with
  | intro v hv => 
    have e : v = true := hv.1
    have e2 : v = false := hv.2.2
    rw [e] at e2; cases e2

/-- Any language with the three operations, whatever else it contains. -/
def tr {L : Type} (n : L → L) (c : L → L → L) (k : L → L) (p : L) : Sent → L
  | .atom _ => p
  | .not a => n (tr n c k p a)
  | .and a b => c (tr n c k p a) (tr n c k p b)
  | .acc a => k (tr n c k p a)

theorem fitch_any_language {L W : Type} (n : L → L) (c : L → L → L) (k : L → L)
    (T : L → W → Prop) (hn : ∀ a w, T (n a) w ↔ ¬ T a w)
    (hc : ∀ a b w, T (c a b) w ↔ (T a w ∧ T b w)) (R : W → W → Prop)
    (hf : ∀ a w, T (k a) w → T a w)
    (hd : ∀ a b w, T (k (c a b)) w → T (k a) w ∧ T (k b) w)
    (hk : ∀ a w, T a w → ∃ v, R w v ∧ T (k a) v) (p : L) (w : W) :
    T p w → T (k p) w :=
  fitch R ⟨fun s w => T (tr n c k p s) w, fun _ _ => hn _ _, fun _ _ _ => hc _ _ _⟩
    (fun _ _ h => hf _ _ h) (fun _ _ _ h => hd _ _ _ h) (fun _ _ h => hk _ _ h) (.atom 0) w

/-- The set-of-situations route described in the entry: no Fitch conjunction, no choice.
It does use factivity and distribution. -/
theorem set_route {W : Type} (R : W → W → Prop) (K : (W → Prop) → W → Prop)
    (hf : ∀ P w, K P w → P w)
    (hd : ∀ P Q w, K (fun x => P x ∧ Q x) w → K P w ∧ K Q w)
    (hk : ∀ P w, P w → ∃ v, R w v ∧ K P v) (P : W → Prop) (w : W) (hp : P w) : K P w := by
  cases hk (fun x => x = w) w rfl with
  | intro v hv =>
    have e : v = w := hf (fun x => x = w) v hv.2
    have h := hv.2
    rw [e] at h
    have s : (fun x => x = w) = (fun x => P x ∧ x = w) :=
      funext fun x => propext ⟨fun q => ⟨q ▸ hp, q⟩, fun q => q.2⟩
    rw [s] at h
    exact (hd _ _ _ h).1

/-- Closure in the set version comes from distribution alone. -/
theorem set_closure {W : Type} (K : (W → Prop) → W → Prop)
    (hd : ∀ P Q w, K (fun x => P x ∧ Q x) w → K P w ∧ K Q w)
    (P Q : W → Prop) (h : ∀ x, P x → Q x) (w : W) (hp : K P w) : K Q w := by
  have s : P = (fun x => P x ∧ Q x) := funext fun x => propext ⟨fun q => ⟨q, h x q⟩, fun q => q.1⟩
  rw [s] at hp
  exact (hd _ _ _ hp).2

#print axioms set_route
#print axioms set_closure
#print axioms fitch_any_language
#print axioms at_weaker
```

## First stage, `ExternalWorld/FreshStart.lean`

### Axioms.lean

```lean
import ExternalWorld.FreshStart
open Scandal.ExternalWorld.Trace Scandal.ExternalWorld.OrderedRelay

#print axioms past_length
#print axioms fresh_log_length
#print axioms flog_length
#print axioms oldest_judgment_correct
#print axioms oldest_judgment_responsive
#print axioms fresh_ordered_relay
#print axioms flipped_oldest_judgment_correct
#print axioms trace_need_not_be_spatial
#print axioms trace_may_be_part_of_subject
```

### Persist.lean

```lean
import ExternalWorld.FreshStart
open Scandal.ExternalWorld.Trace Scandal.ExternalWorld.OrderedRelay

-- any place in the past, not only the first two
theorem fresh_entry (a : OState) (ha : Fresh a) (j k : Nat) :
    entry (odyn.state a (j+(k+1))).2.2 ((odyn.state a (j+(k+1))).2.2.length - 1 - j) = some (experienceAt a j) := by
  show entry (orun a (j+(k+1))).2.2 ((orun a (j+(k+1))).2.2.length - 1 - j) = _
  rw [fresh_log_length a ha, log_is_past]
  have : j + (k+1) - 1 - j = k := by omega
  rw [this]; exact entry_of_past a a.2.2 j k
-- With log entries (place from the oldest end, value) as the things, something persists.
def LogItem (s : OState) (x : Nat × Bool) : Prop :=
  x.1 < s.2.2.length ∧ entry s.2.2 (s.2.2.length - 1 - x.1) = some x.2
theorem log_item_persists (a : OState) (ha : Fresh a) (j : Nat) :
    ∀ m, j < m → LogItem (odyn.state a m) (j, experienceAt a j) := by
  intro m hm
  obtain ⟨k, rfl⟩ : ∃ k, m = j + (k+1) := ⟨m - j - 1, by omega⟩
  exact ⟨(by show j < (orun a (j+(k+1))).2.2.length; rw [fresh_log_length a ha]; omega), fresh_entry a ha j k⟩
theorem something_persists (a : OState) (ha : Fresh a) :
    ∃ x m n, m ≠ n ∧ LogItem (odyn.state a m) x ∧ LogItem (odyn.state a n) x :=
  ⟨(0, experienceAt a 0), 1, 2, (by omega), log_item_persists a ha 0 1 (by omega), log_item_persists a ha 0 2 (by omega)⟩
-- The judgment ignores the counter, the only thing OPersists is about.
theorem judgment_ignores_counter (i j : Nat) (c : List Bool × List Bool) :
    OldestJudgment (i, c) ↔ OldestJudgment (j, c) := Iff.rfl
-- Freeze the counter: same judgment equally correct, and now the counter persists.
def crun (a : OState) (n : Nat) : OState := (a.1, (orun a n).2)
theorem frozen_counter (a : OState) (ha : Fresh a) :
    (∀ n, OldestJudgment (crun a (n+2)) ↔ OrderFact a) ∧
    (∃ m n, m ≠ n ∧ OExistsIn (crun a m) a.1 ∧ OExistsIn (crun a n) a.1) :=
  ⟨fun n => oldest_judgment_correct a ha n, 0, 1, (by omega), rfl, rfl⟩
-- the missing K/T/F statement for the single judgment
def freshReading (a : OState) (Rep : Nat → Prop) : Reading where
  Thing := Nat
  Rep := Rep
  Persists := fun x => OPersists a x
  Lawful := fun _ => True
  KnowsPastOrder := ∀ b, Fresh b → ∀ n, (OldestJudgment (odyn.state b (n+2)) ↔ OrderFact b)
  BeliefInTrace := fun _ => False
theorem fresh_reading (a : OState) (Rep : Nat → Prop) : (freshReading a Rep).K ∧
    (freshReading a Rep).F ∧ ¬ (freshReading a Rep).T ∧ ¬ (freshReading a Rep).Conclusion :=
  have hN : ∀ x, ¬ OPersists a x := ordered_relay.2.2.2.2.1 a
  have hK : (freshReading a Rep).K := oldest_judgment_correct
  ⟨hK, fun x _ h => hN x h.1, fun hT => let ⟨x, hx⟩ := hT hK; hN x hx.1, fun ⟨x, _, h, _⟩ => hN x h⟩
theorem flipped_bundle : LocalInTime fdyn ∧
    (∀ a, Fresh a → ∀ n, (FlippedOldestJudgment (fdyn.state a (n+2)) ↔ OrderFact a)) ∧
    (∀ n, ResponsiveOn fdyn Fresh OrderFact FlippedOldestJudgment (n+2)) ∧
    (∀ a x, ¬ ∃ m n, m ≠ n ∧ OExistsIn (frun a m) x ∧ OExistsIn (frun a n) x) :=
  ⟨flipping_ordered_relay.1, flipped_oldest_judgment_correct,
   fun n a b ha hb h => (flipped_oldest_judgment_correct a ha n).symm.trans (h.trans (flipped_oldest_judgment_correct b hb n)),
   flipping_relay_nothing_persists⟩
```

### Responsive.lean

```lean
import ExternalWorld.FreshStart
open Scandal.ExternalWorld.Trace Scandal.ExternalWorld.OrderedRelay

-- responsiveness on Fresh is no more than correct-or-exactly-wrong
theorem responsive_on_iff {S : Type} (d : Dynamics S) (C F J : S → Prop) (k : Nat)
    (p q : S) (hp : C p) (hq : C q) (Fp : F p) (Fq : ¬ F q) :
    ResponsiveOn d C F J k ↔
      ((∀ a, C a → (J (d.state a k) ↔ F a)) ∨ (∀ a, C a → (¬ J (d.state a k) ↔ F a))) := by
  constructor
  · intro h
    have hpq := fun x => Fq ((h p q hp hq x).mp Fp)
    by_cases jp : J (d.state p k)
    · left; intro a ha
      have jq : ¬ J (d.state q k) := fun jq => hpq ⟨fun _ => jq, fun _ => jp⟩
      by_cases ja : J (d.state a k)
      · have := h a p ha hp ⟨fun _ => jp, fun _ => ja⟩
        exact ⟨fun _ => this.mpr Fp, fun _ => ja⟩
      · have := h a q ha hq ⟨fun x => (ja x).elim, fun x => (jq x).elim⟩
        exact ⟨fun x => (ja x).elim, fun x => (Fq (this.mp x)).elim⟩
    · right; intro a ha
      have jq : J (d.state q k) := Classical.byContradiction fun jq =>
        hpq ⟨fun x => (jp x).elim, fun x => (jq x).elim⟩
      by_cases ja : J (d.state a k)
      · have := h a q ha hq ⟨fun _ => jq, fun _ => ja⟩
        exact ⟨fun x => (x ja).elim, fun x => (Fq (this.mp x)).elim⟩
      · have := h a p ha hp ⟨fun x => (ja x).elim, fun x => (jp x).elim⟩
        exact ⟨fun _ => this.mpr Fp, fun _ => ja⟩
  · rintro (h | h) a b ha hb e
    · exact (h a ha).symm.trans (e.trans (h b hb))
    · exact (h a ha).symm.trans ((not_congr e).trans (h b hb))
-- the exactly-wrong judgment is responsive too
theorem negated_is_responsive (n : Nat) :
    ResponsiveOn odyn Fresh OrderFact (fun s => ¬ OldestJudgment s) (n+2) :=
  fun a b ha hb e => oldest_judgment_responsive n a b ha hb
    ⟨fun x => Classical.byContradiction fun y => e.mpr y x,
     fun x => Classical.byContradiction fun y => e.mp y x⟩
-- stronger, cross-moment responsiveness, which is what a single judgment buys
theorem oldest_cross_moment (a b : OState) (ha : Fresh a) (hb : Fresh b) (n m : Nat)
    (h : OldestJudgment (odyn.state a (n+2)) ↔ OldestJudgment (odyn.state b (m+2))) :
    OrderFact a ↔ OrderFact b :=
  (oldest_judgment_correct a ha n).symm.trans (h.trans (oldest_judgment_correct b hb m))
```

### Rule.lean

```lean
import ExternalWorld.FreshStart
open Scandal.ExternalWorld.Trace Scandal.ExternalWorld.OrderedRelay

-- each judgment fails under the other rule, on fresh starts
theorem oldest_wrong_for_flipping : ∃ a, Fresh a ∧ OldestJudgment (fdyn.state a 2) ∧ ¬ OrderFact a :=
  ⟨(0,[true,true],[]), rfl, ⟨rfl, rfl⟩, fun h => Bool.noConfusion h.2⟩
theorem flipped_wrong_for_plain : ∃ a, Fresh a ∧ FlippedOldestJudgment (odyn.state a 2) ∧ ¬ OrderFact a :=
  ⟨(0,[true,true],[]), rfl, ⟨rfl, rfl⟩, fun h => Bool.noConfusion h.2⟩
theorem no_judgment_serves_both_rules : ¬ ∃ J : OState → Prop,
    (∀ a, Fresh a → (J (odyn.state a 2) ↔ OrderFact a)) ∧
    (∀ a, Fresh a → (J (fdyn.state a 2) ↔ OrderFact a)) := by
  intro ⟨J, h1, h2⟩
  have e : odyn.state (0,[true,false],[]) 2 = fdyn.state (0,[true,true],[]) 2 := rfl
  have h := (h1 (0,[true,false],[]) rfl).mpr ⟨rfl, rfl⟩
  rw [e] at h
  exact Bool.noConfusion ((h2 (0,[true,true],[]) rfl).mp h).2
```

### Scope.lean

```lean
import ExternalWorld.FreshStart
open Scandal.ExternalWorld.Trace Scandal.ExternalWorld.OrderedRelay

-- S1: moments 0 and 1: the judgment is false of every fresh start
theorem oldest_false_at_0 (a : OState) (ha : Fresh a) : ¬ OldestJudgment (odyn.state a 0) := by
  have ha' : a.2.2 = [] := ha
  intro h
  have h1 : entry a.2.2 (a.2.2.length - 1) = some true := h.1
  rw [ha'] at h1; cases h1
theorem oldest_false_at_1 (a : OState) (ha : Fresh a) : ¬ OldestJudgment (odyn.state a 1) := by
  have ha' : a.2.2 = [] := ha
  intro h
  have h1 : entry (present a.2.1 :: a.2.2) ((present a.2.1 :: a.2.2).length - 1) = some true := h.1
  have h2 : entry (present a.2.1 :: a.2.2) ((present a.2.1 :: a.2.2).length - 2) = some false := h.2
  rw [ha'] at h1 h2
  have h1' : some (present a.2.1) = some true := h1
  have h2' : some (present a.2.1) = some false := h2
  rw [h1'] at h2'; cases h2'
theorem not_responsive_early (k : Nat) (hk : k < 2) :
    ¬ ResponsiveOn odyn Fresh OrderFact OldestJudgment k := by
  intro h
  have fa : Fresh (0, [true,false], []) := rfl
  have fb : Fresh (0, [false,true], []) := rfl
  have hF : OrderFact (0, [true,false], []) := ⟨rfl, rfl⟩
  have hG : ¬ OrderFact (0, [false,true], []) := fun h => Bool.noConfusion h.1
  have : k = 0 ∨ k = 1 := by omega
  rcases this with rfl | rfl
  · exact hG ((h _ _ fa fb ⟨fun x => (oldest_false_at_0 _ fa x).elim, fun x => (oldest_false_at_0 _ fb x).elim⟩).mp hF)
  · exact hG ((h _ _ fa fb ⟨fun x => (oldest_false_at_1 _ fa x).elim, fun x => (oldest_false_at_1 _ fb x).elim⟩).mp hF)
-- at moments 0 and 1 other judgments are correct for ALL starts, because the state holds the unplayed script
theorem script_reader_0 : Correct odyn OrderFact
    (fun s => present s.2.1 = true ∧ present s.2.1.tail = false) 0 := fun _ => Iff.rfl
theorem script_reader_1 : Correct odyn OrderFact
    (fun s => entry s.2.2 0 = some true ∧ present s.2.1 = false) 1 := fun _ =>
  ⟨fun h => ⟨Option.some.inj h.1, h.2⟩, fun h => ⟨congrArg some h.1, h.2⟩⟩
-- S2: Fresh does not mean counter 0
example : Fresh (17, [true,false], []) := rfl
-- S3: Fresh cannot be dropped
example : OldestJudgment (odyn.state (2, [false,false], [false,true]) 2) ∧ ¬ OrderFact (2, [false,false], [false,true]) :=
  ⟨⟨rfl, rfl⟩, fun h => Bool.noConfusion h.1⟩
example : ¬ OldestJudgment (odyn.state (1, [true,false], [false]) 2) ∧ OrderFact (1, [true,false], [false]) :=
  ⟨fun h => Bool.noConfusion (Option.some.inj h.1), ⟨rfl, rfl⟩⟩
-- same momentary state, non-fresh and fresh history, opposite facts
theorem freshness_not_in_state : ∃ a b, ¬ Fresh a ∧ Fresh b ∧ a.1 = a.2.2.length ∧ b.1 = b.2.2.length ∧
    odyn.state a 2 = odyn.state b 3 ∧ OrderFact a ∧ ¬ OrderFact b :=
  ⟨(1,[true,false],[false]), (0,[false,true,false],[]), (fun h => by cases h), rfl, rfl, rfl, rfl,
   ⟨rfl, rfl⟩, fun h => Bool.noConfusion h.1⟩
-- S4: an unfilled second place counts as `false`
example : Fresh (0,[true],[]) ∧ OrderFact (0,[true],[]) := ⟨rfl, rfl, rfl⟩
-- judgment false is not "the reverse order"
example : Fresh (0,[true,true],[]) ∧ ¬ OrderFact (0,[true,true],[]) := ⟨rfl, fun h => Bool.noConfusion h.2⟩
example : Fresh (0,[],[]) ∧ ¬ OrderFact (0,[],[]) := ⟨rfl, fun h => Bool.noConfusion h.1⟩
```

### TraceModels.lean

```lean
import ExternalWorld.FreshStart
open Scandal.ExternalWorld.Trace Scandal.ExternalWorld.OrderedRelay

-- Spatial / PartOfSubject are unconstrained: over ANY reading with K,T,F each of the
-- four combinations can be stipulated of all traces.
theorem free_labels (r : Reading) (hK : r.K) (hT : r.T) (hF : r.F) (P Q : Prop) :
    ∃ Spatial PartOfSubject : r.Thing → Prop, (∃ x, r.IsTrace x) ∧
      ∀ x, r.IsTrace x → (Spatial x ↔ P) ∧ (PartOfSubject x ↔ Q) ∧ ¬ r.Rep x :=
  ⟨fun _ => P, fun _ => Q, hT hK, fun x hx => ⟨Iff.rfl, Iff.rfl, fun h => hF x h hx⟩⟩
-- The stated existentials are met by poorer models with no representations at all.
example : ∃ (r : Reading) (Spatial PartOfSubject : r.Thing → Prop),
      r.K ∧ r.T ∧ r.F ∧ (∃ x, r.IsTrace x) ∧
      (∀ x, r.IsTrace x → Spatial x ∧ PartOfSubject x ∧ ¬ r.Rep x) ∧ (∀ x, ¬ r.Rep x) ∧ (∀ x, PartOfSubject x) :=
  ⟨{ Thing := Unit, Rep := fun _ => False, Persists := fun _ => True, Lawful := fun _ => True,
     KnowsPastOrder := True, BeliefInTrace := fun _ => False }, fun _ => True, fun _ => True,
   trivial, fun _ => ⟨(), trivial, trivial⟩, fun _ h => h.elim, ⟨(), trivial, trivial⟩,
   fun _ _ => ⟨trivial, trivial, id⟩, fun _ => id, fun _ => trivial⟩
example : ∃ (r : Reading) (Spatial PartOfSubject : r.Thing → Prop),
      r.K ∧ r.T ∧ r.F ∧ (∃ x, Spatial x) ∧ (∃ x, r.IsTrace x) ∧
      (∀ x, r.IsTrace x → ¬ Spatial x ∧ ¬ PartOfSubject x ∧ ¬ r.Rep x) ∧
      (∀ x, ¬ r.Rep x) ∧ (∀ x, ¬ PartOfSubject x) :=
  ⟨{ Thing := Bool, Rep := fun _ => False, Persists := fun x => x = true, Lawful := fun _ => True,
     KnowsPastOrder := True, BeliefInTrace := fun _ => False }, fun x => x = false, fun _ => False,
   trivial, fun _ => ⟨true, rfl, trivial⟩, fun _ h => h.elim, ⟨false, rfl⟩, ⟨true, rfl, trivial⟩,
   fun x h => ⟨fun hs => (by have h1 : x = true := h.1; have h2 : x = false := hs; rw [h1] at h2; cases h2), id, id⟩,
   fun _ => id, fun _ => id⟩
-- strengthened versions of the file's two theorems with every class inhabited
theorem need_not_strong : ∃ (r : Reading) (Spatial PartOfSubject : r.Thing → Prop),
      r.K ∧ r.T ∧ r.F ∧ (∃ x, r.Rep x) ∧ (∃ x, PartOfSubject x) ∧ (∃ x, Spatial x) ∧ (∃ x, r.IsTrace x) ∧
      ∀ x, r.IsTrace x → ¬ Spatial x ∧ ¬ PartOfSubject x :=
  ⟨{ Thing := Item, Rep := fun x => x = .impression, Persists := fun x => x = .process,
     Lawful := fun x => x = .process, KnowsPastOrder := True, BeliefInTrace := fun _ => False },
   fun x => x = .body, fun x => x = .impression, trivial, fun _ => ⟨.process, rfl, rfl⟩,
   fun x h t => (by have h1 : x = .impression := h; have h2 : x = .process := t.1; rw [h1] at h2; cases h2),
   ⟨.impression, rfl⟩, ⟨.impression, rfl⟩, ⟨.body, rfl⟩, ⟨.process, rfl, rfl⟩,
   fun x t => ⟨fun h => (by have h1 : x = .body := h; have h2 : x = .process := t.1; rw [h1] at h2; cases h2),
     fun h => (by have h1 : x = .impression := h; have h2 : x = .process := t.1; rw [h1] at h2; cases h2)⟩⟩
theorem may_strong : ∃ (r : Reading) (Spatial PartOfSubject : r.Thing → Prop),
      r.K ∧ r.T ∧ r.F ∧ (∃ x, r.Rep x) ∧ (∃ x, ¬ Spatial x) ∧ (∃ x, ¬ PartOfSubject x) ∧ (∃ x, r.IsTrace x) ∧
      ∀ x, r.IsTrace x → Spatial x ∧ PartOfSubject x :=
  ⟨{ Thing := Item, Rep := fun x => x = .impression, Persists := fun x => x = .body,
     Lawful := fun x => x = .body, KnowsPastOrder := True, BeliefInTrace := fun _ => False },
   fun x => x = .body, fun x => x = .body ∨ x = .impression, trivial, fun _ => ⟨.body, rfl, rfl⟩,
   fun x h t => (by have h1 : x = .impression := h; have h2 : x = .body := t.1; rw [h1] at h2; cases h2),
   ⟨.impression, rfl⟩, ⟨.process, fun h => by cases h⟩,
   ⟨.process, fun h => (by rcases h with h | h <;> cases h)⟩, ⟨.body, rfl, rfl⟩,
   fun x t => ⟨t.1, Or.inl t.1⟩⟩
```

## Second stage, `ExternalWorld/FreshStart.lean`

### Second.lean

```lean
import ExternalWorld.FreshStart
open Scandal.ExternalWorld.Trace Scandal.ExternalWorld.OrderedRelay

/- A start is fresh iff the log length at moment m is m: freshness and the moment
   are interchangeable given the state. -/
theorem fresh_iff_length_is_moment (a : OState) (m : Nat) :
    Fresh a ↔ (odyn.state a m).2.2.length = m := by
  constructor
  · intro h; exact fresh_log_length a h m
  · intro h
    have h' : (orun a m).2.2.length = m := h
    rw [log_is_past a m, List.length_append, past_length] at h'
    exact List.eq_nil_of_length_eq_zero (by omega)

/- So at one and the same moment, equal states have equally fresh starts. -/
theorem same_moment_same_freshness (a b : OState) (m : Nat)
    (h : odyn.state a m = odyn.state b m) : Fresh a ↔ Fresh b := by
  rw [fresh_iff_length_is_moment a m, fresh_iff_length_is_moment b m, h]

/- "One judgment for all moments": it is wrong at moments 0 and 1 of a fresh start. -/
example : ∃ a, Fresh a ∧ OrderFact a ∧ ¬ OldestJudgment (odyn.state a 0) ∧
    ¬ OldestJudgment (odyn.state a 1) :=
  ⟨(0, [true, false], []), rfl, ⟨rfl, rfl⟩, (fun h => by cases h.1), fun h => by cases h.2⟩

/- The two judgments are different: each is wrong under the other rule. -/
example : ¬ (OldestJudgment (fdyn.state (0, [true, false], []) 2) ↔
    OrderFact (0, [true, false], [])) :=
  fun h => by cases (h.mpr ⟨rfl, rfl⟩).2

/- The part 1 correctness theorem follows from fresh_entry at j = 0 and j = 1 together. -/
example (a : OState) (ha : Fresh a) (n : Nat) :
    OldestJudgment (odyn.state a (n + 2)) ↔ OrderFact a := by
  have h0 := fresh_entry a ha 0 (n + 1)
  have h1 := fresh_entry a ha 1 n
  rw [show 0 + (n + 1 + 1) = n + 2 by omega] at h0
  rw [show 1 + (n + 1) = n + 2 by omega] at h1
  constructor
  · intro h
    exact ⟨Option.some.inj (h0.symm.trans h.1), Option.some.inj (h1.symm.trans h.2)⟩
  · intro h
    exact ⟨h0.trans (congrArg some h.1), h1.trans (congrArg some h.2)⟩

/- Both items the judgment reads are there at every moment from 2 on. -/
theorem read_items_persist (a : OState) (ha : Fresh a) (n : Nat) :
    LogItem (odyn.state a (n + 2)) (0, experienceAt a 0) ∧
    LogItem (odyn.state a (n + 2)) (1, experienceAt a 1) :=
  ⟨log_item_persists a ha 0 (n + 2) (by omega), log_item_persists a ha 1 (n + 2) (by omega)⟩

/- In the flipping relay too a (place, value) item recurs, two moments apart. -/
theorem flip_oldest_item (a : OState) (ha : Fresh a) :
    ∃ x m n, m ≠ n ∧ LogItem (fdyn.state a m) x ∧ LogItem (fdyn.state a n) x := by
  obtain ⟨i, s, l⟩ := a
  have hl : l = [] := ha
  subst hl
  refine ⟨(0, !(present s)), 1, 3, (by omega), ⟨(by show 0 < 1; omega), rfl⟩,
    ⟨(by show 0 < 3; omega), ?_⟩⟩
  show some (!(!(!(present s)))) = some (!(present s))
  rw [Bool.not_not]

/- Limit 4 at later moments as well: collisions at moments 3 and 4. -/
example : odyn.state (0, [true, false, false], []) 3 = fdyn.state (0, [false, false, true], []) 3 := rfl
example : odyn.state (0, [true, false, false, false], []) 4
    = fdyn.state (0, [true, true, false, true], []) 4 := rfl

/- A corollary the file does not state: on fresh starts the fact is retained at every
   moment up to the judgment (the "must be carried" half of c18, for this case). -/
theorem fresh_retention (n j : Nat) (h : j ≤ n + 2) : RetainsOn odyn Fresh OrderFact j :=
  responsive_needs_retention_on odyn fresh_ordered_relay.1 _ _ _ (n + 2)
    (oldest_judgment_responsive n) j h

/- If parts of the subject are all representations, F rules out the second case of p4. -/
theorem bridge_blocks_part (r : Reading) (hF : r.F) (Part : r.Thing → Prop)
    (bridge : ∀ x, Part x → r.Rep x) : ∀ x, r.IsTrace x → ¬ Part x :=
  fun x ht hp => hF x (bridge x hp) ht
#print axioms flip_oldest_item
```

