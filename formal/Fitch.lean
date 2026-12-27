/-!
# Fitch's knowability argument

A pilot for the Scandal of Philosophy method. Core Lean 4, no libraries.
Entry: `truth` (claim `truth-c1`).

Reading. `W` is a set of possible situations. A proposition is a set of
situations. `K p` is the proposition that `p` is known, or accepted by the
community: the reading is left open, because only two properties of `K` are
used. `R w v` says that situation `v` is possible relative to `w`. Nothing is
assumed about `R`. `E` picks out the propositions to which the knowability
principle is applied.

What the file shows.

1. If knowability holds for a class `E` of propositions, and `E` contains,
   for each of its members `p`, the proposition "p, and p is not known", then
   no truth in `E` is unknown (`fitch_weak`), and with excluded middle every
   truth in `E` is known (`fitch`).
2. The requirement on `E` cannot simply be dropped. There is a model in which
   every proposition about the facts is knowable, knowledge is factive and
   distributes, and a truth about the facts is unknown
   (`restriction_blocks_fitch`). In that model "p, and p is not known" is not
   a proposition about the facts.
3. If `E` is every set of situations, the requirement on `E` holds trivially,
   so `fitch` applies. The conclusion then also follows by a shorter route
   that uses neither Fitch's conjunction nor excluded middle
   (`unrestricted_collapse`). So in this encoding, with knowability
   unrestricted, giving up excluded middle does not block the collapse.

Limits.

- `fitch_weak` uses no axioms and `fitch` uses excluded middle. That records
  how these two proofs go. It does not show that the stronger conclusion
  needs excluded middle for a restricted class `E`. Showing that would take a
  model of intuitionistic logic, which this file does not contain. For the
  unrestricted class it does not need excluded middle, by item 3. Whether an
  intuitionist is committed to knowability for arbitrary sets of situations
  is not settled here.
- The structure `Knowledge` requires factivity and distribution in every
  situation, and not only in the actual one. For factivity something of the
  kind is needed: `FitchPremises.lean` has a model in which the operator is
  factive in the actual situation and distributes everywhere, every truth is
  knowable, and an actual truth is unknown
  (`factivity_at_actual_not_enough`). For distribution no such model is
  given, and for the unrestricted class distribution in the actual situation
  is enough (shown in the fourth audit, not in these files).
- In the model for item 2, knowability is met because the late stage knows
  every truth in the class. No partial knower is modeled.
- Because a proposition is a set of situations, two propositions true in the
  same situations are one proposition. Distribution then makes `K` closed
  under entailment: if `p` entails `q`, then `p` is the same set as "p and q",
  so knowing `p` gives knowing `q`. Fitch's own argument assumes less.
- Whether any philosopher is committed to the premises is a separate check
  and is not settled here.

An earlier version of this file had no class `E`. A blind audit on
December 26, 2026 found the shorter route in item 3, and this version was
written in response.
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

/-- Knowability for the class `E`: every truth in `E` is known in some
possible situation. -/
def Knowable (R : W → W → Prop) (k : Knowledge W)
    (E : Proposition W → Prop) : Prop :=
  ∀ p, E p → ∀ w, p w → ∃ v, R w v ∧ k.K p v

/-- The class `E` contains Fitch's conjunction for each of its members: if
`p` is in `E`, so is "p, and p is not known". -/
def FitchClosed (k : Knowledge W) (E : Proposition W → Prop) : Prop :=
  ∀ p, E p → E (fun x => p x ∧ ¬ k.K p x)

/-- Every truth in `E` is known. -/
def AllKnown (k : Knowledge W) (E : Proposition W → Prop) : Prop :=
  ∀ p, E p → ∀ w, p w → k.K p w

/-- In no situation is it known that "p, and p is not known". This uses
factivity and distribution only. -/
theorem no_known_unknown_truth (k : Knowledge W) (p : Proposition W) (v : W) :
    ¬ k.K (fun x => p x ∧ ¬ k.K p x) v := by
  intro h
  have ⟨hp, hnk⟩ := k.distrib p (fun x => ¬ k.K p x) v h
  exact k.factive (fun x => ¬ k.K p x) v hnk hp

/-- Fitch's argument without excluded middle: no truth in `E` is unknown. -/
theorem fitch_weak (R : W → W → Prop) (k : Knowledge W)
    (E : Proposition W → Prop) (hClosed : FitchClosed k E)
    (h : Knowable R k E) : ∀ p, E p → ∀ w, p w → ¬¬ k.K p w := by
  intro p hE w hp hnk
  have ⟨v, _, hv⟩ := h (fun x => p x ∧ ¬ k.K p x) (hClosed p hE) w ⟨hp, hnk⟩
  exact no_known_unknown_truth k p v hv

/-- Fitch's argument with excluded middle: every truth in `E` is known. -/
theorem fitch (R : W → W → Prop) (k : Knowledge W)
    (E : Proposition W → Prop) (hClosed : FitchClosed k E)
    (h : Knowable R k E) : AllKnown k E := by
  intro p hE w hp
  exact Classical.byContradiction (fitch_weak R k E hClosed h p hE w hp)

/-- Under the same premises, a proposition in `E` is true exactly where it is
known. The direction from known to true is factivity alone. -/
theorem collapse (R : W → W → Prop) (k : Knowledge W)
    (E : Proposition W → Prop) (hClosed : FitchClosed k E)
    (h : Knowable R k E) (p : Proposition W) (hE : E p) (w : W) :
    p w ↔ k.K p w :=
  ⟨fitch R k E hClosed h p hE w, k.factive p w⟩

/-! ## The restriction cannot simply be dropped

A situation is a pair: whether a certain fact holds, and whether inquiry is
at its early stage (`false`) or its late stage (`true`). From any situation
the situations with the same fact are possible. A proposition is known in a
situation if it holds in every situation whatever, or if inquiry is at its
late stage and the proposition holds at both stages. So at the early stage
only what could not have been otherwise is known. A proposition is about the
facts when its truth does not depend on the stage.
-/

/-- Knowledge in the two-stage model. -/
def stageK (p : Proposition (Bool × Bool)) : Proposition (Bool × Bool) :=
  fun w => (w.2 = true ∧ p (w.1, false) ∧ p (w.1, true)) ∨ (∀ v, p v)

/-- The two-stage model's knowledge operator is factive and distributes. -/
def stageKnowledge : Knowledge (Bool × Bool) where
  K := stageK
  factive := by
    intro p w h
    cases h with
    | inl h =>
      cases w with
      | mk f s =>
        have hs : s = true := h.1
        rw [hs]
        exact h.2.2
    | inr h => exact h w
  distrib := by
    intro p q w h
    cases h with
    | inl h => exact ⟨Or.inl ⟨h.1, h.2.1.1, h.2.2.1⟩, Or.inl ⟨h.1, h.2.1.2, h.2.2.2⟩⟩
    | inr h => exact ⟨Or.inr (fun v => (h v).1), Or.inr (fun v => (h v).2)⟩

/-- A proposition is about the facts: its truth does not depend on the stage. -/
def AboutFacts (p : Proposition (Bool × Bool)) : Prop :=
  ∀ f s s', p (f, s) → p (f, s')

/-- Knowability restricted to propositions about the facts does not give
Fitch's conclusion. In the two-stage model every true proposition about the
facts is known at the late stage. The proposition that the fact holds is true
and unknown at the early stage, although something is known there. The class
of propositions about the facts does not contain Fitch's conjunction for that
proposition.

So the condition `FitchClosed` cannot simply be dropped. The model does not
show that no weaker condition would do. -/
theorem restriction_blocks_fitch :
    Knowable (fun w v => w.1 = v.1) stageKnowledge AboutFacts ∧
    ¬ AllKnown stageKnowledge AboutFacts ∧
    ¬ FitchClosed stageKnowledge AboutFacts ∧
    (∀ w, stageKnowledge.K (fun _ => True) w) := by
  have hFact : AboutFacts (fun w => w.1 = true) := fun _ _ _ h => h
  have hEarly : ¬ stageK (fun w => w.1 = true) (true, false) := by
    intro hk
    cases hk with
    | inl h => exact Bool.noConfusion h.1
    | inr h => exact Bool.noConfusion (h (false, false))
  refine ⟨?_, fun h => hEarly (h (fun w => w.1 = true) hFact (true, false) rfl), ?_,
    fun _ => Or.inr (fun _ => trivial)⟩
  · intro p hE w hp
    cases w with
    | mk f s =>
      exact ⟨(f, true), rfl, Or.inl ⟨rfl, hE f s false hp, hE f s true hp⟩⟩
  · intro hClosed
    have hConj := hClosed (fun w => w.1 = true) hFact
    have hLate := hConj true false true ⟨rfl, hEarly⟩
    exact hLate.2 (Or.inl ⟨rfl, rfl, rfl⟩)

/-! ## With no restriction the conclusion follows by a shorter route -/

/-- If knowability holds for every set of situations, every truth is known,
and the proof uses neither Fitch's conjunction nor excluded middle. Apply
knowability to the proposition true in the situation `w` alone. By factivity
it can be known only in `w`. Any `q` true in `w` is entailed by it, so `q` is
known in `w`.

This is an effect of counting every set of situations as a proposition. It is
why `Knowable` above takes a class `E`. -/
theorem unrestricted_collapse (R : W → W → Prop) (k : Knowledge W)
    (h : Knowable R k (fun _ => True)) : AllKnown k (fun _ => True) := by
  intro q _ w hq
  have ⟨v, _, hv⟩ := h (fun x => x = w) trivial w rfl
  have hvw : v = w := k.factive (fun x => x = w) v hv
  rw [hvw] at hv
  have hEq : (fun x => x = w) = (fun x => q x ∧ x = w) := by
    funext x
    exact propext ⟨fun hx => ⟨hx ▸ hq, hx⟩, fun hx => hx.2⟩
  rw [hEq] at hv
  exact (k.distrib q (fun x => x = w) w hv).1

/-- The fourth limit in the opening comment, as a theorem. A proposition here
is a set of situations, so distribution makes knowledge closed under
entailment: if `p` entails `q` and `p` is known, then `q` is known. The proof
uses the two axioms by which propositions true in the same situations are one
proposition. The statement and the proof are from the first audit by another
company's model. -/
theorem distrib_gives_closure (k : Knowledge W) (p q : Proposition W)
    (hpq : ∀ w, p w → q w) : ∀ w, k.K p w → k.K q w := by
  intro w hkp
  have heq : p = (fun x => p x ∧ q x) :=
    funext (fun x => propext ⟨fun hp => ⟨hp, hpq x hp⟩, fun h => h.1⟩)
  rw [heq] at hkp
  exact (k.distrib p q w hkp).2

end Scandal.Fitch

/-! ## Axiom report -/

open Scandal.Fitch in
#print axioms no_known_unknown_truth
open Scandal.Fitch in
#print axioms fitch_weak
open Scandal.Fitch in
#print axioms fitch
open Scandal.Fitch in
#print axioms collapse
open Scandal.Fitch in
#print axioms restriction_blocks_fitch
open Scandal.Fitch in
#print axioms unrestricted_collapse
open Scandal.Fitch in
#print axioms distrib_gives_closure
