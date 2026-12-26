/-
Scandal of Philosophy. Transcendental arguments: where classical logic is needed.

A companion to TranscendentalArguments.lean, which this file leaves unchanged.
That file reports, for each theorem, whether its proof uses the classical
axioms. A proof that uses them does not show that the theorem needs them. This
file settles the question for the five theorems concerned, in two parts.

Part 1 proves, with no axioms, a weaker form of each of the five. Where the
classical theorem concludes that Q holds, the weaker form concludes that Q is
not false.

Part 2 proves, with no axioms, that each of the five classical statements,
asserted for every belief operator, implies the law of excluded middle.

Part 3 proves the converse, with excluded middle taken as a hypothesis. So
each of the five, asserted for every belief operator, is equivalent to
excluded middle.

What the file does not show.

1. It does not show that any particular believer falls outside the theorems
   without classical logic. Part 2 uses an artificial belief operator, built
   from an arbitrary proposition p, and the statements are refuted only in the
   sense that asserting them of every operator yields "p or not p" for every p.
2. "No axioms" means the logic of Lean 4 with none of its three axioms
   (propext, Quot.sound, Classical.choice). That logic quantifies over all
   propositions at once, so nothing here answers the objection that such
   quantification is illegitimate.
3. Like the other file, this one concerns validity only. It says nothing about
   whether there are believers, or about what any of them believes.

The definitions below repeat those of TranscendentalArguments.lean, with the
set of situations written as an explicit argument, so that this file can be
checked on its own. That the two sets of definitions agree was checked
separately, by loading both files together and proving each pair equal by
reflexivity.
-/

namespace Scandal.TranscendentalArgumentsClassical

abbrev Proposition (W : Type) := W → Prop

def Valid {W : Type} (P Q : Proposition W) : Prop :=
  ∀ w, P w → Q w

def WeakeningSituation {W : Type} (Bel : Proposition W → Proposition W)
    (P Q : Proposition W) : Prop :=
  ∃ w, P w ∧ Bel Q w ∧ ¬ Q w

def CannotBeFalselyBelieved {W : Type} (Bel : Proposition W → Proposition W)
    (Q : Proposition W) : Prop :=
  ∀ w, Bel Q w → Q w

def Error {W : Type} (Bel : Proposition W → Proposition W) : Proposition W :=
  fun w => ∃ p : Proposition W, ¬ p w ∧ Bel p w

def Diverge {W : Type} (Bel : Proposition W → Proposition W) : Proposition W :=
  fun w => ∃ p : Proposition W, (p w ∧ ¬ Bel p w) ∨ (¬ p w ∧ Bel p w)

def Coincide {W : Type} (Bel : Proposition W → Proposition W) : Proposition W :=
  fun w => ∀ p : Proposition W, p w ↔ Bel p w

/-! ## Part 1. What holds with no axioms -/

section Constructive

variable {W : Type}

/-- Given the modest result, there is no weakening situation just in case the
conclusion is not false wherever the premise holds. -/
theorem no_weakeningSituation_iff_not_false (Bel : Proposition W → Proposition W)
    (P Q : Proposition W) (modest : Valid P (Bel Q)) :
    ¬ WeakeningSituation Bel P Q ↔ ∀ w, P w → ¬¬ Q w :=
  ⟨fun hn w hP hnQ => hn ⟨w, hP, modest w hP, hnQ⟩,
   fun h ⟨w, hP, _, hnQ⟩ => h w hP hnQ⟩

/-- There is no weakening situation for Q, whatever the premise, just in case
Q is not false wherever it is believed. -/
theorem no_weakeningSituation_for_any_premise_iff_not_false
    (Bel : Proposition W → Proposition W) (Q : Proposition W) :
    (∀ P : Proposition W, ¬ WeakeningSituation Bel P Q) ↔ ∀ w, Bel Q w → ¬¬ Q w :=
  ⟨fun h w hB hnQ => h (fun _ => True) ⟨w, trivial, hB, hnQ⟩,
   fun h _ ⟨w, _, hB, hnQ⟩ => h w hB hnQ⟩

/-- Where it is believed that some belief is false, it is not false that some
belief is false. -/
theorem error_not_false_where_believed (Bel : Proposition W → Proposition W) (w : W)
    (h : Bel (Error Bel) w) : ¬¬ Error Bel w :=
  fun hn => hn ⟨Error Bel, hn, h⟩

/-- No weakening situation exists for the proposition that some belief is
false. -/
theorem no_weakeningSituation_for_error (Bel : Proposition W → Proposition W)
    (P : Proposition W) : ¬ WeakeningSituation Bel P (Error Bel) :=
  fun ⟨w, _, hB, hn⟩ => error_not_false_where_believed Bel w hB hn

/-- Where it is believed that belief and truth differ somewhere, it is not
false that they do. -/
theorem diverge_not_false_where_believed (Bel : Proposition W → Proposition W) (w : W)
    (h : Bel (Diverge Bel) w) : ¬¬ Diverge Bel w :=
  fun hn => hn ⟨Diverge Bel, Or.inr ⟨hn, h⟩⟩

/-- No weakening situation exists for the proposition that belief and truth
differ somewhere. -/
theorem no_weakeningSituation_for_diverge (Bel : Proposition W → Proposition W)
    (P : Proposition W) : ¬ WeakeningSituation Bel P (Diverge Bel) :=
  fun ⟨w, _, hB, hn⟩ => diverge_not_false_where_believed Bel w hB hn

/-- Where it is believed that belief and truth differ somewhere, they do not
coincide. -/
theorem believed_divergence_excludes_coincide (Bel : Proposition W → Proposition W)
    (w : W) (hB : Bel (Diverge Bel) w) : ¬ Coincide Bel w :=
  fun h =>
    diverge_not_false_where_believed Bel w hB fun ⟨p, hp⟩ =>
      match hp with
      | Or.inl hl => hl.2 ((h p).mp hl.1)
      | Or.inr hr => hr.1 ((h p).mpr hr.2)

end Constructive

/-! ## Part 2. The classical statements imply excluded middle -/

/-- Excluded middle follows if every proposition that is not false is true. -/
theorem em_of_not_false_implies_true (dne : ∀ p : Prop, ¬¬ p → p) (p : Prop) : p ∨ ¬ p :=
  dne (p ∨ ¬ p) fun h => h (Or.inr fun hp => h (Or.inl hp))

/-- If, given the modest result, the absence of a weakening situation always
makes the argument valid, then excluded middle holds. -/
theorem em_of_valid_of_no_weakeningSituation
    (h : ∀ (Bel : Proposition Unit → Proposition Unit) (P Q : Proposition Unit),
      Valid P (Bel Q) → ¬ WeakeningSituation Bel P Q → Valid P Q) :
    ∀ p : Prop, p ∨ ¬ p :=
  em_of_not_false_implies_true fun p hnn =>
    h (fun _ _ => True) (fun _ => True) (fun _ => p) (fun _ _ => trivial)
      (fun ⟨_, _, _, hnp⟩ => hnn hnp) () trivial

/-- If a proposition for which no premise yields a weakening situation can
never be falsely believed, then excluded middle holds. -/
theorem em_of_cannot_be_falsely_believed_of_no_weakeningSituation
    (h : ∀ (Bel : Proposition Unit → Proposition Unit) (Q : Proposition Unit),
      (∀ P : Proposition Unit, ¬ WeakeningSituation Bel P Q) →
        CannotBeFalselyBelieved Bel Q) :
    ∀ p : Prop, p ∨ ¬ p :=
  em_of_not_false_implies_true fun p hnn =>
    h (fun _ _ => True) (fun _ => p) (fun _ ⟨_, _, _, hnp⟩ => hnn hnp) () trivial

/-- The belief operator used below, built from a proposition p. It counts q as
believed in three cases: p holds and q is false; q is equivalent to p; q is
equivalent to "p or not p". -/
def believer (p : Prop) : Proposition Unit → Proposition Unit :=
  fun q _ => (p ∧ ¬ q ()) ∨ (q () ↔ p) ∨ (q () ↔ (p ∨ ¬ p))

/-- For this believer, "some belief is false" is equivalent to "p or not p". -/
theorem error_believer_iff (p : Prop) : Error (believer p) () ↔ (p ∨ ¬ p) := by
  constructor
  · intro ⟨q, hnq, hB⟩
    cases hB with
    | inl h => exact Or.inl h.1
    | inr h =>
      cases h with
      | inl h => exact Or.inr fun hp => hnq (h.mpr hp)
      | inr h => exact Or.inr fun hp => hnq (h.mpr (Or.inl hp))
  · intro h
    cases h with
    | inl hp => exact ⟨fun _ => False, fun hf => hf, Or.inl ⟨hp, fun hf => hf⟩⟩
    | inr hnp => exact ⟨fun _ => p, hnp, Or.inr (Or.inl Iff.rfl)⟩

/-- This believer believes that some belief of hers is false. -/
theorem believer_believes_error (p : Prop) : believer p (Error (believer p)) () :=
  Or.inr (Or.inr (error_believer_iff p))

/-- If no believer can falsely believe that some belief of hers is false, then
excluded middle holds. -/
theorem em_of_error_cannot_be_falsely_believed
    (h : ∀ Bel : Proposition Unit → Proposition Unit,
      CannotBeFalselyBelieved Bel (Error Bel)) :
    ∀ p : Prop, p ∨ ¬ p :=
  fun p => (error_believer_iff p).mp (h (believer p) () (believer_believes_error p))

/-- If every believer who believes that some belief of hers is false has a
false belief other than that one, then excluded middle holds. -/
theorem em_of_believed_error_has_another_witness
    (h : ∀ (Bel : Proposition Unit → Proposition Unit) (w : Unit),
      Bel (Error Bel) w → ∃ p : Proposition Unit, ¬ p w ∧ Bel p w ∧ p ≠ Error Bel) :
    ∀ p : Prop, p ∨ ¬ p :=
  em_of_error_cannot_be_falsely_believed fun Bel w hB =>
    let ⟨q, hnq, hBq, _⟩ := h Bel w hB
    ⟨q, hnq, hBq⟩

/-- For the same believer, "belief and truth differ somewhere" is equivalent
to "p or not p". -/
theorem diverge_believer_iff (p : Prop) : Diverge (believer p) () ↔ (p ∨ ¬ p) := by
  constructor
  · intro ⟨q, hq⟩
    cases hq with
    | inl hl => exact Or.inr fun hp => hl.2 (Or.inr (Or.inl ⟨fun _ => hp, fun _ => hl.1⟩))
    | inr hr => exact (error_believer_iff p).mp ⟨q, hr.1, hr.2⟩
  · intro h
    have ⟨q, hnq, hB⟩ := (error_believer_iff p).mpr h
    exact ⟨q, Or.inr ⟨hnq, hB⟩⟩

/-- If no believer can falsely believe that belief and truth differ somewhere,
then excluded middle holds. -/
theorem em_of_diverge_cannot_be_falsely_believed
    (h : ∀ Bel : Proposition Unit → Proposition Unit,
      CannotBeFalselyBelieved Bel (Diverge Bel)) :
    ∀ p : Prop, p ∨ ¬ p :=
  fun p => (diverge_believer_iff p).mp
    (h (believer p) () (Or.inr (Or.inr (diverge_believer_iff p))))

/-! ## Part 3. Excluded middle implies the classical statements

Each is proved for every set of situations, from excluded middle as a
hypothesis. The other file proves the same five from Lean's classical
axioms. -/

theorem valid_of_no_weakeningSituation_of_em (em : ∀ p : Prop, p ∨ ¬ p)
    {W : Type} (Bel : Proposition W → Proposition W) (P Q : Proposition W)
    (modest : Valid P (Bel Q)) (hn : ¬ WeakeningSituation Bel P Q) : Valid P Q :=
  fun w hP => (em (Q w)).elim id fun hnQ => (hn ⟨w, hP, modest w hP, hnQ⟩).elim

theorem cannot_be_falsely_believed_of_no_weakeningSituation_of_em
    (em : ∀ p : Prop, p ∨ ¬ p) {W : Type} (Bel : Proposition W → Proposition W)
    (Q : Proposition W) (h : ∀ P : Proposition W, ¬ WeakeningSituation Bel P Q) :
    CannotBeFalselyBelieved Bel Q :=
  fun w hB => (em (Q w)).elim id fun hnQ => (h (fun _ => True) ⟨w, trivial, hB, hnQ⟩).elim

theorem diverge_cannot_be_falsely_believed_of_em (em : ∀ p : Prop, p ∨ ¬ p)
    {W : Type} (Bel : Proposition W → Proposition W) :
    CannotBeFalselyBelieved Bel (Diverge Bel) :=
  fun w h => (em (Diverge Bel w)).elim id fun hn => ⟨Diverge Bel, Or.inr ⟨hn, h⟩⟩

theorem error_cannot_be_falsely_believed_of_em (em : ∀ p : Prop, p ∨ ¬ p)
    {W : Type} (Bel : Proposition W → Proposition W) :
    CannotBeFalselyBelieved Bel (Error Bel) :=
  fun w h => (em (Error Bel w)).elim id fun hn => ⟨Error Bel, hn, h⟩

theorem believed_error_has_another_witness_of_em (em : ∀ p : Prop, p ∨ ¬ p)
    {W : Type} (Bel : Proposition W → Proposition W) (w : W)
    (h : Bel (Error Bel) w) : ∃ p : Proposition W, ¬ p w ∧ Bel p w ∧ p ≠ Error Bel :=
  have hE : Error Bel w := error_cannot_be_falsely_believed_of_em em Bel w h
  let ⟨p, hnp, hB⟩ := hE
  ⟨p, hnp, hB, fun heq => hnp (heq ▸ hE)⟩

/-- So the statement about false belief, asserted of every believer, is
equivalent to excluded middle. -/
theorem em_iff_error_cannot_be_falsely_believed :
    (∀ p : Prop, p ∨ ¬ p) ↔
      ∀ Bel : Proposition Unit → Proposition Unit,
        CannotBeFalselyBelieved Bel (Error Bel) :=
  ⟨fun em Bel => error_cannot_be_falsely_believed_of_em em Bel,
   em_of_error_cannot_be_falsely_believed⟩

#print axioms no_weakeningSituation_iff_not_false
#print axioms no_weakeningSituation_for_any_premise_iff_not_false
#print axioms error_not_false_where_believed
#print axioms no_weakeningSituation_for_error
#print axioms diverge_not_false_where_believed
#print axioms no_weakeningSituation_for_diverge
#print axioms believed_divergence_excludes_coincide
#print axioms em_of_not_false_implies_true
#print axioms em_of_valid_of_no_weakeningSituation
#print axioms em_of_cannot_be_falsely_believed_of_no_weakeningSituation
#print axioms error_believer_iff
#print axioms believer_believes_error
#print axioms em_of_error_cannot_be_falsely_believed
#print axioms em_of_believed_error_has_another_witness
#print axioms diverge_believer_iff
#print axioms em_of_diverge_cannot_be_falsely_believed
#print axioms valid_of_no_weakeningSituation_of_em
#print axioms cannot_be_falsely_believed_of_no_weakeningSituation_of_em
#print axioms diverge_cannot_be_falsely_believed_of_em
#print axioms error_cannot_be_falsely_believed_of_em
#print axioms believed_error_has_another_witness_of_em
#print axioms em_iff_error_cannot_be_falsely_believed

end Scandal.TranscendentalArgumentsClassical
