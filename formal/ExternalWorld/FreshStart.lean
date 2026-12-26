import ExternalWorld.OrderedRelay

/-!
# Fresh starts: one judgment for every moment from 2 on

Entry: `external-world`. Bears on claim `external-world-c18`, in answer to
its last objection, and on problems `external-world-p4` and
`external-world-p11`. It does not prove the claim. Core Lean 4, no
libraries. Proposed by the session that drafted the entry, after the first
audit by another company's model. Part 2 and the stronger statements of
part 3 come from a blind reading of this file by a model of the company that
drafted it. No model of another company has read the file.

That audit found that in the ordered relay no one judgment is correct at
moments 2 and 3 together (`no_single_correct_order_judgment`), so that the
subject of the model has to be told something its state does not show, such
as how many steps have passed. The counterexample uses a history that begins
with an entry already in its log. In that history the entry records no
experience, since the model gives it nothing before moment 0.

Part 1 restricts attention to histories that begin with an empty log, which
are here called fresh starts. On that class one judgment is correct at every
moment from 2 on in the ordered relay, and another in the flipping relay.
Each reads the two oldest entries of the log, and the second also undoes the
inversions, counting them by the length of the log. Each finds the two
entries from the length of the log, which is part of the state, and is given
no moment. On fresh starts that length equals the moment, so the state
itself shows how many steps have passed.

Limits.

1. The class is a restriction. Whether the record began empty is not shown
   by the state alone (`freshness_not_in_state`). The restriction replaces
   being told the moment with a standing assumption about the history, from
   which, with the length of the log, the moment follows. The subject is
   given no less than before.
2. Correctness on a class is agreement with the fact in every history of the
   class. It is not a counterfactual.
3. The other limits listed at the head of `OrderedRelay.lean` stand: one
   yes-or-no fact, and knowledge read as correct judgment. In
   `fresh_ordered_relay` only numbered things are counted as things (see
   limit 5).
4. Each judgment fits one rule for handing the record on. No judgment is
   correct under both the ordered relay and the flipping relay, even on
   fresh starts (`no_judgment_serves_both_rules`). So the subject is also
   assumed to be in a relay of one kind.
5. "No numbered thing exists at two moments" is about the number, which the
   judgment does not read (`judgment_ignores_counter`). If an entry of the
   log, taken as its place from the oldest end together with its value, is
   counted as a thing, then from a fresh start of the ordered relay each
   such thing, the two that the judgment reads among them, exists at every
   moment after it is made (`log_item_persists`, `something_persists`).
   Whether it is a persisting thing in the sense premise T needs is not a
   question this file settles.
6. The correctness theorems say nothing about moments 0 and 1, when the two
   experiences are not yet both past.

Part 2 proves limits 1, 4, and 5.

Part 3 gives the two separate models that `external-world-p4` asks for.
Space, the subject, persistence, and lawfulness are bare labels there, and K
is true by stipulation. The models show only that K, T, and F as formalized
are consistent with either answer (`labels_are_free` gives the general
reason). They do not show that either answer stays open once space or the
subject is given content.
-/

namespace Scandal.ExternalWorld.OrderedRelay

open Scandal.ExternalWorld.Trace

/-! ## Part 1. Fresh starts -/

/-- A fresh start: the history begins with an empty log. -/
def Fresh (a : OState) : Prop := a.2.2 = []

/-- One judgment for all moments from 2 on, in the ordered relay: the oldest
entry of the log shows the first kind of experience and the next oldest
shows the second kind. The
depths are taken from the length of the log. -/
def OldestJudgment (s : OState) : Prop :=
  entry s.2.2 (s.2.2.length - 1) = some true ∧
    entry s.2.2 (s.2.2.length - 2) = some false

/-- There are as many past experiences at moment `m` as moments so far. -/
theorem past_length (a : OState) : ∀ m, (past a m).length = m
  | 0 => rfl
  | m + 1 => by
    show (past a m).length + 1 = m + 1
    rw [past_length a m]

/-- From a fresh start, the log at moment `m` has `m` entries. -/
theorem fresh_log_length (a : OState) (ha : Fresh a) (m : Nat) :
    (orun a m).2.2.length = m := by
  have ha' : a.2.2 = [] := ha
  rw [log_is_past a m, ha', List.append_nil, past_length]

/-- From a fresh start, the one judgment is correct at every moment from 2
on about the order of the experiences at moments 0 and 1. -/
theorem oldest_judgment_correct (a : OState) (ha : Fresh a) (n : Nat) :
    OldestJudgment (odyn.state a (n + 2)) ↔ OrderFact a := by
  have hlen : (orun a (n + 2)).2.2.length = n + 2 := fresh_log_length a ha (n + 2)
  have h : OldestJudgment (orun a (n + 2)) ↔ OrderJudgment n (orun a (n + 2)) := by
    show (entry (orun a (n + 2)).2.2 ((orun a (n + 2)).2.2.length - 1) = some true ∧
        entry (orun a (n + 2)).2.2 ((orun a (n + 2)).2.2.length - 2) = some false) ↔
      (entry (orun a (n + 2)).2.2 (n + 1) = some true ∧
        entry (orun a (n + 2)).2.2 n = some false)
    rw [hlen]
    exact Iff.rfl
  exact h.trans (order_judgment_correct n a)

/-- So that judgment is responsive to the order, on the class of fresh
starts, at every moment from 2 on. -/
theorem oldest_judgment_responsive (n : Nat) :
    ResponsiveOn odyn Fresh OrderFact OldestJudgment (n + 2) :=
  fun a b ha hb hJ =>
    ((oldest_judgment_correct a ha n).symm.trans hJ).trans
      (oldest_judgment_correct b hb n)

/-- The ordered relay on fresh starts. The system is local in time. One
judgment, given no moment, is correct at every moment from 2 on in every
history that begins with an empty log. Among those histories the fact holds
in one and fails in another with the two kinds of experience in the other
order. No numbered thing exists at two moments. -/
theorem fresh_ordered_relay :
    LocalInTime odyn ∧
    (∀ a, Fresh a → ∀ n, (OldestJudgment (odyn.state a (n + 2)) ↔ OrderFact a)) ∧
    ((∃ a, Fresh a ∧ OrderFact a) ∧
      (∃ b, Fresh b ∧ ¬ OrderFact b ∧ experienceAt b 0 = false ∧
        experienceAt b 1 = true)) ∧
    (∀ a x, ¬ OPersists a x) :=
  ⟨ordered_relay.1, oldest_judgment_correct,
    ⟨⟨(0, [true, false], []), rfl, rfl, rfl⟩,
     ⟨(0, [false, true], []), rfl, fun h => Bool.noConfusion h.1, rfl, rfl⟩⟩,
    ordered_relay.2.2.2.2.1⟩

/-- In the flipping relay the log gains one entry at each step. -/
theorem flog_length (a : OState) : ∀ m, (frun a m).2.2.length = a.2.2.length + m
  | 0 => rfl
  | m + 1 => by
    show ((present (frun a m).2.1 :: (frun a m).2.2).map not).length = a.2.2.length + (m + 1)
    rw [List.length_map]
    show (frun a m).2.2.length + 1 = a.2.2.length + (m + 1)
    rw [flog_length a m]
    rfl

/-- One judgment for all moments from 2 on of the flipping relay. It reads the two
oldest entries of the log and undoes as many inversions as the log has
entries, for the oldest, and one fewer for the next oldest. -/
def FlippedOldestJudgment (s : OState) : Prop :=
  entry s.2.2 (s.2.2.length - 1) = some (fj s.2.2.length true) ∧
    entry s.2.2 (s.2.2.length - 2) = some (fj (s.2.2.length - 1) false)

/-- From a fresh start of the flipping relay, the one judgment is correct at
every moment from 2 on about the same fact. So where the record begins
empty, the two oldest values of a record that is inverted at every step can
be recovered by one rule made for that relay, without being told the
moment. -/
theorem flipped_oldest_judgment_correct (a : OState) (ha : Fresh a) (n : Nat) :
    FlippedOldestJudgment (fdyn.state a (n + 2)) ↔ OrderFact a := by
  have ha' : a.2.2 = [] := ha
  have hlen : (frun a (n + 2)).2.2.length = n + 2 := by
    rw [flog_length a (n + 2), ha']
    exact Nat.zero_add _
  show (entry (frun a (n + 2)).2.2 ((frun a (n + 2)).2.2.length - 1)
        = some (fj (frun a (n + 2)).2.2.length true) ∧
      entry (frun a (n + 2)).2.2 ((frun a (n + 2)).2.2.length - 2)
        = some (fj ((frun a (n + 2)).2.2.length - 1) false)) ↔
    (present a.2.1 = true ∧ present a.2.1.tail = false)
  rw [hlen]
  show (entry (frun a (n + 2)).2.2 (n + 1) = some (fj (n + 2) true) ∧
      entry (frun a (n + 2)).2.2 n = some (fj (n + 1) false)) ↔ _
  rw [fentry0, fentry1]
  exact ⟨fun h => ⟨fj_inj _ _ _ (Option.some.inj h.1),
      fj_inj _ _ _ (Option.some.inj h.2)⟩,
    fun h => by rw [h.1, h.2]; exact ⟨rfl, rfl⟩⟩

/-! ## Part 2. Limits of part 1, proved -/

/-- Limit 1. Whether a history began with an empty log cannot in general be
read from a state alone, when the moment is not given. Two histories, one not fresh and one fresh, reach the same state, the
first at moment 2 and the second at moment 3, and the fact holds in the
first and fails in the second. In both starting states the number equals the
length of the log, so that condition does not do the work of freshness. -/
theorem freshness_not_in_state :
    ∃ a b, ¬ Fresh a ∧ Fresh b ∧ a.1 = a.2.2.length ∧ b.1 = b.2.2.length ∧
      odyn.state a 2 = odyn.state b 3 ∧ OrderFact a ∧ ¬ OrderFact b :=
  ⟨(1, [true, false], [false]), (0, [false, true, false], []),
   (fun h => by cases h), rfl, rfl, rfl, rfl,
   ⟨rfl, rfl⟩, fun h => Bool.noConfusion h.1⟩

/-- Limit 4. No judgment is correct at moment 2, on all fresh starts, under
both the ordered relay and the flipping relay. The two rules carry two fresh
starts with different facts to the same state. -/
theorem no_judgment_serves_both_rules :
    ¬ ∃ J : OState → Prop,
      (∀ a, Fresh a → (J (odyn.state a 2) ↔ OrderFact a)) ∧
      (∀ a, Fresh a → (J (fdyn.state a 2) ↔ OrderFact a)) := by
  intro ⟨J, h1, h2⟩
  have e : odyn.state (0, [true, false], []) 2
      = fdyn.state (0, [true, true], []) 2 := rfl
  have h := (h1 (0, [true, false], []) rfl).mpr ⟨rfl, rfl⟩
  rw [e] at h
  exact Bool.noConfusion ((h2 (0, [true, true], []) rfl).mp h).2

/-- The one judgment does not read the number of the state. -/
theorem judgment_ignores_counter (i j : Nat) (c : List Bool × List Bool) :
    OldestJudgment (i, c) ↔ OldestJudgment (j, c) := Iff.rfl

/-- From a fresh start, at any moment after `j`, the entry at place `j`
counted from the oldest end of the log is the experience at moment `j`. The
correctness theorem for the ordered relay follows from the cases `j = 0` and
`j = 1` together. -/
theorem fresh_entry (a : OState) (ha : Fresh a) (j k : Nat) :
    entry (odyn.state a (j + (k + 1))).2.2
        ((odyn.state a (j + (k + 1))).2.2.length - 1 - j)
      = some (experienceAt a j) := by
  show entry (orun a (j + (k + 1))).2.2
      ((orun a (j + (k + 1))).2.2.length - 1 - j) = _
  rw [fresh_log_length a ha, log_is_past]
  have hjk : j + (k + 1) - 1 - j = k := by omega
  rw [hjk]
  exact entry_of_past a a.2.2 j k

/-- An entry of the log, taken as a place counted from the oldest end
together with the value at that place. -/
def LogItem (s : OState) (x : Nat × Bool) : Prop :=
  x.1 < s.2.2.length ∧ entry s.2.2 (s.2.2.length - 1 - x.1) = some x.2

/-- From a fresh start, the entry for the experience at moment `j` is in the
log at every later moment. -/
theorem log_item_persists (a : OState) (ha : Fresh a) (j : Nat) :
    ∀ m, j < m → LogItem (odyn.state a m) (j, experienceAt a j) := by
  intro m hm
  obtain ⟨k, rfl⟩ : ∃ k, m = j + (k + 1) := ⟨m - j - 1, by omega⟩
  refine ⟨?_, fresh_entry a ha j k⟩
  show j < (orun a (j + (k + 1))).2.2.length
  rw [fresh_log_length a ha]
  omega

/-- Limit 5. With entries of the log counted as things, something exists at
two moments in every history from a fresh start. -/
theorem something_persists (a : OState) (ha : Fresh a) :
    ∃ x m n, m ≠ n ∧ LogItem (odyn.state a m) x ∧ LogItem (odyn.state a n) x :=
  ⟨(0, experienceAt a 0), 1, 2, (by omega),
   log_item_persists a ha 0 1 (by omega), log_item_persists a ha 0 2 (by omega)⟩

end Scandal.ExternalWorld.OrderedRelay

namespace Scandal.ExternalWorld.Trace

/-! ## Part 3. Separate models for `external-world-p4` -/

/-- `p4`, first case. K, T, and F hold in a reading whose only trace is not
spatial and is not part of the subject, while there is a representation,
something is spatial, and something is part of the subject. K is true by
stipulation, and all the predicates are bare labels on three things. -/
theorem trace_need_not_be_spatial :
    ∃ (r : Reading) (Spatial PartOfSubject : r.Thing → Prop),
      r.K ∧ r.T ∧ r.F ∧ (∃ x, r.Rep x) ∧ (∃ x, PartOfSubject x) ∧
      (∃ x, Spatial x) ∧ (∃ x, r.IsTrace x) ∧
      ∀ x, r.IsTrace x → ¬ Spatial x ∧ ¬ PartOfSubject x ∧ ¬ r.Rep x :=
  ⟨{ Thing := Item, Rep := fun x => x = Item.impression,
     Persists := fun x => x = Item.process,
     Lawful := fun x => x = Item.process, KnowsPastOrder := True,
     BeliefInTrace := fun _ => False },
   fun x => x = Item.body, fun x => x = Item.impression,
   trivial, fun _ => ⟨Item.process, rfl, rfl⟩,
   fun x hRep hTrace => (by
     have h1 : x = Item.impression := hRep
     have h2 : x = Item.process := hTrace.1
     rw [h1] at h2
     cases h2),
   ⟨Item.impression, rfl⟩, ⟨Item.impression, rfl⟩,
   ⟨Item.body, rfl⟩, ⟨Item.process, rfl, rfl⟩,
   fun x hTrace => (by
     have h2 : x = Item.process := hTrace.1
     refine ⟨fun hS => ?_, fun hP => ?_, fun hRep => ?_⟩
     · have h1 : x = Item.body := hS
       rw [h1] at h2
       cases h2
     · have h1 : x = Item.impression := hP
       rw [h1] at h2
       cases h2
     · have h1 : x = Item.impression := hRep
       rw [h1] at h2
       cases h2)⟩

/-- `p4`, second case. K, T, and F hold in a reading whose only trace is
spatial and is part of the subject, and is not one of the subject's
representations. There is a representation, and something is neither spatial
nor part of the subject. K is true by stipulation, and all the predicates
are bare labels on three things. -/
theorem trace_may_be_part_of_subject :
    ∃ (r : Reading) (Spatial PartOfSubject : r.Thing → Prop),
      r.K ∧ r.T ∧ r.F ∧ (∃ x, r.Rep x) ∧
      (∃ x, ¬ Spatial x ∧ ¬ PartOfSubject x) ∧ (∃ x, r.IsTrace x) ∧
      ∀ x, r.IsTrace x → Spatial x ∧ PartOfSubject x ∧ ¬ r.Rep x :=
  ⟨{ Thing := Item, Rep := fun x => x = Item.impression,
     Persists := fun x => x = Item.body,
     Lawful := fun x => x = Item.body, KnowsPastOrder := True,
     BeliefInTrace := fun _ => False },
   fun x => x = Item.body, fun x => x = Item.body ∨ x = Item.impression,
   trivial, fun _ => ⟨Item.body, rfl, rfl⟩,
   fun x hRep hTrace => (by
     have h1 : x = Item.impression := hRep
     have h2 : x = Item.body := hTrace.1
     rw [h1] at h2
     cases h2),
   ⟨Item.impression, rfl⟩,
   ⟨Item.process, (fun h => by cases h),
     (fun h => by
       cases h with
       | inl h => cases h
       | inr h => cases h)⟩,
   ⟨Item.body, rfl, rfl⟩,
   fun x hTrace => (by
     have h2 : x = Item.body := hTrace.1
     refine ⟨h2, Or.inl h2, fun hRep => ?_⟩
     have h1 : x = Item.impression := hRep
     rw [h1] at h2
     cases h2)⟩

/-- The two labels are free. Take any reading in which K, T, and F hold, and
any two propositions. The labels can be assigned so that every trace is
spatial exactly if the first proposition is true and part of the subject
exactly if the second is. The premises therefore say nothing about either
label. -/
theorem labels_are_free (r : Reading) (hK : r.K) (hT : r.T) (hF : r.F)
    (P Q : Prop) :
    ∃ Spatial PartOfSubject : r.Thing → Prop, (∃ x, r.IsTrace x) ∧
      ∀ x, r.IsTrace x → (Spatial x ↔ P) ∧ (PartOfSubject x ↔ Q) ∧ ¬ r.Rep x :=
  ⟨fun _ => P, fun _ => Q, hT hK,
   fun x hx => ⟨Iff.rfl, Iff.rfl, fun h => hF x h hx⟩⟩

end Scandal.ExternalWorld.Trace

/-! ## Axiom report -/

open Scandal.ExternalWorld.OrderedRelay in
#print axioms oldest_judgment_correct
open Scandal.ExternalWorld.OrderedRelay in
#print axioms oldest_judgment_responsive
open Scandal.ExternalWorld.OrderedRelay in
#print axioms fresh_ordered_relay
open Scandal.ExternalWorld.OrderedRelay in
#print axioms flipped_oldest_judgment_correct
open Scandal.ExternalWorld.OrderedRelay in
#print axioms freshness_not_in_state
open Scandal.ExternalWorld.OrderedRelay in
#print axioms no_judgment_serves_both_rules
open Scandal.ExternalWorld.OrderedRelay in
#print axioms fresh_entry
open Scandal.ExternalWorld.OrderedRelay in
#print axioms something_persists
open Scandal.ExternalWorld.Trace in
#print axioms labels_are_free
open Scandal.ExternalWorld.Trace in
#print axioms trace_need_not_be_spatial
open Scandal.ExternalWorld.Trace in
#print axioms trace_may_be_part_of_subject
