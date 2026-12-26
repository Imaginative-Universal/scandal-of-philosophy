import Fitch

/-!
# Fitch's argument: neither premise about `K` can be dropped

Companion to `Fitch.lean`. Entry: `truth` (claim `truth-c1`).

Three models. Each of the first two keeps knowability for every proposition
and one of the two premises about `K`, lacks the other, and has a truth that
is not known. The third shows that factivity in the actual situation alone is
not enough.

What this shows and what it does not. Neither premise can be deleted
outright. It is not shown that either is the weakest premise that would do.
Fitch's argument uses factivity only to get that "p, and p is not known" is
never known, and a weaker premise with that consequence would serve. All
three models have two situations and take every situation to be possible from
every other.

The third model concerns factivity only. Its operator distributes in both
situations, so it shows nothing about where distribution has to hold. A
fourth audit, on December 26, 2026, proved that for the unrestricted class of
propositions distribution in the actual situation is enough, given
knowability and factivity in the situations where truths come to be known.
That proof is in the audit's record and is not a theorem of this file.
-/

namespace Scandal.FitchPremises

open Scandal.Fitch (Proposition Knowledge)

variable {W : Type}

/-- Factivity, stated for a bare operator. -/
def Factive (K : Proposition W → Proposition W) : Prop :=
  ∀ p w, K p w → p w

/-- Distribution, stated for a bare operator. -/
def Distrib (K : Proposition W → Proposition W) : Prop :=
  ∀ p q w, K (fun x => p x ∧ q x) w → K p w ∧ K q w

/-- Knowability for every proposition, stated for a bare operator. -/
def Knowable (R : W → W → Prop) (K : Proposition W → Proposition W) : Prop :=
  ∀ p w, p w → ∃ v, R w v ∧ K p v

/-- Every truth is known. -/
def AllKnown (K : Proposition W → Proposition W) : Prop :=
  ∀ p w, p w → K p w

/-- The operator of a `Knowledge` in `Fitch.lean` is factive and distributes,
and the two definitions of knowability agree when the class of propositions
is unrestricted. This ties the definitions here to those in `Fitch.lean`. -/
theorem agrees_with_fitch (R : W → W → Prop) (k : Knowledge W) :
    Factive k.K ∧ Distrib k.K ∧
    (Knowable R k.K ↔ Scandal.Fitch.Knowable R k (fun _ => True)) ∧
    (AllKnown k.K ↔ Scandal.Fitch.AllKnown k (fun _ => True)) :=
  ⟨k.factive, k.distrib,
   ⟨fun h p _ w hp => h p w hp, fun h p w hp => h p trivial w hp⟩,
   ⟨fun h p _ w hp => h p w hp, fun h p w hp => h p trivial w hp⟩⟩

/-- Factivity cannot be dropped. Two situations. In each one, a proposition
counts as known exactly when it is true in the other situation. The operator
distributes, never counts both a proposition and its negation as known, and
every truth is knowable, because it counts as known in the other situation.
It is not factive, and a truth is not known where it is true. -/
theorem factivity_needed :
    ∃ K : Proposition Bool → Proposition Bool,
      Distrib K ∧ Knowable (fun _ _ => True) K ∧ ¬ Factive K ∧ ¬ AllKnown K ∧
      (∀ p w, ¬ (K p w ∧ K (fun x => ¬ p x) w)) := by
  refine ⟨fun p w => p (!w), ?_, ?_, ?_, ?_, ?_⟩
  · intro p q w h
    exact h
  · intro p w hp
    refine ⟨!w, trivial, ?_⟩
    show p (!(!w))
    cases w <;> exact hp
  · intro h
    have hf : false = true := h (fun x => x = true) false rfl
    exact Bool.noConfusion hf
  · intro h
    have hk : (!true) = true := h (fun x => x = true) true rfl
    exact Bool.noConfusion hk
  · intro p w h
    exact h.2 h.1

/-- Distribution cannot be dropped. Two situations. In the situation `true`
every truth is known. In the situation `false` exactly one proposition is
known: the proposition true in that situation alone. The operator is factive
and every truth is knowable. It does not distribute, and a truth of the
situation `false` is not known there. The knower in that situation knows the
strongest truth about it and nothing that follows from that truth, which is
how distribution fails. -/
theorem distribution_needed :
    ∃ K : Proposition Bool → Proposition Bool,
      Factive K ∧ Knowable (fun _ _ => True) K ∧ ¬ Distrib K ∧ ¬ AllKnown K := by
  have hNotAll : ¬ AllKnown
      (fun (p : Proposition Bool) w => p w ∧ (w = true ∨ p = fun x => x = false)) := by
    intro h
    have hk := h (fun _ => True) false trivial
    cases hk.2 with
    | inl h1 => exact Bool.noConfusion h1
    | inr h2 =>
      have e : True = (true = false) := congrFun h2 true
      exact Bool.noConfusion (e ▸ trivial : true = false)
  refine ⟨fun p w => p w ∧ (w = true ∨ p = fun x => x = false), ?_, ?_, ?_, hNotAll⟩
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
      | true => exact propext ⟨fun h => absurd h ht, fun h => Bool.noConfusion h⟩
  · intro hDist
    have hConj : (fun x : Bool => True ∧ x = false) = (fun x => x = false) := by
      funext x
      exact propext ⟨fun h => h.2, fun h => ⟨trivial, h⟩⟩
    have hk := (hDist (fun _ => True) (fun x => x = false) false
      ⟨⟨trivial, rfl⟩, Or.inr hConj⟩).1
    cases hk.2 with
    | inl h1 => exact Bool.noConfusion h1
    | inr h2 =>
      have e : True = (true = false) := congrFun h2 true
      exact Bool.noConfusion (e ▸ trivial : true = false)

/-- Factivity in the actual situation alone is not enough. Two situations,
of which `false` is taken as actual. In the actual situation a proposition is
known exactly when it holds in both situations. In the other situation a
proposition counts as known whenever it holds in at least one situation. The
operator distributes in both situations and is factive in the actual one.
Every truth is knowable, because it counts as known in the other situation.
The proposition true in the actual situation alone is true there and not
known there.

So the premise that knowledge is factive has to cover the possible
situations in which a truth would come to be known. The theorem does not
show that factivity is needed in every situation.

In the other situation the subject counts as knowing a proposition and its
negation together, whenever each holds somewhere. With two situations that
cannot be avoided (`factivity_at_actual_suffices_on_bool` below). With
infinitely many situations it can
(`factivity_at_actual_not_enough_consistent` below). -/
theorem factivity_at_actual_not_enough :
    ∃ K : Proposition Bool → Proposition Bool,
      Distrib K ∧ Knowable (fun _ _ => True) K ∧
      (∀ p, K p false → p false) ∧
      ¬ (∀ p : Proposition Bool, p false → K p false) := by
  refine ⟨fun p w => (w = false ∧ ∀ v, p v) ∨ (w = true ∧ ∃ v, p v),
    ?_, ?_, ?_, ?_⟩
  · intro p q w h
    cases h with
    | inl h => exact ⟨Or.inl ⟨h.1, fun v => (h.2 v).1⟩, Or.inl ⟨h.1, fun v => (h.2 v).2⟩⟩
    | inr h =>
      let ⟨v, hv⟩ := h.2
      exact ⟨Or.inr ⟨h.1, v, hv.1⟩, Or.inr ⟨h.1, v, hv.2⟩⟩
  · intro p w hp
    exact ⟨true, trivial, Or.inr ⟨rfl, w, hp⟩⟩
  · intro p h
    cases h with
    | inl h => exact h.2 false
    | inr h => exact Bool.noConfusion h.1
  · intro hAll
    cases hAll (fun x => x = false) rfl with
    | inl h => exact Bool.noConfusion (h.2 true)
    | inr h => exact Bool.noConfusion h.1

/-! ## Three results from the first audit by another company's model

The statements are the auditor's. It cannot run Lean. Its proofs of the first
and the third compiled as written, and the proof of the second was written by
the session that keeps these files. -/

/-- A feature of the second model that cannot be avoided. In that model the
subject knows, in the situation `false`, the proposition true in that
situation alone, and does not know the proposition true everywhere. The first
half is forced: if knowledge is factive and every truth is knowable, then in
each situation the subject knows the proposition true in that situation
alone. So every model that keeps factivity and knowability and fails to know
some truth fails on a weaker truth while knowing the strongest one. -/
theorem factive_knowable_knows_singleton (R : W → W → Prop)
    (K : Proposition W → Proposition W) (hf : Factive K) (hk : Knowable R K) :
    ∀ w : W, K (fun x => x = w) w := by
  intro w
  obtain ⟨v, _, hkv⟩ := hk (fun x => x = w) w rfl
  have hvw : v = w := hf (fun x => x = w) v hkv
  subst hvw
  exact hkv

/-- With two situations, the third model needs its inconsistent subject. If
the subject never knows a proposition together with its negation, then
distribution, knowability, and factivity in the situation `false` give
knowledge of every truth in that situation. -/
theorem factivity_at_actual_suffices_on_bool
    (R : Bool → Bool → Prop) (K : Proposition Bool → Proposition Bool)
    (hd : Distrib K) (hk : Knowable R K)
    (hcons : ∀ p w, ¬ (K p w ∧ K (fun x => ¬ p x) w))
    (hfact0 : ∀ p, K p false → p false) :
    ∀ p : Proposition Bool, p false → K p false := by
  have hmono : ∀ p q : Proposition Bool, (∀ x, p x → q x) → ∀ w, K p w → K q w := by
    intro p q hpq w hkp
    have heq : p = (fun x => p x ∧ q x) :=
      funext (fun x => propext ⟨fun hp => ⟨hp, hpq x hp⟩, fun h => h.1⟩)
    rw [heq] at hkp
    exact (hd p q w hkp).2
  have hkt : K (fun x => x = true) true := by
    obtain ⟨v, _, hv⟩ := hk (fun x => x = true) true rfl
    cases v with
    | true => exact hv
    | false =>
      have h : false = true := hfact0 _ hv
      cases h
  have hkf : K (fun x => x = false) false := by
    obtain ⟨v, _, hv⟩ := hk (fun x => x = false) false rfl
    cases v with
    | false => exact hv
    | true =>
      have hnot : K (fun x => ¬ (x = true)) true :=
        hmono (fun x => x = false) (fun x => ¬ (x = true))
          (fun x hx hxt => by rw [hx] at hxt; cases hxt) true hv
      exact (hcons (fun x => x = true) true ⟨hkt, hnot⟩).elim
  intro p hp
  exact hmono (fun x => x = false) p (fun x hx => by rw [hx]; exact hp) false hkf

/-- Factivity in the actual situation alone is not enough, with a consistent
subject. The situations are the natural numbers and `0` is taken as actual.
In situation `0` a proposition is known exactly when it holds in every
situation. In situation `n + 1` a proposition counts as known exactly when it
holds in situation `n`. The operator distributes everywhere and is factive in
situation `0`. Every truth is knowable, because a truth of situation `n`
counts as known in situation `n + 1`. The subject never knows a proposition
together with its negation. The proposition true in situation `0` alone is
true there and not known there.

This is one model. In every situation after `0` the subject is wrong about
any proposition whose truth differs between that situation and the one
before, so nobody would call the operator knowledge there. What the theorem
shows is that the collapse needs factivity beyond the actual situation even
for a consistent subject. -/
theorem factivity_at_actual_not_enough_consistent :
    ∃ K : Proposition Nat → Proposition Nat,
      Distrib K ∧ Knowable (fun _ _ => True) K ∧
      (∀ p w, ¬ (K p w ∧ K (fun x => ¬ p x) w)) ∧
      (∀ p, K p 0 → p 0) ∧
      ¬ (∀ p : Proposition Nat, p 0 → K p 0) := by
  refine ⟨fun p w => match w with | 0 => ∀ v, p v | n + 1 => p n, ?_, ?_, ?_, ?_, ?_⟩
  · intro p q w; cases w with
    | zero => exact fun h => ⟨fun v => (h v).1, fun v => (h v).2⟩
    | succ n => exact id
  · intro p w hpw; exact ⟨w + 1, trivial, hpw⟩
  · intro p w ⟨h1, h2⟩; cases w with
    | zero => exact h2 0 (h1 0)
    | succ n => exact h2 h1
  · intro p h; exact h 0
  · intro h; exact Nat.noConfusion (h (fun x => x = 0) rfl 1)

end Scandal.FitchPremises

/-! ## Axiom report -/

open Scandal.FitchPremises in
#print axioms agrees_with_fitch
open Scandal.FitchPremises in
#print axioms factivity_needed
open Scandal.FitchPremises in
#print axioms distribution_needed
open Scandal.FitchPremises in
#print axioms factivity_at_actual_not_enough
open Scandal.FitchPremises in
#print axioms factive_knowable_knows_singleton
open Scandal.FitchPremises in
#print axioms factivity_at_actual_suffices_on_bool
open Scandal.FitchPremises in
#print axioms factivity_at_actual_not_enough_consistent
