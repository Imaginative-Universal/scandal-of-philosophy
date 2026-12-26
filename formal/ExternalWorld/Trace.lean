/-!
# The trace argument

Entry: `external-world`. Claims `external-world-c4`, `c5`, `c7`, `c8`, `c10`.
Problems `external-world-p1`, `p4`, `p5`. Core Lean 4, no libraries.

The entry argues: (K) I know something of the temporal order of my own past
states. (T) Knowledge of a past order requires a trace, something that
persisted in the meantime and whose present condition depends lawfully on
what happened. (F) No representation of mine is a trace. So something exists
that is not one of my representations, persists, and stands in lawful
relations to them.

Part 1 states the argument with its terms left uninterpreted. Its results
are simple, and each docstring says how simple.

Part 2 asks what supports premise T. The entry's support is a condition on
knowledge: the present judgment must be responsive to the past fact. Part 2
models a system that changes over time and proves two things. If the state at
each moment is fixed by the state just before, a responsive judgment requires
that the total state at every moment in between still determine the fact. And
this does not require that any one thing last from one moment to the next.

What the file does not show. Part 1 does not show that the premises are true.
In Part 1 "lawful" is a property of one thing, so the relation to my
representations that the entry's conclusion speaks of is not represented.
Part 2 treats a judgment as a predicate of the total state and takes the
system to be deterministic. "The past" is one yes-or-no fact about how things
stood at moment 0. No order among past states is represented, although
premise K speaks of their order. Part 3 takes a "thing" to be whatever the
state says exists. In its model the content that is handed on never changes,
and nothing persists there only because a content is not counted as a thing.
Whether a succession of momentary things under a law is a possibility the
skeptic may appeal to, and whether such a succession, or the content it hands
on, should itself be counted as a persisting thing, are questions the file
leaves open. Nothing in the file bears on `c8` or `c10`, and `p5` is open.

An earlier version was audited blind on December 26, 2026. The audit found
that its last model did not connect things with states, that a definition
named "carries" mentioned no carrier, and that several results were weaker
than their names. This version was written in response.
-/

namespace Scandal.ExternalWorld.Trace

/-! ## Part 1. The argument with its terms uninterpreted -/

/-- A reading assigns extensions to the argument's terms. Nothing is assumed
about them. In particular `KnowsPastOrder` is a bare proposition with no
internal structure, and `BeliefInTrace` has no stated connection with being a
trace. -/
structure Reading where
  Thing : Type
  /-- `x` is one of my representations. -/
  Rep : Thing → Prop
  /-- `x` persisted in the meantime. -/
  Persists : Thing → Prop
  /-- The present condition of `x` depends lawfully on what happened. -/
  Lawful : Thing → Prop
  /-- I know something of the temporal order of my own past states. -/
  KnowsPastOrder : Prop
  /-- `x` is a belief that there is a trace. -/
  BeliefInTrace : Thing → Prop

namespace Reading

variable (r : Reading)

/-- A trace: something that persisted and whose condition depends lawfully on
what happened. -/
def IsTrace (x : r.Thing) : Prop := r.Persists x ∧ r.Lawful x

/-- Premise K. -/
def K : Prop := r.KnowsPastOrder

/-- Premise T, as a material conditional: if I know the past order, a trace
exists. -/
def T : Prop := r.KnowsPastOrder → ∃ x, r.IsTrace x

/-- Premise F: no representation is a trace. -/
def F : Prop := ∀ x, r.Rep x → ¬ r.IsTrace x

/-- The premise that Stroud's move would put in place of T: if I know the
past order, there is a representation that is a belief in a trace. This is a
different premise from T. Neither implies the other. -/
def TBelief : Prop := r.KnowsPastOrder → ∃ x, r.Rep x ∧ r.BeliefInTrace x

/-- The conclusion: something is not a representation, persists, and is
lawful. -/
def Conclusion : Prop := ∃ x, ¬ r.Rep x ∧ r.Persists x ∧ r.Lawful x

end Reading

/-- `p1`, first half. The argument is valid. The proof is two steps: T with K
gives a trace, and F says it is not a representation. All the content is in
the premises, and T asserts the existence of the trace outright. -/
theorem trace_argument (r : Reading) (hK : r.K) (hT : r.T) (hF : r.F) :
    r.Conclusion :=
  let ⟨x, hx⟩ := hT hK
  ⟨x, fun hRep => hF x hRep hx, hx.1, hx.2⟩

/-- Given F, the conclusion says exactly that a trace exists. So any reading
in which F holds and the conclusion fails has no traces at all. The three
readings below that drop one premise are of that kind when they keep F, and
this is forced by the logic. -/
theorem conclusion_iff_trace_exists (r : Reading) (hF : r.F) :
    r.Conclusion ↔ ∃ x, r.IsTrace x :=
  ⟨fun ⟨x, _, hP, hL⟩ => ⟨x, hP, hL⟩,
   fun ⟨x, hx⟩ => ⟨x, fun hRep => hF x hRep hx, hx.1, hx.2⟩⟩

/-- `p1`, second half. With `TBelief` in place of T the conclusion does not
follow. The reading has one thing, a representation that is a belief in a
trace, and nothing persists. The result is close to immediate, because
`TBelief` does not mention traces. -/
theorem belief_in_trace_does_not_suffice :
    ∃ r : Reading, r.K ∧ r.TBelief ∧ r.F ∧ ¬ r.Conclusion :=
  ⟨{ Thing := Unit, Rep := fun _ => True, Persists := fun _ => False,
     Lawful := fun _ => False, KnowsPastOrder := True,
     BeliefInTrace := fun _ => True },
   trivial, fun _ => ⟨(), trivial, trivial⟩, fun _ _ h => h.1,
   fun ⟨_, hNotRep, _⟩ => hNotRep trivial⟩

/-- K cannot be dropped. T and F hold and the conclusion fails in a reading
with no knowledge of the past. T holds there because its antecedent is false. -/
theorem K_cannot_be_dropped : ∃ r : Reading, r.T ∧ r.F ∧ ¬ r.Conclusion :=
  ⟨{ Thing := Unit, Rep := fun _ => True, Persists := fun _ => False,
     Lawful := fun _ => False, KnowsPastOrder := False,
     BeliefInTrace := fun _ => False },
   fun h => h.elim, fun _ _ h => h.1, fun ⟨_, hNotRep, _⟩ => hNotRep trivial⟩

/-- T cannot be dropped. K and F hold and the conclusion fails in a reading
where the past is known and nothing persisted. -/
theorem T_cannot_be_dropped : ∃ r : Reading, r.K ∧ r.F ∧ ¬ r.Conclusion :=
  ⟨{ Thing := Unit, Rep := fun _ => True, Persists := fun _ => False,
     Lawful := fun _ => False, KnowsPastOrder := True,
     BeliefInTrace := fun _ => False },
   trivial, fun _ _ h => h.1, fun ⟨_, hNotRep, _⟩ => hNotRep trivial⟩

/-- F cannot be dropped. K and T hold and the conclusion fails in a reading
where a representation persists and serves as the trace. This is the
objection recorded under `c4` about standing beliefs and dispositions. -/
theorem F_cannot_be_dropped : ∃ r : Reading, r.K ∧ r.T ∧ ¬ r.Conclusion :=
  ⟨{ Thing := Unit, Rep := fun _ => True, Persists := fun _ => True,
     Lawful := fun _ => True, KnowsPastOrder := True,
     BeliefInTrace := fun _ => False },
   trivial, fun _ => ⟨(), trivial, trivial⟩, fun ⟨_, hNotRep, _⟩ => hNotRep trivial⟩

/-- The three things of the reading used for `p4`. -/
inductive Item where
  | impression
  | body
  | process

/-- `p4`. The premises say nothing about space or about the subject. In this
reading there are an impression, a body, and a process. The impression is the
only representation and the process is the only trace. The body is spatial
and the process is not, and the process is part of the subject. K, T, and F
hold.

This is immediate once one sees that no premise mentions space or the
subject, so the check adds little to that observation. -/
theorem premises_silent_on_space_and_subject :
    ∃ (r : Reading) (Spatial PartOfSubject : r.Thing → Prop),
      r.K ∧ r.T ∧ r.F ∧ (∃ x, Spatial x) ∧ (∃ x, r.IsTrace x) ∧
      ∀ x, r.IsTrace x → ¬ Spatial x ∧ PartOfSubject x ∧ ¬ r.Rep x :=
  ⟨{ Thing := Item, Rep := fun x => x = Item.impression,
     Persists := fun x => x = Item.process,
     Lawful := fun x => x = Item.process, KnowsPastOrder := True,
     BeliefInTrace := fun _ => False },
   fun x => x = Item.body, fun x => x = Item.process,
   trivial, fun _ => ⟨Item.process, rfl, rfl⟩,
   fun x hRep hTrace => (by
     have h1 : x = Item.impression := hRep
     have h2 : x = Item.process := hTrace.1
     rw [h1] at h2
     cases h2),
   ⟨Item.body, rfl⟩, ⟨Item.process, rfl, rfl⟩,
   fun x hTrace => (by
     have h2 : x = Item.process := hTrace.1
     refine ⟨fun hS => ?_, h2, fun hRep => ?_⟩
     · have h1 : x = Item.body := hS
       rw [h1] at h2
       cases h2
     · have h1 : x = Item.impression := hRep
       rw [h1] at h2
       cases h2)⟩

/-! ## Part 2. What the condition on knowledge requires

A history gives the total state of things at each moment, as a function of
how things stood at moment 0. So the system is deterministic. A fact `F`
concerns moment 0. A judgment `J` is a predicate of the total state at a
later moment `k`.
-/

/-- Histories over a space of total states. -/
structure Dynamics (State : Type) where
  state : State → Nat → State
  start : ∀ a, state a 0 = a

variable {State : Type}

/-- The judgment `J` at moment `k` is correct about the fact `F`: in every
history the judgment holds at `k` exactly if the fact held at moment 0. -/
def Correct (d : Dynamics State) (F J : State → Prop) (k : Nat) : Prop :=
  ∀ a, J (d.state a k) ↔ F a

/-- The judgment `J` at moment `k` is responsive to the fact `F`: two
histories with the same judgment at `k` have the same fact at moment 0. Had
the fact been otherwise, the judgment would have been otherwise.

This is weaker than correctness. A judgment that is wrong in every history is
responsive too, and if the fact is the same in every history then every
judgment is responsive to it. With excluded middle those are the only other
cases (`responsive_classification`, at the end of this file), so
responsiveness adds to correctness only the judgment that is always wrong
and the fact that never varies. The theorems below assume only
responsiveness, so they hold for correct judgments as well. -/
def Responsive (d : Dynamics State) (F J : State → Prop) (k : Nat) : Prop :=
  ∀ a b, (J (d.state a k) ↔ J (d.state b k)) → (F a ↔ F b)

/-- A correct judgment is responsive. -/
theorem correct_is_responsive (d : Dynamics State) (F J : State → Prop)
    (k : Nat) (h : Correct d F J k) : Responsive d F J k :=
  fun a b hJ => ((h a).symm.trans hJ).trans (h b)

/-- Locality in time: the state at each moment is fixed by the state at the
moment before. The rule that fixes it may differ from moment to moment.
Nothing acts across a gap in time. Nothing spatial is meant. -/
def LocalInTime (d : Dynamics State) : Prop :=
  ∃ step : Nat → State → State, ∀ a n, d.state a (n + 1) = step n (d.state a n)

/-- The total state at moment `j` retains the fact `F`: histories in the same
state at `j` have the same fact at moment 0. This says that the information
has not been lost from the state as a whole. It names no thing that holds
the information. -/
def Retains (d : Dynamics State) (F : State → Prop) (j : Nat) : Prop :=
  ∀ a b, d.state a j = d.state b j → (F a ↔ F b)

/-- Under locality in time, histories that coincide at one moment coincide
ever after. -/
theorem local_agreement (d : Dynamics State) (hLocal : LocalInTime d)
    (a b : State) (j : Nat) (h : d.state a j = d.state b j) :
    ∀ m, d.state a (j + m) = d.state b (j + m) := by
  cases hLocal with
  | intro step hstep =>
    intro m
    induction m with
    | zero => exact h
    | succ m ih =>
      show d.state a (j + m + 1) = d.state b (j + m + 1)
      rw [hstep a (j + m), hstep b (j + m), ih]

/-- The retention theorem. Under locality in time, if a judgment at moment
`k` is responsive to a fact about moment 0, then the total state at every
moment up to `k` retains that fact. Once the information is lost from the
state it cannot come back. For `j = k` locality is not used, and for `j = 0`
the claim is trivial. -/
theorem responsive_needs_retention (d : Dynamics State) (hLocal : LocalInTime d)
    (F J : State → Prop) (k : Nat) (hResp : Responsive d F J k) :
    ∀ j, j ≤ k → Retains d F j := by
  intro j hjk a b hj
  apply hResp
  have h := local_agreement d hLocal a b j hj (k - j)
  rw [Nat.add_sub_cancel' hjk] at h
  rw [h]

/-- The same theorem read the other way. Under locality in time, if the
state at some moment `j` does not retain the fact, then no judgment at any
later moment is responsive to it, whatever the judgment is. This bears on
`c5`: where nothing retains the past, a belief about the past is not
responsive to it. -/
theorem lost_fact_admits_no_responsive_judgment (d : Dynamics State)
    (hLocal : LocalInTime d) (F : State → Prop) (j k : Nat) (hjk : j ≤ k)
    (hLost : ¬ Retains d F j) : ∀ J : State → Prop, ¬ Responsive d F J k :=
  fun J hResp => hLost (responsive_needs_retention d hLocal F J k hResp j hjk)

/-- The hypothesis of the last theorem can be met. In this system the state
is `false` at every moment after the first, whatever it was at the start. The
system is local in time, the state at moment 1 does not retain how things
stood at moment 0, and so no judgment at moment 1 or later is responsive to
that fact. -/
theorem erasing_system :
    ∃ d : Dynamics Bool, LocalInTime d ∧ ¬ Retains d (fun s => s = true) 1 ∧
      ∀ (J : Bool → Prop) (k : Nat), 1 ≤ k →
        ¬ Responsive d (fun s => s = true) J k := by
  let d : Dynamics Bool :=
    { state := fun a n => if n = 0 then a else false, start := fun _ => rfl }
  have hLocal : LocalInTime d := ⟨fun _ _ => false, fun _ _ => rfl⟩
  have hLost : ¬ Retains d (fun s => s = true) 1 := by
    intro hRet
    have h := (hRet true false rfl).mp rfl
    exact Bool.noConfusion h
  exact ⟨d, hLocal, hLost, fun J k hk =>
    lost_fact_admits_no_responsive_judgment d hLocal _ 1 k hk hLost J⟩

/-- Locality in time cannot be dropped from the retention theorem. In this
system the state at moment 1 is `false` in every history, and the state at
moment 2 again equals the state at moment 0. The system is not local in
time. A judgment at moment 2 is correct about the fact, and the state at
moment 1 does not retain it. Russell called action across a gap in time
mnemic causation, and the entry lists it as one way to deny premise T. -/
theorem locality_cannot_be_dropped :
    ∃ (d : Dynamics Bool) (F J : Bool → Prop),
      ¬ LocalInTime d ∧ Correct d F J 2 ∧ ¬ Retains d F 1 := by
  let d : Dynamics Bool :=
    { state := fun a n => if n = 1 then false else a, start := fun _ => rfl }
  have hCorrect : Correct d (fun s => s = true) (fun s => s = true) 2 :=
    fun _ => Iff.rfl
  have hLost : ¬ Retains d (fun s => s = true) 1 := by
    intro hRet
    have h := (hRet true false rfl).mp rfl
    exact Bool.noConfusion h
  exact ⟨d, fun s => s = true, fun s => s = true,
    fun hLocal => hLost (responsive_needs_retention d hLocal _ _ 2
      (correct_is_responsive d _ _ 2 hCorrect) 1 (Nat.le_succ 1)),
    hCorrect, hLost⟩

/-- Responsiveness restricted to a class `C` of histories, the relevant
alternatives: two histories in `C` with the same judgment at `k` have the same
fact at moment 0. With `C` true of every history this is `Responsive`. -/
def ResponsiveOn (d : Dynamics State) (C F J : State → Prop) (k : Nat) : Prop :=
  ∀ a b, C a → C b → (J (d.state a k) ↔ J (d.state b k)) → (F a ↔ F b)

/-- Retention restricted to a class `C` of histories. -/
def RetainsOn (d : Dynamics State) (C F : State → Prop) (j : Nat) : Prop :=
  ∀ a b, C a → C b → d.state a j = d.state b j → (F a ↔ F b)

/-- The retention theorem for a class of relevant alternatives. The proof is
the same, because it uses only the two histories in hand. So the theorem does
not depend on taking responsiveness over every pair of histories. -/
theorem responsive_needs_retention_on (d : Dynamics State)
    (hLocal : LocalInTime d) (C F J : State → Prop) (k : Nat)
    (hResp : ResponsiveOn d C F J k) : ∀ j, j ≤ k → RetainsOn d C F j := by
  intro j hjk a b ha hb hj
  apply hResp a b ha hb
  have h := local_agreement d hLocal a b j hj (k - j)
  rw [Nat.add_sub_cancel' hjk] at h
  rw [h]

/-! ## Part 3. Retention without a persisting thing

A world adds things to a system. Which things exist at a moment, and what
each one holds, is fixed by the state at that moment. Conversely the state is
nothing over and above which things exist and what they hold.
-/

/-- A system that is local in time, together with its things. -/
structure World where
  State : Type
  dyn : Dynamics State
  isLocal : LocalInTime dyn
  Thing : Type
  /-- The thing `x` exists in the state `s`. -/
  existsIn : State → Thing → Prop
  /-- What the thing `x` holds in the state `s`. -/
  content : State → Thing → Bool
  /-- Two states with the same things holding the same contents are one
  state. -/
  ext : ∀ s s', (∀ x, existsIn s x ↔ existsIn s' x) →
    (∀ x, existsIn s x → content s x = content s' x) → s = s'

/-- In the history that starts from `a`, the thing `x` exists at moment `n`. -/
def World.ExistsAt (w : World) (a : w.State) (x : w.Thing) (n : Nat) : Prop :=
  w.existsIn (w.dyn.state a n) x

/-- In the history that starts from `a`, the thing `x` persists: it exists at
two different moments. -/
def World.Persists (w : World) (a : w.State) (x : w.Thing) : Prop :=
  ∃ m n, m ≠ n ∧ w.ExistsAt a x m ∧ w.ExistsAt a x n

/-- The relay world. A state is a pair: the number of the one thing that now
exists, and the yes-or-no content it holds. At each step that thing is
replaced by the next-numbered thing, which holds the same content. -/
@[reducible] def relayWorld : World where
  State := Nat × Bool
  dyn := { state := fun a n => (a.1 + n, a.2), start := fun _ => rfl }
  isLocal := ⟨fun _ s => (s.1 + 1, s.2), fun _ _ => rfl⟩
  Thing := Nat
  existsIn := fun s x => x = s.1
  content := fun s _ => s.2
  ext := by
    intro s s' hE hC
    cases s with
    | mk i v =>
      cases s' with
      | mk i' v' =>
        have h1 : i = i' := (hE i).mp rfl
        have h2 : v = v' := hC i rfl
        rw [h1, h2]

/-- The fact about moment 0 in the relay world: the thing that existed then
held the content `true`. -/
def relayFact (a : Nat × Bool) : Prop := a.2 = true

/-- The judgment in the relay world: the thing that now exists holds `true`. -/
def relayJudgment (s : Nat × Bool) : Prop := s.2 = true

/-- Retention does not require a persisting thing. In the relay world the
judgment at every moment is correct about the fact about moment 0. At every
moment exactly one thing exists. The state changes at every step. And in no
history does any thing exist at two different moments.

So the condition on knowledge, with locality in time, is met in a world where
each thing lasts for one moment and hands its content to the next. What stays
the same from moment to moment is the content, which is not one of the
world's things. -/
theorem relay :
    (∀ k, Correct relayWorld.dyn relayFact relayJudgment k) ∧
    (∀ a n, ∃ x, relayWorld.ExistsAt a x n ∧
      ∀ y, relayWorld.ExistsAt a y n → y = x) ∧
    (∀ a n, relayWorld.dyn.state a (n + 1) ≠ relayWorld.dyn.state a n) ∧
    (∀ a x, ¬ relayWorld.Persists a x) := by
  refine ⟨fun _ _ => Iff.rfl, fun a n => ⟨a.1 + n, rfl, fun _ hy => hy⟩, ?_, ?_⟩
  · intro a n h
    have h1 : a.1 + n + 1 = a.1 + n := congrArg Prod.fst h
    exact Nat.succ_ne_self _ h1
  · intro a x ⟨m, n, hne, hm, hn⟩
    have hm' : x = a.1 + m := hm
    have hn' : x = a.1 + n := hn
    exact hne (Nat.add_left_cancel (hm'.symm.trans hn'))

/-- In the relay world, whatever exists at a moment holds the content that
the thing at moment 0 held. On a view on which a thing's persisting consists
in a series of momentary stages, each fixed by the one before, this series
counts as one persisting thing, and premise T holds in the relay world. The
definition `World.Persists` takes the other side of that dispute: it requires
one and the same thing at two moments. -/
theorem relay_content_is_constant :
    ∀ (a : Nat × Bool) (n x : Nat), relayWorld.ExistsAt a x n →
      relayWorld.content (relayWorld.dyn.state a n) x = relayWorld.content a a.1 :=
  fun _ _ _ _ => rfl

/-- The relay world as a reading of the argument in Part 1. A thing persists
if it exists at two moments of the history from `a`. Every thing is counted
as lawful, which favors the conclusion. Knowing the past order is read as: at
every moment the judgment is correct about the fact about moment 0. Which
things are representations is left open as `Rep`. -/
def relayReading (a : Nat × Bool) (Rep : Nat → Prop) : Reading where
  Thing := Nat
  Rep := Rep
  Persists := fun x => relayWorld.Persists a x
  Lawful := fun _ => True
  KnowsPastOrder := ∀ k, Correct relayWorld.dyn relayFact relayJudgment k
  BeliefInTrace := fun _ => False

/-- In the relay world, on that reading, K and F hold and T and the
conclusion fail, whichever things are counted as representations. F holds
vacuously: nothing persists, so nothing is a trace. By
`conclusion_iff_trace_exists` that is forced in any reading where F holds and
the conclusion fails. K here is correctness about one yes-or-no fact, with no
order among past states.

This connects Part 3 with Part 1. It shows that premise T does not follow
from K when K is read as correct judgment about the past, even given locality
in time. It does not show that this reading of K is the right one. A defender
of T can reply that such judgment is not knowledge, or that the succession of
momentary things is itself the persisting thing. -/
theorem relay_reading (a : Nat × Bool) (Rep : Nat → Prop) :
    (relayReading a Rep).K ∧ (relayReading a Rep).F ∧
    ¬ (relayReading a Rep).T ∧ ¬ (relayReading a Rep).Conclusion := by
  have hK : (relayReading a Rep).K := relay.1
  have hNoTrace : ∀ x, ¬ (relayReading a Rep).IsTrace x :=
    fun x h => relay.2.2.2 a x h.1
  exact ⟨hK, fun x _ => hNoTrace x,
    fun hT => let ⟨x, hx⟩ := hT hK; hNoTrace x hx,
    fun ⟨x, _, hP, hL⟩ => hNoTrace x ⟨hP, hL⟩⟩

/-- What responsiveness comes to. A judgment is responsive to a fact exactly
when the fact is the same in every history, or the judgment is correct, or
the denial of the judgment is correct. The statement is from the first audit
by another company's model, whose proof did not compile. The proof is by the
session that keeps these files, and it uses excluded middle. -/
theorem responsive_classification (d : Dynamics State) (F J : State → Prop)
    (k : Nat) :
    Responsive d F J k ↔
      ((∀ a b, F a ↔ F b) ∨ Correct d F J k ∨
        Correct d F (fun s => ¬ J s) k) := by
  constructor
  · intro hR
    by_cases hconst : ∀ a b, F a ↔ F b
    · exact Or.inl hconst
    · have ⟨a0, hrest⟩ := Classical.not_forall.mp hconst
      have ⟨b0, hab⟩ := Classical.not_forall.mp hrest
      have key : ∃ a1 b1, F a1 ∧ ¬ F b1 := by
        by_cases ha : F a0
        · exact ⟨a0, b0, ha, fun hb => hab ⟨fun _ => hb, fun _ => ha⟩⟩
        · by_cases hb : F b0
          · exact ⟨b0, a0, hb, ha⟩
          · exact (hab ⟨fun h => (ha h).elim, fun h => (hb h).elim⟩).elim
      obtain ⟨a1, b1, ha1, hb1⟩ := key
      by_cases hJ : J (d.state a1 k)
      · refine Or.inr (Or.inl ?_)
        intro c
        constructor
        · intro hc
          exact (hR c a1 ⟨fun _ => hJ, fun _ => hc⟩).mpr ha1
        · intro hFc
          apply Classical.byContradiction
          intro hnc
          have hJb : ¬ J (d.state b1 k) := fun hjb =>
            hb1 ((hR a1 b1 ⟨fun _ => hjb, fun _ => hJ⟩).mp ha1)
          exact hb1 ((hR c b1 ⟨fun h => (hnc h).elim, fun h => (hJb h).elim⟩).mp hFc)
      · refine Or.inr (Or.inr ?_)
        intro c
        constructor
        · intro hnc
          exact (hR c a1 ⟨fun h => (hnc h).elim, fun h => (hJ h).elim⟩).mpr ha1
        · intro hFc hc
          have hJb : J (d.state b1 k) := Classical.byContradiction fun hnjb =>
            hb1 ((hR a1 b1 ⟨fun h => (hJ h).elim, fun h => (hnjb h).elim⟩).mp ha1)
          exact hb1 ((hR c b1 ⟨fun _ => hJb, fun _ => hc⟩).mp hFc)
  · rintro (hc | hc | hc)
    · intro a b _; exact hc a b
    · intro a b h; exact (hc a).symm.trans (h.trans (hc b))
    · intro a b h
      have h' : (¬ J (d.state a k)) ↔ (¬ J (d.state b k)) :=
        ⟨fun hn hj => hn (h.mpr hj), fun hn hj => hn (h.mp hj)⟩
      exact (hc a).symm.trans (h'.trans (hc b))

end Scandal.ExternalWorld.Trace

/-! ## Axiom report

Printed on every build, so the logic each result rests on is on record.
-/

open Scandal.ExternalWorld.Trace in
#print axioms trace_argument
open Scandal.ExternalWorld.Trace in
#print axioms conclusion_iff_trace_exists
open Scandal.ExternalWorld.Trace in
#print axioms belief_in_trace_does_not_suffice
open Scandal.ExternalWorld.Trace in
#print axioms K_cannot_be_dropped
open Scandal.ExternalWorld.Trace in
#print axioms T_cannot_be_dropped
open Scandal.ExternalWorld.Trace in
#print axioms F_cannot_be_dropped
open Scandal.ExternalWorld.Trace in
#print axioms premises_silent_on_space_and_subject
open Scandal.ExternalWorld.Trace in
#print axioms correct_is_responsive
open Scandal.ExternalWorld.Trace in
#print axioms responsive_needs_retention
open Scandal.ExternalWorld.Trace in
#print axioms lost_fact_admits_no_responsive_judgment
open Scandal.ExternalWorld.Trace in
#print axioms erasing_system
open Scandal.ExternalWorld.Trace in
#print axioms locality_cannot_be_dropped
open Scandal.ExternalWorld.Trace in
#print axioms responsive_needs_retention_on
open Scandal.ExternalWorld.Trace in
#print axioms relay
open Scandal.ExternalWorld.Trace in
#print axioms relay_content_is_constant
open Scandal.ExternalWorld.Trace in
#print axioms relay_reading
open Scandal.ExternalWorld.Trace in
#print axioms responsive_classification
