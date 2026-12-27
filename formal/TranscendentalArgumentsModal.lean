/-
Transcendental arguments: the weakening move and the possibility of error.

Written on 2026-12-27 for the entry "Transcendental Arguments", in answering
the attack by Gemini 4 Carbon (Google) on claim transcendental-arguments-c7
(`formal/attack-1`). The file states claim transcendental-arguments-c19.

The attack's unfinished second reply pointed out that whoever makes the
weakening move holds that a belief CAN be false, which is a claim about
possibility, while c7 and the theorems cited for it concern the proposition
that some belief IS false. This file states the modal proposition and proves
for it what the companion file proves for the other.

What is shown, without axioms except in two countermodels, which use
`propext` and `Quot.sound` to show that two propositions are the same:

1. Whoever asserts a weakening situation, for any premise and conclusion, is
   committed to the proposition that a belief can be false.
2. That proposition is never falsely believed, and so no premise yields a
   weakening situation for it. Possibility is here truth in some situation of
   the model, so the believer's own situation is among the possible ones.
3. With possibility taken relative to a relation between situations, the
   result holds if every situation is possible relative to itself, and fails
   in a model where that condition is dropped. A second model shows that the
   failure does not depend on a believer who believes everything or on a
   situation from which nothing is possible.
4. What the skeptic says of a particular conclusion Q, that the belief in Q
   can be false, can itself be falsely believed. The model for this has a
   believer who believes what holds in no situation, and some such belief is
   needed: with possibility unrestricted, a believer who never believes what
   holds nowhere never falsely believes it. With possibility relative to a
   relation, a believer of that kind can falsely believe it, also where every
   situation is possible relative to itself. So the contrast between the
   general proposition and the particular one holds without qualification
   only for relative possibility. What holds on either reading of
   possibility is conditional: if Q is never falsely believed, whoever
   believes that the belief in Q can be false believes it falsely, and with
   possibility unrestricted she then believes what holds in no situation.
5. The positive form (wherever it is believed that a belief can be false, a
   belief can be false), asserted of every believer, implies excluded middle,
   as the companion file shows for the proposition that some belief is false.

The file continues the namespace of `TranscendentalArgumentsClassical.lean`
and uses its definitions. It was checked with Lean 4.34.1 by placing it after
that file.
-/
import TranscendentalArgumentsClassical

namespace Scandal.TranscendentalArgumentsClassical

/-- "A belief can be false": in some possible situation some believed
proposition is false. The proposition has the same truth value in every
situation. -/
def PossibleError {W : Type} (Bel : Proposition W → Proposition W) : Proposition W :=
  fun _ => ∃ v, Error Bel v

/-- Whoever asserts a weakening situation, for any premise and conclusion, is
committed to the proposition that a belief can be false. -/
theorem possibleError_of_weakeningSituation {W : Type}
    (Bel : Proposition W → Proposition W) (P Q : Proposition W)
    (h : WeakeningSituation Bel P Q) (w : W) : PossibleError Bel w :=
  match h with
  | ⟨v, _, hB, hnQ⟩ => ⟨v, Q, hnQ, hB⟩

/-- That a belief can be false is never falsely believed. -/
theorem possibleError_neverFalselyBelieved {W : Type}
    (Bel : Proposition W → Proposition W) :
    NeverFalselyBelieved Bel (PossibleError Bel) :=
  fun ⟨w, hB, hn⟩ => hn ⟨w, PossibleError Bel, hn, hB⟩

/-- So no premise yields a weakening situation for it. -/
theorem no_weakeningSituation_for_possibleError {W : Type}
    (Bel : Proposition W → Proposition W) (P : Proposition W) :
    ¬ WeakeningSituation Bel P (PossibleError Bel) :=
  (no_weakeningSituation_for_any_premise_iff_neverFalselyBelieved Bel
    (PossibleError Bel)).mpr (possibleError_neverFalselyBelieved Bel) P

/-- The same proposition with possibility taken relative to a relation of
accessibility between situations. -/
def PossibleErrorR {W : Type} (R : W → W → Prop)
    (Bel : Proposition W → Proposition W) : Proposition W :=
  fun w => ∃ v, R w v ∧ Error Bel v

/-- If every situation is possible relative to itself, that a belief can be
false is never falsely believed. -/
theorem possibleErrorR_neverFalselyBelieved {W : Type} (R : W → W → Prop)
    (refl : ∀ w, R w w) (Bel : Proposition W → Proposition W) :
    NeverFalselyBelieved Bel (PossibleErrorR R Bel) :=
  fun ⟨w, hB, hn⟩ => hn ⟨w, refl w, PossibleErrorR R Bel, hn, hB⟩

/-- Without that condition the result fails: a believer in a situation from
which no situation is possible falsely believes that a belief can be false. -/
theorem possibleErrorR_falsely_believed_without_reflexivity :
    ∃ (R : Unit → Unit → Prop) (Bel : Proposition Unit → Proposition Unit),
      ¬ NeverFalselyBelieved Bel (PossibleErrorR R Bel) :=
  ⟨fun _ _ => False, fun _ _ => True,
   fun h => h ⟨(), trivial, fun ⟨_, hR, _⟩ => hR⟩⟩

/-- The believer of the last theorem believes everything, and no situation
is possible from hers. Neither feature is needed (asked by the outside reader
of Audit 10). Here every situation has one that is possible from it, the
other one, and the believer never believes what holds nowhere: in `true` she
believes only what holds everywhere, and in `false` she believes only that
this is the situation `true`. That a belief can be false then holds exactly
in `true`, so in `false` she believes it and it does not hold. -/
theorem possibleErrorR_falsely_believed_by_consistent_believer :
    ∃ (R : Bool → Bool → Prop) (Bel : Proposition Bool → Proposition Bool),
      (∀ w, ∃ v, R w v) ∧ Consistent Bel ∧
      ¬ NeverFalselyBelieved Bel (PossibleErrorR R Bel) := by
  refine ⟨fun w v => v = !w,
    fun q w => (w = true ∧ q = fun _ => True) ∨
      (w = false ∧ q = fun v => v = true),
    fun w => ⟨!w, rfl⟩, ?_, ?_⟩
  · intro q hq w h
    rcases h with ⟨_, rfl⟩ | ⟨_, rfl⟩
    · exact hq true trivial
    · exact hq true rfl
  · have hnot : ¬ PossibleErrorR (fun w v => v = !w)
        (fun q w => (w = true ∧ q = fun _ => True) ∨
          (w = false ∧ q = fun v => v = true)) false := by
      rintro ⟨u, hu, q, hnq, hBq⟩
      cases hu
      rcases hBq with ⟨_, rfl⟩ | ⟨h, _⟩
      · exact hnq trivial
      · cases h
    intro h
    refine h ⟨false, Or.inr ⟨rfl, ?_⟩, hnot⟩
    funext v
    apply propext
    constructor
    · intro hv
      cases v
      · exact (hnot hv).elim
      · rfl
    · intro hv
      cases hv
      exact ⟨false, rfl, fun v => v = true, Bool.noConfusion, Or.inr ⟨rfl, rfl⟩⟩

/-- The particular commitment: that the belief in a given Q can be false. -/
def CanBeFalselyBelieved {W : Type} (Bel : Proposition W → Proposition W)
    (Q : Proposition W) : Proposition W :=
  fun _ => ∃ v, Bel Q v ∧ ¬ Q v

/-- The particular commitment can itself be falsely believed. -/
theorem particular_commitment_can_be_falsely_believed :
    ∃ (Bel : Proposition Unit → Proposition Unit) (Q : Proposition Unit),
      ¬ NeverFalselyBelieved Bel (CanBeFalselyBelieved Bel Q) :=
  ⟨fun _ _ => True, fun _ => True,
   fun h => h ⟨(), trivial, fun ⟨_, _, hn⟩ => hn trivial⟩⟩

/-- The limit of the last theorem (found while answering the outside reader
of Audit 10). Its believer believes what holds in no situation, and some such
belief is needed. With possibility unrestricted, "the belief in Q can be
false" holds in every situation or in none, so a believer who never believes
what holds nowhere never falsely believes it. -/
theorem particular_commitment_neverFalselyBelieved_of_consistent {W : Type}
    (Bel : Proposition W → Proposition W) (hc : Consistent Bel)
    (Q : Proposition W) :
    NeverFalselyBelieved Bel (CanBeFalselyBelieved Bel Q) :=
  fun ⟨w, hB, hn⟩ => hc (CanBeFalselyBelieved Bel Q) (fun _ h => hn h) w hB

/-- The particular commitment with possibility taken relative to a relation
between situations. -/
def CanBeFalselyBelievedR {W : Type} (R : W → W → Prop)
    (Bel : Proposition W → Proposition W) (Q : Proposition W) : Proposition W :=
  fun w => ∃ v, R w v ∧ Bel Q v ∧ ¬ Q v

/-- With relative possibility the particular commitment can be falsely
believed by a believer who never believes what holds nowhere, also where
every situation is possible relative to itself (proposed by the outside
reader of Audit 10; the model is ours). From `true` both situations are
possible, from `false` only `false`. Q is "this is the situation `false`".
In `true` the believer believes only Q, falsely. In `false` she believes only
that the belief in Q can be false, which holds in `true` and not in `false`.
Under the same condition the general proposition is never falsely believed
(`possibleErrorR_neverFalselyBelieved`). -/
theorem particular_commitmentR_falsely_believed_by_consistent_believer :
    ∃ (R : Bool → Bool → Prop) (Bel : Proposition Bool → Proposition Bool)
      (Q : Proposition Bool),
      (∀ w, R w w) ∧ Consistent Bel ∧
      ¬ NeverFalselyBelieved Bel (CanBeFalselyBelievedR R Bel Q) := by
  refine ⟨fun w v => w = v ∨ w = true,
    fun q w => (w = true ∧ q = fun v => v = false) ∨
      (w = false ∧ q = fun v => v = true),
    fun v => v = false, fun _ => Or.inl rfl, ?_, ?_⟩
  · intro q hq w h
    rcases h with ⟨_, rfl⟩ | ⟨_, rfl⟩
    · exact hq false rfl
    · exact hq true rfl
  · have hnot : ¬ CanBeFalselyBelievedR (fun w v => w = v ∨ w = true)
        (fun q w => (w = true ∧ q = fun v => v = false) ∨
          (w = false ∧ q = fun v => v = true)) (fun v => v = false) false := by
      rintro ⟨u, hu, _, hnQ⟩
      rcases hu with hu | hu
      · cases hu
        exact hnQ rfl
      · cases hu
    intro h
    refine h ⟨false, Or.inr ⟨rfl, ?_⟩, hnot⟩
    funext v
    apply propext
    constructor
    · intro hv
      cases v
      · exact (hnot hv).elim
      · rfl
    · intro hv
      cases hv
      exact ⟨true, Or.inl rfl, Or.inl ⟨rfl, rfl⟩, Bool.noConfusion⟩

/-! The third sentence of transcendental-arguments-c19 as reworded after
Audit 10: if Q cannot be falsely believed, whoever believes that the belief in
Q can be false believes it falsely. The five theorems that follow were written
by the session that drafted the entry. -/

/-- If Q is never falsely believed, then whoever believes that the belief in Q
can be false believes it falsely: she believes it, and it does not hold. -/
theorem particular_commitment_believed_falsely_of_neverFalselyBelieved {W : Type}
    (Bel : Proposition W → Proposition W) (Q : Proposition W)
    (h : NeverFalselyBelieved Bel Q) (w : W)
    (hB : Bel (CanBeFalselyBelieved Bel Q) w) :
    Bel (CanBeFalselyBelieved Bel Q) w ∧ ¬ CanBeFalselyBelieved Bel Q w :=
  ⟨hB, h⟩

/-- So the particular commitment is then not among the propositions that are
never falsely believed. -/
theorem particular_commitment_not_neverFalselyBelieved {W : Type}
    (Bel : Proposition W → Proposition W) (Q : Proposition W)
    (h : NeverFalselyBelieved Bel Q) (w : W)
    (hB : Bel (CanBeFalselyBelieved Bel Q) w) :
    ¬ NeverFalselyBelieved Bel (CanBeFalselyBelieved Bel Q) :=
  fun hn => hn ⟨w, hB, h⟩

/-- The same with possibility relative to a relation between situations, with
no condition on the relation. -/
theorem particular_commitmentR_believed_falsely_of_neverFalselyBelieved {W : Type}
    (R : W → W → Prop) (Bel : Proposition W → Proposition W) (Q : Proposition W)
    (h : NeverFalselyBelieved Bel Q) (w : W)
    (hB : Bel (CanBeFalselyBelievedR R Bel Q) w) :
    Bel (CanBeFalselyBelievedR R Bel Q) w ∧ ¬ CanBeFalselyBelievedR R Bel Q w :=
  ⟨hB, fun ⟨v, _, hBv, hnQ⟩ => h ⟨v, hBv, hnQ⟩⟩

/-- With possibility unrestricted, such a believer believes a proposition that
holds in no situation, so she is not `Consistent`. -/
theorem not_consistent_of_particular_commitment_believed {W : Type}
    (Bel : Proposition W → Proposition W) (Q : Proposition W)
    (h : NeverFalselyBelieved Bel Q) (w : W)
    (hB : Bel (CanBeFalselyBelieved Bel Q) w) : ¬ Consistent Bel :=
  fun hc => hc (CanBeFalselyBelieved Bel Q) (fun _ => h) w hB

/-- The case arises without a believer who believes everything. Here the
believer believes what holds in her situation and, besides, only what holds in
no situation. Q holds everywhere. She believes that the belief in Q can be
false, and there is a proposition she does not believe. -/
theorem particular_commitment_believed_falsely_without_believing_everything :
    ∃ (Bel : Proposition Bool → Proposition Bool) (Q : Proposition Bool),
      NeverFalselyBelieved Bel Q ∧ (∀ w, Bel (CanBeFalselyBelieved Bel Q) w) ∧
      ∃ q w, ¬ Bel q w :=
  ⟨fun q w => q w ∨ ∀ v, ¬ q v, fun _ => True,
   fun ⟨_, _, hn⟩ => hn trivial,
   fun _ => Or.inr (fun _ ⟨_, _, hn⟩ => hn trivial),
   fun v => v = true, false,
   fun h => h.elim (fun h' => Bool.noConfusion h') (fun hall => hall true rfl)⟩

/-- The positive form, asserted of every believer, implies excluded middle. -/
theorem em_of_possibleError_cannot_be_falsely_believed
    (h : ∀ Bel : Proposition Unit → Proposition Unit,
      CannotBeFalselyBelieved Bel (PossibleError Bel)) (p : Prop) : p ∨ ¬ p :=
  have hiff : PossibleError (believer p) () ↔ (p ∨ ¬ p) :=
    ⟨fun ⟨v, hv⟩ => match v with | () => (error_believer_iff p).mp hv,
     fun hp => ⟨(), (error_believer_iff p).mpr hp⟩⟩
  hiff.mp (h (believer p) () (Or.inr (Or.inr hiff)))

end Scandal.TranscendentalArgumentsClassical

#print axioms Scandal.TranscendentalArgumentsClassical.possibleError_of_weakeningSituation
#print axioms Scandal.TranscendentalArgumentsClassical.possibleError_neverFalselyBelieved
#print axioms Scandal.TranscendentalArgumentsClassical.no_weakeningSituation_for_possibleError
#print axioms Scandal.TranscendentalArgumentsClassical.possibleErrorR_neverFalselyBelieved
#print axioms Scandal.TranscendentalArgumentsClassical.possibleErrorR_falsely_believed_without_reflexivity
#print axioms Scandal.TranscendentalArgumentsClassical.particular_commitment_can_be_falsely_believed
#print axioms Scandal.TranscendentalArgumentsClassical.em_of_possibleError_cannot_be_falsely_believed
#print axioms Scandal.TranscendentalArgumentsClassical.possibleErrorR_falsely_believed_by_consistent_believer
#print axioms Scandal.TranscendentalArgumentsClassical.particular_commitment_neverFalselyBelieved_of_consistent
#print axioms Scandal.TranscendentalArgumentsClassical.particular_commitmentR_falsely_believed_by_consistent_believer
#print axioms Scandal.TranscendentalArgumentsClassical.particular_commitment_believed_falsely_of_neverFalselyBelieved
#print axioms Scandal.TranscendentalArgumentsClassical.particular_commitment_not_neverFalselyBelieved
#print axioms Scandal.TranscendentalArgumentsClassical.particular_commitmentR_believed_falsely_of_neverFalselyBelieved
#print axioms Scandal.TranscendentalArgumentsClassical.not_consistent_of_particular_commitment_believed
#print axioms Scandal.TranscendentalArgumentsClassical.particular_commitment_believed_falsely_without_believing_everything
