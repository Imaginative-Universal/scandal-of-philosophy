# Audit 8: the auditors' Lean

The two auditors wrote the Lean below to test their readings. Each file compiled with Lean 4.34.1, with no `sorry` and no added axiom, against the stripped files the auditor had been given, and the author of this record compiled each again. In those folders the modules were named `Obligation`, `Order`, and `SomeMoment`. The files are kept here as a record. They are not among the proof files, and the workflow does not build them. Some of these statements have since been put into the proof files under the same or another name, and some definitions have changed, so a probe may no longer compile unchanged beside the current files.

## First reader, against the first drafts

### O1.lean

```lean
import Obligation
namespace Scandal.Obligation

-- O1 uniqueness of the Burley answer, no hypotheses
theorem O1_unique (K : Sent → Prop) (Γ a r r') (h : Burley K Γ a r) (h' : Burley K Γ a r') : r = r' := by
  by_cases h1 : Follows Γ a
  · rw [h.1 h1, h'.1 h1]
  · by_cases h2 : Follows Γ (.not a)
    · rw [h.2.1 h2, h'.2.1 h2]
    · have k := h.2.2 h1 h2
      have k' := h'.2.2 h1 h2
      by_cases h3 : K a
      · rw [k.1 h3, k'.1 h3]
      · by_cases h4 : K (.not a)
        · rw [k.2.1 h4, k'.2.1 h4]
        · rw [k.2.2 h3 h4, k'.2.2 h3 h4]

-- O2 inconsistent commitments: no answer respects the rules
theorem O2_no_answer (Γ a) (h : ¬ Consistent Γ) : ¬ ∃ r, RespectsRelevance Γ a r := by
  intro ⟨r, hr⟩
  have f : ∀ b, Follows Γ b := fun b v hv => absurd ⟨v, hv⟩ h
  have e := (hr.1 (f _)).symm.trans (hr.2 (f _))
  cases e

-- O3 so the consistency hypothesis on the thesis is redundant
theorem O3_h0_redundant (thesis : Sent) (prop : Nat → Sent) (ans : Nat → Answer)
    (hr : ∀ n, RespectsRelevance (stage thesis prop ans n) (prop n) (ans n)) :
    ∀ n, Consistent (stage thesis prop ans n) := fun n =>
  Classical.byContradiction fun h => O2_no_answer _ (prop n) h ⟨ans n, hr n⟩

-- O4 exactly which answers keep consistency: weaker than RespectsRelevance
theorem O4_exact (Γ a r) (hc : Consistent Γ) :
    Consistent (commit Γ a r) ↔
      ((Follows Γ a → r ≠ .deny) ∧ (Follows Γ (.not a) → r ≠ .concede)) := by
  constructor
  · intro ⟨v, hv⟩
    refine ⟨fun hf e => ?_, fun hf e => ?_⟩
    · subst e
      have h := (sat_cons _ _ _).mp hv
      have h1 : (!(eval v a)) = true := h.1
      rw [hf v h.2] at h1; exact absurd h1 (by decide)
    · subst e
      have h := (sat_cons _ _ _).mp hv
      have h1 : (!(eval v a)) = true := hf v h.2
      rw [h.1] at h1; exact absurd h1 (by decide)
  · intro h
    cases r with
    | concede => exact addition_keeps_consistency Γ a (fun hf => h.2 hf rfl)
    | deny => exact denial_keeps_consistency Γ a (fun hf => h.1 hf rfl)
    | doubt => exact hc

-- O5 always doubting keeps consistency, though it breaks the rules
theorem O5_all_doubt (thesis : Sent) (prop : Nat → Sent) :
    ∀ n, stage thesis prop (fun _ => .doubt) n = [thesis]
  | 0 => rfl
  | n+1 => O5_all_doubt thesis prop n

-- O6 one answering policy, a function of commitments and proposal only
def runS (s : List Sent → Sent → Answer) (thesis : Sent) (prop : Nat → Sent) : Nat → List Sent
  | 0 => [thesis]
  | n+1 => commit (runS s thesis prop n) (prop n) (s (runS s thesis prop n) (prop n))
theorem O6_uniform_policy (K : Sent → Prop) (hK : ∀ a, ¬ (K a ∧ K (.not a))) :
    ∃ s : List Sent → Sent → Answer, ∀ thesis, Consistent [thesis] → ∀ prop n,
      Consistent (runS s thesis prop n) ∧
      Burley K (runS s thesis prop n) (prop n) (s (runS s thesis prop n) (prop n)) := by
  refine ⟨burleyAnswer K, fun thesis h0 prop n => ?_⟩
  have e : ∀ n, runS (burleyAnswer K) thesis prop n = burleyStage K thesis prop n := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih => simp only [runS, burleyStage, ih]
  rw [e]
  have hc := burleyStage_consistent K hK thesis h0 prop n
  exact ⟨hc, burleyAnswer_follows_rules K _ _ hc (hK _)⟩
-- opponent whose next proposal depends on the commitments so far
def runAd (s : List Sent → Sent → Answer) (o : List Sent → Sent) (thesis : Sent) : Nat → List Sent
  | 0 => [thesis]
  | n+1 => commit (runAd s o thesis n) (o (runAd s o thesis n)) (s (runAd s o thesis n) (o (runAd s o thesis n)))
theorem O6b_adaptive (K : Sent → Prop) (hK : ∀ a, ¬ (K a ∧ K (.not a))) (thesis)
    (h0 : Consistent [thesis]) (o : List Sent → Sent) : ∀ n, Consistent (runAd (burleyAnswer K) o thesis n)
  | 0 => h0
  | n+1 => step_keeps_consistency _ _ _ (O6b_adaptive K hK thesis h0 o n)
      (burley_respects_relevance K _ _ _ (burleyAnswer_follows_rules K _ _ (O6b_adaptive K hK thesis h0 o n) (hK _)))

-- O7 hK is needed: with K holding of everything, no run exists
theorem O7_hK_needed : ¬ ∃ ans : Nat → Answer, ∀ n,
    Burley (fun _ => True) (stage (.atom 0) (fun _ => .atom 1) ans n) (.atom 1) (ans n) := by
  intro ⟨ans, h⟩
  have h0 := h 0
  have n1 : ¬ Follows [Sent.atom 0] (.atom 1) := fun f =>
    absurd (f (fun n => n == 0) (fun a ha => by cases ha with
      | head => rfl
      | tail _ m => cases m)) (by decide)
  have n2 : ¬ Follows [Sent.atom 0] (.not (.atom 1)) := fun f =>
    absurd (f (fun _ => true) (fun a ha => by cases ha with
      | head => rfl
      | tail _ m => cases m)) (by decide)
  have k := h0.2.2 n1 n2
  have e := (k.1 trivial).symm.trans (k.2.1 trivial)
  cases e

-- O8 when K is truth under a valuation, doubt is never a permitted answer
theorem O8_no_doubt (fact : Nat → Bool) (Γ a) : ¬ Burley (fun a => eval fact a = true) Γ a .doubt := by
  intro h
  by_cases h1 : Follows Γ a
  · cases h.1 h1
  · by_cases h2 : Follows Γ (.not a)
    · cases h.2.1 h2
    · have k := h.2.2 h1 h2
      cases e : eval fact a with
      | true => cases k.1 e
      | false => cases k.2.1 (show (!(eval fact a)) = true by rw [e]; rfl)

-- O9 second halves of the two order theorems need no hypotheses
theorem O9a (K P Q) : ∀ r, Burley K [.or (.not P) Q, P] Q r → r = .concede := fun r hr =>
  hr.1 fun v hv => by
    have a : eval v P = true := hv P (by simp)
    have b : (!(eval v P) || eval v Q) = true := hv (.or (.not P) Q) (by simp)
    rw [a] at b; exact b
theorem O9b (K P Q) : ∀ r, Burley K [.not Q, P] (.or (.not P) Q) r → r = .deny := fun r hr =>
  hr.2.1 fun v hv => by
    have a : eval v P = true := hv P (by simp)
    have b : (!(eval v Q)) = true := hv (.not Q) (by simp)
    show (!(!(eval v P) || eval v Q)) = true
    rw [a]; exact b

-- O10 false_thesis_survives holds for every valuation and every satisfiable thesis
theorem O10_general (fact : Nat → Bool) (thesis : Sent) (h0 : Consistent [thesis]) (prop : Nat → Sent) :
    (∃ ans : Nat → Answer, ∀ n, Burley (fun a => eval fact a = true) (stage thesis prop ans n) (prop n) (ans n)) ∧
    ∀ ans : Nat → Answer, (∀ n, Burley (fun a => eval fact a = true) (stage thesis prop ans n) (prop n) (ans n)) →
      ∀ n, Consistent (stage thesis prop ans n) ∧ thesis ∈ stage thesis prop ans n :=
  ⟨rules_can_always_be_followed _ (fun a h => by
      have h1 : eval fact a = true := h.1
      have h2 : (!(eval fact a)) = true := h.2
      rw [h1] at h2; exact absurd h2 (by decide)) thesis h0 prop,
   fun ans hr n => ⟨burley_never_grants_contradiction _ thesis prop ans h0 hr n, thesis_stays _ _ _ n⟩⟩

-- O11 rome: rule-following answers exist in all four positions
theorem O11_answers_exist (fact : Nat → Bool) (Γ a) (hc : Consistent Γ) :
    ∃ r, Burley (fun a => eval fact a = true) Γ a r :=
  ⟨_, burleyAnswer_follows_rules _ Γ a hc (fun h => by
      have h1 : eval fact a = true := h.1
      have h2 : (!(eval fact a)) = true := h.2
      rw [h1] at h2; exact absurd h2 (by decide))⟩
def bothTrue : Nat → Bool := fun _ => true
theorem O11b : Consistent [Sent.atom 0] ∧ Consistent [Sent.or (.not (.atom 0)) (.atom 1), .atom 0] ∧
    Consistent [Sent.not (.atom 1), .atom 0] := by
  refine ⟨⟨fun _ => true, ?_⟩, ⟨fun _ => true, ?_⟩, ⟨fun n => n == 0, ?_⟩⟩ <;>
    (intro a ha; simp at ha)
  · subst ha; rfl
  · cases ha with
    | inl e => subst e; rfl
    | inr e => subst e; rfl
  · cases ha with
    | inl e => subst e; rfl
    | inr e => subst e; rfl

-- O12 answering from the thesis alone need not lose consistency
theorem O12_not_always : ∃ (fact : Nat → Bool) (thesis : Sent) (prop : Nat → Sent) (ans : Nat → Answer),
    (∀ n, Burley (fun a => eval fact a = true) [thesis] (prop n) (ans n)) ∧
    ∀ n, Consistent (stage thesis prop ans n) := by
  have hs : Sat (fun _ => true) [Sent.atom 0] := fun a ha => by simp at ha; subst ha; rfl
  have hf : Follows [Sent.atom 0] (.atom 0) := fun v hv => hv _ (by simp)
  have hn : ¬ Follows [Sent.atom 0] (.not (.atom 0)) := fun f => not_both_follow _ _ ⟨_, hs⟩ ⟨hf, f⟩
  refine ⟨fun _ => true, .atom 0, fun _ => .atom 0, fun _ => .concede,
    fun n => ⟨fun _ => rfl, fun h => absurd h hn, fun h => absurd hf h⟩, fun n => ⟨fun _ => true, ?_⟩⟩
  induction n with
  | zero => exact hs
  | succ n ih => exact (sat_cons _ _ _).mpr ⟨rfl, ih⟩
end Scandal.Obligation
```

### O2.lean

```lean
import Obligation
namespace Scandal.Obligation

-- P1 three-element Heyting chain 0<1<2: Con Γ iff meet ≠ 0, Fol iff meet ≤ a
def neg3 (x : Fin 3) : Fin 3 := if x = 0 then 2 else 0
def meet3 : List (Fin 3) → Fin 3
  | [] => 2
  | a :: Γ => if a ≤ meet3 Γ then a else meet3 Γ
def Con3 (Γ : List (Fin 3)) : Prop := meet3 Γ ≠ 0
def Fol3 (Γ : List (Fin 3)) (a : Fin 3) : Prop := meet3 Γ ≤ a

theorem P1a_first_condition_holds : ∀ Γ a, Con3 Γ → Fol3 Γ a → Con3 (a :: Γ) := by
  intro Γ a h h'
  unfold Con3 Fol3 at *
  simp only [meet3]
  revert h h'; generalize meet3 Γ = m; revert m a; decide
theorem P1b_second_condition_fails :
    ¬ ∀ Γ a, Con3 Γ → ¬ Fol3 Γ a → ¬ Fol3 Γ (neg3 a) → Con3 (a :: Γ) ∧ Con3 (neg3 a :: Γ) := fun h =>
  (h [2] 1 (by unfold Con3; decide) (by unfold Fol3; decide) (by unfold Fol3; decide)).2 (by decide)
-- the conclusion fails too, with the relevance rules followed at the only stage that matters
theorem P1c_conclusion_fails :
    ∃ (thesis : Fin 3) (prop : Nat → Fin 3) (ans : Nat → Answer), Con3 [thesis] ∧
      (Fol3 (stageIn neg3 thesis prop ans 0) (prop 0) → ans 0 = .concede) ∧
      (Fol3 (stageIn neg3 thesis prop ans 0) (neg3 (prop 0)) → ans 0 = .deny) ∧
      ¬ Con3 (stageIn neg3 thesis prop ans 1) :=
  ⟨2, fun _ => 1, fun _ => .deny, by unfold Con3; decide,
    fun h => absurd h (by unfold Fol3; decide), fun _ => rfl, fun h => h (by decide)⟩

-- P2 the two abstract conditions do not make the rules followable
theorem P2_no_run : ∃ (Con : List Bool → Prop) (Fol : List Bool → Bool → Prop),
    (∀ Γ a, Con Γ → Fol Γ a → Con (a :: Γ)) ∧
    (∀ Γ a, Con Γ → ¬ Fol Γ a → ¬ Fol Γ (!a) → Con (a :: Γ) ∧ Con ((!a) :: Γ)) ∧
    ∀ thesis prop, Con [thesis] ∧ ¬ ∃ ans : Nat → Answer, ∀ n,
      (Fol (stageIn not thesis prop ans n) (prop n) → ans n = .concede) ∧
      (Fol (stageIn not thesis prop ans n) (!(prop n)) → ans n = .deny) := by
  refine ⟨fun _ => True, fun _ _ => True, fun _ _ _ _ => trivial, fun _ _ _ h => absurd trivial h,
    fun _ _ => ⟨trivial, fun ⟨ans, h⟩ => ?_⟩⟩
  have e := ((h 0).1 trivial).symm.trans ((h 0).2 trivial)
  cases e

-- P3 truth-table theorem recovered from the abstract one
theorem P3 (thesis prop ans) (h0 : Consistent [thesis])
    (hr : ∀ n, RespectsRelevance (stage thesis prop ans n) (prop n) (ans n)) :
    ∀ n, Consistent (stage thesis prop ans n) := by
  intro n
  rw [stage_is_stageIn]
  exact consistency_in_any_logic Sent.not Consistent Follows truth_tables_meet_first_condition
    (fun Γ a _ => truth_tables_meet_second_condition Γ a) thesis prop ans h0
    (fun n => by have h := hr n; rw [stage_is_stageIn] at h; exact h) n

-- P4 the thesis hypothesis is needed in the abstract theorem
theorem P4_h0_needed : ∃ (Con : List Bool → Prop) (Fol : List Bool → Bool → Prop),
    (∀ Γ a, Con Γ → Fol Γ a → Con (a :: Γ)) ∧
    (∀ Γ a, Con Γ → ¬ Fol Γ a → ¬ Fol Γ (!a) → Con (a :: Γ) ∧ Con ((!a) :: Γ)) ∧
    ∃ thesis prop, ∃ ans : Nat → Answer, (∀ n,
      (Fol (stageIn not thesis prop ans n) (prop n) → ans n = .concede) ∧
      (Fol (stageIn not thesis prop ans n) (!(prop n)) → ans n = .deny)) ∧ ¬ ∀ n, Con (stageIn not thesis prop ans n) :=
  ⟨fun _ => False, fun _ _ => False, fun _ _ h => h.elim, fun _ _ h => h.elim,
    true, fun _ => true, fun _ => .doubt, fun _ => ⟨fun h => h.elim, fun h => h.elim⟩, fun h => h 0⟩

-- P5 one valuation satisfies every stage at once (compactness for a run)
theorem stage_mono (thesis prop ans) (a : Sent) (n k : Nat) (h : a ∈ stage thesis prop ans n) :
    a ∈ stage thesis prop ans (n + k) := by
  induction k with
  | zero => exact h
  | succ k ih =>
    show a ∈ commit (stage thesis prop ans (n+k)) (prop (n+k)) (ans (n+k))
    cases ans (n+k) with
    | concede => exact List.mem_cons.mpr (Or.inr ih)
    | deny => exact List.mem_cons.mpr (Or.inr ih)
    | doubt => exact ih

def bound : Sent → Nat
  | .atom n => n + 1
  | .not a => bound a
  | .and a b => max (bound a) (bound b)
  | .or a b => max (bound a) (bound b)
theorem eval_agree (u v : Nat → Bool) (a : Sent) (h : ∀ i, i < bound a → u i = v i) : eval u a = eval v a := by
  induction a with
  | atom n => exact h n (Nat.lt_succ_self n)
  | not a ih => simp only [eval]; rw [ih h]
  | and a b iha ihb =>
    simp only [eval]
    rw [iha (fun i hi => h i (by simp only [bound]; omega)), ihb (fun i hi => h i (by simp only [bound]; omega))]
  | or a b iha ihb =>
    simp only [eval]
    rw [iha (fun i hi => h i (by simp only [bound]; omega)), ihb (fun i hi => h i (by simp only [bound]; omega))]

def Good (S : Nat → List Sent) (p : Nat → Bool) (n : Nat) : Prop :=
  ∀ N, ∃ u, (∀ i, i < n → u i = p i) ∧ Sat u (S N)
def upd (p : Nat → Bool) (n : Nat) (b : Bool) : Nat → Bool := fun i => if i = n then b else p i

theorem good_step (S : Nat → List Sent) (mono : ∀ a n k, a ∈ S n → a ∈ S (n+k)) (p n) (h : Good S p n) :
    ∃ b, Good S (upd p n b) (n+1) := by
  apply Classical.byContradiction
  intro hno
  have ht : ¬ Good S (upd p n true) (n+1) := fun g => hno ⟨_, g⟩
  have hf : ¬ Good S (upd p n false) (n+1) := fun g => hno ⟨_, g⟩
  cases Classical.not_forall.mp ht with
  | intro N1 h1 =>
  cases Classical.not_forall.mp hf with
  | intro N2 h2 =>
  cases h (N1 + N2) with
  | intro u hu =>
  have agree : ∀ b, u n = b → ∀ i, i < n+1 → u i = upd p n b i := by
    intro b hb i hi
    unfold upd
    by_cases e : i = n
    · simp [e, hb]
    · simp [e]; exact hu.1 i (by omega)
  cases hb : u n with
  | true => exact h1 ⟨u, agree _ hb, fun a ha => hu.2 a (mono a N1 N2 ha)⟩
  | false => exact h2 ⟨u, agree _ hb, fun a ha => hu.2 a (by rw [Nat.add_comm]; exact mono a N2 N1 ha)⟩

open Classical in
noncomputable def approx (S : Nat → List Sent) : Nat → (Nat → Bool)
  | 0 => fun _ => false
  | n+1 => if h : ∃ b, Good S (upd (approx S n) n b) (n+1) then upd (approx S n) n h.choose else approx S n

theorem approx_good (S : Nat → List Sent) (mono : ∀ a n k, a ∈ S n → a ∈ S (n+k))
    (hc : ∀ n, Consistent (S n)) : ∀ n, Good S (approx S n) n
  | 0 => fun N => (hc N).elim fun u hu => ⟨u, fun i hi => absurd hi (Nat.not_lt_zero i), hu⟩
  | n+1 => by
    have h := good_step S mono _ n (approx_good S mono hc n)
    simp only [approx, dif_pos h]
    exact h.choose_spec

theorem approx_stable (S : Nat → List Sent) (i n k : Nat) (hi : i < n) : approx S (n+k) i = approx S n i := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [← ih]
    show approx S (n+k+1) i = _
    simp only [approx]
    split
    · unfold upd; rw [if_neg (by omega)]
    · rfl

theorem P5_one_valuation (thesis : Sent) (prop : Nat → Sent) (ans : Nat → Answer)
    (hr : ∀ n, RespectsRelevance (stage thesis prop ans n) (prop n) (ans n)) (h0 : Consistent [thesis]) :
    ∃ v, ∀ n, Sat v (stage thesis prop ans n) := by
  let S := stage thesis prop ans
  have mono : ∀ a n k, a ∈ S n → a ∈ S (n+k) := fun a n k h => stage_mono thesis prop ans a n k h
  have hc : ∀ n, Consistent (S n) := relevance_never_grants_contradiction thesis prop ans h0 hr
  refine ⟨fun i => approx S (i+1) i, fun n a ha => ?_⟩
  cases approx_good S mono hc (bound a) n with
  | intro u hu =>
    rw [← hu.2 a ha]
    refine eval_agree _ _ a (fun i hi => ?_)
    rw [hu.1 i hi]
    have := approx_stable S i (i+1) (bound a - (i+1)) (Nat.lt_succ_self i)
    rw [show i + 1 + (bound a - (i+1)) = bound a by omega] at this
    exact this.symm
-- P6 K may be jointly unsatisfiable and still meet hK
def Kbad (a : Sent) : Prop := a = .or (.atom 1) (.atom 2) ∨ a = .not (.atom 1) ∨ a = .not (.atom 2)
theorem P6 : (∀ a, ¬ (Kbad a ∧ Kbad (.not a))) ∧ ¬ ∃ v, ∀ a, Kbad a → eval v a = true := by
  refine ⟨fun a h => ?_, fun ⟨v, h⟩ => ?_⟩
  · rcases h with ⟨h1 | h1 | h1, h2⟩ <;> subst h1 <;> simp [Kbad] at h2
  · have a := h _ (Or.inl rfl)
    have b := h _ (Or.inr (Or.inl rfl))
    have c := h _ (Or.inr (Or.inr rfl))
    simp [eval] at a b c
    simp [b, c] at a
#print axioms P5_one_valuation
#print axioms consistency_in_any_logic
#print axioms new_response_loses_consistency
end Scandal.Obligation
```

### O3.lean

```lean
import Obligation
namespace Scandal.Obligation
-- Q1 if an inconsistent list entails everything, rule-following at every stage gives consistency without hA, hB, h0
theorem Q1 {S : Type} (neg : S → S) (Con : List S → Prop) (Fol : List S → S → Prop)
    (explosive : ∀ Γ a, ¬ Con Γ → Fol Γ a) (thesis : S) (prop : Nat → S) (ans : Nat → Answer)
    (hr : ∀ n, (Fol (stageIn neg thesis prop ans n) (prop n) → ans n = .concede) ∧
      (Fol (stageIn neg thesis prop ans n) (neg (prop n)) → ans n = .deny)) :
    ∀ n, Con (stageIn neg thesis prop ans n) := fun n =>
  Classical.byContradiction fun h => by
    have e := ((hr n).1 (explosive _ _ h)).symm.trans ((hr n).2 (explosive _ _ h))
    cases e
-- Q2 the finite form of the abstract theorem: rules followed only below n
theorem Q2 {S : Type} (neg : S → S) (Con : List S → Prop) (Fol : List S → S → Prop)
    (hA : ∀ Γ a, Con Γ → Fol Γ a → Con (a :: Γ))
    (hB : ∀ Γ a, Con Γ → ¬ Fol Γ a → ¬ Fol Γ (neg a) → Con (a :: Γ) ∧ Con (neg a :: Γ))
    (thesis : S) (prop : Nat → S) (ans : Nat → Answer) (h0 : Con [thesis]) :
    ∀ n, (∀ m, m < n → (Fol (stageIn neg thesis prop ans m) (prop m) → ans m = .concede) ∧
      (Fol (stageIn neg thesis prop ans m) (neg (prop m)) → ans m = .deny)) →
    Con (stageIn neg thesis prop ans n)
  | 0, _ => h0
  | n+1, h => by
    have ih := Q2 neg Con Fol hA hB thesis prop ans h0 n (fun m hm => h m (Nat.lt_succ_of_lt hm))
    have hn := h n (Nat.lt_succ_self n)
    show Con (commitIn neg (stageIn neg thesis prop ans n) (prop n) (ans n))
    cases e : ans n with
    | doubt => exact ih
    | concede =>
      rw [e] at hn
      by_cases h1 : Fol (stageIn neg thesis prop ans n) (prop n)
      · exact hA _ _ ih h1
      · exact (hB _ _ ih h1 (fun h2 => by cases hn.2 h2)).1
    | deny =>
      rw [e] at hn
      by_cases h2 : Fol (stageIn neg thesis prop ans n) (neg (prop n))
      · exact hA _ _ ih h2
      · exact (hB _ _ ih (fun h1 => by cases hn.1 h1) h2).2
-- Q3 an inconsistent stage stays inconsistent
theorem Q3 (thesis prop ans) (n k : Nat) (h : ¬ Consistent (stage thesis prop ans n)) :
    ¬ Consistent (stage thesis prop ans (n+k)) := by
  induction k with
  | zero => exact h
  | succ k ih =>
    intro ⟨v, hv⟩
    refine ih ⟨v, fun a ha => hv a ?_⟩
    show a ∈ commit _ (prop (n+k)) (ans (n+k))
    cases ans (n+k) with
    | concede => exact List.mem_cons.mpr (Or.inr ha)
    | deny => exact List.mem_cons.mpr (Or.inr ha)
    | doubt => exact ha
-- Q4 the two orders as two actual runs from the same thesis with the same facts
def cnd : Sent := .or (.not (.atom 0)) (.atom 1)
def KF (a : Sent) : Prop := eval (fun _ => false) a = true
def cb : Nat → Sent | 0 => cnd | _ => .atom 1
def bc : Nat → Sent | 0 => .atom 1 | _ => cnd
theorem Q4 (ans ans' : Nat → Answer)
    (h : ∀ n, Burley KF (stage (.atom 0) cb ans n) (cb n) (ans n))
    (h' : ∀ n, Burley KF (stage (.atom 0) bc ans' n) (bc n) (ans' n)) :
    stage (.atom 0) cb ans 2 = [.atom 1, cnd, .atom 0] ∧
    stage (.atom 0) bc ans' 2 = [.not cnd, .not (.atom 1), .atom 0] := by
  have sat1 : ∀ v : Nat → Bool, v 0 = true → Sat v [Sent.atom 0] := fun v h a ha => by
    simp at ha; subst ha; exact h
  have hc : ¬ Follows [Sent.atom 0] (.not (.atom 1)) := fun f => by
    have := f (fun _ => true) (sat1 _ rfl); simp [eval] at this
  have hn : ¬ Follows [Sent.atom 0] (.atom 1) := fun f => by
    have := f (fun n => n == 0) (sat1 _ rfl); simp [eval] at this
  have A := compatible_sentence_is_extracted KF (.atom 0) (.atom 1) hc rfl
  have B := other_order_is_denied KF (.atom 0) (.atom 1) hn rfl
  have a0 : ans 0 = .concede := A.1 _ (h 0)
  have s1 : stage (.atom 0) cb ans 1 = [cnd, .atom 0] := by
    show commit [Sent.atom 0] cnd (ans 0) = _; rw [a0]; rfl
  have a1 : ans 1 = .concede := A.2 _ (by have := h 1; rw [s1] at this; exact this)
  have b0 : ans' 0 = .deny := B.1 _ (h' 0)
  have t1 : stage (.atom 0) bc ans' 1 = [.not (.atom 1), .atom 0] := by
    show commit [Sent.atom 0] (.atom 1) (ans' 0) = _; rw [b0]; rfl
  have b1 : ans' 1 = .deny := B.2 _ (by have := h' 1; rw [t1] at this; exact this)
  constructor
  · show commit (stage (.atom 0) cb ans 1) (.atom 1) (ans 1) = _
    rw [s1, a1]; rfl
  · show commit (stage (.atom 0) bc ans' 1) cnd (ans' 1) = _
    rw [t1, b1]; rfl
end Scandal.Obligation
```

### R1.lean

```lean
import Order
namespace Scandal.Order
-- R1 AllDepend is exactly HeldTogether plus NoOrder
theorem R1 {C : Type} (link : C → C → Prop) : AllDepend link ↔ HeldTogether link ∧ NoOrder link :=
  ⟨fun h => ⟨all_depend_gives_held_together _ h, all_depend_gives_no_order _ h⟩,
   fun h => no_order_only_if_all_depend _ h.1 h.2⟩
-- R2 without HeldTogether: the iff holds piece by piece
theorem R2 {C : Type} (link : C → C → Prop) :
    NoOrder link ↔ ∀ a b, Joined link a b → a = b ∨ (Dep link a b ∧ Dep link b a) :=
  ⟨fun h _ _ j => joined_gives_mutual_dependence link h j,
   fun h a b hb => (h b a (dep_gives_joined hb.1)).elim
     (fun e => by subst e; exact hb.2 hb.1) (fun d => hb.2 d.2)⟩
-- R3 one claim, no links: everything holds
theorem R3 : HeldTogether (fun _ _ : Unit => False) ∧ NoOrder (fun _ _ : Unit => False) ∧
    AllDepend (fun _ _ : Unit => False) ∧ ¬ ∃ a b, Dep (fun _ _ : Unit => False) a b := by
  have hn : ∀ a b, ¬ Dep (fun _ _ : Unit => False) a b := fun a b h => by
    induction h with
    | one h => exact h
    | more _ h _ => exact h
  exact ⟨fun _ _ => .here _, fun a b h => hn _ _ h.1, fun a b h => absurd rfl h, fun ⟨a, b, h⟩ => hn a b h⟩
-- R4 better witness for unlinked_pair: two separate mutual pairs
def twoPairs (a b : Bool × Bool) : Prop := a.1 = b.1 ∧ a.2 ≠ b.2
theorem R4 : (∃ a b, a ≠ b ∧ twoPairs a b) ∧ NoOrder twoPairs ∧ ¬ HeldTogether twoPairs ∧ ¬ AllDepend twoPairs := by
  have sym : ∀ a b, twoPairs a b → twoPairs b a := fun a b h => ⟨h.1.symm, fun e => h.2 e.symm⟩
  have ds : ∀ a b, Dep twoPairs a b → Dep twoPairs b a := fun a b h => by
    induction h with
    | one h => exact .one (sym _ _ h)
    | more _ h ih => exact dep_trans (.one (sym _ _ h)) ih
  have hj : ∀ a b, Joined twoPairs a b → a.1 = b.1 := fun a b h => by
    induction h with
    | here => rfl
    | step _ h ih => exact ih.trans (h.elim (fun h => h.1) (fun h => h.1.symm))
  have nh : ¬ HeldTogether twoPairs := fun h => absurd (hj _ _ (h (true,true) (false,true))) (by decide)
  exact ⟨⟨(true,true),(true,false), by decide, rfl, by decide⟩, fun a b h => h.2 (ds _ _ h.1), nh,
    fun h => nh (all_depend_gives_held_together _ h)⟩
-- R5 held together and ordered somewhere does not mean every two claims are ordered or interdependent
def vee (a b : Three) : Prop := a ≠ .first ∧ b = .first
theorem R5 : HeldTogether vee ∧ Before vee .first .second ∧ Before vee .first .third ∧
    ¬ Dep vee .second .third ∧ ¬ Dep vee .third .second := by
  have hend : ∀ a b, Dep vee a b → a ≠ .first ∧ b = .first := fun a b h => by
    induction h with
    | one h => exact h
    | more _ h ih => exact ⟨ih.1, h.2⟩
  have l2 : vee .second .first := ⟨by simp, rfl⟩
  have l3 : vee .third .first := ⟨by simp, rfl⟩
  refine ⟨fun a b => ?_, ⟨.one l2, fun h => (hend _ _ h).1 rfl⟩, ⟨.one l3, fun h => (hend _ _ h).1 rfl⟩,
    fun h => (nomatch (hend _ _ h).2), fun h => (nomatch (hend _ _ h).2)⟩
  have to1 : ∀ a, Joined vee a .first := fun a => by
    cases a
    · exact .here _
    · exact .step (.here _) (Or.inl l2)
    · exact .step (.here _) (Or.inl l3)
  cases b
  · exact to1 a
  · exact .step (to1 a) (Or.inr l2)
  · exact .step (to1 a) (Or.inr l3)
-- R6 order without anything first: n rests on n+1
def down (a b : Nat) : Prop := b = a + 1
theorem down_lt (a b) (h : Dep down a b) : a < b := by
  induction h with
  | one h => unfold down at h; omega
  | more _ h ih => unfold down at h; omega
theorem R6 : HeldTogether down ∧ ∀ a, Before down (a+1) a := by
  refine ⟨fun a b => ?_, fun a => ⟨.one rfl, fun h => by have := down_lt _ _ h; omega⟩⟩
  have z : ∀ a, Joined down a 0 := fun a => by
    have g : ∀ k, k ≤ a → Joined down a (a - k) := fun k => by
      induction k with
      | zero => intro _; exact .here _
      | succ k ih => intro hk; exact .step (ih (by omega)) (Or.inr (by unfold down; omega))
    have := g a (Nat.le_refl _); rw [Nat.sub_self] at this; exact this
  have u : ∀ b, Joined down 0 b := fun b => by
    induction b with
    | zero => exact .here _
    | succ b ih => exact .step ih (Or.inl rfl)
  have tr : ∀ {a b c}, Joined down a b → Joined down b c → Joined down a c := by
    intro a b c h1 h2
    induction h2 with
    | here => exact h1
    | step _ h ih => exact .step ih h
  exact tr (z a) (u b)
-- R7 Before is a strict partial order for every link
theorem R7 {C : Type} (link : C → C → Prop) : (∀ a, ¬ Before link a a) ∧
    ∀ a b c, Before link a b → Before link b c → Before link a c :=
  ⟨fun _ h => h.2 h.1, fun _ _ _ h1 h2 => ⟨dep_trans h2.1 h1.1, fun h => h1.2 (dep_trans h h2.1)⟩⟩

-- Accounts
-- S1 what the field `before` contributes: some field value meets both conditions iff reasons are two-way
theorem S1 (Claim Argument : Type) (link : Claim → Claim → Prop) (reason : Argument → Claim → Claim → Prop) :
    (∃ before, OneWayReasonOrders ⟨Claim, Argument, link, reason, before⟩ ∧ NoOrderIn ⟨Claim, Argument, link, reason, before⟩)
    ↔ ∀ g x y, reason g x y → reason g y x :=
  ⟨fun ⟨_, h, n⟩ g x y r => Classical.byContradiction fun hn => n g x y (h g x y r hn),
   fun h => ⟨fun _ _ _ => False, fun g x y r hn => hn (h g x y r), fun _ _ _ h => h⟩⟩
-- S2 no links, no reasons: all four conditions hold (any claims and arguments)
theorem S2 (C G : Type) : let A : Account := ⟨C, G, fun _ _ => False, fun _ _ _ => False, fun _ _ _ => False⟩
    OneWayReasonOrders A ∧ LinksAreReasons A ∧ Asymmetric A ∧ NoOrderIn A ∧ NoCircle A :=
  ⟨fun _ _ _ h => h.elim, fun _ _ h => h.elim, fun _ _ _ h => h.elim, fun _ _ _ h => h, fun g x h => by
    have : ∀ a b, ¬ Dep (fun (_ _ : C) => False) a b := fun a b h => by
      induction h with
      | one h => exact h
      | more _ h _ => exact h
    exact this x x h⟩
-- S3 the reasons_exit witness must be free of reasons
theorem S3 (A : Account) (h : OneWayReasonOrders A) (ha : Asymmetric A) (hn : NoOrderIn A) (hl : ∃ x y, A.link x y) :
    (∀ g x y, ¬ A.reason g x y) ∧ ¬ LinksAreReasons A :=
  ⟨no_reason_is_given A h ha hn, fun l => reasons_cost_with_a_link A h hl ⟨l, ha, hn⟩⟩
-- S4 two arguments in opposite directions: no circle, asymmetric, before in both directions
def opp : Account := ⟨Bool, Bool, fun x y => x ≠ y, fun g x y => x = g ∧ y ≠ g, fun g x y => x = g ∧ y ≠ g⟩
theorem S4 : OneWayReasonOrders opp ∧ LinksAreReasons opp ∧ Asymmetric opp ∧ NoCircle opp ∧
    opp.before true true false ∧ opp.before false false true ∧
    Before (restsOn opp true) true false ∧ Before (restsOn opp false) false true ∧
    AllDepend (fun y x => ∃ g, opp.reason g x y) ∧ NoOrder (fun y x => ∃ g, opp.reason g x y) := by
  have asy : ∀ g x y, opp.reason g x y → ¬ opp.reason g y x := fun g x y h h' => h.2 h'.1
  have dst : ∀ g x y, Dep (restsOn opp g) x y → x ≠ g ∧ y = g := fun g x y h => by
    induction h with
    | one h => exact ⟨h.2, h.1⟩
    | more _ h ih => exact ⟨ih.1, h.1⟩
  have nc : NoCircle opp := fun g x h => (dst g x x h).1 (dst g x x h).2
  have r1 : opp.reason true true false := ⟨rfl, by decide⟩
  have r2 : opp.reason false false true := ⟨rfl, by decide⟩
  have ad : AllDepend (fun y x => ∃ g, opp.reason g x y) := fun (a b : Bool) h => .one ⟨b, rfl, h⟩
  exact ⟨fun _ _ _ h _ => h, fun x y h => ⟨x, Or.inl ⟨rfl, fun e => h e.symm⟩⟩, asy, nc, r1, r2,
    reason_orders_without_circles opp nc r1, reason_orders_without_circles opp nc r2, ad, all_depend_gives_no_order _ ad⟩
-- S5 the field `before` can run against the defined Before
theorem S5 : ∃ (A : Account) (g : A.Argument) (x y : A.Claim), OneWayReasonOrders A ∧ LinksAreReasons A ∧ Asymmetric A ∧
    NoCircle A ∧ (∃ x y, A.link x y) ∧ Before (restsOn A g) x y ∧ A.before g y x ∧ A.before g x x := by
  let A : Account := ⟨Bool, Bool, fun x y => x ≠ y, fun g x y => x = g ∧ y ≠ g, fun _ _ _ => True⟩
  have nc : NoCircle A := S4.2.2.2.1
  exact ⟨A, true, true, false, fun _ _ _ _ _ => trivial, S4.2.1, S4.2.2.1, nc, ⟨true, false, (by decide : true ≠ false)⟩,
    S4.2.2.2.2.2.2.1, trivial, trivial⟩
-- S6 three-step circle also satisfies OneWayReasonOrders if the field `before` copies the reasons
theorem S6 : ∃ A : Account, (∃ x y, A.link x y) ∧ LinksAreReasons A ∧ Asymmetric A ∧ OneWayReasonOrders A ∧
    (∀ g x y, ¬ Before (restsOn A g) x y) ∧ ¬ NoOrderIn A ∧ ∃ g x, Dep (A.before g) x x :=
  ⟨⟨Three, Unit, fun x y => circle y x, fun _ x y => circle y x, fun _ x y => circle y x⟩,
    ⟨.second, .first, trivial⟩, fun _ _ h => ⟨(), Or.inl h⟩, fun _ a b h h' => circle_one_way b a h h',
    fun _ _ _ h _ => h, fun _ => all_depend_gives_no_order circle circle_all_depend,
    fun h => h () .second .first trivial,
    ⟨(), .first, (by
      let r : Three → Three → Prop := fun x y => circle y x
      have a : r .first .third := trivial
      have b : r .third .second := trivial
      have c : r .second .first := trivial
      show Dep r .first .first
      exact Dep.more (Dep.more (Dep.one a) b) c)⟩⟩
-- S7 the three-step circle cannot also have an empty field `before` and OneWayReasonOrders
theorem S7 : ¬ ∃ A : Account, (∃ x y, A.link x y) ∧ LinksAreReasons A ∧ Asymmetric A ∧ OneWayReasonOrders A ∧ NoOrderIn A :=
  fun ⟨A, l, r, a, o, n⟩ => reasons_cost_with_a_link A o l ⟨r, a, n⟩
-- S8 last clause of three_step_circle_escapes follows from the first three
theorem S8 (A : Account) (l : ∃ x y, A.link x y) (r : LinksAreReasons A) (a : Asymmetric A) :
    ∃ g x y, A.reason g x y ∧ ¬ A.reason g y x := by
  obtain ⟨x, y, h⟩ := l
  obtain ⟨g, h | h⟩ := r x y h
  · exact ⟨g, x, y, h, a g x y h⟩
  · exact ⟨g, y, x, h, a g y x h⟩
-- S9 NoCircle allows an endless regress of reasons
theorem S9 : ∃ A : Account, (∃ x y, A.link x y) ∧ LinksAreReasons A ∧ NoCircle A ∧ ∀ x, ∃ g y, A.reason g y x :=
  ⟨⟨Nat, Unit, down, fun _ x y => x = y + 1, fun _ _ _ => False⟩, ⟨0, 1, rfl⟩, fun _ _ h => ⟨(), Or.inr h⟩,
    fun _ x h => Nat.lt_irrefl x (down_lt x x h), fun x => ⟨(), x + 1, rfl⟩⟩
-- S10 a claim that is a reason for itself: allowed by three conditions, forbidden by Asymmetric
theorem S10 : (∀ (A : Account) g x, Asymmetric A → ¬ A.reason g x x) ∧
    ∃ A : Account, (∃ x y, A.link x y) ∧ OneWayReasonOrders A ∧ LinksAreReasons A ∧ NoOrderIn A ∧ ∀ g x y, A.reason g x y → x = y :=
  ⟨fun _ g x h r => h g x x r r, ⟨Unit, Unit, fun _ _ => True, fun _ _ _ => True, fun _ _ _ => False⟩,
    ⟨(), (), trivial⟩, fun _ _ _ _ h => h trivial, fun _ _ _ => ⟨(), Or.inl trivial⟩, fun _ _ _ h => h, fun _ _ _ _ => rfl⟩
-- S11 NoCircle already gives link-free or Before in both notions of the first part; links direction is not fixed by reasons
theorem S11 : ∃ A : Account, LinksAreReasons A ∧ NoCircle A ∧ ∃ g x y, A.link x y ∧ ¬ A.link y x ∧ A.reason g y x ∧ ¬ ∃ g, A.reason g x y :=
  ⟨⟨Nat, Unit, down, fun _ x y => x = y + 1, fun _ _ _ => False⟩, fun _ _ h => ⟨(), Or.inr h⟩,
    fun _ x h => Nat.lt_irrefl x (down_lt x x h), (), 0, 1, rfl, by simp [down], rfl, fun ⟨_, h⟩ => by simp at h⟩
end Scandal.Order
```

### M1.lean

```lean
import SomeMoment
namespace Scandal.FitchSentential
-- M1 weaker hypotheses suffice: factivity and distribution only at accessible worlds; the two conjuncts may be accepted at different moments
theorem M1 {L W Tm : Type} (n : L → L) (c : L → L → L) (k : L → L) (T : L → W → Prop)
    (accAt : L → W → Tm → Prop) (R : W → W → Prop)
    (hn : ∀ a w, T (n a) w ↔ ¬ T a w) (hc : ∀ a b w, T (c a b) w ↔ (T a w ∧ T b w))
    (hk : ∀ a w, T (k a) w ↔ ∃ t, accAt a w t) (w : W)
    (hf : ∀ a v t, R w v → accAt a v t → T a v)
    (hd : ∀ a b v t, R w v → accAt (c a b) v t → (∃ t', accAt a v t') ∧ ∃ t', accAt b v t')
    (know : ∀ a, T a w → ∃ v, R w v ∧ ∃ t, accAt a v t) (a : L) (ha : T a w) : ∃ t, accAt a w t :=
  Classical.byContradiction fun h => by
    obtain ⟨v, r, t, ht⟩ := know (c a (n (k a))) ((hc _ _ _).mpr ⟨ha, (hn _ _).mpr (fun e => h ((hk _ _).mp e))⟩)
    obtain ⟨h1, t', h2⟩ := hd _ _ v t r ht
    exact (hn _ _).mp (hf _ v t' r h2) ((hk _ _).mpr h1)
-- M2 R does no work: the version for arbitrary R follows from the version with every world accessible
theorem M2 {L W Tm : Type} (T : L → W → Prop) (accAt : L → W → Tm → Prop) (R : W → W → Prop) (w : W)
    (know : ∀ a, T a w → ∃ v, R w v ∧ ∃ t, accAt a v t) : ∀ a, T a w → ∃ v, (fun _ _ => True : W → W → Prop) w v ∧ ∃ t, accAt a v t :=
  fun a h => (know a h).elim fun v hv => ⟨v, trivial, hv.2⟩
-- M3 moments do no work: the general theorem from its one-moment instance
theorem M3 {L W Tm : Type} (n : L → L) (c : L → L → L) (k : L → L) (T : L → W → Prop)
    (accAt : L → W → Tm → Prop) (R : W → W → Prop)
    (hn : ∀ a w, T (n a) w ↔ ¬ T a w) (hc : ∀ a b w, T (c a b) w ↔ (T a w ∧ T b w))
    (hk : ∀ a w, T (k a) w ↔ ∃ t, accAt a w t) (hf : ∀ a w t, accAt a w t → T a w)
    (hd : ∀ a b w t, accAt (c a b) w t → accAt a w t ∧ accAt b w t)
    (w : W) (know : ∀ a, T a w → ∃ v, R w v ∧ ∃ t, accAt a v t) (a : L) (ha : T a w) : ∃ t, accAt a w t :=
  (fitch_some_moment (Tm := Unit) n c k T (fun a w _ => ∃ t, accAt a w t) R hn hc
    (fun a w => (hk a w).trans ⟨fun h => ⟨(), h⟩, fun ⟨_, h⟩ => h⟩)
    (fun a w _ ⟨t, h⟩ => hf a w t h) (fun a b w _ ⟨t, h⟩ => ⟨⟨t, (hd a b w t h).1⟩, ⟨t, (hd a b w t h).2⟩⟩)
    w (fun a h => (know a h).elim fun v hv => ⟨v, hv.1, (), hv.2⟩) a ha).elim fun _ h => h
-- M4 the operator k (hk) is needed
theorem M4 : ∃ (T : Bool → Bool → Prop) (accAt : Bool → Bool → Nat → Prop) (R : Bool → Bool → Prop),
    (∀ a w, T (!a) w ↔ ¬ T a w) ∧ (∀ a b w, T (a && b) w ↔ (T a w ∧ T b w)) ∧
    (∀ a w t, accAt a w t → T a w) ∧ (∀ a b w t, accAt (a && b) w t → accAt a w t ∧ accAt b w t) ∧
    (∀ a w, T a w → ∃ v, R w v ∧ ∃ t, accAt a v t) ∧ T true true ∧ ¬ ∃ t, accAt true true t :=
  ⟨fun a _ => a = true, fun a w _ => a = true ∧ w = false, fun _ _ => True,
    fun a _ => by cases a <;> simp, fun a b _ => by cases a <;> cases b <;> simp, fun _ _ _ h => h.1,
    fun a b _ _ h => by cases a <;> cases b <;> simp_all, fun a _ h => ⟨false, trivial, 0, h, rfl⟩, rfl, by simp⟩
-- M5 hypotheses hold in a many-world model with contingent truths and no world accessible from itself
theorem M5 : ∃ (T : (Bool → Bool) → Bool × Bool → Prop) (accAt : (Bool → Bool) → Bool × Bool → Nat → Prop)
    (R : Bool × Bool → Bool × Bool → Prop),
    (∀ a w, T (fun x => !(a x)) w ↔ ¬ T a w) ∧ (∀ a b w, T (fun x => a x && b x) w ↔ (T a w ∧ T b w)) ∧
    (∀ a w, T a w ↔ ∃ t, accAt a w t) ∧ (∀ a w t, accAt a w t → T a w) ∧
    (∀ a b w t, accAt (fun x => a x && b x) w t → accAt a w t ∧ accAt b w t) ∧
    (∀ w a, T a w → ∃ v, R w v ∧ ∃ t, accAt a v t) ∧ (∀ w, ¬ R w w) ∧
    (∃ a w v, T a w ∧ ¬ T a v) ∧ ∃ a w, T a w ∧ ¬ accAt a w 0 :=
  ⟨fun a w => a w.1 = true, fun a w t => a w.1 = true ∧ 0 < t, fun w v => w.1 = v.1 ∧ w.2 ≠ v.2,
    fun a w => by cases h : a w.1 <;> simp [h], fun a b w => by simp, fun a w => ⟨fun h => ⟨1, h, Nat.one_pos⟩, fun ⟨_, h⟩ => h.1⟩,
    fun _ _ _ h => h.1, fun a b w t h => by simp at h; exact ⟨⟨h.1.1, h.2⟩, ⟨h.1.2, h.2⟩⟩,
    fun w a h => ⟨(w.1, !w.2), ⟨rfl, by cases w.2 <;> simp⟩, 1, h, Nat.one_pos⟩, fun w h => h.2 rfl,
    ⟨id, (true, true), (false, true), rfl, by simp⟩, ⟨fun _ => true, (true, true), rfl, by simp⟩⟩
-- M6 stronger conclusion "some single moment for all truths" is false
theorem M6 : ¬ ∀ (T : Sent → Unit → Prop) (accAt : Sent → Unit → Nat → Prop),
    (∀ a w, T (.not a) w ↔ ¬ T a w) → (∀ a b w, T (.and a b) w ↔ (T a w ∧ T b w)) →
    (∀ a w, T (.acc a) w ↔ ∃ t, accAt a w t) → (∀ a w t, accAt a w t → T a w) →
    (∀ a b w t, accAt (.and a b) w t → accAt a w t ∧ accAt b w t) →
    (∀ a, T a () → ∃ v : Unit, ∃ t, accAt a v t) → ∃ t, ∀ a, T a () → accAt a () t := by
  intro h
  obtain ⟨T, acc, R, h1, h2, h3, h4, h5, h6, h7, _⟩ := some_moment_model_never_complete
  obtain ⟨t, ht⟩ := h T acc h1 h2 h3 h4 h5 (fun a ha => (h6 () a ha).elim fun v hv => ⟨v, hv.2⟩)
  obtain ⟨a, ha, hn⟩ := h7 t
  exact hn (ht a ha)
-- M7 in any model of the has_model clauses 3 and with one world, clause 6 is implied by clause 3
theorem M7 (T : Bool → Unit → Prop) (accAt : Bool → Unit → Nat → Prop) (h3 : ∀ a w, T a w ↔ ∃ t, accAt a w t) :
    ∀ a, T a () → ∃ v, (fun _ _ => True : Unit → Unit → Prop) () v ∧ ∃ t, accAt a v t :=
  fun a h => ⟨(), trivial, (h3 a ()).mp h⟩
-- M8 pointwise form of some_moment_operator_is_truth: know is needed only at the world in question
theorem M8 {L W Tm : Type} (n : L → L) (c : L → L → L) (k : L → L) (T : L → W → Prop)
    (accAt : L → W → Tm → Prop) (R : W → W → Prop)
    (hn : ∀ a w, T (n a) w ↔ ¬ T a w) (hc : ∀ a b w, T (c a b) w ↔ (T a w ∧ T b w))
    (hk : ∀ a w, T (k a) w ↔ ∃ t, accAt a w t) (hf : ∀ a w t, accAt a w t → T a w)
    (hd : ∀ a b w t, accAt (c a b) w t → accAt a w t ∧ accAt b w t)
    (w : W) (know : ∀ a, T a w → ∃ v, R w v ∧ ∃ t, accAt a v t) (a : L) : T (k a) w ↔ T a w :=
  ⟨fun h => ((hk a w).mp h).elim fun t ht => hf a w t ht,
   fun h => (hk a w).mpr (fitch_some_moment n c k T accAt R hn hc hk hf hd w know a h)⟩
#print axioms fitch_some_moment
end Scandal.FitchSentential
```

## Second reader, against the revised files

### ObA.lean

```lean
import Obligation
open Scandal.Obligation
namespace PA
/-- hK cannot be deleted from rules_can_always_be_followed -/
theorem hK_needed : ∃ (K : Sent → Prop) (thesis : Sent) (prop : Nat → Sent), Consistent [thesis] ∧
    ¬ ∃ ans : Nat → Answer, ∀ n, Burley K (stage thesis prop ans n) (prop n) (ans n) := by
  obtain ⟨f, r, b, _, _, h1, h2, _, _⟩ := rome_and_the_bishop
  refine ⟨fun _ => True, r, fun _ => b, ?_, ?_⟩
  · obtain ⟨v, hv, _⟩ := valuation_of_not_follows _ _ h2
    exact ⟨v, hv⟩
  · intro ⟨ans, h⟩
    have k := (h 0).2.2 h2 h1
    have e := (k.1 trivial).symm.trans (k.2.1 trivial)
    cases e
/-- endless play is possible exactly for a consistent thesis -/
theorem endless_iff (K : Sent → Prop) (hK : ∀ a, ¬ (K a ∧ K (.not a))) (thesis : Sent) :
    Consistent [thesis] ↔ ∀ prop : Nat → Sent, ∃ ans : Nat → Answer,
      ∀ n, Burley K (stage thesis prop ans n) (prop n) (ans n) :=
  ⟨fun h p => rules_can_always_be_followed K hK thesis h p,
   fun h => (h (fun _ => thesis)).elim fun ans ha =>
     endless_rule_following_implies_consistency thesis _ ans
       (fun n => burley_respects_relevance K _ _ _ (ha n)) 0⟩
/-- one rule-abiding answer at n already gives consistency at n; earlier steps are idle -/
theorem local_version (Γ a r) (h : RespectsRelevance Γ a r) : Consistent Γ :=
  Classical.byContradiction fun hn => no_answer_on_inconsistent_commitments Γ a hn ⟨r, h⟩
/-- lost consistency never returns -/
theorem lost_forever (t p s) (n : Nat) : ∀ k, ¬ Consistent (stage t p s n) → ¬ Consistent (stage t p s (n+k))
  | 0, h => h
  | k+1, h => fun hc => lost_forever t p s n k h (by
      obtain ⟨v, hv⟩ := hc
      refine ⟨v, ?_⟩
      change Sat v (commit (stage t p s (n+k)) (p (n+k)) (s (n+k))) at hv
      cases hs : s (n+k) <;> rw [hs] at hv
      · exact ((sat_cons _ _ _).mp hv).2
      · exact ((sat_cons _ _ _).mp hv).2
      · exact hv)
/-- in `play`, one doubt freezes the game: the opponent repeats the same sentence for ever -/
theorem doubt_freezes (K opp t) (n : Nat)
    (h : burleyAnswer K (play K opp t n) (opp (play K opp t n)) = .doubt) :
    ∀ k, play K opp t (n+k) = play K opp t n
  | 0 => rfl
  | k+1 => by
    have ih := doubt_freezes K opp t n h k
    show commit (play K opp t (n+k)) (opp (play K opp t (n+k))) (burleyAnswer K (play K opp t (n+k)) (opp (play K opp t (n+k)))) = _
    rw [ih, h]; rfl
/-- repaired: the opponent sees the whole history, doubts and all -/
noncomputable def hist (K : Sent → Prop) (opp : List (Sent × Answer) → Sent) (t : Sent) :
    Nat → List (Sent × Answer) × List Sent
  | 0 => ([], [t])
  | n+1 => let s := hist K opp t n
    let r := burleyAnswer K s.2 (opp s.1)
    ((opp s.1, r) :: s.1, commit s.2 (opp s.1) r)
theorem any_history_opponent (K) (hK : ∀ a, ¬ (K a ∧ K (.not a))) (t) (h0 : Consistent [t]) (opp) :
    ∀ n, Consistent (hist K opp t n).2 ∧
      Burley K (hist K opp t n).2 (opp (hist K opp t n).1) (burleyAnswer K (hist K opp t n).2 (opp (hist K opp t n).1))
  | 0 => ⟨h0, burleyAnswer_follows_rules K _ _ h0 (hK _)⟩
  | n+1 => by
    have ih := any_history_opponent K hK t h0 opp n
    have hc : Consistent (hist K opp t (n+1)).2 :=
      step_keeps_consistency _ _ _ ih.1 (burley_respects_relevance K _ _ _ ih.2)
    exact ⟨hc, burleyAnswer_follows_rules K _ _ hc (hK _)⟩
/-- consistent_thesis_survives: truth of what is known is more than is needed; part 2 needs nothing about K -/
theorem survives_stronger (K : Sent → Prop) (thesis : Sent) (h0 : Consistent [thesis]) :
    ((∀ a, ¬ (K a ∧ K (.not a))) → ∀ prop : Nat → Sent, ∃ ans : Nat → Answer,
      ∀ n, Burley K (stage thesis prop ans n) (prop n) (ans n)) ∧
    (∀ (prop : Nat → Sent) (ans : Nat → Answer) (n : Nat),
      (∀ m, m < n → RespectsRelevance (stage thesis prop ans m) (prop m) (ans m)) →
      Consistent (stage thesis prop ans n) ∧ thesis ∈ stage thesis prop ans n) :=
  ⟨fun hK p => rules_can_always_be_followed K hK thesis h0 p,
   fun p s n h => ⟨relevance_never_grants_contradiction thesis p s h0 n h, thesis_stays _ _ _ n⟩⟩
/-- K is read letter by letter: b is known, yet the rules demand doubt about not-b -/
theorem known_yet_doubt : ∃ (fact : Nat → Bool) (K : Sent → Prop) (thesis b : Sent),
    (∀ a, K a → eval fact a = true) ∧ K b ∧ Consistent [thesis] ∧
    ∀ r, Burley K [thesis] (.not b) r → r = .doubt := by
  have s1 : ∀ v : Nat → Bool, v 0 = true → Sat v [Sent.atom 0] := fun v h a ha => by
    cases List.mem_cons.mp ha with
    | inl e => rw [e]; exact h
    | inr m => cases m
  refine ⟨fun _ => true, fun a => a = .atom 1, .atom 0, .atom 1, fun a e => by rw [e]; rfl, rfl,
    ⟨fun _ => true, s1 _ rfl⟩, fun r h => ?_⟩
  refine (h.2.2 (fun f => ?_) (fun f => ?_)).2.2 (fun e => by cases e) (fun e => by cases e)
  · have := f (fun _ => true) (s1 _ rfl); exact absurd this (by decide)
  · have := f (fun n => Nat.beq n 0) (s1 _ rfl); exact absurd this (by decide)
/-- with a TRUE thesis and factive K every commitment is true, so question order cannot yield opposed commitments -/
theorem true_thesis_all_true (fact) (K : Sent → Prop) (hK : ∀ a, K a → eval fact a = true) (t : Sent)
    (ht : eval fact t = true) (p s) (n : Nat) :
    (∀ m, m < n → Burley K (stage t p s m) (p m) (s m)) → Sat fact (stage t p s n) := by
  induction n with
  | zero => intro _ a ha; cases List.mem_cons.mp ha with
    | inl e => rw [e]; exact ht
    | inr m => cases m
  | succ n ih =>
    intro h
    have ih := ih fun m hm => h m (Nat.lt_succ_of_lt hm)
    have b := h n (Nat.lt_succ_self n)
    show Sat fact (commit (stage t p s n) (p n) (s n))
    cases hs : s n <;> rw [hs] at b
    · refine (sat_cons _ _ _).mpr ⟨?_, ih⟩
      by_cases h1 : Follows (stage t p s n) (p n)
      · exact h1 _ ih
      · have h2 : ¬ Follows (stage t p s n) (.not (p n)) := fun f => by cases b.2.1 f
        by_cases k1 : K (p n)
        · exact hK _ k1
        · by_cases k2 : K (.not (p n))
          · cases (b.2.2 h1 h2).2.1 k2
          · cases (b.2.2 h1 h2).2.2 k1 k2
    · refine (sat_cons _ _ _).mpr ⟨?_, ih⟩
      by_cases h2 : Follows (stage t p s n) (.not (p n))
      · exact h2 _ ih
      · have h1 : ¬ Follows (stage t p s n) (p n) := fun f => by cases b.1 f
        by_cases k2 : K (.not (p n))
        · exact hK _ k2
        · by_cases k1 : K (p n)
          · cases (b.2.2 h1 h2).1 k1
          · cases (b.2.2 h1 h2).2.2 k1 k2
    · exact ih
/-- so the hypotheses of order_of_questions_matters force a false thesis if K is true -/
theorem order_needs_false_thesis (fact) (K : Sent → Prop) (hK : ∀ a, K a → eval fact a = true) (P Q)
    (h1 : K (.or (.not P) Q)) (h2 : K (.not Q)) : eval fact P = false := by
  have a := hK _ h1; have b := hK _ h2
  simp [eval] at a b; rw [b] at a; simpa using a
/-- the two end positions of that theorem are each consistent, and jointly contradictory -/
theorem ends (P Q : Sent) (hcompat : ¬ Follows [P] (.not Q)) (hnf : ¬ Follows [P] Q) :
    Consistent [Q, .or (.not P) Q, P] ∧ Consistent [.not (.or (.not P) Q), .not Q, P] := by
  obtain ⟨v, hv, h⟩ := valuation_of_not_follows _ _ hcompat
  obtain ⟨w, hw, h'⟩ := valuation_of_not_follows _ _ hnf
  have hP := hv P (by simp); have hP' := hw P (by simp)
  simp [eval] at h
  constructor
  · exact ⟨v, by intro a ha; simp at ha; rcases ha with e|e|e <;> subst e <;> simp [eval, *]⟩
  · exact ⟨w, by intro a ha; simp at ha; rcases ha with e|e|e <;> subst e <;> simp [eval, *]⟩
/-- hcompat, hnf, hK1, hK2 are jointly satisfiable with a factive K -/
theorem order_hyps_sat : ∃ (fact : Nat → Bool) (K : Sent → Prop) (P Q : Sent), (∀ a, K a → eval fact a = true) ∧
   ¬ Follows [P] (.not Q) ∧ ¬ Follows [P] Q ∧ K (.or (.not P) Q) ∧ K (.not Q) := by
  obtain ⟨f, r, b, _, _, h1, h2, h3, h4⟩ := rome_and_the_bishop
  exact ⟨f, fun a => eval f a = true, r, b, fun _ h => h, h1, h2, h3, h4⟩
/-- the main step theorem is EQUIVALENT to the second condition plus a weakened first -/
theorem step_iff {S : Type} (neg : S → S) (Con : List S → Prop) (Fol : List S → S → Prop) :
    (∀ Γ a r, Con Γ → ((Fol Γ a → r = .concede) ∧ (Fol Γ (neg a) → r = .deny)) → Con (commitIn neg Γ a r)) ↔
    ((∀ Γ a, Con Γ → Fol Γ a → ¬ Fol Γ (neg a) → Con (a :: Γ)) ∧
     (∀ Γ a, Con Γ → Fol Γ (neg a) → ¬ Fol Γ a → Con (neg a :: Γ)) ∧
     (∀ Γ a, Con Γ → ¬ Fol Γ a → ¬ Fol Γ (neg a) → Con (a :: Γ) ∧ Con (neg a :: Γ))) := by
  constructor
  · intro h
    exact ⟨fun Γ a c f nf => h Γ a .concede c ⟨fun _ => rfl, fun x => absurd x nf⟩,
      fun Γ a c f nf => h Γ a .deny c ⟨fun x => absurd x nf, fun _ => rfl⟩,
      fun Γ a c x y => ⟨h Γ a .concede c ⟨fun _ => rfl, fun f => absurd f y⟩,
        h Γ a .deny c ⟨fun f => absurd f x, fun _ => rfl⟩⟩⟩
  · intro ⟨h1, h2, h3⟩ Γ a r c hr
    cases r with
    | concede =>
      have n : ¬ Fol Γ (neg a) := fun f => by cases hr.2 f
      by_cases f : Fol Γ a
      · exact h1 Γ a c f n
      · exact (h3 Γ a c f n).1
    | deny =>
      have n : ¬ Fol Γ a := fun f => by cases hr.1 f
      by_cases f : Fol Γ (neg a)
      · exact h2 Γ a c f n
      · exact (h3 Γ a c n f).2
    | doubt => exact c
/-! Three values on SENTENCES, not on bare values -/
def ev3 (v : Nat → Fin 3) : Sent → Fin 3
  | .atom n => v n
  | .not a => neg3 (ev3 v a)
  | .and a b => if ev3 v a ≤ ev3 v b then ev3 v a else ev3 v b
  | .or a b => if ev3 v a ≤ ev3 v b then ev3 v b else ev3 v a
def C3 (Γ : List Sent) : Prop := ∃ v, meet3 (Γ.map (ev3 v)) ≠ 0
def F3 (Γ : List Sent) (a : Sent) : Prop := ∀ v, meet3 (Γ.map (ev3 v)) ≤ ev3 v a
theorem sentences_three_valued :
    let T := Sent.not (.not (.atom 0))
    C3 [T] ∧ ¬ F3 [T] (.atom 0) ∧ ¬ F3 [T] (.not (.atom 0)) ∧ ¬ C3 [.not (.atom 0), T] := by
  refine ⟨⟨fun _ => 2, by decide⟩, fun h => absurd (h (fun _ => 1)) (by decide),
    fun h => absurd (h (fun _ => 2)) (by decide), fun ⟨v, h⟩ => h ?_⟩
  simp only [List.map, ev3]
  generalize v 0 = x; revert x; decide
#print axioms hK_needed
#print axioms endless_iff
#print axioms lost_forever
#print axioms doubt_freezes
#print axioms any_history_opponent
#print axioms survives_stronger
#print axioms known_yet_doubt
#print axioms true_thesis_all_true
#print axioms order_needs_false_thesis
#print axioms ends
#print axioms step_iff
#print axioms sentences_three_valued
end PA
```

### OrA.lean

```lean
import Order
open Scandal.Order
namespace PO
def lk (p : Prop) : Bool → Bool → Prop := fun a b => (a = true ∧ b = false) ∨ (a = false ∧ b = true ∧ p)
theorem lk_p {p a b} (h : Dep (lk p) a b) : a = false → b = true → p := by
  induction h with
  | one h => intro x y; rcases h with h | h
             · rw [x] at h; cases h.1
             · exact h.2.2
  | more _ h _ => intro x y; rcases h with h | h
                  · rw [y] at h; cases h.2
                  · exact h.2.2
theorem lk_held (p) : HeldTogether (lk p) := by
  intro a b; cases a <;> cases b
  · exact .here _
  · exact .step (.here _) (Or.inr (Or.inl ⟨rfl, rfl⟩))
  · exact .step (.here _) (Or.inl (Or.inl ⟨rfl, rfl⟩))
  · exact .here _
theorem lk_noorder (p) (h : ¬¬p) : NoOrder (lk p) := by
  intro a b hb
  apply h; intro hp
  apply hb.2
  have ne : a ≠ b := fun e => by rw [e] at hb; exact hb.2 hb.1
  cases a <;> cases b
  · exact absurd rfl ne
  · exact .one (Or.inr ⟨rfl, rfl, hp⟩)
  · exact .one (Or.inl ⟨rfl, rfl⟩)
  · exact absurd rfl ne
/-- the hard direction implies double negation elimination -/
theorem main_needs_classical
    (H : ∀ (link : Bool → Bool → Prop), HeldTogether link → NoOrder link → AllDepend link) :
    ∀ p : Prop, ¬¬p → p := fun p h =>
  lk_p (H (lk p) (lk_held p) (lk_noorder p h) false true (by decide)) rfl rfl
/-- so does the forward half of order_can_be_withheld_iff_reasons_are_returned -/
theorem withheld_needs_classical
    (H : ∀ R : Reasons, (∃ before, OneWayReasonOrders R before ∧ NothingOrdered R before) →
      ∀ g x y, R.reason g x y → R.reason g y x) : ∀ p : Prop, ¬¬p → p := by
  intro p h
  have := H ⟨Bool, Unit, fun _ _ => True, fun _ x y => lk p x y⟩
    ⟨fun _ _ _ => False, fun _ x y r nr => h fun hp => nr (by
      rcases r with r | r
      · exact Or.inr ⟨r.2, r.1, hp⟩
      · exact Or.inl ⟨r.2.1, r.1⟩), fun _ _ _ h => h⟩ () true false (Or.inl ⟨rfl, rfl⟩)
  rcases this with h | h
  · cases h.1
  · exact h.2.2
/-- one claim (or none): held together, no order, all depend, whatever the links are -/
theorem one_claim (link : Unit → Unit → Prop) : HeldTogether link ∧ NoOrder link ∧ AllDepend link :=
  ⟨fun _ _ => .here _, fun _ _ h => h.2 h.1, fun _ _ h => absurd rfl h⟩
/-- held together + two claims gives the "some link" hypothesis -/
theorem joined_link {C} {link : C → C → Prop} {a b} (h : Joined link a b) : a ≠ b → ∃ x y, link x y := by
  induction h with
  | here => intro h; exact absurd rfl h
  | step _ h _ => intro _; exact h.elim (fun h => ⟨_, _, h⟩) (fun h => ⟨_, _, h⟩)
/-- the two "before"s in the file differ: links have NO order in the first sense, though every
link is a reason, reasons are one-way and circle-free, and arguments do order -/
theorem links_unordered_reasons_kept : ∃ R : Reasons, HeldTogether R.link ∧ NoOrder R.link ∧ (∃ x y, R.link x y) ∧
    LinksAreReasons R ∧ Asymmetric R ∧ NoCircle R := by
  let R : Reasons := ⟨Bool, Bool, fun x y => x ≠ y, fun g x y => x = g ∧ y ≠ g⟩
  have ad : AllDepend R.link := fun _ _ h => .one h
  have dst : ∀ g x y, Dep (restsOn R g) x y → x ≠ g ∧ y = g := fun g x y h => by
    induction h with
    | one h => exact ⟨h.2, h.1⟩
    | more _ h ih => exact ⟨ih.1, h.1⟩
  have nc : NoCircle R := fun g x h => (dst g x x h).1 (dst g x x h).2
  exact ⟨R, all_depend_gives_held_together _ ad, all_depend_gives_no_order _ ad,
    ⟨true, false, by show true ≠ false; decide⟩, fun x _ h => ⟨x, Or.inl ⟨rfl, fun e => h e.symm⟩⟩,
    no_circle_gives_asymmetry R nc, nc⟩
/-- `before` unread: any relation at all, even one that is no order (here everything before everything) -/
theorem before_need_not_be_order (R : Reasons) : OneWayReasonOrders R (fun _ _ _ => True) := fun _ _ _ _ _ => trivial
/-- with order defined from the reasons: premise 3 + asymmetry = no circle -/
theorem nocircle_iff (R : Reasons) : NoCircle R ↔ (Asymmetric R ∧ OneWayReasonOrders R (OrderedIn R)) := by
  constructor
  · exact fun h => ⟨no_circle_gives_asymmetry R h, fun g x y r _ => reason_orders_without_circles R h g x y r⟩
  · intro ⟨ha, h3⟩ g x hd
    have key : ∀ x y, Dep (restsOn R g) x y → x = y → False := by
      intro x y h
      cases h with
      | one h => intro e; subst e; exact ha g _ _ h h
      | more h1 h2 => intro e; subst e; exact (h3 g _ _ h2 (ha _ _ _ h2)).2 h1
    exact key x x hd rfl
/-- order defined from reasons: nothing is ordered iff every reason lies on a circle -/
theorem nothing_ordered_iff (R : Reasons) : NothingOrdered R (OrderedIn R) ↔
    ∀ g x y, R.reason g x y → Dep (restsOn R g) x y := by
  constructor
  · exact fun h g x y r => Classical.byContradiction fun hn => h g x y ⟨.one r, hn⟩
  · intro h g x y hb
    have rev : ∀ a b, Dep (restsOn R g) a b → Dep (restsOn R g) b a := by
      intro a b d; induction d with
      | one d => exact h g _ _ d
      | more _ d ih => exact dep_trans (h g _ _ d) ih
    exact hb.2 (rev _ _ hb.1)
#print axioms main_needs_classical
#print axioms withheld_needs_classical
#print axioms one_claim
#print axioms joined_link
#print axioms links_unordered_reasons_kept
#print axioms nocircle_iff
#print axioms nothing_ordered_iff
end PO
```

### SmA.lean

```lean
import SomeMoment
open Scandal.FitchSentential
namespace PS
/-- direct five-line proof with only TWO instances of the premises; no classical logic -/
theorem direct {L W Tm : Type} (n : L → L) (c : L → L → L) (k : L → L) (T : L → W → Prop)
    (accAt : L → W → Tm → Prop) (R : W → W → Prop) (a : L) (w : W)
    (hn : ∀ v, T (n (k a)) v ↔ ¬ T (k a) v)
    (hc : T a w → T (n (k a)) w → T (c a (n (k a))) w)
    (hk : ∀ v, T (k a) v ↔ ∃ t, accAt a v t)
    (hf : ∀ v t, R w v → accAt (n (k a)) v t → T (n (k a)) v)
    (hd : ∀ v t, R w v → accAt (c a (n (k a))) v t → (∃ t', accAt a v t') ∧ ∃ t', accAt (n (k a)) v t')
    (know : T (c a (n (k a))) w → ∃ v, R w v ∧ ∃ t, accAt (c a (n (k a))) v t) :
    ¬ (T a w ∧ ¬ ∃ t, accAt a w t) := by
  intro ⟨h1, h2⟩
  obtain ⟨v, hv, t, ht⟩ := know (hc h1 ((hn w).mpr fun h => h2 ((hk w).mp h)))
  obtain ⟨ha, t', hb⟩ := hd v t hv ht
  exact (hn v).mp (hf v t' hv hb) ((hk v).mpr ha)
/-- in the model of some_moment_operator_needed no such k can exist, by the theorem -/
theorem no_k (T : Bool → Bool → Prop) (accAt : Bool → Bool → Nat → Prop) (R : Bool → Bool → Prop)
    (hn : ∀ a w, T (!a) w ↔ ¬ T a w) (hc : ∀ a b w, T (a && b) w ↔ (T a w ∧ T b w))
    (hf : ∀ a w t, accAt a w t → T a w)
    (hd : ∀ a b w t, accAt (a && b) w t → accAt a w t ∧ accAt b w t)
    (kn : ∀ a w, T a w → ∃ v, R w v ∧ ∃ t, accAt a v t) (h1 : T true true) (h2 : ¬ ∃ t, accAt true true t) :
    ¬ ∃ k : Bool → Bool, ∀ a w, T (k a) w ↔ ∃ t, accAt a w t := fun ⟨k, hk⟩ =>
  h2 (fitch_some_moment _ _ k T accAt R hn hc hk hf hd true (fun a => kn a true) true h1)
/-! one model with all the features: many worlds, every accessible world differs in truths, never complete -/
def tr (w : List Nat) : Sent → Prop
  | .atom n => ¬ n ∈ w
  | .not a => ¬ tr w a
  | .and a b => tr w a ∧ tr w b
  | .acc a => tr w a
theorem agree (N : Nat) (w) : ∀ a, firstMoment a < N → (tr (N :: w) a ↔ tr w a)
  | .atom n, h => by
    have : n ≠ N := Nat.ne_of_lt h
    simp [tr, this]
  | .not a, h => not_congr (agree N w a h)
  | .and a b, h => by
    have h1 := Nat.lt_of_le_of_lt (Nat.le_max_left (firstMoment a) (firstMoment b)) h
    have h2 := Nat.lt_of_le_of_lt (Nat.le_max_right (firstMoment a) (firstMoment b)) h
    exact and_congr (agree N w a h1) (agree N w b h2)
  | .acc a, h => agree N w a h
theorem fresh : ∀ w : List Nat, ∃ B, ∀ N, B < N → N ∉ w
  | [] => ⟨0, fun _ _ h => by cases h⟩
  | x :: w => by
    obtain ⟨B, h⟩ := fresh w
    refine ⟨Nat.max x B, fun N hN hm => ?_⟩
    rcases List.mem_cons.mp hm with e | m
    · exact absurd (Nat.lt_of_le_of_lt (Nat.le_max_left x B) hN) (by rw [e]; exact Nat.lt_irrefl _)
    · exact h N (Nat.lt_of_le_of_lt (Nat.le_max_right x B) hN) m
theorem joint_model : ∃ (T : Sent → List Nat → Prop) (accAt : Sent → List Nat → Nat → Prop)
      (R : List Nat → List Nat → Prop),
      (∀ a w, T (.not a) w ↔ ¬ T a w) ∧ (∀ a b w, T (.and a b) w ↔ (T a w ∧ T b w)) ∧
      (∀ a w, T (.acc a) w ↔ ∃ t, accAt a w t) ∧ (∀ a w t, accAt a w t → T a w) ∧
      (∀ a b w t, accAt (.and a b) w t → accAt a w t ∧ accAt b w t) ∧
      (∀ w a, T a w → ∃ v, R w v ∧ ∃ t, accAt a v t) ∧
      (∀ w v, R w v → ∃ a, T a w ∧ ¬ T a v) ∧
      (∀ w t, ∃ a, T a w ∧ ¬ accAt a w t) ∧
      (∀ a w t t', accAt a w t → t ≤ t' → accAt a w t') := by
  refine ⟨fun a w => tr w a, fun a w t => tr w a ∧ firstMoment a ≤ t, fun w v => ∃ N, N ∉ w ∧ v = N :: w,
    fun _ _ => Iff.rfl, fun _ _ _ => Iff.rfl, fun a w => ⟨fun h => ⟨_, h, Nat.le_refl _⟩, fun ⟨_, h⟩ => h.1⟩,
    fun _ _ _ h => h.1, fun _ _ _ _ h => ⟨⟨h.1.1, Nat.le_trans (Nat.le_max_left _ _) h.2⟩,
      ⟨h.1.2, Nat.le_trans (Nat.le_max_right _ _) h.2⟩⟩, ?_, ?_, ?_,
    fun _ _ _ _ h l => ⟨h.1, Nat.le_trans h.2 l⟩⟩
  · intro w a h
    obtain ⟨B, hB⟩ := fresh w
    let N := Nat.max B (firstMoment a) + 1
    refine ⟨N :: w, ⟨N, hB N (Nat.lt_succ_of_le (Nat.le_max_left _ _)), rfl⟩, firstMoment a, ?_, Nat.le_refl _⟩
    exact (agree N w a (Nat.lt_succ_of_le (Nat.le_max_right _ _))).mpr h
  · intro w v ⟨N, h, e⟩
    exact ⟨.atom N, h, fun h' => h' (by rw [e]; exact List.mem_cons.mpr (Or.inl rfl))⟩
  · intro w t
    by_cases h : t+1 ∈ w
    · exact ⟨.not (.atom (t+1)), fun h' => h' h, fun h' => Nat.not_succ_le_self t h'.2⟩
    · exact ⟨.atom (t+1), h, fun h' => Nat.not_succ_le_self t h'.2⟩
/-- factivity (hf) cannot be deleted -/
theorem hf_needed : ∃ (T : (Bool → Bool) → Bool → Prop) (k : (Bool → Bool) → Bool → Bool)
    (accAt : (Bool → Bool) → Bool → Nat → Prop) (R : Bool → Bool → Prop),
    (∀ a w, T (fun x => !(a x)) w ↔ ¬ T a w) ∧ (∀ a b w, T (fun x => a x && b x) w ↔ (T a w ∧ T b w)) ∧
    (∀ a w, T (k a) w ↔ ∃ t, accAt a w t) ∧
    (∀ a b w t, accAt (fun x => a x && b x) w t → accAt a w t ∧ accAt b w t) ∧
    (∀ a w, T a w → ∃ v, R w v ∧ ∃ t, accAt a v t) ∧
    ∃ a w, T a w ∧ ¬ ∃ t, accAt a w t :=
  ⟨fun a w => a w = true, fun _ w => !w, fun _ w _ => w = false, fun _ _ => True,
   fun a w => not_true_iff (a w), fun a b w => and_true_iff (a w) (b w),
   fun _ w => ⟨fun h => ⟨0, by cases w <;> simp_all⟩, fun ⟨_, h⟩ => by simp [h]⟩,
   fun _ _ _ _ h => ⟨h, h⟩, fun _ _ _ => ⟨false, trivial, 0, rfl⟩,
   fun _ => true, true, rfl, fun ⟨_, h⟩ => by cases h⟩
/-- distribution (hd) cannot be deleted -/
theorem hd_needed : ∃ (T : (Bool → Bool) → Bool → Prop) (k : (Bool → Bool) → Bool → Bool)
    (accAt : (Bool → Bool) → Bool → Nat → Prop) (R : Bool → Bool → Prop),
    (∀ a w, T (fun x => !(a x)) w ↔ ¬ T a w) ∧ (∀ a b w, T (fun x => a x && b x) w ↔ (T a w ∧ T b w)) ∧
    (∀ a w, T (k a) w ↔ ∃ t, accAt a w t) ∧ (∀ a w t, accAt a w t → T a w) ∧
    (∀ a w, T a w → ∃ v, R w v ∧ ∃ t, accAt a v t) ∧
    ∃ a w, T a w ∧ ¬ ∃ t, accAt a w t :=
  ⟨fun a w => a w = true, fun a w => a w && (!w || !(a false)),
   fun a w _ => a w = true ∧ (w = true → a false = false), fun _ _ => True,
   fun a w => not_true_iff (a w), fun a b w => and_true_iff (a w) (b w),
   fun a w => ⟨fun h => ⟨0, by cases w <;> simp_all⟩, fun ⟨_, h⟩ => by cases w <;> simp_all⟩,
   fun _ _ _ h => h.1,
   fun (a : Bool → Bool) (w : Bool) (h : a w = true) => (by
     cases hf : a false with
     | true => exact ⟨false, trivial, 0, hf, fun e => by cases e⟩
     | false => cases w with
       | true => exact ⟨true, trivial, 0, h, fun _ => hf⟩
       | false => rw [hf] at h; cases h),
   fun _ => true, true, rfl, fun ⟨_, h⟩ => by have := h.2 rfl; cases this⟩
#print axioms hf_needed
#print axioms hd_needed
#print axioms direct
#print axioms no_k
#print axioms joint_model
end PS
```

### S2Ob.lean

```lean
import Obligation
open Scandal.Obligation
namespace S2
/-- header limit 5: exact condition under which an answer keeps a consistent list consistent -/
theorem exact_condition (Γ : List Sent) (a : Sent) (r : Answer) (hc : Consistent Γ) :
    Consistent (commit Γ a r) ↔ ¬ (r = .concede ∧ Follows Γ (.not a)) ∧ ¬ (r = .deny ∧ Follows Γ a) := by
  cases r with
  | concede =>
    constructor
    · intro ⟨v, hv⟩
      have h := (sat_cons v a Γ).mp hv
      refine ⟨fun ⟨_, f⟩ => ?_, fun ⟨e, _⟩ => (by cases e)⟩
      have : (!(eval v a)) = true := f v h.2
      rw [h.1] at this; cases this
    · exact fun h => addition_keeps_consistency Γ a fun f => h.1 ⟨rfl, f⟩
  | deny =>
    constructor
    · intro ⟨v, hv⟩
      have h := (sat_cons v (.not a) Γ).mp hv
      refine ⟨fun ⟨e, _⟩ => (by cases e), fun ⟨_, f⟩ => ?_⟩
      have h1 : (!(eval v a)) = true := h.1
      rw [f v h.2] at h1; cases h1
    · exact fun h => denial_keeps_consistency Γ a fun f => h.2 ⟨rfl, f⟩
  | doubt => exact ⟨fun _ => ⟨fun ⟨e, _⟩ => (by cases e), fun ⟨e, _⟩ => (by cases e)⟩, fun _ => hc⟩
/-- header limit 5: doubting everything never adds a commitment -/
theorem all_doubt (t p) : ∀ n, stage t p (fun _ => .doubt) n = [t]
  | 0 => rfl
  | n+1 => all_doubt t p n
/-- header limit 9: one assignment for a whole endless exercise -/
def good (Γ : Nat → List Sent) (f : Nat → Bool) (k : Nat) : Prop :=
  ∀ n, ∃ v, Sat v (Γ n) ∧ ∀ i, i < k → v i = f i
def upd (f : Nat → Bool) (k : Nat) (b : Bool) : Nat → Bool := fun i => if i = k then b else f i
open Classical in
noncomputable def app (Γ : Nat → List Sent) : Nat → (Nat → Bool)
  | 0 => fun _ => false
  | k+1 => if good Γ (upd (app Γ k) k true) (k+1) then upd (app Γ k) k true else upd (app Γ k) k false
def bd : Sent → Nat
  | .atom n => n+1
  | .not a => bd a
  | .and a b => Nat.max (bd a) (bd b)
  | .or a b => Nat.max (bd a) (bd b)
theorem ev_agree (v w : Nat → Bool) : ∀ a, (∀ i, i < bd a → v i = w i) → eval v a = eval w a
  | .atom n, h => h n (Nat.lt_succ_self n)
  | .not a, h => by simp only [eval]; rw [ev_agree v w a h]
  | .and a b, h => by
    simp only [eval]
    rw [ev_agree v w a fun i hi => h i (Nat.lt_of_lt_of_le hi (Nat.le_max_left _ _)),
      ev_agree v w b fun i hi => h i (Nat.lt_of_lt_of_le hi (Nat.le_max_right _ _))]
  | .or a b, h => by
    simp only [eval]
    rw [ev_agree v w a fun i hi => h i (Nat.lt_of_lt_of_le hi (Nat.le_max_left _ _)),
      ev_agree v w b fun i hi => h i (Nat.lt_of_lt_of_le hi (Nat.le_max_right _ _))]
theorem mono' (Γ : Nat → List Sent) (hm : ∀ n a, a ∈ Γ n → a ∈ Γ (n+1)) (n) : ∀ k a, a ∈ Γ n → a ∈ Γ (n+k)
  | 0, _, h => h
  | k+1, a, h => hm _ _ (mono' Γ hm n k a h)
theorem app_good (Γ : Nat → List Sent) (hm : ∀ n a, a ∈ Γ n → a ∈ Γ (n+1)) (hc : ∀ n, Consistent (Γ n)) :
    ∀ k, good Γ (app Γ k) k
  | 0 => fun n => (hc n).elim fun v hv => ⟨v, hv, fun _ h => absurd h (Nat.not_lt_zero _)⟩
  | k+1 => by
    have ih := app_good Γ hm hc k
    unfold app
    split
    · assumption
    · next hng =>
      intro n
      have ⟨n0, h0⟩ : ∃ n0, ¬ ∃ v, Sat v (Γ n0) ∧ ∀ i, i < k+1 → v i = upd (app Γ k) k true i :=
        Classical.byContradiction fun h => hng fun m => Classical.byContradiction fun h' => h ⟨m, h'⟩
      obtain ⟨v, hv, ha⟩ := ih (n0 + n)
      have s0 : Sat v (Γ n0) := fun a h => hv a (mono' Γ hm n0 n a h)
      have sn : Sat v (Γ n) := fun a h => hv a (by rw [Nat.add_comm]; exact mono' Γ hm n n0 a h)
      have low : ∀ b i, i < k+1 → i ≠ k → v i = upd (app Γ k) k b i := fun b i hi hne => by
        simp only [upd, if_neg hne]; exact ha i (Nat.lt_of_le_of_ne (Nat.le_of_lt_succ hi) hne)
      have hvk : v k = false := by
        cases h : v k with
        | false => rfl
        | true => exact absurd ⟨v, s0, fun i hi => by
            by_cases e : i = k
            · subst e; simp [upd, h]
            · exact low true i hi e⟩ h0
      exact ⟨v, sn, fun i hi => by
        by_cases e : i = k
        · subst e; simp [upd, hvk]
        · exact low false i hi e⟩
theorem app_stable (Γ) (i : Nat) : ∀ k, app Γ (i+1+k) i = app Γ (i+1) i
  | 0 => rfl
  | k+1 => by
    have ne : i ≠ i+1+k := by omega
    have : app Γ (i+1+k+1) i = app Γ (i+1+k) i := by
      rw [app]; split <;> simp [upd, ne]
    exact this.trans (app_stable Γ i k)
theorem chain_compact (Γ : Nat → List Sent) (hm : ∀ n a, a ∈ Γ n → a ∈ Γ (n+1)) (hc : ∀ n, Consistent (Γ n)) :
    ∃ v, ∀ n, Sat v (Γ n) := by
  refine ⟨fun i => app Γ (i+1) i, fun n a ha => ?_⟩
  obtain ⟨v, hv, h⟩ := app_good Γ hm hc (bd a) n
  rw [← hv a ha]
  refine (ev_agree _ _ a fun i hi => ?_).symm
  rw [h i hi]
  obtain ⟨k, e⟩ : ∃ k, bd a = i+1+k := ⟨bd a - (i+1), by omega⟩
  rw [e]; exact app_stable Γ i k
theorem endless_one_assignment (t p s) (h : ∀ n, RespectsRelevance (stage t p s n) (p n) (s n)) :
    ∃ v, ∀ n, Sat v (stage t p s n) :=
  chain_compact _ (fun n a ha => by
    show a ∈ commit (stage t p s n) (p n) (s n)
    cases s n with
    | concede => exact List.mem_cons.mpr (Or.inr ha)
    | deny => exact List.mem_cons.mpr (Or.inr ha)
    | doubt => exact ha) (endless_rule_following_implies_consistency t p s h)
/-- header limit 7: conditions A and B do not ensure an answer exists -/
theorem conditions_do_not_ensure_answers : ∃ (Con : List Bool → Prop) (Fol : List Bool → Bool → Prop),
    (∀ Γ a, Con Γ → Fol Γ a → Con (a :: Γ)) ∧
    (∀ Γ a, Con Γ → ¬ Fol Γ a → ¬ Fol Γ (!a) → Con (a :: Γ) ∧ Con ((!a) :: Γ)) ∧
    Con [true] ∧ ∀ a, ¬ ∃ r : Answer, (Fol [true] a → r = .concede) ∧ (Fol [true] (!a) → r = .deny) :=
  ⟨fun _ => True, fun _ _ => True, fun _ _ _ _ => trivial, fun _ _ _ _ _ => ⟨trivial, trivial⟩, trivial,
   fun _ ⟨_, h1, h2⟩ => by cases (h1 trivial).symm.trans (h2 trivial)⟩
/-- header limit 6: thesis-only relevance does not always fail -/
theorem thesis_only_can_succeed (K : Sent → Prop) (t : Sent) (h : Consistent [t]) :
    ∃ p s, (∀ n, Burley K [t] (p n) (s n)) ∧ ∀ n, Consistent (stage t p s n) := by
  have ft : Follows [t] t := fun v hv => hv t (List.mem_cons.mpr (Or.inl rfl))
  have b : Burley K [t] t .concede :=
    ⟨fun _ => rfl, fun f => absurd ⟨ft, f⟩ (not_both_follow _ _ h), fun n => absurd ft n⟩
  refine ⟨fun _ => t, fun _ => .concede, fun _ => b, fun n => ?_⟩
  obtain ⟨v, hv⟩ := h
  have hvt := ft v hv
  refine ⟨v, ?_⟩
  induction n with
  | zero => exact hv
  | succ n ih => exact (sat_cons _ _ _).mpr ⟨hvt, ih⟩
/-- docstring of consistent_has_no_contradictory_pair: the converse is false -/
theorem converse_false : ∃ Γ, (∀ a, ¬ (a ∈ Γ ∧ Sent.not a ∈ Γ)) ∧ ¬ Consistent Γ := by
  refine ⟨[.and (.atom 0) (.not (.atom 0))], fun a h => ?_, fun ⟨v, h⟩ => ?_⟩
  · have := h.2; simp at this
  · have := h _ (List.mem_cons.mpr (Or.inl rfl)); simp [eval] at this
/-- Contents item 3 needs K(not Q): without it Q asked first may have to be doubted -/
theorem other_order_not_denied : ∃ (K : Sent → Prop) (P Q : Sent), K (.or (.not P) Q) ∧ ¬ Follows [P] (.not Q) ∧
    ¬ ∃ r, Burley K [P] Q r ∧ r = .deny := by
  obtain ⟨_, r, b, _, _, h1, h2, _, _⟩ := rome_and_the_bishop
  refine ⟨fun a => a = .or (.not (.atom 0)) (.atom 1), .atom 0, .atom 1, rfl, ?_, ?_⟩
  · intro f
    have := f (fun _ => true) (fun a ha => by simp at ha; subst ha; rfl); cases this
  · intro ⟨x, hx, e⟩
    have n1 : ¬ Follows [Sent.atom 0] (.atom 1) := fun f => by
      have := f (fun n => Nat.beq n 0) (fun a ha => by simp at ha; subst ha; rfl); cases this
    have n2 : ¬ Follows [Sent.atom 0] (.not (.atom 1)) := fun f => by
      have := f (fun _ => true) (fun a ha => by simp at ha; subst ha; rfl); cases this
    have := (hx.2.2 n1 n2).2.2 (fun h => by cases h) (fun h => by cases h)
    rw [e] at this; cases this
#print axioms exact_condition
#print axioms endless_one_assignment
#print axioms conditions_do_not_ensure_answers
#print axioms thesis_only_can_succeed
#print axioms converse_false
#print axioms other_order_not_denied
end S2
#print axioms Scandal.Obligation.valuation_of_not_follows
#print axioms Scandal.Obligation.addition_keeps_consistency
#print axioms Scandal.Obligation.step_keeps_consistency
#print axioms Scandal.Obligation.burleyAnswer_follows_rules
#print axioms Scandal.Obligation.burleyStage_consistent
#print axioms Scandal.Obligation.not_both_follow
```

### S2Or.lean

```lean
import Order
open Scandal.Order
namespace S2
/-- docstring of reasons_cost_with_a_link says "An account with no links holds all three". False. -/
theorem no_links_not_enough : ∃ R : Reasons, (∀ x y, ¬ R.link x y) ∧
    ∀ before, OneWayReasonOrders R before → ¬ (LinksAreReasons R ∧ Asymmetric R ∧ NothingOrdered R before) :=
  ⟨⟨Bool, Unit, fun _ _ => False, fun _ x y => x = true ∧ y = false⟩, fun _ _ h => h,
   fun before h3 ⟨_, ha, hn⟩ => no_reason_is_given _ before h3 ha hn () true false ⟨rfl, rfl⟩⟩
theorem no_links_nor_reasons (R : Reasons) (hl : ∀ x y, ¬ R.link x y) (hr : ∀ g x y, ¬ R.reason g x y) :
    LinksAreReasons R ∧ Asymmetric R ∧ NothingOrdered R (fun _ _ _ => False) ∧ OneWayReasonOrders R (fun _ _ _ => False) :=
  ⟨fun x y h => absurd h (hl x y), fun g x y h => absurd h (hr g x y), fun _ _ _ h => h, fun g x y h => absurd h (hr g x y)⟩
/-- limit 5: an unending series without circles, and with no first claim -/
theorem endless_series : ∃ R : Reasons, NoCircle R ∧ LinksAreReasons R ∧ (∃ x y, R.link x y) ∧
    ∃ g, ∀ x, ∃ y, OrderedIn R g y x := by
  let R : Reasons := ⟨Nat, Unit, fun x y => x = y+1, fun _ x y => x = y+1⟩
  have up : ∀ g (x y : Nat), Dep (restsOn R g) x y → x < y := fun g x y h => by
    induction h with
    | one h => have : _ = _ := h; omega
    | more _ h ih => have : _ = _ := h; omega
  have nc : NoCircle R := fun g x h => Nat.lt_irrefl x (up g x x h)
  exact ⟨R, nc, fun _ _ h => ⟨(), Or.inl h⟩, ⟨(1:Nat), (0:Nat), rfl⟩, (), fun x => ⟨Nat.succ x, reason_orders_without_circles R nc () _ _ rfl⟩⟩
/-- limit 5: held together, some order, two claims neither ordered nor dependent -/
def fork : Three → Three → Prop := fun a b => a ≠ .first ∧ b = .first
theorem fork_ok : HeldTogether fork ∧ Before fork .first .second ∧ ¬ Dep fork .second .third ∧ ¬ Dep fork .third .second ∧
    ¬ Before fork .second .third ∧ ¬ Before fork .third .second := by
  have e : ∀ a b, Dep fork a b → a ≠ .first ∧ b = .first := fun a b h => by
    induction h with
    | one h => exact h
    | more _ h ih => exact ⟨ih.1, h.2⟩
  have n1 : ¬ Dep fork .second .third := fun h => by cases (e _ _ h).2
  have n2 : ¬ Dep fork .third .second := fun h => by cases (e _ _ h).2
  have s : fork .second .first := ⟨(fun h => by cases h), rfl⟩
  have t : fork .third .first := ⟨(fun h => by cases h), rfl⟩
  refine ⟨fun a b => ?_, ⟨.one s, fun h => (e _ _ h).1 rfl⟩, n1, n2, fun h => n2 h.1, fun h => n1 h.1⟩
  have toF : ∀ a, Joined fork a .first := fun a => by
    cases a
    · exact .here _
    · exact .step (.here _) (Or.inl s)
    · exact .step (.here _) (Or.inl t)
  cases b
  · exact toF a
  · exact .step (toF a) (Or.inr s)
  · exact .step (toF a) (Or.inr t)
#print axioms no_links_not_enough
#print axioms no_links_nor_reasons
#print axioms endless_series
#print axioms fork_ok
end S2
#print axioms Scandal.Order.link_leads_back
#print axioms Scandal.Order.joined_gives_mutual_dependence
#print axioms Scandal.Order.all_depend_gives_held_together
```

### S3.lean

```lean
import Obligation
import Order
namespace S3
open Scandal.Obligation
theorem s1 (v : Nat → Bool) (h : v 0 = true) : Sat v [Sent.atom 0] := fun a ha => by
  simp at ha; subst ha; exact h
/-- the listed third premise of c2 alone does not give the result for an arbitrary logic: condition A cannot be deleted -/
theorem condition_A_needed : ∃ (Con : List Bool → Prop) (Fol : List Bool → Bool → Prop),
    (∀ Γ a, Con Γ → ¬ Fol Γ a → ¬ Fol Γ (!a) → Con (a :: Γ) ∧ Con ((!a) :: Γ)) ∧ Con [true] ∧
    (Fol [true] true ∧ ¬ Fol [true] (!true)) ∧ ¬ Con (commitIn (fun b => !b) [true] true .concede) :=
  ⟨fun Γ => Γ = [true], fun _ a => a = true, fun _ a _ h1 h2 => by cases a <;> simp_all, rfl,
   ⟨rfl, by decide⟩, by simp [commitIn]⟩
/-- a respondent who knows nothing is never brought beyond consequences of the thesis,
so "any falsehood compatible with the positum" needs a hypothesis about knowledge -/
theorem ignorant_concedes_only_consequences (t : Sent) (p s) : ∀ n : Nat,
    (∀ m, m < n → Burley (fun _ => False) (stage t p s m) (p m) (s m)) →
    ∀ a, a ∈ stage t p s n → Follows [t] a := by
  intro n
  induction n with
  | zero => exact fun _ a ha v hv => hv a ha
  | succ n ih =>
    intro h a ha
    have ih := ih fun m hm => h m (Nat.lt_succ_of_lt hm)
    have b := h n (Nat.lt_succ_self n)
    have tr : ∀ x, Follows (stage t p s n) x → Follows [t] x := fun x f v hv => f v fun y hy => ih y hy v hv
    change a ∈ commit (stage t p s n) (p n) (s n) at ha
    by_cases f1 : Follows (stage t p s n) (p n)
    · rw [b.1 f1] at ha
      rcases List.mem_cons.mp ha with e | e
      · rw [e]; exact tr _ f1
      · exact ih a e
    · by_cases f2 : Follows (stage t p s n) (.not (p n))
      · rw [b.2.1 f2] at ha
        rcases List.mem_cons.mp ha with e | e
        · rw [e]; exact tr _ f2
        · exact ih a e
      · rw [(b.2.2 f1 f2).2.2 id id] at ha
        exact ih a ha
/-- with a respondent who knows exactly the truths, the moral holds as worded -/
theorem moral_for_knower (fact : Nat → Bool) (P Q : Sent) (hP : eval fact P = false)
    (hc : ¬ Follows [P] (.not Q)) (p s) (p0 : p 0 = .or (.not P) Q) (p1 : p 1 = Q)
    (h : ∀ m, m < 2 → Burley (fun a => eval fact a = true) (stage P p s m) (p m) (s m)) :
    Q ∈ stage P p s 2 := by
  have h0 := h 0 (by decide); have h1 := h 1 (by decide)
  rw [p0] at h0
  have a0 := known_disjunction_is_conceded _ P Q hc (by simp [eval, hP]) _ h0
  have st : stage P p s 1 = [.or (.not P) Q, P] := by
    show commit [P] (p 0) (s 0) = _
    rw [a0, p0]; rfl
  rw [st, p1] at h1
  have a1 := sentence_is_then_conceded _ P Q _ h1
  show Q ∈ commit (stage P p s 1) (p 1) (s 1)
  rw [a1, p1]; exact List.mem_cons.mpr (Or.inl rfl)
/-- NOT in the file: under thesis-only relevance one must concede two sentences and deny their conjunction -/
theorem swyneshed_price : ∃ (fact : Nat → Bool) (t a b : Sent), Consistent [t] ∧
    (∀ r, Burley (fun x => eval fact x = true) [t] a r → r = .concede) ∧
    (∀ r, Burley (fun x => eval fact x = true) [t] b r → r = .concede) ∧
    (∀ r, Burley (fun x => eval fact x = true) [t] (.and a b) r → r = .deny) := by
  refine ⟨fun _ => false, .atom 0, .atom 0, .or (.not (.atom 0)) (.atom 1), ⟨fun _ => true, s1 _ rfl⟩, ?_, ?_, ?_⟩
  · exact fun r h => h.1 fun v hv => hv _ (by simp)
  · exact fun r h => (h.2.2 (fun f => absurd (f (fun n => Nat.beq n 0) (s1 _ rfl)) (by decide))
      (fun f => absurd (f (fun _ => true) (s1 _ rfl)) (by decide))).1 rfl
  · exact fun r h => (h.2.2 (fun f => absurd (f (fun n => Nat.beq n 0) (s1 _ rfl)) (by decide))
      (fun f => absurd (f (fun _ => true) (s1 _ rfl)) (by decide))).2.1 rfl
open Scandal.Order in
/-- c10 as worded, without "there is a link", has an account that holds all three, for every reading of `before` given by part 1 -/
theorem c10_as_worded_fails : ∃ R : Reasons, LinksAreReasons R ∧ Asymmetric R ∧
    OneWayReasonOrders R (OrderedIn R) ∧ NothingOrdered R (OrderedIn R) := by
  refine ⟨⟨Bool, Unit, fun _ _ => False, fun _ _ _ => False⟩, fun _ _ h => h.elim, fun _ _ _ h => h.elim,
    fun _ _ _ h => h.elim, fun g x y h => ?_⟩
  cases h.1 with
  | one k => exact k
  | more _ k => exact k
#print axioms condition_A_needed
#print axioms ignorant_concedes_only_consequences
#print axioms moral_for_knower
#print axioms swyneshed_price
#print axioms c10_as_worded_fails
end S3
```
