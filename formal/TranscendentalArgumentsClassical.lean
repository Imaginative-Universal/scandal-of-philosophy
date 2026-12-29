/-
Scandal of Philosophy. Transcendental arguments: where classical logic is needed.

A companion to TranscendentalArguments.lean, which this file leaves unchanged.
That file reports, for each theorem, whether its proof uses the classical
axioms. A proof that uses them does not show that the theorem needs them. This
file settles the question for the five theorems concerned.

Part 1 proves, with no axioms, a weaker form of each of the five. Where the
classical theorem concludes that Q holds, the weaker form concludes that Q is
not false.

Part 2 proves, with no axioms, that each of the five classical statements,
asserted for every belief operator, implies the law of excluded middle.

Part 3 proves the converse, with excluded middle taken as a hypothesis. So
each of the five, asserted for every belief operator, is equivalent to
excluded middle.

Part 4 concerns the entry's claims in the wording of its ledger. The five
statements need excluded middle because the other file states validity, and
what cannot be falsely believed, in a positive form: wherever P holds, Q
holds. The ledger words both negatively: there is no situation in which P
holds and Q does not. Part 4 states claims c4, c6, and c7 in that negative
form and proves them with no axioms. It also proves that the step from the
negative form of validity to the positive one, asserted for all propositions,
is equivalent to excluded middle. So claims c4, c6, and c7, as worded, do
not need excluded middle, and the cost found in Parts 2 and 3 belongs to the
positive forms. An audit of this file's first version, made inside the
project, found this, and Part 4 was added in answer to it.

No theorem in any part uses an axiom. In Parts 3 and 4, excluded middle
appears only as a hypothesis.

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

Part 5 was added after the first audit by another company's model. It found
that the reversals of Part 2 are proved over a single situation with a
believer who believes a proposition that holds nowhere, and that over a
single situation a believer who never does that has no false belief at all.
Part 5 states both points and proves the reversal for the first of the five
steps over two situations with such a believer. For the other four steps the
reversal is proved only in the form of Part 2. Part 5 also states the ceiling
of claim c1 for the negative form of validity.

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

def ConditionOfBelief {W : Type} (Bel : Proposition W → Proposition W)
    (Q : Proposition W) : Prop :=
  ∀ (p : Proposition W) (w : W), Bel p w → Q w

/-! ## Part 1. Forms that hold without excluded middle -/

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

/-- The same for a believer who accepts only the denial of the identity, that
it is not the case that what is so is exactly what is believed. Without
excluded middle that is weaker than believing that belief and truth differ
somewhere, which the theorem above assumes. Added on 2026-12-27 after an
attack by another company's model pointed out that the claim says "denial"
(`formal/attack-1`). -/
theorem believed_denial_excludes_coincide (Bel : Proposition W → Proposition W)
    (w : W) (hB : Bel (fun v => ¬ Coincide Bel v) w) : ¬ Coincide Bel w :=
  fun h => ((h (fun v => ¬ Coincide Bel v)).mpr hB) h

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

/-! ## Part 4. The entry's claims in the wording of its ledger -/

/-- Validity as the ledger words it: there is no situation in which P holds
and Q does not. -/
def NoCounterexample {W : Type} (P Q : Proposition W) : Prop :=
  ¬ ∃ w, P w ∧ ¬ Q w

/-- "Cannot be falsely believed" as the ledger words it: there is no situation
in which Q is believed and Q is false. -/
def NeverFalselyBelieved {W : Type} (Bel : Proposition W → Proposition W)
    (Q : Proposition W) : Prop :=
  ¬ ∃ w, Bel Q w ∧ ¬ Q w

/-- The positive form of validity implies the negative form. -/
theorem noCounterexample_of_valid {W : Type} (P Q : Proposition W)
    (h : Valid P Q) : NoCounterexample P Q :=
  fun ⟨w, hP, hnQ⟩ => hnQ (h w hP)

/-- The positive form of "cannot be falsely believed" implies the negative
form. -/
theorem neverFalselyBelieved_of_cannotBeFalselyBelieved {W : Type}
    (Bel : Proposition W → Proposition W) (Q : Proposition W)
    (h : CannotBeFalselyBelieved Bel Q) : NeverFalselyBelieved Bel Q :=
  fun ⟨w, hB, hnQ⟩ => hnQ (h w hB)

/-- The step from the negative form of validity to the positive form, asserted
for all propositions, is equivalent to excluded middle. -/
theorem em_iff_valid_of_noCounterexample :
    (∀ p : Prop, p ∨ ¬ p) ↔
      ∀ P Q : Proposition Unit, NoCounterexample P Q → Valid P Q :=
  ⟨fun em _ Q h w hP => (em (Q w)).elim id fun hnQ => (h ⟨w, hP, hnQ⟩).elim,
   fun h p =>
    h (fun _ => True) (fun _ => p ∨ ¬ p)
      (fun ⟨_, _, hn⟩ => hn (Or.inr fun hp => hn (Or.inl hp))) () trivial⟩

/-- Claim c4 as worded. Given the modest result, there is no counterexample to
the argument just in case there is no weakening situation. -/
theorem noCounterexample_iff_no_weakeningSituation {W : Type}
    (Bel : Proposition W → Proposition W) (P Q : Proposition W)
    (modest : Valid P (Bel Q)) :
    NoCounterexample P Q ↔ ¬ WeakeningSituation Bel P Q :=
  ⟨fun h ⟨w, hP, _, hnQ⟩ => h ⟨w, hP, hnQ⟩,
   fun h ⟨w, hP, hnQ⟩ => h ⟨w, hP, modest w hP, hnQ⟩⟩

/-- The same, with the modest result also in the negative form. -/
theorem noCounterexample_iff_no_weakeningSituation_of_negative_modest {W : Type}
    (Bel : Proposition W → Proposition W) (P Q : Proposition W)
    (modest : NoCounterexample P (Bel Q)) :
    NoCounterexample P Q ↔ ¬ WeakeningSituation Bel P Q :=
  ⟨fun h ⟨w, hP, _, hnQ⟩ => h ⟨w, hP, hnQ⟩,
   fun h ⟨w, hP, hnQ⟩ => modest ⟨w, hP, fun hB => h ⟨w, hP, hB, hnQ⟩⟩⟩

/-- Claim c6 as worded, first half. No premise yields a weakening situation for
Q just in case Q is never falsely believed. -/
theorem no_weakeningSituation_for_any_premise_iff_neverFalselyBelieved {W : Type}
    (Bel : Proposition W → Proposition W) (Q : Proposition W) :
    (∀ P : Proposition W, ¬ WeakeningSituation Bel P Q) ↔ NeverFalselyBelieved Bel Q :=
  ⟨fun h ⟨w, hB, hnQ⟩ => h (fun _ => True) ⟨w, trivial, hB, hnQ⟩,
   fun h _ ⟨w, _, hB, hnQ⟩ => h ⟨w, hB, hnQ⟩⟩

/-- Claim c6 as worded, second half. A proposition that holds wherever anything
is believed is never falsely believed. -/
theorem conditionOfBelief_neverFalselyBelieved {W : Type}
    (Bel : Proposition W → Proposition W) (Q : Proposition W)
    (h : ConditionOfBelief Bel Q) : NeverFalselyBelieved Bel Q :=
  fun ⟨w, hB, hnQ⟩ => hnQ (h Q w hB)

/-- Claim c7 as worded, first clause. That some belief is false is never
falsely believed. -/
theorem error_neverFalselyBelieved {W : Type} (Bel : Proposition W → Proposition W) :
    NeverFalselyBelieved Bel (Error Bel) :=
  fun ⟨w, hB, hn⟩ => error_not_false_where_believed Bel w hB hn

/-- The same for the proposition that belief and truth differ somewhere. The
remaining clauses of c7 are `no_weakeningSituation_for_error` and
`believed_divergence_excludes_coincide` in Part 1. -/
theorem diverge_neverFalselyBelieved {W : Type} (Bel : Proposition W → Proposition W) :
    NeverFalselyBelieved Bel (Diverge Bel) :=
  fun ⟨w, hB, hn⟩ => diverge_not_false_where_believed Bel w hB hn

#print axioms no_weakeningSituation_iff_not_false
#print axioms no_weakeningSituation_for_any_premise_iff_not_false
#print axioms error_not_false_where_believed
#print axioms no_weakeningSituation_for_error
#print axioms diverge_not_false_where_believed
#print axioms no_weakeningSituation_for_diverge
#print axioms believed_divergence_excludes_coincide
#print axioms believed_denial_excludes_coincide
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
#print axioms noCounterexample_of_valid
#print axioms neverFalselyBelieved_of_cannotBeFalselyBelieved
#print axioms em_iff_valid_of_noCounterexample
#print axioms noCounterexample_iff_no_weakeningSituation
#print axioms noCounterexample_iff_no_weakeningSituation_of_negative_modest
#print axioms no_weakeningSituation_for_any_premise_iff_neverFalselyBelieved
#print axioms conditionOfBelief_neverFalselyBelieved
#print axioms error_neverFalselyBelieved
#print axioms diverge_neverFalselyBelieved

/-! ## Part 5. Believers who believe nothing impossible

The statements of this part are from the first audit by another company's
model, and so are the proofs of the second, third and fourth theorems. -/

/-- A believer who never believes a proposition that holds in no situation. -/
def Consistent {W : Type} (Bel : Proposition W → Proposition W) : Prop :=
  ∀ q : Proposition W, (∀ v, ¬ q v) → ∀ w, ¬ Bel q w

/-- The believer of Part 2 is not of that kind: whenever `p` holds she
believes the proposition that holds nowhere. -/
theorem believer_believes_impossible (p : Prop) (hp : p) :
    believer p (fun _ => False) () :=
  Or.inl ⟨hp, fun h => h⟩

/-- With one situation, a consistent believer cannot falsely believe that
some belief of hers is false, and no excluded middle is needed. The reason is
that she has no false belief and never believes that she has one, so the
statement holds for want of instances. The reversal
`em_of_error_cannot_be_falsely_believed` therefore depends on believers who
are not consistent. -/
theorem error_cannot_be_falsely_believed_of_consistent_unit
    (Bel : Proposition Unit → Proposition Unit) (hcons : Consistent Bel) :
    CannotBeFalselyBelieved Bel (Error Bel) := by
  intro w hbel
  have herr_empty : ∀ v : Unit, ¬ Error Bel v := by
    rintro ⟨⟩ ⟨q, hnq, hbq⟩
    exact hcons q (fun ⟨⟩ => hnq) () hbq
  exact False.elim (hcons (Error Bel) herr_empty w hbel)

/-- With two situations the reversal holds for consistent believers: if no
consistent believer can falsely believe that some belief of hers is false,
then excluded middle holds. So the dependence of that step on excluded middle
is not a product of the inconsistent believer of Part 2. -/
theorem em_of_error_cannot_be_falsely_believed_consistent
    (h : ∀ Bel : Proposition Bool → Proposition Bool,
      Consistent Bel → CannotBeFalselyBelieved Bel (Error Bel)) :
    ∀ p : Prop, p ∨ ¬ p := by
  intro p
  let Bel : Proposition Bool → Proposition Bool := fun q w =>
    match w with
    | false => q true ∧ ¬ q false
    | true  => (p ∧ q false ∧ ¬ q true) ∨ (¬ p ∧ q false ∧ ¬ q true) ∨ (q false ∧ (q true ↔ (p ∨ ¬ p)))
  have hcons : Consistent Bel := by
    intro q hq w hbel
    cases w with
    | false => exact hq true hbel.1
    | true  => rcases hbel with ⟨_, hqf, _⟩ | ⟨_, hqf, _⟩ | ⟨hqf, _⟩ <;> exact hq false hqf
  have herr_f : Error Bel false :=
    ⟨fun b => b = true, fun hf => Bool.noConfusion hf, ⟨rfl, fun hf => Bool.noConfusion hf⟩⟩
  have herr_t : Error Bel true ↔ (p ∨ ¬ p) := by
    constructor
    · rintro ⟨q, hnq, ⟨hp, _⟩ | ⟨hnp, _⟩ | ⟨_, hiff⟩⟩
      · exact Or.inl hp
      · exact Or.inr hnp
      · have hnem : ¬ (p ∨ ¬ p) := fun hem => hnq (hiff.2 hem)
        exact False.elim (hnem (Or.inr (fun hp => hnem (Or.inl hp))))
    · rintro (hp | hnp)
      · exact ⟨fun b => b = false, fun ht => Bool.noConfusion ht,
               Or.inl ⟨hp, rfl, fun ht => Bool.noConfusion ht⟩⟩
      · exact ⟨fun b => b = false, fun ht => Bool.noConfusion ht,
               Or.inr (Or.inl ⟨hnp, rfl, fun ht => Bool.noConfusion ht⟩)⟩
  have hbel_err : Bel (Error Bel) true := Or.inr (Or.inr ⟨herr_f, herr_t⟩)
  exact herr_t.1 (h Bel hcons true hbel_err)

/-- The ceiling of claim c1 for the negative form of validity. If the premise
holds in every situation of a family and the conclusion fails in one of them,
then it is not the case that there is no counterexample. No axioms. Only the
situation in which the conclusion fails is used: that the premise holds in
the others plays no part in the proof (audit 7). -/
theorem not_noCounterexample_of_fails_in_a_source
    {W ι : Type} {src : ι → W} {P Q : Proposition W}
    (hP : ∀ i, P (src i)) (i : ι) (hQ : ¬ Q (src i)) :
    ¬ NoCounterexample P Q :=
  fun hnc => hnc ⟨src i, hP i, hQ⟩

/-- The other half of claim c1 for the negative form of validity, without
axioms. If the premise holds in every situation of a family and there is no
counterexample, then the conclusion is not false in any of them. This is
less than saying that the conclusion holds in each. -/
theorem noCounterexample_conclusion_not_false_in_any_source
    {W ι : Type} {src : ι → W} {P Q : Proposition W}
    (hP : ∀ i, P (src i)) (h : NoCounterexample P Q) (i : ι) :
    ¬ ¬ Q (src i) :=
  fun hQ => h ⟨src i, hP i, hQ⟩

/-- That the conclusion holds in each situation of the family, and is not
merely not false there, is equivalent, when asserted for all cases, to the
rule that what is not false is true. So with validity in the ledger's
negative wording, "an argument establishes at most what is common to every
source" needs that classical rule. Without it the argument establishes at
most what is not false in any source. With the positive form of validity
the step needs no such rule
(`valid_conclusion_holds_in_every_source` in `TranscendentalArguments.lean`).
The statement is the outside auditor's (audit 7). No axioms. -/
theorem common_to_every_source_iff_dne :
    (∀ (W ι : Type) (src : ι → W) (P Q : Proposition W),
      (∀ i, P (src i)) → NoCounterexample P Q → ∀ i, Q (src i)) ↔
    (∀ R : Prop, ¬ ¬ R → R) :=
  ⟨fun h R hR => h Unit Unit (fun _ => ()) (fun _ => True) (fun _ => R)
      (fun _ => trivial) (fun ⟨_, _, hn⟩ => hR hn) (),
   fun dne _ _ src _ Q hP h i =>
    dne (Q (src i)) (fun hQ => h ⟨src i, hP i, hQ⟩)⟩

#print axioms believer_believes_impossible
#print axioms error_cannot_be_falsely_believed_of_consistent_unit
#print axioms em_of_error_cannot_be_falsely_believed_consistent
#print axioms not_noCounterexample_of_fails_in_a_source
#print axioms noCounterexample_conclusion_not_false_in_any_source
#print axioms common_to_every_source_iff_dne

end Scandal.TranscendentalArgumentsClassical
