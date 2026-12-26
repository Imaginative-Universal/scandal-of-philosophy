/-!
# "Truth is an illusion" and "there is no reality apart from language"

Entry: `language-and-truth`, section "Self-refutation". Claim
`language-and-truth-c2`. Problem `language-and-truth-p3`. The same argument
is `truth-c10` in the entry `truth`. Core Lean 4, no libraries.

The entry argues that clause (c), truth is an illusion, cannot be held with
clause (a), there is no way things are apart from the articulations of a
language, because calling truths illusory needs a standard that they fail.

Part 1 states five conditions and proves that they cannot all hold. It then
gives, for each condition, a model in which that condition fails and the
other four hold. So there are five ways out of the argument, and the file
does not rank them. Clause (a) has to be taken in a strong form for the
conflict: every way things are is articulated by something that is held
true. With the weak form, on which some sentence articulates it whether or
not anyone holds that sentence true, the five conditions are consistent
(`weak_clause_is_not_enough`).

Part 2 concerns the sentence "nothing is true" and the sentence "nothing held
true is true", given that whatever holds is true.

What the file does not show. The terms of Part 1 are uninterpreted: a "way"
is any item, and "falls short of" and "articulates" are arbitrary relations.
The models show that conditions are consistent. They do not show that the
positions named after them are coherent in any fuller sense. Neither form of
clause (a) says that reality depends on language. Each says only that what
there is gets articulated. The file has no result about correspondence, and
it states no deflationist position. An earlier version had
a predicate for it that no condition constrained, so its results about
deflationism were empty, and `p3` remains open on that side.

An earlier version was audited blind on December 26, 2026. The audit found
that two of the five ways out were missing, that two models were degenerate,
and the fault just described. A second audit the same day found that the
conflict depends on the strong form of clause (a), which the entry's wording
does not give. This version answers both.
-/

namespace Scandal.LanguageAndTruth.Illusion

/-! ## Part 1. Five conditions that cannot all hold -/

/-- The terms of the argument, uninterpreted. -/
structure Frame where
  Sentence : Type
  Way : Type
  /-- `w` is a way things are. -/
  IsHowThingsAre : Way → Prop
  /-- `s` falls short of `w`: measured by `w`, `s` fails. -/
  FallsShort : Sentence → Way → Prop
  /-- `s` is held true. -/
  HeldTrue : Sentence → Prop
  /-- `s` articulates `w`. -/
  Articulates : Sentence → Way → Prop

namespace Frame

variable (fr : Frame)

/-- A sentence is illusory when it falls short of some way things are. -/
def Illusory (s : fr.Sentence) : Prop :=
  ∃ w, fr.IsHowThingsAre w ∧ fr.FallsShort s w

/-- Clause (c): every sentence held true is illusory. The condition concerns
what is held true. It holds vacuously if nothing is held true. -/
def TruthIsIllusion : Prop := ∀ s, fr.HeldTrue s → fr.Illusory s

/-- Clause (a), weak form: every way things are is articulated by some
sentence, held true or not. -/
def NoRealityApart : Prop :=
  ∀ w, fr.IsHowThingsAre w → ∃ s, fr.Articulates s w

/-- Clause (a), strong form: every way things are is articulated by some
sentence that is held true. The conflict below needs this form. -/
def NoRealityApartFromHeld : Prop :=
  ∀ w, fr.IsHowThingsAre w → ∃ s, fr.HeldTrue s ∧ fr.Articulates s w

/-- A sentence does not fall short of a way that it articulates. -/
def Fit : Prop := ∀ s w, fr.Articulates s w → ¬ fr.FallsShort s w

/-- There is at most one way things are. -/
def OneWay : Prop :=
  ∀ w w', fr.IsHowThingsAre w → fr.IsHowThingsAre w' → w = w'

/-- Something is held true. -/
def SomethingHeld : Prop := ∃ s, fr.HeldTrue s

/-- A stronger sense of illusory: the sentence falls short of every way
things are. -/
def IllusoryByEveryMeasure (s : fr.Sentence) : Prop :=
  ∀ w, fr.IsHowThingsAre w → fr.FallsShort s w

/-- Clause (c) in the stronger sense. -/
def TruthIsIllusionByEveryMeasure : Prop :=
  ∀ s, fr.HeldTrue s → fr.IllusoryByEveryMeasure s

end Frame

/-- The strong form of clause (a) gives the weak form. -/
theorem strong_clause_gives_weak (fr : Frame) (h : fr.NoRealityApartFromHeld) :
    fr.NoRealityApart :=
  fun w hw => let ⟨s, _, hArt⟩ := h w hw; ⟨s, hArt⟩

/-- The five conditions cannot all hold, with clause (a) in its strong form.
Something is held true, so by (c) it falls short of a way things are. By (a)
that way is articulated by something held true, which by (c) falls short of a
way things are. There is only one such way, so that sentence falls short of
the way it articulates, against `Fit`. Every one of the five conditions is
used. -/
theorem illusion_conflict (fr : Frame) (hIll : fr.TruthIsIllusion)
    (hNo : fr.NoRealityApartFromHeld) (hFit : fr.Fit) (hOne : fr.OneWay)
    (hHeld : fr.SomethingHeld) : False :=
  let ⟨s₀, h₀⟩ := hHeld
  let ⟨w, hw, _⟩ := hIll s₀ h₀
  let ⟨s, hs, hArt⟩ := hNo w hw
  let ⟨w', hw', hShort⟩ := hIll s hs
  hFit s w hArt (hOne w' w hw' hw ▸ hShort)

/-- The weak form of clause (a) is not enough for the conflict. There are two
sentences and one way things are. The sentence held true falls short of that
way and does not articulate it. The other sentence articulates it, does not
fall short, and is not held true. Clause (c), the weak form of clause (a),
and the other three conditions all hold. So an argument from "there is no
way things are apart from the articulations of a language" needs the further
premise that the articulation in question is one that is held true. -/
theorem weak_clause_is_not_enough :
    ∃ fr : Frame, fr.TruthIsIllusion ∧ fr.NoRealityApart ∧ fr.Fit ∧ fr.OneWay ∧
      fr.SomethingHeld ∧ ¬ fr.NoRealityApartFromHeld :=
  ⟨{ Sentence := Bool, Way := Unit, IsHowThingsAre := fun _ => True,
     FallsShort := fun s _ => s = true, HeldTrue := fun s => s = true,
     Articulates := fun s _ => s = false },
   fun _ h => ⟨(), trivial, h⟩,
   fun _ _ => ⟨false, rfl⟩,
   fun s _ hArt hShort => (by
     have h1 : s = false := hArt
     have h2 : s = true := hShort
     rw [h1] at h2
     exact Bool.noConfusion h2),
   fun _ _ _ _ => rfl,
   ⟨true, rfl⟩,
   fun hNo =>
     let ⟨s, hHeld, hArt⟩ := hNo () trivial
     have h1 : s = true := hHeld
     have h2 : s = false := hArt
     Bool.noConfusion (h1.symm.trans h2)⟩

/-- First way out: deny clause (a) even in its weak form. There are two ways,
and only the first is a way things are. The one sentence is held true. It
articulates the second way, which is not how things are, and it falls short
of the first. No sentence articulates the way things are. The entry finds
this position in the early Nietzsche, following Clark. -/
theorem skeptical_exit :
    ∃ fr : Frame, fr.TruthIsIllusion ∧ fr.Fit ∧ fr.OneWay ∧ fr.SomethingHeld ∧
      ¬ fr.NoRealityApart :=
  ⟨{ Sentence := Unit, Way := Bool, IsHowThingsAre := fun w => w = true,
     FallsShort := fun _ w => w = true, HeldTrue := fun _ => True,
     Articulates := fun _ w => w = false },
   fun _ _ => ⟨true, rfl, rfl⟩,
   fun _ w hArt hShort => (by
     have h1 : w = false := hArt
     have h2 : w = true := hShort
     rw [h1] at h2
     exact Bool.noConfusion h2),
   fun w w' hw hw' => (by
     have h1 : w = true := hw
     have h2 : w' = true := hw'
     rw [h1, h2]),
   ⟨(), trivial⟩,
   fun hNo =>
     let ⟨_, hArt⟩ := hNo true rfl
     Bool.noConfusion hArt⟩

/-- Second way out: deny clause (c). There are two sentences and one way
things are. The sentence held true articulates that way and does not fall
short of it. The other sentence falls short and is not held true. -/
theorem idealist_exit :
    ∃ fr : Frame, fr.NoRealityApartFromHeld ∧ fr.Fit ∧ fr.OneWay ∧ fr.SomethingHeld ∧
      ¬ fr.TruthIsIllusion :=
  ⟨{ Sentence := Bool, Way := Unit, IsHowThingsAre := fun _ => True,
     FallsShort := fun s _ => s = false, HeldTrue := fun s => s = true,
     Articulates := fun s _ => s = true },
   fun _ _ => ⟨true, rfl, rfl⟩,
   fun s _ hArt hShort => by
     have h1 : s = true := hArt
     have h2 : s = false := hShort
     rw [h1] at h2
     exact Bool.noConfusion h2,
   fun _ _ _ _ => rfl,
   ⟨true, rfl⟩,
   fun hIll =>
     let ⟨_, _, hShort⟩ := hIll true rfl
     Bool.noConfusion hShort⟩

/-- Third way out: deny that there is one way things are. There are two
sentences and two ways, and both ways are ways things are. Each sentence is
held true, articulates one way, and falls short of the other. Every truth is
then an illusion by the measure of another articulation.

This depends on reading "illusory" as falling short of some way things are.
On the stronger reading the way out closes: see
`illusion_by_every_measure_conflict`. -/
theorem perspectivist_exit :
    ∃ fr : Frame, fr.TruthIsIllusion ∧ fr.NoRealityApartFromHeld ∧ fr.Fit ∧
      fr.SomethingHeld ∧ ¬ fr.OneWay :=
  ⟨{ Sentence := Bool, Way := Bool, IsHowThingsAre := fun _ => True,
     FallsShort := fun s w => s ≠ w, HeldTrue := fun _ => True,
     Articulates := fun s w => s = w },
   fun s _ => ⟨!s, trivial, by cases s <;> decide⟩,
   fun w _ => ⟨w, trivial, rfl⟩,
   fun _ _ hArt hShort => hShort hArt,
   ⟨true, trivial⟩,
   fun hOne => Bool.noConfusion (hOne true false trivial trivial)⟩

/-- Fourth way out: deny `Fit`. There is one sentence and one way things are.
The sentence is held true, articulates that way, and falls short of it. On
this view an articulation never coincides with what it articulates. -/
theorem falling_short_exit :
    ∃ fr : Frame, fr.TruthIsIllusion ∧ fr.NoRealityApartFromHeld ∧ fr.OneWay ∧
      fr.SomethingHeld ∧ ¬ fr.Fit :=
  ⟨{ Sentence := Unit, Way := Unit, IsHowThingsAre := fun _ => True,
     FallsShort := fun _ _ => True, HeldTrue := fun _ => True,
     Articulates := fun _ _ => True },
   fun _ _ => ⟨(), trivial, trivial⟩,
   fun _ _ => ⟨(), trivial, trivial⟩,
   fun _ _ _ _ => rfl,
   ⟨(), trivial⟩,
   fun hFit => hFit () () trivial trivial⟩

/-- Fifth way out: deny that anything is held true. Given clause (a), this
leaves no way things are at all, so clause (c) and the other conditions hold
only vacuously. -/
theorem nothing_held_leaves_no_way_things_are (fr : Frame)
    (hNo : fr.NoRealityApartFromHeld) (hNone : ¬ fr.SomethingHeld) :
    ∀ w, ¬ fr.IsHowThingsAre w :=
  fun w hw => let ⟨s, hs, _⟩ := hNo w hw; hNone ⟨s, hs⟩

/-- The fifth way out is consistent. In this frame nothing is held true and
nothing is a way things are, so the other four conditions hold for want of
instances. For clause (c), clause (a), and the condition that there is one
way things are, the theorem above shows that this is forced. For the
condition that a sentence does not fall short of what it articulates it is
not forced: that condition ranges over all ways, and a third audit confirmed
a model in which it has instances. -/
theorem nothing_held_exit :
    ∃ fr : Frame, fr.TruthIsIllusion ∧ fr.NoRealityApartFromHeld ∧ fr.Fit ∧ fr.OneWay ∧
      ¬ fr.SomethingHeld :=
  ⟨{ Sentence := Unit, Way := Unit, IsHowThingsAre := fun _ => False,
     FallsShort := fun _ _ => False, HeldTrue := fun _ => False,
     Articulates := fun _ _ => False },
   fun _ h => h.elim, fun _ h => h.elim, fun _ _ h => h.elim,
   fun _ _ h => h.elim, fun ⟨_, h⟩ => h⟩

/-- On the stronger reading of "illusory" the conflict needs fewer
conditions. If every sentence held true falls short of every way things are,
then clause (a) and `Fit` cannot hold once there is some way things are. The
premise that there is one way things are is not used, so the third way out is
closed on this reading. -/
theorem illusion_by_every_measure_conflict (fr : Frame)
    (hIll : fr.TruthIsIllusionByEveryMeasure) (hNo : fr.NoRealityApartFromHeld)
    (hFit : fr.Fit) (hSome : ∃ w, fr.IsHowThingsAre w) : False :=
  let ⟨w, hw⟩ := hSome
  let ⟨s, hs, hArt⟩ := hNo w hw
  hFit s w hArt (hIll s hs w hw)

/-! ## Part 2. "Nothing is true"

`Holds s` says that things are as `s` says. `T s` says that `s` is true.
Capture is the principle that whatever holds is true. It is one half of the
schema "`s` is true if and only if things are as `s` says", which
deflationists and their opponents both accept. The file `Nihilism.lean`
treats the same question for the entry `truth`.
-/

/-- Talk about truth, uninterpreted. Sentences have no structure here. -/
structure TruthTalk where
  Sentence : Type
  Holds : Sentence → Prop
  T : Sentence → Prop
  HeldTrue : Sentence → Prop

/-- Given capture, a sentence that holds only if no sentence is true does not
hold. The sentence `θ` stands for "nothing is true". That `θ` says so is
represented by the one hypothesis `hθ` about when it holds. -/
theorem nothing_is_true_does_not_hold (tt : TruthTalk)
    (hCapture : ∀ s, tt.Holds s → tt.T s) (θ : tt.Sentence)
    (hθ : tt.Holds θ → ∀ s, ¬ tt.T s) : ¬ tt.Holds θ :=
  fun h => hθ h θ (hCapture θ h)

/-- Given capture, a sentence that is held true, and that holds only if no
sentence held true is true, does not hold. The sentence `θ` stands for
"nothing held true is true". The result needs `θ` to be held true itself. -/
theorem error_theory_does_not_hold_if_held (tt : TruthTalk)
    (hCapture : ∀ s, tt.Holds s → tt.T s) (θ : tt.Sentence)
    (hHeld : tt.HeldTrue θ)
    (hθ : tt.Holds θ → ∀ s, tt.HeldTrue s → ¬ tt.T s) : ¬ tt.Holds θ :=
  fun h => hθ h θ hHeld (hCapture θ h)

/-- The need for `θ` to be held true cannot be dropped. In this model truth
and holding coincide, one sentence is held true and does not hold, and a
second sentence, which is not held true, holds exactly if nothing held true
is true. The second sentence holds.

The model is weak evidence. That the second sentence says "nothing held true
is true" is represented only by a match of truth values, and any sentence
that holds in this model would match. -/
theorem unheld_error_theory_is_consistent :
    ∃ (tt : TruthTalk) (θ : tt.Sentence),
      (∀ s, tt.T s ↔ tt.Holds s) ∧
      (tt.Holds θ ↔ ∀ s, tt.HeldTrue s → ¬ tt.T s) ∧
      tt.Holds θ ∧ ¬ tt.HeldTrue θ ∧ ∃ s, tt.HeldTrue s :=
  ⟨{ Sentence := Bool, Holds := fun s => s = true, T := fun s => s = true,
     HeldTrue := fun s => s = false },
   true,
   fun _ => Iff.rfl,
   ⟨fun _ s hHeld hT => by
      have h1 : s = false := hHeld
      have h2 : s = true := hT
      rw [h1] at h2
      exact Bool.noConfusion h2,
    fun _ => rfl⟩,
   rfl,
   fun h => Bool.noConfusion h,
   ⟨false, rfl⟩⟩

/-- What the fifth way out costs, stated by the first audit from another
company's model. In every frame that meets clause (a) and in which nothing
is held true, no sentence is illusory. So on that way out "truth is an
illusion" holds only because nothing is held true, and nothing at all is an
illusion. -/
theorem nothing_held_nothing_illusory (fr : Frame)
    (hNo : fr.NoRealityApartFromHeld) (hNone : ¬ fr.SomethingHeld) :
    ∀ s, ¬ fr.Illusory s :=
  fun _ ⟨w, hw, _⟩ => nothing_held_leaves_no_way_things_are fr hNo hNone w hw

end Scandal.LanguageAndTruth.Illusion

/-! ## Axiom report -/

open Scandal.LanguageAndTruth.Illusion in
#print axioms illusion_conflict
open Scandal.LanguageAndTruth.Illusion in
#print axioms strong_clause_gives_weak
open Scandal.LanguageAndTruth.Illusion in
#print axioms weak_clause_is_not_enough
open Scandal.LanguageAndTruth.Illusion in
#print axioms skeptical_exit
open Scandal.LanguageAndTruth.Illusion in
#print axioms idealist_exit
open Scandal.LanguageAndTruth.Illusion in
#print axioms perspectivist_exit
open Scandal.LanguageAndTruth.Illusion in
#print axioms falling_short_exit
open Scandal.LanguageAndTruth.Illusion in
#print axioms nothing_held_leaves_no_way_things_are
open Scandal.LanguageAndTruth.Illusion in
#print axioms nothing_held_exit
open Scandal.LanguageAndTruth.Illusion in
#print axioms illusion_by_every_measure_conflict
open Scandal.LanguageAndTruth.Illusion in
#print axioms nothing_is_true_does_not_hold
open Scandal.LanguageAndTruth.Illusion in
#print axioms error_theory_does_not_hold_if_held
open Scandal.LanguageAndTruth.Illusion in
#print axioms unheld_error_theory_is_consistent
open Scandal.LanguageAndTruth.Illusion in
#print axioms nothing_held_nothing_illusory
