import ExternalWorld.Trace

/-!
# The gap argument

Entry: `external-world`. Claim `external-world-c30`, the formal core of
`external-world-c23`, which took the place of `external-world-c19` on
December 27, 2026. Problem `external-world-p12`. Core Lean 4, no libraries.
Uses the definitions of `ExternalWorld/Trace.lean`.

Written by the session that drafted the entry. The method session changed
three names to match `Trace.lean` (`LocalInTime`, `responsive_needs_retention`,
`RepsRetain`), and adjusted three proofs after `LocalInTime` was weakened to
allow the rule to differ from moment to moment. Nothing else was changed.
The entry's session added `gap_needs_outer_on` after the second audit. The
method session added the last two theorems, `gap_needs_outer_of_differ` and
`gap_needs_outer_on_of_differ`, after a supplement to Audit 10.

Proposed by the entry's session after the relay result, for the claim that
was then `external-world-c19` and for problem `external-world-p12`.

The total state at a moment is divided in two. The first component says how
things stand with my representations at that moment, taken as the tradition
takes them: the states of which I am then aware. The second component says how
things stand with everything else. A world in which nothing exists except my
representations is one whose second component has only one possible condition.

The gap premise says that at some moment between the fact and the judgment my
representations are the same whichever way the fact stood. Dreamless sleep is
the plain case.

What the theorems say and do not say. `gap_needs_outer` says that the second
component of the state differs between the two histories. It names no thing,
and it allows the limiting case in which, in one of the two histories, there
is nothing besides my representations and that absence marks the fact.
Knowledge of the past appears only through `Responsive`, which is a condition
over every pair of histories of the system. Determinism and discrete moments
are assumed, as in `Trace.lean`. In the three models that show a condition
cannot be dropped, the second component has a single possible condition.
That is forced, because those theorems say that the second component never
differs between two histories, the starting moment included.

A model of another company compared `external-world-c23` with
`gap_needs_outer` (Audit 10 in `formal/AUDIT.md`) and judged that the theorem
shows less than the claim says. Nothing here stands for knowledge, for the
temporal order of my own past states, or for the fact's being about my past.
The claim's premise that knowing a past fact requires a responsive judgment is
represented only by `Responsive`, and the step from knowing to that condition
is not formal. The theorem also allows the moment `j` to be the first or the
last, where the claim says "in between".

The entry has since stated the formal core as a claim of its own,
`external-world-c30`, which says nothing of knowledge or of minds. The same
model read it against this file (a supplement to Audit 10). It judged that
"differ in the fact" says less than the hypotheses of `gap_needs_outer_on`,
and it traced the one axiom that Lean then reported, `propext`, to a rewriting
step in `Trace.lean`. That step was replaced, and the form in which the two
alternatives merely differ in the fact was added as
`gap_needs_outer_on_of_differ`. Lean reports no axiom for the theorems of this
file that prove the conclusion. In a second reading the model judged that
`gap_needs_outer_on_of_differ` and `gap_needs_outer_of_differ` match the
claim.
-/

namespace Scandal.ExternalWorld.Gap

open Scandal.ExternalWorld.Trace


/-- My representations at moment `j` carry the fact `F`: histories alike in my
representations at `j` are alike in the fact. -/
def RepsRetain {M E : Type} (d : Dynamics (M × E)) (F : M × E → Prop)
    (j : Nat) : Prop :=
  ∀ a b, (d.state a j).1 = (d.state b j).1 → (F a ↔ F b)

/-- The gap theorem. Take two histories that are alike in my representations
at moment `j` and differ in a fact about moment 0. If a judgment at a later
moment is responsive to that fact, and the dynamics are local, then at `j`
the two histories differ in something that is not a representation of mine. -/
theorem gap_needs_outer {M E : Type} (d : Dynamics (M × E))
    (hLocal : LocalInTime d) (F J : M × E → Prop) (k : Nat)
    (hResp : Responsive d F J k) (j : Nat) (hjk : j ≤ k) (a b : M × E)
    (hSame : (d.state a j).1 = (d.state b j).1) (hFa : F a) (hFb : ¬ F b) :
    (d.state a j).2 ≠ (d.state b j).2 := by
  intro hRest
  have hEq : d.state a j = d.state b j := Prod.ext hSame hRest
  exact hFb
    ((responsive_needs_retention d hLocal F J k hResp j hjk a b hEq).mp hFa)

/-- In a world that contains nothing except my representations there is no
gap. If the rest of the state has only one possible condition, then under
responsiveness and locality my representations at every moment up to the
judgment carry the fact. So whoever holds that only my representations exist,
and grants knowledge of the past, responsiveness and locality, has to deny
the gap premise: every state of mine carries everything I shall later know of
my past. -/
theorem only_representations_leaves_no_gap {M E : Type}
    (hOne : ∀ e e' : E, e = e') (d : Dynamics (M × E)) (hLocal : LocalInTime d)
    (F J : M × E → Prop) (k : Nat) (hResp : Responsive d F J k) :
    ∀ j, j ≤ k → RepsRetain d F j := by
  intro j hjk a b hSame
  exact responsive_needs_retention d hLocal F J k hResp j hjk a b
    (Prod.ext hSame (hOne _ _))

/-- The gap premise is needed. In this world nothing exists except my
representations. A representation has a content and a tick, and the tick
advances at every moment, so no state of mine occurs twice. The dynamics are
local, a judgment at every moment is responsive to the fact, and my
representations at every moment carry it. Each of my states hands the fact on
to the next, and the rest of the state never differs between two histories. -/
theorem gap_is_needed :
    ∃ (d : Dynamics ((Bool × Nat) × Unit)) (F J : (Bool × Nat) × Unit → Prop),
      LocalInTime d ∧ (∀ k, Responsive d F J k) ∧ (∀ j, RepsRetain d F j) ∧
      (∀ a i j, i ≠ j → d.state a i ≠ d.state a j) ∧
      (∀ a b j, (d.state a j).2 = (d.state b j).2) :=
  ⟨{ state := fun a m => ((a.1.1, a.1.2 + m), a.2), start := fun _ => rfl },
   fun s => s.1.1 = true, fun s => s.1.1 = true,
   ⟨fun _ s => ((s.1.1, s.1.2 + 1), s.2), fun _ _ => rfl⟩,
   fun _ _ _ h => h,
   fun _ a b h => by
     have h1 : a.1.1 = b.1.1 := congrArg (fun s => s.1) h
     show a.1.1 = true ↔ b.1.1 = true
     rw [h1],
   fun a i j hij h => by
     have h2 : a.1.2 + i = a.1.2 + j := congrArg (fun s => s.1.2) h
     exact hij (Nat.add_left_cancel h2),
   fun _ _ _ => rfl⟩

/-- Locality is needed for the gap theorem. In this world nothing exists
except my representations, and at moment 1 they are the same in every history.
The state at moment 2 again equals the state at moment 0, so a judgment at
moment 2 is responsive to the fact and the gap premise holds at moment 1. The
past acts across the gap, and the rest of the state never differs. -/
theorem locality_needed_for_gap :
    ∃ (d : Dynamics (Bool × Unit)) (F J : Bool × Unit → Prop),
      Responsive d F J 2 ∧
      (∃ a b, (d.state a 1).1 = (d.state b 1).1 ∧ F a ∧ ¬ F b) ∧
      (∀ a b j, (d.state a j).2 = (d.state b j).2) :=
  ⟨{ state := fun a n => if n = 1 then (false, ()) else a,
     start := fun _ => rfl },
   fun s => s.1 = true, fun s => s.1 = true,
   fun _ _ h => h,
   ⟨(true, ()), (false, ()), rfl, rfl, fun h => Bool.noConfusion h⟩,
   fun _ _ _ => rfl⟩

/-- Responsiveness is needed for the gap theorem. In this world nothing exists
except my representations, the dynamics are local, and after moment 0 my
representations are the same in every history. The gap premise holds at
moment 1 and the rest of the state never differs. No judgment after moment 0
is responsive to the fact, so on premise R the past is not known. -/
theorem responsiveness_needed_for_gap :
    ∃ (d : Dynamics (Bool × Unit)) (F : Bool × Unit → Prop),
      LocalInTime d ∧
      (∃ a b, (d.state a 1).1 = (d.state b 1).1 ∧ F a ∧ ¬ F b) ∧
      (∀ a b j, (d.state a j).2 = (d.state b j).2) ∧
      (∀ (J : Bool × Unit → Prop) k, ¬ Responsive d F J (k + 1)) :=
  ⟨{ state := fun a n => Nat.rec a (fun _ _ => (false, ())) n,
     start := fun _ => rfl },
   fun s => s.1 = true,
   ⟨fun _ _ => (false, ()), fun _ _ => rfl⟩,
   ⟨(true, ()), (false, ()), rfl, rfl, fun h => Bool.noConfusion h⟩,
   fun _ _ _ => rfl,
   fun _ _ hResp =>
     Bool.noConfusion ((hResp (true, ()) (false, ()) (Iff.refl _)).mp rfl)⟩

/-- One step of the sleeper's world. A waking state with content `v` is
followed by a state with no representation, in which the outer record holds
`v`. A state with no representation and a record `v` is followed by a waking
state with content `v`. -/
def sleeperStep : Option Bool × Option Bool → Option Bool × Option Bool
  | (some v, _) => (none, some v)
  | (none, some v) => (some v, some v)
  | (none, none) => (none, none)

/-- The state after `n` steps. -/
def sleeperRun (a : Option Bool × Option Bool) : Nat → Option Bool × Option Bool
  | 0 => a
  | n + 1 => sleeperStep (sleeperRun a n)

/-- The sleeper. The premises of the gap argument are consistent. In this
world the dynamics are local, a judgment at moment 2 is responsive to what I
represented at moment 0, and at moment 1 I have no representation at all.
The fact is carried through moment 1 by the outer record alone. -/
theorem sleeper :
    ∃ (d : Dynamics (Option Bool × Option Bool))
      (F J : Option Bool × Option Bool → Prop),
      LocalInTime d ∧ Responsive d F J 2 ∧
      ∃ a b, (d.state a 1).1 = (d.state b 1).1 ∧ F a ∧ ¬ F b ∧
        (d.state a 1).2 ≠ (d.state b 1).2 := by
  have key : ∀ a : Option Bool × Option Bool,
      (sleeperRun a 2).1 = some true ↔ a.1 = some true := by
    intro a
    match a with
    | (some _, _) => exact Iff.rfl
    | (none, some _) => exact Iff.rfl
    | (none, none) => exact Iff.rfl
  refine ⟨{ state := sleeperRun, start := fun _ => rfl },
    fun s => s.1 = some true, fun s => s.1 = some true,
    ⟨fun _ => sleeperStep, fun _ _ => rfl⟩, ?_, (some true, none), (some false, none),
    rfl, rfl, ?_, ?_⟩
  · intro a b h
    exact (key a).symm.trans (h.trans (key b))
  · intro h
    exact Bool.noConfusion (Option.some.inj h)
  · intro h
    exact Bool.noConfusion (Option.some.inj h)

/-- The gap theorem for a class of relevant alternatives. The entry states
responsiveness as a counterfactual: had the fact been otherwise, the judgment
would have been otherwise. That concerns the alternatives that count as
relevant and not every starting state. The theorem comes closer to that form
than `gap_needs_outer` does, and it is still not a counterfactual: its
condition is that the judgment agrees with the fact across every pair of
histories in the class `C`. If the judgment is responsive in that sense among
the histories in `C`, and two histories in `C` are alike in my
representations at moment `j` and differ in the fact, then at `j` they differ
in the second component. Both histories of the gap have to lie in `C`. -/
theorem gap_needs_outer_on {M E : Type} (d : Dynamics (M × E))
    (hLocal : LocalInTime d) (C F J : M × E → Prop) (k : Nat)
    (hResp : ResponsiveOn d C F J k) (j : Nat) (hjk : j ≤ k) (a b : M × E)
    (ha : C a) (hb : C b)
    (hSame : (d.state a j).1 = (d.state b j).1) (hFa : F a) (hFb : ¬ F b) :
    (d.state a j).2 ≠ (d.state b j).2 := by
  intro hRest
  have hEq : d.state a j = d.state b j := Prod.ext hSame hRest
  exact hFb
    ((responsive_needs_retention_on d hLocal C F J k hResp j hjk a b ha hb
      hEq).mp hFa)

/-! `gap_needs_outer` and `gap_needs_outer_on` take the two histories to differ
in the fact in a stated direction: it holds on the first and not on the
second. A model of another company (a supplement to Audit 10) pointed out that
"differ in the fact" says less, namely that it is not the case that the fact
holds on one exactly when it holds on the other, and that without excluded
middle this does not say on which of the two it holds. The conclusion follows
from the weaker condition as well, and those two theorems are cases of the two
below. -/

/-- `gap_needs_outer` for two histories that differ in the fact, with no
direction given. -/
theorem gap_needs_outer_of_differ {M E : Type} (d : Dynamics (M × E))
    (hLocal : LocalInTime d) (F J : M × E → Prop) (k : Nat)
    (hResp : Responsive d F J k) (j : Nat) (hjk : j ≤ k) (a b : M × E)
    (hSame : (d.state a j).1 = (d.state b j).1) (hDiff : ¬ (F a ↔ F b)) :
    (d.state a j).2 ≠ (d.state b j).2 :=
  fun hRest => hDiff
    (responsive_needs_retention d hLocal F J k hResp j hjk a b
      (Prod.ext hSame hRest))

/-- `gap_needs_outer_on` for two alternatives that differ in the fact, with
no direction given. This is the form that `external-world-c30` states. -/
theorem gap_needs_outer_on_of_differ {M E : Type} (d : Dynamics (M × E))
    (hLocal : LocalInTime d) (C F J : M × E → Prop) (k : Nat)
    (hResp : ResponsiveOn d C F J k) (j : Nat) (hjk : j ≤ k) (a b : M × E)
    (ha : C a) (hb : C b)
    (hSame : (d.state a j).1 = (d.state b j).1) (hDiff : ¬ (F a ↔ F b)) :
    (d.state a j).2 ≠ (d.state b j).2 :=
  fun hRest => hDiff
    (responsive_needs_retention_on d hLocal C F J k hResp j hjk a b ha hb
      (Prod.ext hSame hRest))

end Scandal.ExternalWorld.Gap

/-! ## Axiom report -/

open Scandal.ExternalWorld.Gap in
#print axioms gap_needs_outer
open Scandal.ExternalWorld.Gap in
#print axioms only_representations_leaves_no_gap
open Scandal.ExternalWorld.Gap in
#print axioms gap_is_needed
open Scandal.ExternalWorld.Gap in
#print axioms locality_needed_for_gap
open Scandal.ExternalWorld.Gap in
#print axioms responsiveness_needed_for_gap
open Scandal.ExternalWorld.Gap in
#print axioms sleeper
open Scandal.ExternalWorld.Gap in
#print axioms gap_needs_outer_on
open Scandal.ExternalWorld.Gap in
#print axioms gap_needs_outer_of_differ
open Scandal.ExternalWorld.Gap in
#print axioms gap_needs_outer_on_of_differ
