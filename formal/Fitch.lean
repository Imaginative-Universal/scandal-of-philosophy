/-!
# Fitch's knowability paradox, machine-checked

A pilot for the Scandal of Philosophy method. Core Lean 4, no libraries.

Reading. `W` is a set of possible situations. A proposition is a set of
situations. `K p` is the proposition that `p` is known, or accepted by the
community: the reading is left open, because only two properties of `K` are
used. `R w v` says that situation `v` is possible relative to `w`. Nothing is
assumed about `R`.

Ladder level of this result: validity certificate. The trusted base is the
premises `factive`, `distrib` and `Knowable`, plus the reading above. Whether
any philosopher is committed to those premises is a separate audit, not
settled by this file.
-/

namespace Scandal.Fitch

/-- Propositions as sets of situations. -/
abbrev Proposition (W : Type) := W → Prop

/-- A knowledge operator with the two properties the argument needs. -/
structure Knowledge (W : Type) where
  K : Proposition W → Proposition W
  /-- Factivity: what is known is so. -/
  factive : ∀ (p : Proposition W) (w : W), K p w → p w
  /-- Distribution: to know a conjunction is to know each conjunct. -/
  distrib : ∀ (p q : Proposition W) (w : W),
    K (fun x => p x ∧ q x) w → K p w ∧ K q w

variable {W : Type}

/-- Knowability: every truth could be known. -/
def Knowable (R : W → W → Prop) (k : Knowledge W) : Prop :=
  ∀ (p : Proposition W) (w : W), p w → ∃ v, R w v ∧ k.K p v

/-- Every truth is known. -/
def AllKnown (k : Knowledge W) : Prop :=
  ∀ (p : Proposition W) (w : W), p w → k.K p w

/-- Core lemma: in no situation is it known that "p, and p is not known". -/
theorem no_known_unknown_truth (k : Knowledge W) (p : Proposition W) (v : W) :
    ¬ k.K (fun x => p x ∧ ¬ k.K p x) v := by
  intro h
  have ⟨hp, hnk⟩ := k.distrib p (fun x => ¬ k.K p x) v h
  exact k.factive (fun x => ¬ k.K p x) v hnk hp

/-- Constructive form: if every truth is knowable, no truth is unknown. -/
theorem fitch_constructive (R : W → W → Prop) (k : Knowledge W)
    (h : Knowable R k) : ∀ (p : Proposition W) (w : W), p w → ¬¬ k.K p w := by
  intro p w hp hnk
  have ⟨v, _, hv⟩ := h (fun x => p x ∧ ¬ k.K p x) w ⟨hp, hnk⟩
  exact no_known_unknown_truth k p v hv

/-- Classical form: if every truth is knowable, every truth is known. -/
theorem fitch (R : W → W → Prop) (k : Knowledge W)
    (h : Knowable R k) : AllKnown k := by
  intro p w hp
  exact Classical.byContradiction (fitch_constructive R k h p w hp)

/-- Collapse: under knowability, being true and being known coincide. -/
theorem collapse (R : W → W → Prop) (k : Knowledge W) (h : Knowable R k)
    (p : Proposition W) (w : W) : p w ↔ k.K p w :=
  ⟨fitch R k h p w, k.factive p w⟩

#print axioms no_known_unknown_truth
#print axioms fitch_constructive
#print axioms fitch
#print axioms collapse

end Scandal.Fitch
