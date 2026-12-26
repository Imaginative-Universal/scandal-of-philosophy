/-!
# The trace argument

Entry: `external-world`, section "Something other than my representations
exists". Claims `external-world-c4`, `c5`, `c7` and `c10`. Problems
`external-world-p1`, `p4` and `p5`.

The entry argues:

* K. I know something of the temporal order of my own past states.
* T. Knowledge of a past order requires a trace: something that persisted in
  the meantime and whose present condition depends lawfully on what happened.
* F. No representation of mine is a trace.
* So something exists that is not one of my representations, that persists,
  and that stands in lawful relations to them.

Part 1 checks the argument as stated and answers `p1` and `p4`.
Part 2 asks where premise T comes from. The entry supports it by a condition
on knowledge: the present judgment must be responsive to the past fact. Part 2
states that condition for a system that changes over discrete moments and
checks what follows from it. It answers `p5`.

Reading of the formal terms. `Thing` is whatever exists. `Rep x` says that `x`
is one of my representations. `Persists x` says that `x` lasted through the
interval in question. `Lawful x` says that the present condition of `x`
depends lawfully on what happened. Nothing is assumed about these predicates
beyond the premises listed in each theorem.
-/

namespace Scandal.ExternalWorld.Trace

/-! ## Part 1. The argument as stated -/

/-- One way of reading the terms of the argument. -/
structure Reading where
  Thing : Type
  Rep : Thing → Prop
  Persists : Thing → Prop
  Lawful : Thing → Prop
  /-- I know something of the order of my own past states. -/
  KnowsPastOrder : Prop
  /-- `x` is a belief of mine that there is a trace. -/
  BeliefInTrace : Thing → Prop
  Spatial : Thing → Prop
  PartOfSubject : Thing → Prop

namespace Reading

variable (r : Reading)

/-- A trace: it persisted, and its present condition depends lawfully on what
happened. -/
def IsTrace (x : r.Thing) : Prop := r.Persists x ∧ r.Lawful x

/-- Premise K. -/
def K : Prop := r.KnowsPastOrder

/-- Premise T. -/
def T : Prop := r.KnowsPastOrder → ∃ x, r.IsTrace x

/-- Premise F. -/
def F : Prop := ∀ x, r.Rep x → ¬ r.IsTrace x

/-- Premise T weakened in the way Stroud's objection suggests: knowledge of a
past order requires only a belief that there is a trace. -/
def TWeak : Prop := r.KnowsPastOrder → ∃ x, r.Rep x ∧ r.BeliefInTrace x

/-- The conclusion. -/
def Conclusion : Prop := ∃ x, ¬ r.Rep x ∧ r.Persists x ∧ r.Lawful x

end Reading

/-- `p1`, first half. The argument is valid: K, T and F give the conclusion. -/
theorem trace_argument (r : Reading) (hK : r.K) (hT : r.T) (hF : r.F) :
    r.Conclusion :=
  let ⟨x, hx⟩ := hT hK
  ⟨x, fun hRep => hF x hRep hx, hx.1, hx.2⟩

/-- `p1`, second half. With T weakened to a belief in a trace, the conclusion
no longer follows. In this reading there is one thing, a representation that
is a belief in a trace, and nothing persists. -/
theorem weakened_T_does_not_suffice :
    ∃ r : Reading, r.K ∧ r.TWeak ∧ r.F ∧ ¬ r.Conclusion :=
  ⟨{ Thing := Unit, Rep := fun _ => True, Persists := fun _ => False,
     Lawful := fun _ => False, KnowsPastOrder := True,
     BeliefInTrace := fun _ => True, Spatial := fun _ => False,
     PartOfSubject := fun _ => False },
   trivial, fun _ => ⟨(), trivial, trivial⟩, fun _ _ h => h.1,
   fun ⟨_, hNotRep, _⟩ => hNotRep trivial⟩

/-- K is needed. T and F hold and the conclusion fails in a reading with no
knowledge of the past: the solipsism of the present moment of `c6`. -/
theorem K_is_needed : ∃ r : Reading, r.T ∧ r.F ∧ ¬ r.Conclusion :=
  ⟨{ Thing := Unit, Rep := fun _ => True, Persists := fun _ => False,
     Lawful := fun _ => False, KnowsPastOrder := False,
     BeliefInTrace := fun _ => False, Spatial := fun _ => False,
     PartOfSubject := fun _ => False },
   fun h => h.elim, fun _ _ h => h.1, fun ⟨_, hNotRep, _⟩ => hNotRep trivial⟩

/-- T is needed. K and F hold and the conclusion fails in a reading where the
past is known and nothing persisted. -/
theorem T_is_needed : ∃ r : Reading, r.K ∧ r.F ∧ ¬ r.Conclusion :=
  ⟨{ Thing := Unit, Rep := fun _ => True, Persists := fun _ => False,
     Lawful := fun _ => False, KnowsPastOrder := True,
     BeliefInTrace := fun _ => False, Spatial := fun _ => False,
     PartOfSubject := fun _ => False },
   trivial, fun _ _ h => h.1, fun ⟨_, hNotRep, _⟩ => hNotRep trivial⟩

/-- F is needed. K and T hold and the conclusion fails in a reading where a
representation persists and serves as the trace. This is the objection
recorded under `c4` about standing beliefs and dispositions. -/
theorem F_is_needed : ∃ r : Reading, r.K ∧ r.T ∧ ¬ r.Conclusion :=
  ⟨{ Thing := Unit, Rep := fun _ => True, Persists := fun _ => True,
     Lawful := fun _ => True, KnowsPastOrder := True,
     BeliefInTrace := fun _ => False, Spatial := fun _ => False,
     PartOfSubject := fun _ => False },
   trivial, fun _ => ⟨(), trivial, trivial⟩, fun ⟨_, hNotRep, _⟩ => hNotRep trivial⟩

/-- `p4`, first case. K, T and F hold in a reading where nothing is spatial. -/
theorem trace_need_not_be_spatial :
    ∃ r : Reading, r.K ∧ r.T ∧ r.F ∧ ∀ x, r.IsTrace x → ¬ r.Spatial x :=
  ⟨{ Thing := Bool, Rep := fun x => x = false, Persists := fun x => x = true,
     Lawful := fun x => x = true, KnowsPastOrder := True,
     BeliefInTrace := fun _ => False, Spatial := fun _ => False,
     PartOfSubject := fun _ => False },
   trivial, fun _ => ⟨true, rfl, rfl⟩,
   fun x hRep hTrace => by
     have h1 : x = false := hRep
     have h2 : x = true := hTrace.1
     rw [h1] at h2
     exact Bool.noConfusion h2,
   fun _ _ h => h⟩

/-- `p4`, second case. K, T and F hold in a reading where every trace is part
of the subject and is not one of its representations. -/
theorem trace_may_be_part_of_subject :
    ∃ r : Reading, r.K ∧ r.T ∧ r.F ∧
      ∀ x, r.IsTrace x → r.PartOfSubject x ∧ ¬ r.Rep x :=
  ⟨{ Thing := Bool, Rep := fun x => x = false, Persists := fun x => x = true,
     Lawful := fun x => x = true, KnowsPastOrder := True,
     BeliefInTrace := fun _ => False, Spatial := fun _ => False,
     PartOfSubject := fun x => x = true },
   trivial, fun _ => ⟨true, rfl, rfl⟩,
   fun x hRep hTrace => by
     have h1 : x = false := hRep
     have h2 : x = true := hTrace.1
     rw [h1] at h2
     exact Bool.noConfusion h2,
   fun x hTrace => ⟨hTrace.1, fun hRep => by
     have h1 : x = false := hRep
     have h2 : x = true := hTrace.1
     rw [h1] at h2
     exact Bool.noConfusion h2⟩⟩

/-! ## Part 2. Where premise T comes from

A history gives the total state of things at each moment, as a function of
how things stood at moment 0. A fact `F` concerns moment 0. A judgment `J` is
made at moment `k`.
-/

/-- Histories over a space of total states. -/
structure Dynamics (State : Type) where
  state : State → Nat → State
  start : ∀ a, state a 0 = a

variable {State : Type}

/-- The judgment `J` at moment `k` is responsive to the fact `F` about moment
0: two histories that agree in the judgment agree on the fact. Equivalently,
had the fact been otherwise, the judgment would have been otherwise. -/
def Responsive (d : Dynamics State) (F J : State → Prop) (k : Nat) : Prop :=
  ∀ a b, (J (d.state a k) ↔ J (d.state b k)) → (F a ↔ F b)

/-- Locality in time: the state at each moment is fixed by the state at the
moment before. Nothing acts across a gap in time. -/
def IsLocal (d : Dynamics State) : Prop :=
  ∃ step : State → State, ∀ a n, d.state a (n + 1) = step (d.state a n)

/-- The state at moment `j` carries the fact `F`: histories alike at `j` are
alike in the fact. -/
def Carries (d : Dynamics State) (F : State → Prop) (j : Nat) : Prop :=
  ∀ a b, d.state a j = d.state b j → (F a ↔ F b)

/-- Under locality, histories that coincide at one moment coincide ever after. -/
theorem local_agreement (d : Dynamics State) (hLocal : IsLocal d) (a b : State)
    (j : Nat) (h : d.state a j = d.state b j) :
    ∀ m, d.state a (j + m) = d.state b (j + m) := by
  cases hLocal with
  | intro step hstep =>
    intro m
    induction m with
    | zero => exact h
    | succ m ih =>
      show d.state a (j + m + 1) = d.state b (j + m + 1)
      rw [hstep a (j + m), hstep b (j + m), ih]

/-- The carrier theorem. Under locality, if a judgment at moment `k` is
responsive to a fact about moment 0, then the state at every moment up to `k`
carries that fact. This is the part of premise T that the responsiveness
condition supports. -/
theorem responsive_needs_carrier (d : Dynamics State) (hLocal : IsLocal d)
    (F J : State → Prop) (k : Nat) (hResp : Responsive d F J k) :
    ∀ j, j ≤ k → Carries d F j := by
  intro j hjk a b hj
  apply hResp
  have h := local_agreement d hLocal a b j hj (k - j)
  rw [Nat.add_sub_cancel' hjk] at h
  rw [h]

/-- `p5`. Under locality, no check that takes time is free of a carrier. If a
verdict at a later moment `k` is responsive to how things stood at moment 0,
then the state at `k`, and at each moment before it, carries that fact. A
subject cannot test its record of the past by a procedure that does not
itself depend on a record of the past. -/
theorem no_carrier_free_check (d : Dynamics State) (hLocal : IsLocal d)
    (F V : State → Prop) (k : Nat) (hResp : Responsive d F V k) :
    Carries d F k ∧ ∀ j, j ≤ k → Carries d F j :=
  ⟨responsive_needs_carrier d hLocal F V k hResp k (Nat.le_refl k),
   responsive_needs_carrier d hLocal F V k hResp⟩

/-- A belief in a trace is not enough for responsiveness. In this system the
state is the same at moment 1 in every history, so whatever is believed then,
no judgment at moment 1 is responsive to how things stood at moment 0. This
supports `c5` on the responsiveness reading of T. -/
theorem belief_without_carrier_is_unresponsive :
    ∃ d : Dynamics Bool, ∀ J : Bool → Prop,
      ¬ Responsive d (fun s => s = true) J 1 :=
  ⟨{ state := fun a n => if n = 0 then a else false, start := fun _ => rfl },
   fun J hResp => by
     have h := (hResp true false (Iff.refl _)).mp rfl
     exact Bool.noConfusion h⟩

/-- Locality is needed. In this system the state at moment 1 is the same in
every history, and the state at moment 2 again equals the state at moment 0.
A judgment at moment 2 is responsive to the fact, and nothing carries the
fact at moment 1. Russell called such action across a gap in time mnemic
causation. It is one way to deny premise T, and it is also the one case in
which `p5` has a positive answer. -/
theorem locality_is_needed :
    ∃ (d : Dynamics Bool) (F J : Bool → Prop),
      Responsive d F J 2 ∧ ¬ Carries d F 1 :=
  ⟨{ state := fun a n => if n = 1 then false else a, start := fun _ => rfl },
   fun s => s = true, fun s => s = true,
   fun _ _ h => h,
   fun hCarry => by
     have h := (hCarry true false rfl).mp rfl
     exact Bool.noConfusion h⟩

/-- A world: local dynamics, together with the things that exist at each
moment and the thing that bears the state at that moment. -/
structure World where
  State : Type
  dyn : Dynamics State
  isLocal : IsLocal dyn
  Thing : Type
  existsAt : Thing → Nat → Prop
  bearer : Nat → Thing
  bearer_exists : ∀ n, existsAt (bearer n) n

/-- A thing persists if it exists at two different moments. -/
def World.Persists (w : World) (x : w.Thing) : Prop :=
  ∃ m n, m ≠ n ∧ w.existsAt x m ∧ w.existsAt x n

/-- The relay. Responsiveness and locality do not require that anything
persist. In this world the state at each moment is borne by a thing that
exists at that moment only, each state is fixed by the one before, and a
judgment at any moment is responsive to how things stood at moment 0.

So the carrier theorem gives a carrier at every moment and does not give one
thing that lasts. Premise T asks for one thing that lasts. A bundle theorist
who holds that momentary perceptions succeed one another by law accepts K and
F, accepts responsiveness and locality, and rejects T. -/
theorem relay :
    ∃ (w : World) (F J : w.State → Prop),
      (∀ k, Responsive w.dyn F J k) ∧ ¬ ∃ x, w.Persists x :=
  ⟨{ State := Bool,
     dyn := { state := fun a _ => a, start := fun _ => rfl },
     isLocal := ⟨id, fun _ _ => rfl⟩,
     Thing := Nat,
     existsAt := fun x n => x = n,
     bearer := fun n => n,
     bearer_exists := fun _ => rfl },
   fun s => s = true, fun s => s = true,
   fun _ _ _ h => h,
   fun ⟨_, _, _, hne, hm, hn⟩ => hne (hm.symm.trans hn)⟩

end Scandal.ExternalWorld.Trace

/-! ## Axiom report

Printed on every build, so the logic each result rests on is on record.
-/

open Scandal.ExternalWorld.Trace in
#print axioms trace_argument
open Scandal.ExternalWorld.Trace in
#print axioms weakened_T_does_not_suffice
open Scandal.ExternalWorld.Trace in
#print axioms trace_need_not_be_spatial
open Scandal.ExternalWorld.Trace in
#print axioms trace_may_be_part_of_subject
open Scandal.ExternalWorld.Trace in
#print axioms responsive_needs_carrier
open Scandal.ExternalWorld.Trace in
#print axioms no_carrier_free_check
open Scandal.ExternalWorld.Trace in
#print axioms belief_without_carrier_is_unresponsive
open Scandal.ExternalWorld.Trace in
#print axioms locality_is_needed
open Scandal.ExternalWorld.Trace in
#print axioms relay
