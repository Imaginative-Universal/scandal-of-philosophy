import ExternalWorld.Trace

/-!
# The ordered relay

Entry: `external-world`. Claim `external-world-c18`. Problem
`external-world-p11`. Core Lean 4, no libraries. Uses the definitions of
`ExternalWorld/Trace.lean`.

Written by the session that drafted the entry, to meet the first limit that
the report lists for the relay world of `Trace.lean`: there, premise K is
correctness about one yes-or-no fact, and no order among past states is
represented.

Here the subject has an experience at every moment, and the fact to be known
is whether the first kind of experience came at moment 0 and the second kind
at moment 1. The one thing that exists at a moment holds a script of the
experiences still to come and a log of the earlier ones. At each step that
thing is replaced by the next-numbered thing, whose log is the old log with
the experience just had added at the front.

Reading of the formal terms. A state is a triple: the number of the one
thing that now exists, a script of the experiences still to come, and the
log. The present experience is the first entry of the script (`true` for the
first kind, `false` for the second, and the second kind once the script has
run out). The experiences at moments 0 and 1 are independent of each other:
the starting state may have either kind at either moment. A starting state
may also hold any log whatever. Entries of the starting log are not records
of anything, since nothing in the history precedes moment 0. The script is
part of what the one existing thing holds. It stands for whatever fixes the
course of my experience, and nothing is assumed about what that is.

What the theorems say and do not say. In the ordered relay a judgment at
every moment from 2 on is correct about that fact, the fact differs between
histories, each thing exists at one moment only, and the log grows at every
step. Knowledge is represented only by correct judgment. Persistence is one
and the same thing existing at two moments, as in `Trace.lean`.

Limits. The comments in this file were corrected by the session that keeps
the proofs after a blind audit on December 26, 2026. The audit's own Lean
checks are in `formal/audit/audit-4-probes.md`.

1. The fact is still one yes-or-no fact. The answer no covers the reverse
   order and two experiences of the same kind alike, and the judgment gives
   the same answer to both. What is new, compared with the relay of
   `Trace.lean`, is that the log holds the earlier experiences in their
   order.
2. There is a different judgment for each moment. The judgment at moment
   `n + 2` reads the log at depths `n + 1` and `n`, so it uses how much time
   has passed, and the state does not record that: the starting number and
   the starting log are arbitrary. The audit proved that no single judgment
   is correct at every moment from 2 on. The first audit by another
   company's model sharpened this: no single judgment is correct at moments
   2 and 3 together, and none is even responsive to the fact at both
   (`no_single_correct_order_judgment` and
   `no_single_responsive_order_judgment`, at the end of this file). So the
   subject of this model has to be told how many steps have passed. The
   relay of `Trace.lean` has one judgment for all moments.
3. In this model the earlier entries of the log recur in every later log,
   and someone may say that those entries are what persists. The recurrence
   is a feature of this model and is not forced by the retention theorem.
   That theorem requires only that the whole state at each moment settles
   the fact. The audit built a variant in which every recorded value is
   inverted at every step and a correct judgment of the same fact still
   exists at every moment from 2 on. At the request of the session that
   wrote this file it is now the last part of the file
   (`flipping_ordered_relay`).
4. Nothing persists here because the only things counted are the numbered
   things, and the number changes at every step. That is a decision about
   what to count as a thing. The audit showed that if the entries of the log
   are counted as things, the same dynamics makes premise T and the
   conclusion true. So what the model shows depends on that decision and not
   on the dynamics alone.
5. The reading's premise K is the same statement whichever history the
   reading is taken from: the judgments are correct in every history. It
   says that the subject can tell whether the order occurred, and it holds
   also of a history in which the order did not occur.
-/

namespace Scandal.ExternalWorld.OrderedRelay

open Scandal.ExternalWorld.Trace

/-- A state: the number of the thing that now exists, the script of
experiences still to come, and the log of earlier experiences, latest first. -/
abbrev OState : Type := Nat × List Bool × List Bool

/-- The present experience: the first entry of the script. -/
def present : List Bool → Bool
  | [] => false
  | x :: _ => x

/-- One step. The next-numbered thing takes over, the script moves on by one
entry, and the experience just had is added to the front of the log. -/
def ostep (s : OState) : OState := (s.1 + 1, s.2.1.tail, present s.2.1 :: s.2.2)

/-- The state after `n` steps. -/
def orun (a : OState) : Nat → OState
  | 0 => a
  | n + 1 => ostep (orun a n)

/-- The dynamics of the ordered relay. -/
def odyn : Dynamics OState := { state := orun, start := fun _ => rfl }

/-- The experience at moment `n` in the history that starts from `a`. -/
def experienceAt (a : OState) (n : Nat) : Bool := present (orun a n).2.1

/-- The fact about the order of my first two states: the experience at
moment 0 was of the first kind and the experience at moment 1 was of the
second kind. -/
def OrderFact (a : OState) : Prop :=
  experienceAt a 0 = true ∧ experienceAt a 1 = false

/-- The entry of a log at a given depth, counted from the latest. -/
def entry : List Bool → Nat → Option Bool
  | [], _ => none
  | x :: _, 0 => some x
  | _ :: xs, n + 1 => entry xs n

/-- The judgment made at moment `n + 2`: the log shows the first kind of
experience at depth `n + 1` and the second kind at depth `n`. -/
def OrderJudgment (n : Nat) (s : OState) : Prop :=
  entry s.2.2 (n + 1) = some true ∧ entry s.2.2 n = some false

/-- The experiences from moment `m - 1` back to moment 0, latest first. -/
def past (a : OState) : Nat → List Bool
  | 0 => []
  | m + 1 => experienceAt a m :: past a m

/-- The log at moment `m` is the experiences so far, followed by the log the
history started with. -/
theorem log_is_past (a : OState) : ∀ m, (orun a m).2.2 = past a m ++ a.2.2
  | 0 => rfl
  | m + 1 => by
    show present (orun a m).2.1 :: (orun a m).2.2 = experienceAt a m :: (past a m ++ a.2.2)
    rw [log_is_past a m]
    rfl

/-- In the list of experiences up to moment `j + k`, the entry at depth `k`
is the experience at moment `j`. -/
theorem entry_of_past (a : OState) (L : List Bool) (j : Nat) :
    ∀ k, entry (past a (j + (k + 1)) ++ L) k = some (experienceAt a j)
  | 0 => rfl
  | k + 1 => entry_of_past a L j k

/-- The number of the thing that exists at moment `n`. -/
theorem counter_at (a : OState) : ∀ n, (orun a n).1 = a.1 + n
  | 0 => rfl
  | n + 1 => by
    show (orun a n).1 + 1 = a.1 + (n + 1)
    rw [counter_at a n]
    rfl

/-- The judgment at moment `n + 2` is correct about the order of the
experiences at moments 0 and 1, whatever log the history started with. -/
theorem order_judgment_correct (n : Nat) :
    Correct odyn OrderFact (OrderJudgment n) (n + 2) := by
  intro a
  have h0 : entry (orun a (n + 2)).2.2 (n + 1) = some (experienceAt a 0) := by
    have h := entry_of_past a a.2.2 0 (n + 1)
    rw [Nat.zero_add] at h
    rw [log_is_past a (n + 2)]
    exact h
  have h1 : entry (orun a (n + 2)).2.2 n = some (experienceAt a 1) := by
    have h := entry_of_past a a.2.2 1 n
    rw [Nat.add_comm 1 (n + 1)] at h
    rw [log_is_past a (n + 2)]
    exact h
  constructor
  · intro hJ
    exact ⟨Option.some.inj (h0.symm.trans hJ.1),
      Option.some.inj (h1.symm.trans hJ.2)⟩
  · intro hF
    exact ⟨h0.trans (congrArg some hF.1), h1.trans (congrArg some hF.2)⟩

/-- The thing `x` exists in the state `s`: it is the thing the state numbers. -/
def OExistsIn (s : OState) (x : Nat) : Prop := x = s.1

/-- In the history from `a`, the thing `x` persists: it exists at two
different moments. -/
def OPersists (a : OState) (x : Nat) : Prop :=
  ∃ m n, m ≠ n ∧ OExistsIn (orun a m) x ∧ OExistsIn (orun a n) x

/-- A state is nothing over and above which thing exists and what it holds:
two states with the same thing holding the same script and log are one
state. `Trace.lean` states this inside its `World` structure, whose contents
are yes-or-no values. Here a content is a script and a log, so the condition
is stated as a theorem of its own. -/
theorem ostate_ext (s s' : OState) (hE : ∀ x, OExistsIn s x ↔ OExistsIn s' x)
    (hC : s.2 = s'.2) : s = s' := by
  cases s with
  | mk i c =>
    cases s' with
    | mk i' c' =>
      have h1 : i = i' := (hE i).mp rfl
      have h2 : c = c' := hC
      rw [h1, h2]

/-- The ordered relay. The system is local in time. At every moment from 2
on, the judgment for that moment is correct about whether the first kind of
experience came at moment 0 and the second kind at moment 1. The fact holds
in one history and fails in another in which the same two kinds of experience
occur in the other order. At every moment exactly one thing exists. No thing
exists at two different moments. The log grows at every step by the
experience just past. -/
theorem ordered_relay :
    LocalInTime odyn ∧
    (∀ n, Correct odyn OrderFact (OrderJudgment n) (n + 2)) ∧
    ((∃ a, OrderFact a) ∧
      (∃ b, ¬ OrderFact b ∧ experienceAt b 0 = false ∧ experienceAt b 1 = true)) ∧
    (∀ a n, ∃ x, OExistsIn (orun a n) x ∧ ∀ y, OExistsIn (orun a n) y → y = x) ∧
    (∀ a x, ¬ OPersists a x) ∧
    (∀ a n, (orun a (n + 1)).2.2 = experienceAt a n :: (orun a n).2.2) := by
  refine ⟨⟨fun _ => ostep, fun _ _ => rfl⟩, order_judgment_correct,
    ⟨⟨(0, [true, false], []), rfl, rfl⟩,
     ⟨(0, [false, true], []), fun h => Bool.noConfusion h.1, rfl, rfl⟩⟩,
    fun a n => ⟨(orun a n).1, rfl, fun _ hy => hy⟩, ?_, fun _ _ => rfl⟩
  intro a x ⟨m, n, hne, hm, hn⟩
  have hm' : x = a.1 + m := hm.trans (counter_at a m)
  have hn' : x = a.1 + n := hn.trans (counter_at a n)
  exact hne (Nat.add_left_cancel (hm'.symm.trans hn'))

/-- The ordered relay as a reading of the argument in Part 1 of `Trace.lean`.
A thing persists if it exists at two moments of the history from `a`. Every
thing is counted as lawful, which favors the conclusion. Knowing the past
order is read as: at every moment from 2 on, the judgment is correct about
the order of the experiences at moments 0 and 1. Which things are
representations is left open as `Rep`. -/
def orderedReading (a : OState) (Rep : Nat → Prop) : Reading where
  Thing := Nat
  Rep := Rep
  Persists := fun x => OPersists a x
  Lawful := fun _ => True
  KnowsPastOrder := ∀ n, Correct odyn OrderFact (OrderJudgment n) (n + 2)
  BeliefInTrace := fun _ => False

/-- In the ordered relay, on that reading, K and F hold and T and the
conclusion fail, whichever things are counted as representations. F holds
because nothing persists, so nothing is a trace. K is correct judgment about
the order of two past states. -/
theorem ordered_relay_reading (a : OState) (Rep : Nat → Prop) :
    (orderedReading a Rep).K ∧ (orderedReading a Rep).F ∧
    ¬ (orderedReading a Rep).T ∧ ¬ (orderedReading a Rep).Conclusion := by
  have hK : (orderedReading a Rep).K := ordered_relay.2.1
  have hNoTrace : ∀ x, ¬ (orderedReading a Rep).IsTrace x :=
    fun x h => ordered_relay.2.2.2.2.1 a x h.1
  exact ⟨hK, fun x _ => hNoTrace x,
    fun hT => let ⟨x, hx⟩ := hT hK; hNoTrace x hx,
    fun ⟨x, _, hP, hL⟩ => hNoTrace x ⟨hP, hL⟩⟩

/-! ## A relay whose record changes at every step

The fourth audit's auditor wrote this model to test the sentence, then in the
opening comment, that the recurrence of earlier log entries is forced by the
retention theorem. The definitions and the statement of
`flipping_ordered_relay` are the auditor's, under the auditor's names. The
session that keeps the proofs added `fscript`, `fcounter_at`, and
`flipping_relay_nothing_persists`, and wrote the comments. Nothing in this
part has been audited.

The states, the script, and the fact are those of the ordered relay. Only the
step differs: after the experience just had is added to the front of the log,
every value in the log is inverted.
-/

/-- One step of the flipping relay. The next-numbered thing takes over and
the script moves on by one entry, as in `ostep`. The experience just had is
added to the front of the log, and then every value in the log is inverted. -/
def fstep (s : OState) : OState :=
  (s.1 + 1, s.2.1.tail, (present s.2.1 :: s.2.2).map not)

/-- The state of the flipping relay after `n` steps. -/
def frun (a : OState) : Nat → OState
  | 0 => a
  | n + 1 => fstep (frun a n)

/-- The dynamics of the flipping relay. -/
def fdyn : Dynamics OState := { state := frun, start := fun _ => rfl }

/-- The value `b` after `n` inversions. -/
def fj (n : Nat) (b : Bool) : Bool := Nat.rec b (fun _ x => !x) n

theorem fj_succ (n : Nat) (b : Bool) : fj (n + 1) b = !(fj n b) := rfl

/-- Inverting a value `n` times loses nothing: different values stay
different. -/
theorem fj_inj (n : Nat) (x y : Bool) (h : fj n x = fj n y) : x = y := by
  induction n with
  | zero => exact h
  | succ n ih =>
    apply ih
    rw [fj_succ, fj_succ] at h
    cases h1 : fj n x <;> cases h2 : fj n y <;> rw [h1, h2] at h <;>
      first | rfl | cases h

/-- The entries of an inverted log are the inverted entries of the log. -/
theorem entry_map (L : List Bool) :
    ∀ i, entry (L.map not) i = (entry L i).map not := by
  induction L with
  | nil => intro i; rfl
  | cons x xs ih =>
    intro i
    cases i with
    | zero => rfl
    | succ i => exact ih i

/-- At moment `n + 2` the log holds, at depth `n + 1`, the experience of
moment 0 after `n + 2` inversions. -/
theorem fentry0 (a : OState) (n : Nat) :
    entry (frun a (n + 2)).2.2 (n + 1) = some (fj (n + 2) (present a.2.1)) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    show entry ((present (frun a (n + 2)).2.1 :: (frun a (n + 2)).2.2).map not)
      (n + 2) = _
    rw [entry_map]
    show (entry (frun a (n + 2)).2.2 (n + 1)).map not = _
    rw [ih]
    rfl

/-- At moment `n + 2` the log holds, at depth `n`, the experience of moment 1
after `n + 1` inversions. -/
theorem fentry1 (a : OState) (n : Nat) :
    entry (frun a (n + 2)).2.2 n = some (fj (n + 1) (present a.2.1.tail)) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    show entry ((present (frun a (n + 2)).2.1 :: (frun a (n + 2)).2.2).map not)
      (n + 1) = _
    rw [entry_map]
    show (entry (frun a (n + 2)).2.2 n).map not = _
    rw [ih]
    rfl

/-- The script runs in the flipping relay as it does in the ordered relay. So
the experiences are the same in both, and `OrderFact`, which is defined from
the ordered relay, is also the fact about the first two experiences of the
flipping relay. -/
theorem fscript (a : OState) : ∀ n, (frun a n).2.1 = (orun a n).2.1
  | 0 => rfl
  | n + 1 => by
    show (frun a n).2.1.tail = (orun a n).2.1.tail
    rw [fscript a n]

/-- The flipping relay. The system is local in time. For every moment from 2
on there is a judgment that is correct at that moment about the same fact as
in `ordered_relay`. And every recorded value changes at every step: whatever
the log holds at depth `i` at one moment, it holds the opposite value at
depth `i + 1` at the next moment.

So the retention theorem of `Trace.lean` does not force any recorded value to
stay the same. What it forces is that the whole state at each moment settles
the fact. A critic can still say that the information persists, under a
coding that changes from moment to moment.

Limits. The theorem says only that some correct judgment exists for each
moment. The one used in the proof reads the log at two depths and allows for
the number of inversions so far, so it depends on how much time has passed,
which the state does not record. The other limits listed at the head of the
file apply here as well. -/
theorem flipping_ordered_relay : LocalInTime fdyn ∧
    (∀ n, ∃ J, Correct fdyn OrderFact J (n + 2)) ∧
    (∀ a n i v, entry (frun a n).2.2 i = some v →
      entry (frun a (n + 1)).2.2 (i + 1) = some (!v)) := by
  refine ⟨⟨fun _ => fstep, fun _ _ => rfl⟩,
    fun n => ⟨fun s => entry s.2.2 (n + 1) = some (fj (n + 2) true) ∧
      entry s.2.2 n = some (fj (n + 1) false), ?_⟩, ?_⟩
  · intro a
    show (entry (frun a (n + 2)).2.2 (n + 1) = _ ∧
        entry (frun a (n + 2)).2.2 n = _) ↔
      (present a.2.1 = true ∧ present a.2.1.tail = false)
    rw [fentry0, fentry1]
    exact ⟨fun h => ⟨fj_inj _ _ _ (Option.some.inj h.1),
        fj_inj _ _ _ (Option.some.inj h.2)⟩,
      fun h => by rw [h.1, h.2]; exact ⟨rfl, rfl⟩⟩
  · intro a n i v h
    show entry ((present (frun a n).2.1 :: (frun a n).2.2).map not) (i + 1) = _
    rw [entry_map]
    show (entry (frun a n).2.2 i).map not = _
    rw [h]
    rfl

/-- The number of the thing that exists at moment `n` of the flipping relay. -/
theorem fcounter_at (a : OState) : ∀ n, (frun a n).1 = a.1 + n
  | 0 => rfl
  | n + 1 => by
    show (frun a n).1 + 1 = a.1 + (n + 1)
    rw [fcounter_at a n]
    rfl

/-- In the flipping relay, as in the ordered relay, no numbered thing exists
at two different moments. -/
theorem flipping_relay_nothing_persists (a : OState) (x : Nat) :
    ¬ ∃ m n, m ≠ n ∧ OExistsIn (frun a m) x ∧ OExistsIn (frun a n) x := by
  intro ⟨m, n, hne, hm, hn⟩
  have hm' : x = a.1 + m := hm.trans (fcounter_at a m)
  have hn' : x = a.1 + n := hn.trans (fcounter_at a n)
  exact hne (Nat.add_left_cancel (hm'.symm.trans hn'))

/-! ## No judgment works at two moments

The two statements are from the first audit by another company's model. Its
proofs did not compile. The proofs here are by the session that keeps these
files. Two histories with opposite facts reach the same state, one after two
steps and the other after three. -/

/-- No one judgment on states is correct about the order of the first two
experiences both at moment 2 and at moment 3. -/
theorem no_single_correct_order_judgment :
    ¬ ∃ J : OState → Prop,
      Correct odyn OrderFact J 2 ∧ Correct odyn OrderFact J 3 := by
  intro ⟨J, h2, h3⟩
  have e : odyn.state (1, [true, false], [false]) 2
      = odyn.state (0, [false, true, false], []) 3 := rfl
  have hJa : J (odyn.state (1, [true, false], [false]) 2) := (h2 _).2 ⟨rfl, rfl⟩
  rw [e] at hJa
  have hFb : OrderFact (0, [false, true, false], []) := (h3 _).1 hJa
  exact Bool.noConfusion hFb.1

/-- Of three propositions, two are equivalent. Uses excluded middle. -/
theorem two_of_three_agree (P Q R : Prop) (h1 : ¬ (P ↔ Q)) (h2 : ¬ (P ↔ R))
    (h3 : ¬ (Q ↔ R)) : False := by
  by_cases p : P <;> by_cases q : Q <;> by_cases r : R
  all_goals first
    | exact h1 ⟨fun _ => q, fun _ => p⟩
    | exact h2 ⟨fun _ => r, fun _ => p⟩
    | exact h3 ⟨fun _ => r, fun _ => q⟩
    | exact h1 ⟨fun hp => (p hp).elim, fun hq => (q hq).elim⟩
    | exact h2 ⟨fun hp => (p hp).elim, fun hr => (r hr).elim⟩
    | exact h3 ⟨fun hq => (q hq).elim, fun hr => (r hr).elim⟩

/-- No one judgment on states is even responsive to that order both at
moment 2 and at moment 3. -/
theorem no_single_responsive_order_judgment :
    ¬ ∃ J : OState → Prop,
      Responsive odyn OrderFact J 2 ∧ Responsive odyn OrderFact J 3 := by
  intro ⟨J, h2, h3⟩
  have hFa : OrderFact (1, [true, false], [false]) := ⟨rfl, rfl⟩
  have hFx : ¬ OrderFact (1, [false, false], [false]) := fun h => Bool.noConfusion h.1
  have hFb : ¬ OrderFact (0, [false, true, false], []) := fun h => Bool.noConfusion h.1
  have hFy : ¬ OrderFact (0, [false, false, false], []) := fun h => Bool.noConfusion h.1
  have hFc : OrderFact (0, [true, false, false], []) := ⟨rfl, rfl⟩
  have e1 : odyn.state (1, [true, false], [false]) 2
      = odyn.state (0, [false, true, false], []) 3 := rfl
  have e2 : odyn.state (1, [false, false], [false]) 2
      = odyn.state (0, [false, false, false], []) 3 := rfl
  have n1 := fun h => hFx ((h2 (1, [true, false], [false]) (1, [false, false], [false]) h).mp hFa)
  have n2 := fun h => hFb ((h3 (0, [false, true, false], []) (0, [true, false, false], []) h).mpr hFc)
  have n3 := fun h => hFy ((h3 (0, [false, false, false], []) (0, [true, false, false], []) h).mpr hFc)
  rw [e1, e2] at n1
  exact two_of_three_agree _ _ _ n1 n2 n3

end Scandal.ExternalWorld.OrderedRelay

/-! ## Axiom report -/

open Scandal.ExternalWorld.OrderedRelay in
#print axioms order_judgment_correct
open Scandal.ExternalWorld.OrderedRelay in
#print axioms ordered_relay
open Scandal.ExternalWorld.OrderedRelay in
#print axioms ordered_relay_reading
open Scandal.ExternalWorld.OrderedRelay in
#print axioms fscript
open Scandal.ExternalWorld.OrderedRelay in
#print axioms flipping_ordered_relay
open Scandal.ExternalWorld.OrderedRelay in
#print axioms flipping_relay_nothing_persists
open Scandal.ExternalWorld.OrderedRelay in
#print axioms no_single_correct_order_judgment
open Scandal.ExternalWorld.OrderedRelay in
#print axioms no_single_responsive_order_judgment
