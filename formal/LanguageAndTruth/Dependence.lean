/-!
# The dependence problem

Entry: `language-and-truth`. Claim `language-and-truth-c19`. Problem
`language-and-truth-p11`. Core Lean 4, no libraries.

The entry argues that no view can hold all three of the following. (1) Every
fact holds only relative to some vocabulary's being in use. (2) It is a fact
which vocabularies are in use. (3) No fact holds relative to itself, directly
or through other facts, or relative to a series of further facts that never
ends.

Reading. A fact `x` holds relative to a vocabulary `v`. A vocabulary's being
in use may or may not be one of the facts. A fact `x` depends on a fact `y`
when `x` holds relative to some vocabulary whose being in use is `y`.
Condition (3) is stated as: the relation "is depended on by" is
well-founded, which rules out both circles and series that never end.

The theorem is short: (1) and (2) make every fact depend on some fact, and a
well-founded relation on a non-empty domain cannot be like that. Five models
show that each condition can be given up while the others are kept, and that
(2) and (3) can each be given up in two ways. `endless_series_from_any_fact` shows that,
given (1) and (2), a series of dependences that never ends starts from every
fact. Such a series either returns to a fact it has passed, which is a
circle, or never does, which is a regress.

What the file does not show. "Holds relative to" is an arbitrary relation, so
nothing here says what such dependence is, or whether mutual dependence is
objectionable. Condition (2) can be given up for one vocabulary or for all.
In the model for the second, no vocabulary's being in use is a fact, and
nothing depends on anything. That model is not the position of Kripke's
skeptic as the entry describes it. The entry says that the skeptic's
conclusion leaves nothing for facts to be relative to. The model keeps
condition (1) all the same, because the formal condition says only that each
fact stands in the relation to some vocabulary and does not mention that
vocabulary's being in use. So the model shows that the formal conditions (1)
and (3) can hold without (2), and it does not show that giving up (2) is a
position anyone could hold. Declining to speak of dependence at all, which
the entry attributes to Rorty, rejects the relation itself and is not
modeled. The file does not show that these are the only ways out. Each
vocabulary has at most one fact of its being in use. Whether any author
holds the three conditions is a textual question.

A blind audit on December 26, 2026 found that two of the first version's
models had no dependence in them at all and that condition (2) was stronger
than needed. A third audit the same day found that the model then offered
for the skeptic's position contained a fact of use. A fourth audit found
that the model which replaced it still could not be called the skeptic's
position, for the reason given above. This version answers those findings.
-/

namespace Scandal.LanguageAndTruth.Dependence

/-- Facts, vocabularies, and the relation of holding relative to a
vocabulary's being in use. -/
structure Setting where
  Fact : Type
  Vocabulary : Type
  /-- The fact `x` holds relative to the vocabulary `v`'s being in use. -/
  RelativeTo : Fact → Vocabulary → Prop
  /-- The fact that `v` is in use, if that is a fact at all. -/
  useFact : Vocabulary → Option Fact

namespace Setting

variable (S : Setting)

/-- Condition (1): every fact holds relative to some vocabulary's being in
use. -/
def EveryFactRelative : Prop := ∀ x, ∃ v, S.RelativeTo x v

/-- Condition (2): whenever a fact holds relative to a vocabulary, that
vocabulary's being in use is a fact. -/
def UseIsFact : Prop := ∀ x v, S.RelativeTo x v → ∃ y, S.useFact v = some y

/-- The fact `x` depends on the fact `y`: `x` holds relative to a vocabulary
whose being in use is the fact `y`. -/
def DependsOn (x y : S.Fact) : Prop :=
  ∃ v, S.RelativeTo x v ∧ S.useFact v = some y

/-- Condition (3): dependence is well-founded. No fact depends on itself,
directly or through others, and no series of dependences goes on forever. -/
def Grounded : Prop := WellFounded (fun y x => S.DependsOn x y)

end Setting

/-- Given (1) and (2), every fact depends on some fact. -/
theorem every_fact_depends (S : Setting) (h1 : S.EveryFactRelative)
    (h2 : S.UseIsFact) : ∀ x, ∃ y, S.DependsOn x y :=
  fun x =>
    let ⟨v, hv⟩ := h1 x
    let ⟨y, hy⟩ := h2 x v hv
    ⟨y, v, hv, hy⟩

/-- The three conditions cannot all hold if there is any fact at all. -/
theorem dependence_conflict (S : Setting) (h1 : S.EveryFactRelative)
    (h2 : S.UseIsFact) (h3 : S.Grounded) (x : S.Fact) : False :=
  h3.induction (C := fun _ => False) x (fun x ih =>
    let ⟨y, hy⟩ := every_fact_depends S h1 h2 x
    ih y hy)

/-- Given (1) and (2), a series of dependences that never ends starts from
every fact. If the series returns to a fact it has passed, there is a circle.
If it never does, there is a regress. The proof uses the axiom of choice to
pick each next fact. -/
theorem endless_series_from_any_fact (S : Setting) (h1 : S.EveryFactRelative)
    (h2 : S.UseIsFact) (x : S.Fact) :
    ∃ f : Nat → S.Fact, f 0 = x ∧ ∀ n, S.DependsOn (f n) (f (n + 1)) :=
  ⟨fun n => Nat.rec x
      (fun _ prev => Classical.choose (every_fact_depends S h1 h2 prev)) n,
   rfl,
   fun _ => Classical.choose_spec (every_fact_depends S h1 h2 _)⟩

/-- First way out, an exception: facts about which vocabulary is in use hold
relative to nothing. There are an ordinary fact and a fact of use. The
ordinary fact holds relative to the one vocabulary, whose being in use is the
fact of use. The fact of use holds relative to no vocabulary. Conditions (2)
and (3) hold, and the ordinary fact depends on the fact of use. -/
theorem exception_exit :
    ∃ S : Setting, S.UseIsFact ∧ S.Grounded ∧ ¬ S.EveryFactRelative ∧
      ∃ x y, S.DependsOn x y := by
  refine ⟨{ Fact := Bool, Vocabulary := Unit, RelativeTo := fun x _ => x = false,
            useFact := fun _ => some true }, fun _ _ _ => ⟨true, rfl⟩, ?_, ?_,
          ⟨false, true, (), rfl, rfl⟩⟩
  · have accTrue : Acc (fun (y x : Bool) =>
        ∃ _v : Unit, x = false ∧ some true = some y) true :=
      Acc.intro true (fun _ ⟨_, hx, _⟩ => Bool.noConfusion hx)
    refine ⟨fun a => ?_⟩
    cases a with
    | true => exact accTrue
    | false =>
      refine Acc.intro false (fun y ⟨_, _, hy⟩ => ?_)
      have hy' : true = y := Option.some.inj hy
      rw [← hy']
      exact accTrue
  · intro h1
    have ⟨_, hv⟩ := h1 true
    exact Bool.noConfusion hv

/-- The use facts of the model for the second way out. -/
def partialUse : Bool → Option Bool
  | false => some true
  | true => none

/-- Second way out, partial form: for some vocabulary that a fact holds
relative to, there is no fact of its being in use. There are two facts and
two vocabularies. The first fact holds relative to the first vocabulary,
whose being in use is the second fact. The second fact holds relative to the
second vocabulary, and there is no fact of that vocabulary's being in use.
Conditions (1) and (3) hold, and the first fact depends on the second.

This is not the position that no vocabulary's being in use is a fact. In the
model one vocabulary's being in use is a fact. For that position see
`no_use_facts_exit`. -/
theorem some_use_not_a_fact_exit :
    ∃ S : Setting, S.EveryFactRelative ∧ S.Grounded ∧ ¬ S.UseIsFact ∧
      ∃ x y, S.DependsOn x y := by
  refine ⟨{ Fact := Bool, Vocabulary := Bool, RelativeTo := fun x v => v = x,
            useFact := partialUse }, fun x => ⟨x, rfl⟩, ?_, ?_,
          ⟨false, true, false, rfl, rfl⟩⟩
  · have accTrue : Acc (fun (y x : Bool) =>
        ∃ v : Bool, v = x ∧ partialUse v = some y) true := by
      refine Acc.intro true (fun y ⟨v, hv, hy⟩ => ?_)
      rw [hv] at hy
      cases hy
    refine ⟨fun a => ?_⟩
    cases a with
    | true => exact accTrue
    | false =>
      refine Acc.intro false (fun y ⟨v, hv, hy⟩ => ?_)
      rw [hv] at hy
      have hy' : true = y := Option.some.inj hy
      rw [← hy']
      exact accTrue
  · intro h2
    have ⟨y, hy⟩ := h2 true true rfl
    cases hy

/-- Without facts of use nothing depends on anything. -/
theorem no_use_facts_no_dependence (S : Setting)
    (h : ∀ v, S.useFact v = none) : ∀ x y, ¬ S.DependsOn x y :=
  fun _ y ⟨v, _, hv⟩ => by
    have h' : (none : Option S.Fact) = some y := (h v).symm.trans hv
    cases h'

/-- Second way out, global form: no vocabulary's being in use is a fact.
There is one fact, it holds relative to the one vocabulary, and that
vocabulary's being in use is not a fact. Conditions (1) and (3) hold and (2)
fails. No fact depends on any fact, so (3) holds for want of instances, and
by the theorem above that is forced.

The entry finds the denial of (2) in Kripke's skeptic and says that it leaves
nothing for facts to be relative to. This model does not represent that. It
keeps (1) only because the formal relation does not mention a vocabulary's
being in use. Nor does it tell apart a vocabulary that is in use, without
that being a fact, from one that is not in use. -/
theorem no_use_facts_exit :
    ∃ S : Setting, S.EveryFactRelative ∧ S.Grounded ∧ ¬ S.UseIsFact ∧
      (∀ v, S.useFact v = none) ∧ ∃ _x : S.Fact, True := by
  refine ⟨{ Fact := Unit, Vocabulary := Unit, RelativeTo := fun _ _ => True,
            useFact := fun _ => none }, fun _ => ⟨(), trivial⟩, ?_, ?_,
          fun _ => rfl, ⟨(), trivial⟩⟩
  · refine ⟨fun a => Acc.intro a (fun y ⟨_, _, hy⟩ => ?_)⟩
    have h' : (none : Option Unit) = some y := hy
    cases h'
  · intro h2
    have ⟨y, hy⟩ := h2 () () trivial
    have h' : (none : Option Unit) = some y := hy
    cases h'

/-- Third way out, a circle. One fact and one vocabulary. The fact holds
relative to the vocabulary, and the vocabulary's being in use is that same
fact. Conditions (1) and (2) hold, and the fact depends on itself. -/
theorem circle_exit :
    ∃ S : Setting, S.EveryFactRelative ∧ S.UseIsFact ∧ ¬ S.Grounded ∧
      ∃ x : S.Fact, S.DependsOn x x :=
  ⟨{ Fact := Unit, Vocabulary := Unit, RelativeTo := fun _ _ => True,
     useFact := fun _ => some () },
   fun _ => ⟨(), trivial⟩,
   fun _ _ _ => ⟨(), rfl⟩,
   fun h3 => dependence_conflict _ (fun _ => ⟨(), trivial⟩)
     (fun _ _ _ => ⟨(), rfl⟩) h3 (),
   ⟨(), (), trivial, rfl⟩⟩

/-- Fourth way out, a regress. Facts and vocabularies are numbered. Fact `n`
holds relative to vocabulary `n + 1` only, and the being in use of vocabulary
`n` is fact `n`. Conditions (1) and (2) hold. Every dependence runs from a
fact to a later-numbered fact, so no fact depends on itself directly or
through others, and the series of dependences never ends. -/
theorem regress_exit :
    ∃ S : Setting, S.EveryFactRelative ∧ S.UseIsFact ∧ ¬ S.Grounded ∧
      ∃ num : S.Fact → Nat, ∀ x y, S.DependsOn x y → num x < num y :=
  ⟨{ Fact := Nat, Vocabulary := Nat, RelativeTo := fun n v => v = n + 1,
     useFact := fun v => some v },
   fun n => ⟨n + 1, rfl⟩,
   fun _ v _ => ⟨v, rfl⟩,
   fun h3 => dependence_conflict _ (fun n => ⟨n + 1, rfl⟩)
     (fun _ v _ => ⟨v, rfl⟩) h3 0,
   ⟨fun n => n, fun x y ⟨v, hv, hy⟩ => (by
     have h1 : v = x + 1 := hv
     have h2 : v = y := Option.some.inj hy
     rw [← h2, h1]
     exact Nat.lt_succ_self x)⟩⟩

/-- The third way out without a fact that depends on itself, stated by the
first audit from another company's model, whose proof is used here. Two facts
and two vocabularies. Each fact holds relative to one vocabulary, and that
vocabulary's being in use is the other fact. Conditions (1) and (2) hold, the
dependence is not grounded, and no fact depends on itself. This is closer
than `circle_exit` to the reply that language and world depend on each
other. -/
theorem mutual_circle_exit :
    ∃ S : Setting,
      S.EveryFactRelative ∧ S.UseIsFact ∧ ¬ S.Grounded ∧
      (∃ _ : S.Fact, True) ∧ (∀ x, ¬ S.DependsOn x x) := by
  let S : Setting :=
    { Fact := Bool, Vocabulary := Bool, RelativeTo := fun x v => v = !x, useFact := some }
  refine ⟨S, fun x => ⟨!x, rfl⟩, fun _ v _ => ⟨v, rfl⟩, ?_, ⟨true, trivial⟩, ?_⟩
  · intro hwf
    have hacc : ∀ b : Bool, Acc (fun y x => S.DependsOn x y) b := hwf.apply
    have loop : ∀ b : Bool, Acc (fun y x => S.DependsOn x y) b → False := fun b h =>
      Acc.rec (motive := fun _ _ => False)
        (fun x _ ih => ih (!x) ⟨!x, rfl, rfl⟩) h
    exact loop true (hacc true)
  · rintro x ⟨v, rfl, hv⟩
    cases x <;> injection hv with h <;> cases h

end Scandal.LanguageAndTruth.Dependence

/-! ## Axiom report -/

open Scandal.LanguageAndTruth.Dependence in
#print axioms dependence_conflict
open Scandal.LanguageAndTruth.Dependence in
#print axioms endless_series_from_any_fact
open Scandal.LanguageAndTruth.Dependence in
#print axioms exception_exit
open Scandal.LanguageAndTruth.Dependence in
#print axioms some_use_not_a_fact_exit
open Scandal.LanguageAndTruth.Dependence in
#print axioms no_use_facts_no_dependence
open Scandal.LanguageAndTruth.Dependence in
#print axioms no_use_facts_exit
open Scandal.LanguageAndTruth.Dependence in
#print axioms circle_exit
open Scandal.LanguageAndTruth.Dependence in
#print axioms regress_exit
open Scandal.LanguageAndTruth.Dependence in
#print axioms mutual_circle_exit
