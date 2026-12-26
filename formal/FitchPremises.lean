/-!
# Fitch's paradox: each premise about `K` is needed

Companion to `Fitch.lean`. Two small counter-models, machine-checked. Each
keeps knowability and one of the two premises about `K`, drops the other, and
shows that "every truth is known" then fails. So neither premise is idle.

Ladder level: counter-model.
-/

namespace Scandal.FitchPremises

abbrev Proposition (W : Type) := W → Prop

variable {W : Type}

def Factive (K : Proposition W → Proposition W) : Prop :=
  ∀ p w, K p w → p w

def Distrib (K : Proposition W → Proposition W) : Prop :=
  ∀ p q w, K (fun x => p x ∧ q x) w → K p w ∧ K q w

def Knowable (R : W → W → Prop) (K : Proposition W → Proposition W) : Prop :=
  ∀ p w, p w → ∃ v, R w v ∧ K p v

def AllKnown (K : Proposition W → Proposition W) : Prop :=
  ∀ p w, p w → K p w

/-- Without factivity the conclusion fails. Two situations; in one of them
everything counts as "known", in the other nothing does. -/
theorem factivity_needed :
    ∃ K : Proposition Bool → Proposition Bool,
      Distrib K ∧ Knowable (fun _ _ => True) K ∧ ¬ AllKnown K := by
  refine ⟨fun _ w => w = true, ?_, ?_, ?_⟩
  · intro p q w h
    exact ⟨h, h⟩
  · intro p w _
    exact ⟨true, trivial, rfl⟩
  · intro h
    exact absurd (h (fun _ => True) false trivial) (by decide)

/-- Without distribution the conclusion fails. Two situations; in the first,
only one particular truth is known; in the second, every truth is known. -/
theorem distribution_needed :
    ∃ K : Proposition Bool → Proposition Bool,
      Factive K ∧ Knowable (fun _ _ => True) K ∧ ¬ AllKnown K := by
  refine ⟨fun p w => p w ∧ (w = true ∨ p = fun x => x = false), ?_, ?_, ?_⟩
  · intro p w h
    exact h.1
  · intro p w hp
    cases Classical.em (p true) with
    | inl ht => exact ⟨true, trivial, ht, Or.inl rfl⟩
    | inr ht =>
      have hw : w = false := by
        cases w with
        | false => rfl
        | true => exact absurd hp ht
      have hpf : p false := hw ▸ hp
      refine ⟨false, trivial, hpf, Or.inr ?_⟩
      funext x
      cases x with
      | false => exact propext ⟨fun _ => rfl, fun _ => hpf⟩
      | true => exact propext ⟨fun h => absurd h ht, fun h => absurd h (by decide)⟩
  · intro h
    have hk := h (fun _ => True) false trivial
    cases hk.2 with
    | inl h1 => exact absurd h1 (by decide)
    | inr h2 =>
      have e : True = (true = false) := congrFun h2 true
      exact absurd (e ▸ trivial : true = false) (by decide)

#print axioms factivity_needed
#print axioms distribution_needed

end Scandal.FitchPremises
