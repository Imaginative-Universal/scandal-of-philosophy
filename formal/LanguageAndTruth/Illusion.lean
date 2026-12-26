/-!
# Truth as an illusion

Entry: `language-and-truth`, section "Self-refutation". Claim
`language-and-truth-c2`. Problem `language-and-truth-p3`.

The entry argues that clause (c) of linguistic idealism, that truth is an
illusion, cannot be held together with clause (a), that there is no reality
apart from language, because calling truths illusory requires something that
they fail to match.

Part 1 states that argument and finds the premises it needs. Part 2 answers
`p3`, which asks whether a deflationist about truth has a third option.

Reading of the formal terms. A `Way` is a candidate for how things are.
`FallsShort s w` says that the sentence `s` fails to match `w`.
`Articulates s w` says that `s` says that things are `w`. Nothing is assumed
about these relations beyond the premises listed in each theorem.
-/

namespace Scandal.LanguageAndTruth.Illusion

/-! ## Part 1. Illusion needs a contrast -/

/-- The terms of the argument. -/
structure Frame where
  Sentence : Type
  Way : Type
  /-- `w` is how things are. -/
  IsHowThingsAre : Way → Prop
  /-- `s` falls short of `w`. -/
  FallsShort : Sentence → Way → Prop
  /-- `s` is held true in the language. -/
  HeldTrue : Sentence → Prop
  /-- `s` says that things are `w`. -/
  Articulates : Sentence → Way → Prop

namespace Frame

variable (F : Frame)

/-- Premise 1 of `c2`: a sentence is an illusion when it falls short of how
things are. -/
def Illusory (s : F.Sentence) : Prop :=
  ∃ w, F.IsHowThingsAre w ∧ F.FallsShort s w

/-- Clause (c): everything held true is an illusion. -/
def TruthIsIllusion : Prop := ∀ s, F.HeldTrue s → F.Illusory s

/-- Clause (a): there is no way things are apart from the articulations of
the language. Every way things are is articulated by something held true. -/
def NoRealityApart : Prop :=
  ∀ w, F.IsHowThingsAre w → ∃ s, F.HeldTrue s ∧ F.Articulates s w

/-- A sentence does not fall short of the way it articulates. -/
def Fit : Prop := ∀ s w, F.Articulates s w → ¬ F.FallsShort s w

/-- There is at most one way things are. -/
def OneWay : Prop :=
  ∀ w w', F.IsHowThingsAre w → F.IsHowThingsAre w' → w = w'

/-- Something is held true. -/
def SomethingHeld : Prop := ∃ s, F.HeldTrue s

end Frame

/-- The argument of `c2`. Clauses (c) and (a) cannot both hold, given that a
sentence does not fall short of what it articulates, that there is at most
one way things are, and that something is held true. The last three premises
are not stated in the entry. -/
theorem illusion_needs_contrast (F : Frame) (hC : F.TruthIsIllusion)
    (hA : F.NoRealityApart) (hFit : F.Fit) (hOne : F.OneWay)
    (hSome : F.SomethingHeld) : False := by
  cases hSome with
  | intro s0 hs0 =>
    cases hC s0 hs0 with
    | intro w hw =>
      cases hA w hw.1 with
      | intro s1 hs1 =>
        cases hC s1 hs1.1 with
        | intro w' hw' =>
          have hEq : w' = w := hOne w' w hw'.1 hw.1
          have hShort : F.FallsShort s1 w := hEq ▸ hw'.2
          exact hFit s1 w hs1.2 hShort

/-- The skeptical exit: keep clause (c) and give up clause (a). There is one
way things are, no sentence articulates it, and everything held true falls
short of it. This is the position Clark finds in Nietzsche's early essay. -/
theorem skeptical_exit :
    ∃ F : Frame, F.TruthIsIllusion ∧ F.Fit ∧ F.OneWay ∧ F.SomethingHeld ∧
      ¬ F.NoRealityApart :=
  ⟨{ Sentence := Unit, Way := Unit, IsHowThingsAre := fun _ => True,
     FallsShort := fun _ _ => True, HeldTrue := fun _ => True,
     Articulates := fun _ _ => False },
   fun _ _ => ⟨(), trivial, trivial⟩,
   fun _ _ h => h.elim,
   fun _ _ _ _ => rfl,
   ⟨(), trivial⟩,
   fun hA => match hA () trivial with
     | ⟨_, _, hArt⟩ => hArt⟩

/-- The idealist exit: keep clause (a) and give up clause (c). What is held
true articulates how things are, and nothing held true is an illusion. -/
theorem idealist_exit :
    ∃ F : Frame, F.NoRealityApart ∧ F.Fit ∧ F.OneWay ∧ F.SomethingHeld ∧
      ¬ F.TruthIsIllusion :=
  ⟨{ Sentence := Unit, Way := Unit, IsHowThingsAre := fun _ => True,
     FallsShort := fun _ _ => False, HeldTrue := fun _ => True,
     Articulates := fun _ _ => True },
   fun _ _ => ⟨(), trivial, trivial⟩,
   fun _ _ _ h => h,
   fun _ _ _ _ => rfl,
   ⟨(), trivial⟩,
   fun hC => match hC () trivial with
     | ⟨_, _, hShort⟩ => hShort⟩

/-- A third exit that the entry does not list: keep clauses (c) and (a) and
give up the premise that there is one way things are. Here there are two
ways things are, each articulated by a sentence held true, and each sentence
falls short of the way the other articulates. Every truth is an illusion by
the measure of another articulation. This is a perspectivism. Whether it
still deserves the word "illusion" is not settled by the model. -/
theorem perspectivist_exit :
    ∃ F : Frame, F.TruthIsIllusion ∧ F.NoRealityApart ∧ F.Fit ∧
      F.SomethingHeld ∧ ¬ F.OneWay :=
  ⟨{ Sentence := Bool, Way := Bool, IsHowThingsAre := fun _ => True,
     FallsShort := fun s w => s ≠ w, HeldTrue := fun _ => True,
     Articulates := fun s w => s = w },
   fun s _ => ⟨!s, trivial, by cases s <;> decide⟩,
   fun w _ => ⟨w, trivial, rfl⟩,
   fun _ _ h hne => hne h,
   ⟨true, trivial⟩,
   fun hOne => Bool.noConfusion (hOne true false trivial trivial)⟩

/-! ## Part 2. The deflationist

A deflationist holds that calling a sentence true comes to no more than
asserting it. `p3` asks whether such a person can say that truth is an
illusion without taking either the skeptical or the idealist exit.
-/

/-- A language with a truth predicate. -/
structure TruthTalk where
  Sentence : Type
  /-- What the sentence says is so. -/
  Holds : Sentence → Prop
  /-- The truth predicate of the language applies to the sentence. -/
  T : Sentence → Prop
  /-- The sentence has a substantive property of matching a reality apart
  from language. -/
  Corresponds : Sentence → Prop
  /-- The sentence is held true by speakers of the language. -/
  HeldTrue : Sentence → Prop

namespace TruthTalk

variable (L : TruthTalk)

/-- The deflationary schema: a sentence is true exactly when what it says is
so. -/
def Deflationism : Prop := ∀ s, L.T s ↔ L.Holds s

/-- No sentence has the substantive property of correspondence. -/
def NoCorrespondence : Prop := ∀ s, ¬ L.Corresponds s

end TruthTalk

/-- First reading: "nothing is true." Given the deflationary schema, a
sentence that says this cannot be correct. No contrast between appearance and
reality is used. -/
theorem nothing_is_true_refutes_itself (L : TruthTalk) (hD : L.Deflationism)
    (θ : L.Sentence) (hSays : L.Holds θ ↔ ∀ s, ¬ L.T s) : ¬ L.Holds θ :=
  fun h => (hSays.mp h) θ ((hD θ).mpr h)

/-- Second reading: "nothing held true is true." Given the deflationary
schema, a sentence that says this cannot be both held true and correct. -/
theorem error_theory_refutes_itself (L : TruthTalk) (hD : L.Deflationism)
    (θ : L.Sentence) (hSays : L.Holds θ ↔ ∀ s, L.HeldTrue s → ¬ L.T s)
    (hHeld : L.HeldTrue θ) : ¬ L.Holds θ :=
  fun h => (hSays.mp h) θ hHeld ((hD θ).mpr h)

/-- An error theory can be held and correct if it exempts itself. In this
model the theory says that no other sentence held true is true, and the
theory itself is held true and is true. The position then grants one truth
that is no illusion, namely its own. -/
theorem self_exempting_error_theory :
    ∃ (L : TruthTalk) (θ : L.Sentence), L.Deflationism ∧ L.HeldTrue θ ∧
      (L.Holds θ ↔ ∀ s, s ≠ θ → L.HeldTrue s → ¬ L.T s) ∧ L.Holds θ ∧ L.T θ :=
  ⟨{ Sentence := Bool, Holds := fun s => s = true, T := fun s => s = true,
     Corresponds := fun _ => False, HeldTrue := fun _ => True },
   true, fun _ => Iff.rfl, trivial,
   ⟨fun _ _ hne _ hT => hne hT, fun _ => rfl⟩, rfl, rfl⟩

/-- Third reading, and the answer to `p3`: "no sentence corresponds." This is
consistent with the deflationary schema. In the model something is held true,
and everything held true is true. So the deflationist has a third option, and
on that option ordinary truths remain true. It denies a theory of truth and
is not the thesis that truth is an illusion. -/
theorem deflationist_option :
    ∃ L : TruthTalk, L.Deflationism ∧ L.NoCorrespondence ∧
      (∃ s, L.HeldTrue s) ∧ ∀ s, L.HeldTrue s → L.T s :=
  ⟨{ Sentence := Unit, Holds := fun _ => True, T := fun _ => True,
     Corresponds := fun _ => False, HeldTrue := fun _ => True },
   fun _ => Iff.rfl, fun _ h => h, ⟨(), trivial⟩, fun _ _ => trivial⟩

end Scandal.LanguageAndTruth.Illusion

/-! ## Axiom report -/

open Scandal.LanguageAndTruth.Illusion in
#print axioms illusion_needs_contrast
open Scandal.LanguageAndTruth.Illusion in
#print axioms skeptical_exit
open Scandal.LanguageAndTruth.Illusion in
#print axioms idealist_exit
open Scandal.LanguageAndTruth.Illusion in
#print axioms perspectivist_exit
open Scandal.LanguageAndTruth.Illusion in
#print axioms nothing_is_true_refutes_itself
open Scandal.LanguageAndTruth.Illusion in
#print axioms error_theory_refutes_itself
open Scandal.LanguageAndTruth.Illusion in
#print axioms self_exempting_error_theory
open Scandal.LanguageAndTruth.Illusion in
#print axioms deflationist_option
