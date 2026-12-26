/-!
# Truth and acceptance

Entry: `language-and-truth`, section "Truth and hallucination". Claims
`language-and-truth-c12` and `c13`. Problem `language-and-truth-p2`.

The entry argues against clause (c) of linguistic idealism, read as the
thesis that truth is nothing over and above discursive acceptability:

1. If truth were nothing over and above discursive acceptability, a
   discursively acceptable statement could not fail to be true.
2. The fabrications of language models are discursively acceptable and false.
3. So truth is something over and above discursive acceptability.

Part 1 checks the argument as stated and answers `p2`. Part 2 takes
acceptability as acceptance at a time and states what a defender of the
reduction then has to give up. Part 3 shows that the argument does not reach
a reduction of truth to acceptance in the long run. Part 4 states the dilemma
of `c13` and the premise it needs.

Reading of the formal terms. `IsTrue`, `Acceptable`, `Accepts` and the other
predicates are arbitrary: nothing is assumed about them beyond the premises
listed in each theorem. Whether any author holds these premises is a textual
question and is not checked here.
-/

namespace Scandal.LanguageAndTruth.Acceptance

/-! ## Part 1. The argument as stated -/

section Stated

variable {Sentence : Type}

/-- The argument is valid. Premise 1 needs no separate assumption: when
"acceptable" names the same property in both premises, it follows from the
reduction itself. The only premise is premise 2. -/
theorem hallucination_argument (IsTrue Acceptable : Sentence → Prop)
    (h2 : ∃ s, Acceptable s ∧ ¬ IsTrue s) :
    ¬ ∀ s, IsTrue s ↔ Acceptable s :=
  fun hRed =>
    let ⟨s, hAcc, hNot⟩ := h2
    hNot ((hRed s).mpr hAcc)

/-- `p2`. Suppose a defender of clause (c) identifies truth with a property
`D` of sentences. Premise 1, stated for a notion `A` of acceptability, then
holds exactly when every sentence acceptable in the sense `A` has `D`. So the
definition of "discursively acceptable" under which premise 1 follows from
clause (c) is the defender's own `D`, or anything that entails it. -/
theorem premise_one_exactly (IsTrue D A : Sentence → Prop)
    (hc : ∀ s, IsTrue s ↔ D s) :
    (∀ s, A s → IsTrue s) ↔ (∀ s, A s → D s) :=
  ⟨fun h s hA => (hc s).mp (h s hA), fun h s hA => (hc s).mpr (h s hA)⟩

end Stated

/-- With any other notion of acceptability the argument does not refute the
defender. In this model truth is identified with `D`, some sentence is
acceptable in the sense `A` and is not true, and the identification of truth
with `D` still holds. Fluency is such an `A` if the defender's `D` is
something stricter. -/
theorem other_notion_does_not_refute :
    ∃ (IsTrue D A : Bool → Prop),
      (∀ s, IsTrue s ↔ D s) ∧ (∃ s, A s ∧ ¬ IsTrue s) :=
  ⟨fun s => s = true, fun s => s = true, fun _ => True,
   fun _ => Iff.rfl, ⟨false, trivial, fun h => Bool.noConfusion h⟩⟩

/-! ## Part 2. Acceptance at a time

Take the defender's `D` to be acceptance in the practice at a time. Premise 2
then says that the fabricated citations were accepted and were not true, and
the defender, for whom "not true" means "not accepted," will reject it. The
practice supplies a version of premise 2 that the defender cannot reject in
the same way: it later accepted that the citations had not been true.
-/

/-- A practice of assertion over time. -/
structure Practice where
  Time : Type
  Sentence : Type
  /-- `s` is accepted in the practice at time `t`. -/
  Accepts : Time → Sentence → Prop
  /-- `s` is true as evaluated at time `t`. -/
  TrueAt : Time → Sentence → Prop
  /-- The sentence saying that `s` was not true at `t`. -/
  wasNotTrue : Time → Sentence → Sentence

namespace Practice

variable (P : Practice)

/-- Truth at a time is acceptance at that time. -/
def Reduction : Prop := ∀ t s, P.TrueAt t s ↔ P.Accepts t s

/-- The practice corrects itself: something accepted at one time is accepted
at another time not to have been true at the first. -/
def SelfCorrects : Prop :=
  ∃ t t' s, P.Accepts t s ∧ P.Accepts t' (P.wasNotTrue t s)

/-- Retrospective verdicts mean what they say: if it is true at any time that
`s` was not true at `t`, then `s` was not true at `t`. -/
def Stable : Prop :=
  ∀ t t' s, P.TrueAt t' (P.wasNotTrue t s) → ¬ P.TrueAt t s

end Practice

/-- The cost theorem. No practice satisfies the reduction, corrects itself,
and has retrospective verdicts that mean what they say. -/
theorem self_correction_cost (P : Practice) (hR : P.Reduction)
    (hS : P.SelfCorrects) (hB : P.Stable) : False :=
  let ⟨t, t', s, hAcc, hLater⟩ := hS
  hB t t' s ((hR t' (P.wasNotTrue t s)).mpr hLater) ((hR t s).mpr hAcc)

/-- A companion result for truth that does not vary with time. If such truth
is the same as acceptance at every time, what is accepted never changes. -/
theorem timeless_reduction_forbids_revision {Time Sentence : Type}
    (IsTrue : Sentence → Prop) (Accepts : Time → Sentence → Prop)
    (hR : ∀ t s, IsTrue s ↔ Accepts t s) :
    ∀ t t' s, Accepts t s ↔ Accepts t' s :=
  fun t t' s => (hR t s).symm.trans (hR t' s)

/-- Sentences for the models: a base sentence, and for each time and sentence
the sentence saying that it was not true at that time. -/
inductive Sent (Time : Type) where
  | base : Sent Time
  | wasNot : Time → Sent Time → Sent Time

/-- Truth in the realist models. The base sentence is not true. A
retrospective verdict is true exactly when the sentence it concerns is not. -/
def realTrue {Time : Type} : Sent Time → Prop
  | .base => False
  | .wasNot _ s => ¬ realTrue s

/-- A practice with two times. The base sentence is accepted at the earlier
time `false`. At the later time `true` the practice accepts that the base
sentence was not true at the earlier time. -/
def revises (t : Bool) (s : Sent Bool) : Prop :=
  (t = false ∧ s = Sent.base) ∨ (t = true ∧ s = Sent.wasNot false Sent.base)

/-- The realist exit: give up the reduction. The practice corrects itself and
its verdicts are stable, and truth is not acceptance. -/
theorem realist_exit : ∃ P : Practice, P.SelfCorrects ∧ P.Stable ∧ ¬ P.Reduction :=
  ⟨{ Time := Bool, Sentence := Sent Bool, Accepts := revises,
     TrueAt := fun _ s => realTrue s, wasNotTrue := Sent.wasNot },
   ⟨false, true, Sent.base, Or.inl ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩⟩,
   fun _ _ _ h => h,
   fun hR => (hR false Sent.base).mpr (Or.inl ⟨rfl, rfl⟩)⟩

/-- The relativist exit: give up stability. Truth is acceptance and the
practice corrects itself, and the later verdict "it was not true then" is
true later although the sentence was true then. This is the reply that a
later regime of truth has replaced an earlier one. -/
theorem relativist_exit : ∃ P : Practice, P.Reduction ∧ P.SelfCorrects ∧ ¬ P.Stable :=
  ⟨{ Time := Bool, Sentence := Sent Bool, Accepts := revises,
     TrueAt := revises, wasNotTrue := Sent.wasNot },
   fun _ _ => Iff.rfl,
   ⟨false, true, Sent.base, Or.inl ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩⟩,
   fun hB => hB false true Sent.base (Or.inr ⟨rfl, rfl⟩) (Or.inl ⟨rfl, rfl⟩)⟩

/-- The third exit: deny that the practice corrects itself. Truth is
acceptance and verdicts are stable, and the practice never accepts that
something it accepted was not true. -/
theorem unrevising_exit : ∃ P : Practice, P.Reduction ∧ P.Stable ∧ ¬ P.SelfCorrects := by
  refine ⟨{ Time := Bool, Sentence := Sent Bool, Accepts := fun _ s => s = Sent.base,
            TrueAt := fun _ s => s = Sent.base, wasNotTrue := Sent.wasNot }, ?_, ?_, ?_⟩
  · intro _ _
    exact Iff.rfl
  · intro t _ s h
    have h' : Sent.wasNot t s = Sent.base := h
    cases h'
  · intro hS
    match hS with
    | ⟨t, _, s, _, h⟩ =>
      have h' : Sent.wasNot t s = Sent.base := h
      cases h'

/-! ## Part 3. Acceptance in the long run -/

/-- From some moment on, the sentence is always accepted. -/
def EventuallyAccepted {Sentence : Type} (Accepts : Nat → Sentence → Prop)
    (s : Sentence) : Prop :=
  ∃ n, ∀ m, n ≤ m → Accepts m s

/-- The argument does not reach a reduction of truth to acceptance in the
long run. In this model truth is the same as being accepted from some moment
on. A sentence is accepted at moment 0 and is not true, the practice accepts
at moment 1 that it was not true, and retrospective verdicts are stable. A
view of Peirce's kind is therefore untouched by `c12`, and the question
passes to the second horn of `c13`. -/
theorem long_run_reduction_survives :
    ∃ (Accepts : Nat → Sent Nat → Prop) (IsTrue : Sent Nat → Prop),
      (∀ s, IsTrue s ↔ EventuallyAccepted Accepts s) ∧
      (∃ s, Accepts 0 s ∧ ¬ IsTrue s ∧ Accepts 1 (Sent.wasNot 0 s)) ∧
      (∀ t s, IsTrue (Sent.wasNot t s) → ¬ IsTrue s) :=
  ⟨fun n s => (n = 0 ∧ s = Sent.base) ∨ (0 < n ∧ realTrue s), realTrue,
   fun _ =>
     ⟨fun h => ⟨1, fun _ hm => Or.inr ⟨Nat.lt_of_lt_of_le Nat.zero_lt_one hm, h⟩⟩,
      fun ⟨n, hn⟩ =>
        match hn (n + 1) (Nat.le_succ n) with
        | Or.inl h => absurd h.1 (Nat.succ_ne_zero n)
        | Or.inr h => h.2⟩,
   ⟨Sent.base, Or.inl ⟨rfl, rfl⟩, fun h => h,
    Or.inr ⟨Nat.zero_lt_one, fun h => h⟩⟩,
   fun _ _ h => h⟩

/-! ## Part 4. The dilemma about "discourse"

`c13` says that no reading of "discourse" makes it true both that truth is an
effect of discourse and that language is the ground of truth. Here a world
fixes what is said in it and what is true in it. A reading of "discourse" is
any feature `disc` of a world.
-/

section Dilemma

variable {World Record Sentence : Type}

/-- Truth is an effect of `disc`: worlds alike in `disc` are alike in what is
true. -/
def FixedBy {α : Type} (IsTrue : World → Sentence → Prop) (disc : World → α) : Prop :=
  ∀ w w' s, disc w = disc w' → (IsTrue w s ↔ IsTrue w' s)

/-- `disc` is linguistic: it is settled by what is said. -/
def SettledBySaid {α : Type} (said : World → Record) (disc : World → α) : Prop :=
  ∃ f : Record → α, ∀ w, disc w = f (said w)

/-- The dilemma. Suppose two worlds agree in everything said and differ in
whether some sentence is true. Then any reading of "discourse" on which truth
is an effect of discourse is a reading on which discourse is not settled by
what is said. -/
theorem discourse_dilemma (said : World → Record) (IsTrue : World → Sentence → Prop)
    (hPair : ∃ w w' s, said w = said w' ∧ IsTrue w s ∧ ¬ IsTrue w' s)
    {α : Type} (disc : World → α) (hEff : FixedBy IsTrue disc) :
    ¬ SettledBySaid said disc :=
  fun ⟨f, hf⟩ =>
    let ⟨w, w', s, hSame, hT, hNot⟩ := hPair
    have h : disc w = disc w' := by rw [hf w, hf w', hSame]
    hNot ((hEff w w' s h).mp hT)

end Dilemma

/-- The two-world premise is needed. In this model no two worlds agree in
what is said and differ in what is true, truth is an effect of what is said,
and what is said is trivially settled by what is said. A defender of clause
(c) who also holds clause (a), that there is no way things are apart from
what is articulated, will deny the two-world premise. -/
theorem two_world_premise_is_needed :
    ∃ (said : Bool → Bool) (IsTrue : Bool → Unit → Prop),
      FixedBy IsTrue said ∧ SettledBySaid said said :=
  ⟨id, fun w _ => w = true,
   fun w w' _ (h : w = w') => by rw [h],
   ⟨id, fun _ => rfl⟩⟩

end Scandal.LanguageAndTruth.Acceptance

/-! ## Axiom report -/

open Scandal.LanguageAndTruth.Acceptance in
#print axioms hallucination_argument
open Scandal.LanguageAndTruth.Acceptance in
#print axioms premise_one_exactly
open Scandal.LanguageAndTruth.Acceptance in
#print axioms other_notion_does_not_refute
open Scandal.LanguageAndTruth.Acceptance in
#print axioms self_correction_cost
open Scandal.LanguageAndTruth.Acceptance in
#print axioms timeless_reduction_forbids_revision
open Scandal.LanguageAndTruth.Acceptance in
#print axioms realist_exit
open Scandal.LanguageAndTruth.Acceptance in
#print axioms relativist_exit
open Scandal.LanguageAndTruth.Acceptance in
#print axioms unrevising_exit
open Scandal.LanguageAndTruth.Acceptance in
#print axioms long_run_reduction_survives
open Scandal.LanguageAndTruth.Acceptance in
#print axioms discourse_dilemma
open Scandal.LanguageAndTruth.Acceptance in
#print axioms two_world_premise_is_needed
