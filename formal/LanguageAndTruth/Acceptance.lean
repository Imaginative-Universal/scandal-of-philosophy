/-!
# Truth and acceptance

Entry: `language-and-truth`, section "Truth and hallucination". Claims
`language-and-truth-c12`, `c13`, and `c17`. Problem `language-and-truth-p2`.
Core Lean 4, no libraries.

The entry argues against clause (c) of linguistic idealism, read as the
thesis that truth is nothing over and above discursive acceptability:

1. If truth were nothing over and above discursive acceptability, a
   discursively acceptable statement could not fail to be true.
2. The fabrications of language models are discursively acceptable and false.
3. So truth is something over and above discursive acceptability.

Part 1 states the argument. Its results are immediate, and they are recorded
because they locate the one premise that does any work. Part 2 takes
acceptability as acceptance at a time and proves that three conditions on a
practice cannot hold together. Part 3 shows that the three conditions are
consistent when acceptance at a time is replaced by acceptance in the long
run. Part 4 shows what the dilemma of `c13` comes to.

Reading of the formal terms. "Identifying truth with a property" means here
only that the two hold of the same sentences. `IsTrue`, `Acceptable`,
`Accepts`, and the other predicates are arbitrary: nothing is assumed about
them beyond the premises listed in each theorem. The models have one basic
sentence and are meant to show consistency, not to resemble a real practice.
Whether any author holds these premises is a textual question and is not
checked here.

An earlier version was audited blind on December 26, 2026. The audit found
that self-correction had no order of time, that a condition named "stable"
was a correctness condition on later verdicts, that one model was
degenerate, and that the last theorem did not mention the premise it was
named for. A second audit the same day found that the cost theorem assumed
more than the entry's claim and that the replacement model was still
degenerate. A third audit found that the condition on later verdicts still
covered verdicts on sentences that were never accepted, which the entry's
claim does not. A fourth audit found that the condition still covered true
verdicts that the practice never comes to accept, and proposed the form used
here, which requires the verdict to be accepted. It also pointed out that,
for anyone who holds the first condition, the condition on verdicts and the
absence of self-correction come to the same thing. That is now
`verdicts_iff_no_self_correction`. This version answers those findings.
-/

namespace Scandal.LanguageAndTruth.Acceptance

/-! ## Part 1. The argument as stated -/

section Stated

variable {Sentence : Type}

/-- The argument is valid, and immediately so: an acceptable sentence that is
not true is a counterexample to "true exactly when acceptable". When
"acceptable" names the same property in both premises, premise 1 needs no
separate assumption, and the only premise is premise 2. -/
theorem hallucination_argument (IsTrue Acceptable : Sentence → Prop)
    (h2 : ∃ s, Acceptable s ∧ ¬ IsTrue s) :
    ¬ ∀ s, IsTrue s ↔ Acceptable s :=
  fun hRed =>
    let ⟨s, hAcc, hNot⟩ := h2
    hNot ((hRed s).mpr hAcc)

/-- `p2`. Suppose a defender of clause (c) holds that truth and a property `D`
hold of the same sentences. Premise 1, stated for a notion `A` of
acceptability, then holds exactly when every sentence acceptable in the sense
`A` has `D`. This is the replacement of one predicate by another with the
same extension. -/
theorem premise_one_exactly (IsTrue D A : Sentence → Prop)
    (hc : ∀ s, IsTrue s ↔ D s) :
    (∀ s, A s → IsTrue s) ↔ (∀ s, A s → D s) :=
  ⟨fun h s hA => (hc s).mp (h s hA), fun h s hA => (hc s).mpr (h s hA)⟩

/-- Under the same supposition, a sentence that is acceptable in the sense `A`
and not true is exactly a sentence that is acceptable in the sense `A` and
lacks `D`. So premise 2, stated for `A`, tells against the defender only if
`A` is the defender's `D` or entails it. If `A` is fluency and `D` is
something stricter, premise 2 says that some fluent sentences lack `D`, which
the defender already holds. -/
theorem acceptable_falsehood_iff (IsTrue D A : Sentence → Prop)
    (hc : ∀ s, IsTrue s ↔ D s) :
    (∃ s, A s ∧ ¬ IsTrue s) ↔ (∃ s, A s ∧ ¬ D s) :=
  ⟨fun ⟨s, hA, hN⟩ => ⟨s, hA, fun hD => hN ((hc s).mpr hD)⟩,
   fun ⟨s, hA, hN⟩ => ⟨s, hA, fun hT => hN ((hc s).mp hT)⟩⟩

end Stated

/-! ## Part 2. Acceptance at a time

Take the defender's `D` to be acceptance in the practice at a time. Premise 2
then says that the fabricated citations were accepted and were not true, and
the defender, for whom "not true" means "not accepted", will reject it. The
practice supplies a premise the defender cannot reject in the same way: it
later accepted that the citations had not been true.
-/

/-- A practice of assertion. Times are the natural numbers. -/
structure Practice where
  Sentence : Type
  /-- `s` is accepted in the practice at time `t`. -/
  Accepts : Nat → Sentence → Prop
  /-- `s` is true as evaluated at time `t`. -/
  TrueAt : Nat → Sentence → Prop
  /-- The sentence saying that `s` was not true at `t`. Nothing is assumed
  about it here. The condition `VerdictsFactive` below is the only thing
  that ties it to that meaning, and it does so only for verdicts that the
  practice accepts on sentences it accepted earlier. In a practice that
  never corrects itself the operator can be anything
  (`verdicts_condition_with_idle_operator`). -/
  wasNotTrue : Nat → Sentence → Sentence

namespace Practice

variable (P : Practice)

/-- Whatever is accepted at a time is true at that time. -/
def AcceptedIsTrue : Prop := ∀ t s, P.Accepts t s → P.TrueAt t s

/-- Truth at a time is acceptance at that time: the two hold of the same
sentences. -/
def Reduction : Prop := ∀ t s, P.TrueAt t s ↔ P.Accepts t s

/-- The practice corrects itself: a sentence is accepted at one time, and at
a later time the practice accepts that it was not true at the earlier time. -/
def SelfCorrects : Prop :=
  ∃ t t' s, t < t' ∧ P.Accepts t s ∧ P.Accepts t' (P.wasNotTrue t s)

/-- A stronger condition used in the models: the practice corrects itself and
also no longer accepts the sentence at the later time. -/
def Revises : Prop :=
  ∃ t t' s, t < t' ∧ P.Accepts t s ∧ ¬ P.Accepts t' s ∧
    P.Accepts t' (P.wasNotTrue t s)

/-- The practice's later verdicts on what it accepted earlier mean what they
say: if `s` was accepted at a time `t`, and at a later time the practice
accepts that `s` was not true at `t`, and that verdict is true at the later
time, then `s` was not true at `t`. Nothing is required of verdicts on
sentences that were not accepted at the earlier time, or of verdicts that
the practice does not come to accept. -/
def VerdictsFactive : Prop :=
  ∀ t t' s, t < t' → P.Accepts t s → P.Accepts t' (P.wasNotTrue t s) →
    P.TrueAt t' (P.wasNotTrue t s) → ¬ P.TrueAt t s

end Practice

/-- The reduction gives the weaker condition that the cost theorem uses. -/
theorem reduction_gives_accepted_is_true (P : Practice) (hR : P.Reduction) :
    P.AcceptedIsTrue :=
  fun t s h => (hR t s).mpr h

/-- A practice that revises corrects itself. -/
theorem revises_gives_self_correction (P : Practice) (h : P.Revises) :
    P.SelfCorrects :=
  let ⟨t, t', s, hlt, hAcc, _, hLater⟩ := h
  ⟨t, t', s, hlt, hAcc, hLater⟩

/-- The cost theorem (`c17`). No practice satisfies all three: whatever it
accepts at a time is true at that time; it corrects itself; and its later
verdicts on what it accepted earlier mean what they say.

The first condition is weaker than the reduction of truth to acceptance, so
the theorem applies to any view on which present acceptance is enough for
truth. -/
theorem self_correction_cost (P : Practice) (hA : P.AcceptedIsTrue)
    (hS : P.SelfCorrects) (hV : P.VerdictsFactive) : False :=
  let ⟨t, t', s, hlt, hAcc, hLater⟩ := hS
  hV t t' s hlt hAcc hLater (hA t' (P.wasNotTrue t s) hLater) (hA t s hAcc)

/-- A practice that never corrects itself meets the condition on verdicts for
want of instances, whatever truth is taken to be. -/
theorem no_self_correction_gives_verdicts (P : Practice)
    (h : ¬ P.SelfCorrects) : P.VerdictsFactive :=
  fun t t' s hlt hAcc hLater _ _ => h ⟨t, t', s, hlt, hAcc, hLater⟩

/-- For a practice in which whatever is accepted is true, the condition on
verdicts holds exactly when the practice never corrects itself. So whoever
keeps the first condition of the cost theorem cannot give up both of the
others, and cannot keep both. -/
theorem verdicts_iff_no_self_correction (P : Practice)
    (hA : P.AcceptedIsTrue) : P.VerdictsFactive ↔ ¬ P.SelfCorrects :=
  ⟨fun hV hS => self_correction_cost P hA hS hV,
   no_self_correction_gives_verdicts P⟩

/-- A companion result for truth that does not vary with time. If such truth
holds of the same sentences as acceptance at every time, then what is
accepted never changes. This rules out every change in what is accepted,
including coming to accept something new. -/
theorem timeless_reduction_forbids_change {Sentence : Type}
    (IsTrue : Sentence → Prop) (Accepts : Nat → Sentence → Prop)
    (hR : ∀ t s, IsTrue s ↔ Accepts t s) :
    ∀ t t' s, Accepts t s ↔ Accepts t' s :=
  fun t t' s => (hR t s).symm.trans (hR t' s)

/-- Sentences for the models: a base sentence, and for each time and sentence
the sentence saying that it was not true at that time. -/
inductive Sent where
  | base : Sent
  | wasNot : Nat → Sent → Sent

/-- Truth that does not vary with time. The base sentence is not true. A
retrospective verdict is true exactly when the sentence it concerns is not.
The time in the verdict is ignored, which is right for truth that does not
vary with time. -/
def realTrue : Sent → Prop
  | .base => False
  | .wasNot _ s => ¬ realTrue s

/-- A practice that changes its mind. The base sentence is accepted at time 0
and at no later time. From time 1 on the practice accepts that the base
sentence was not true at time 0, and accepts nothing else. -/
def revises (t : Nat) (s : Sent) : Prop :=
  (t = 0 ∧ s = Sent.base) ∨ (0 < t ∧ s = Sent.wasNot 0 Sent.base)

theorem revises_corrects_itself :
    0 < 1 ∧ revises 0 Sent.base ∧ ¬ revises 1 Sent.base ∧
      revises 1 (Sent.wasNot 0 Sent.base) := by
  refine ⟨Nat.zero_lt_one, Or.inl ⟨rfl, rfl⟩, ?_, Or.inr ⟨Nat.zero_lt_one, rfl⟩⟩
  intro h
  cases h with
  | inl h => exact Nat.succ_ne_zero 0 h.1
  | inr h => cases h.2

/-- First way out: deny that what is accepted is true. The practice revises
and its verdicts mean what they say. Truth does not vary with time, and the
base sentence was accepted at time 0 without being true. -/
theorem realist_exit :
    ∃ P : Practice, P.Revises ∧ P.VerdictsFactive ∧ ¬ P.AcceptedIsTrue :=
  ⟨{ Sentence := Sent, Accepts := revises, TrueAt := fun _ s => realTrue s,
     wasNotTrue := Sent.wasNot },
   ⟨0, 1, Sent.base, revises_corrects_itself⟩,
   fun _ _ _ _ _ _ h => h,
   fun hA => hA 0 Sent.base (Or.inl ⟨rfl, rfl⟩)⟩

/-- Second way out: deny that later verdicts mean what they say. Truth at a
time is acceptance at that time and the practice revises. The verdict "it was
not true at time 0" is true at time 1, although the sentence was true at
time 0. This is the reply that a later regime of truth has replaced an
earlier one. -/
theorem relativist_exit :
    ∃ P : Practice, P.Reduction ∧ P.Revises ∧ ¬ P.VerdictsFactive :=
  ⟨{ Sentence := Sent, Accepts := revises, TrueAt := revises,
     wasNotTrue := Sent.wasNot },
   fun _ _ => Iff.rfl,
   ⟨0, 1, Sent.base, revises_corrects_itself⟩,
   fun hV => hV 0 1 Sent.base Nat.zero_lt_one (Or.inl ⟨rfl, rfl⟩)
     (Or.inr ⟨Nat.zero_lt_one, rfl⟩) (Or.inr ⟨Nat.zero_lt_one, rfl⟩)
     (Or.inl ⟨rfl, rfl⟩)⟩

/-- Third way out: deny that the practice corrects itself. Truth at a time is
acceptance at that time and later verdicts mean what they say. At time 0 the
practice accepts nothing. From time 1 on it accepts that the base sentence
was not true at time 0. So what it accepts changes, and it accepts a verdict
on an earlier time. The verdict concerns a sentence that the practice did
not accept at that earlier time, so accepting it is not self-correction.

The condition on verdicts holds here for want of instances, and that is
forced: by `no_self_correction_gives_verdicts`, it holds in that way of
every practice that never corrects itself. -/
theorem unrevising_exit :
    ∃ P : Practice, P.Reduction ∧ P.VerdictsFactive ∧ ¬ P.SelfCorrects ∧
      ∃ s, ¬ P.Accepts 0 (P.wasNotTrue 0 s) ∧ P.Accepts 1 (P.wasNotTrue 0 s) := by
  refine ⟨{ Sentence := Sent,
            Accepts := fun t s => 0 < t ∧ s = Sent.wasNot 0 Sent.base,
            TrueAt := fun t s => 0 < t ∧ s = Sent.wasNot 0 Sent.base,
            wasNotTrue := Sent.wasNot }, fun _ _ => Iff.rfl, ?_, ?_, ?_⟩
  · intro t t' s _ _ _ hLater hAcc
    have h2 : Sent.wasNot t s = Sent.wasNot 0 Sent.base := hLater.2
    cases h2
    exact Nat.lt_irrefl 0 hAcc.1
  · intro ⟨t, t', s, _, hAcc, hLater⟩
    have h2 : Sent.wasNot t s = Sent.wasNot 0 Sent.base := hLater.2
    cases h2
    exact Nat.lt_irrefl 0 hAcc.1
  · exact ⟨Sent.base, fun h => Nat.lt_irrefl 0 h.1, Nat.zero_lt_one, rfl⟩

/-! ## Part 3. Acceptance in the long run -/

/-- From some moment on, the sentence is always accepted. -/
def EventuallyAccepted {Sentence : Type} (Accepts : Nat → Sentence → Prop)
    (s : Sentence) : Prop :=
  ∃ n, ∀ m, n ≤ m → Accepts m s

/-- The cost theorem does not reach acceptance in the long run. In this
practice a sentence is true exactly when it is accepted from some moment on.
The practice revises, its later verdicts mean what they say, and the base
sentence was accepted at time 0 without being true.

The model shows consistency and nothing more. It is built from the side of
truth: from time 1 on the practice accepts exactly the sentences that are
true in the sense of `realTrue`. It gives no reason to think that truth is
constituted by what is accepted in the long run. -/
theorem long_run_reduction_is_consistent :
    ∃ P : Practice,
      (∀ t s, P.TrueAt t s ↔ EventuallyAccepted P.Accepts s) ∧
      P.Revises ∧ P.VerdictsFactive ∧ ¬ P.AcceptedIsTrue := by
  refine ⟨{ Sentence := Sent,
            Accepts := fun n s => (n = 0 ∧ s = Sent.base) ∨ (0 < n ∧ realTrue s),
            TrueAt := fun _ s => realTrue s, wasNotTrue := Sent.wasNot },
          ?_, ?_, fun _ _ _ _ _ _ h => h, ?_⟩
  · intro _ s
    exact ⟨fun h => ⟨1, fun _ hm => Or.inr ⟨Nat.lt_of_lt_of_le Nat.zero_lt_one hm, h⟩⟩,
      fun ⟨n, hn⟩ =>
        match hn (n + 1) (Nat.le_succ n) with
        | Or.inl h => absurd h.1 (Nat.succ_ne_zero n)
        | Or.inr h => h.2⟩
  · refine ⟨0, 1, Sent.base, Nat.zero_lt_one, Or.inl ⟨rfl, rfl⟩, ?_,
      Or.inr ⟨Nat.zero_lt_one, fun h => h⟩⟩
    intro h
    cases h with
    | inl h => exact Nat.succ_ne_zero 0 h.1
    | inr h => exact h.2
  · intro hA
    exact hA 0 Sent.base (Or.inl ⟨rfl, rfl⟩)

/-! ## Part 4. The dilemma about "discourse"

`c13` says that no reading of "discourse" makes it true both that truth is an
effect of discourse and that language is the ground of truth. Here a world
fixes what is said in it and what is true in it. A reading of "discourse" is
any feature `disc` of a world.
-/

section Dilemma

variable {World Record Sentence : Type}

/-- Truth is fixed by `disc`: worlds alike in `disc` are alike in what is
true. -/
def FixedBy {α : Type} (IsTrue : World → Sentence → Prop) (disc : World → α) : Prop :=
  ∀ w w' s, disc w = disc w' → (IsTrue w s ↔ IsTrue w' s)

/-- `disc` is settled by what is said: it is a function of what is said. -/
def SettledBySaid {α : Type} (said : World → Record) (disc : World → α) : Prop :=
  ∃ f : Record → α, ∀ w, disc w = f (said w)

/-- What the dilemma comes to, on one reading of its terms. Read "truth is an
effect of discourse" as: truth is fixed by discourse, in the sense that worlds
alike in discourse are alike in what is true. Read "discourse is linguistic"
as: discourse is a function of what is said. Then truth is fixed by some
feature that is a function of what is said exactly when truth is fixed by
what is said. So on this reading the claim of `c13`, that no reading of
"discourse" does both jobs, comes to the claim that truth is not fixed by
what is said, and against someone who holds that it is, the dilemma adds
nothing. The entry's words "effect" and "ground" may mean more than this
reading gives them, and its premises about looking and measuring have no
counterpart here. -/
theorem fixed_by_something_said_iff (said : World → Record)
    (IsTrue : World → Sentence → Prop) :
    (∃ (α : Type) (disc : World → α),
        FixedBy IsTrue disc ∧ SettledBySaid said disc) ↔
      FixedBy IsTrue said :=
  ⟨fun ⟨_, disc, hFix, f, hf⟩ w w' s hSame =>
     hFix w w' s (by rw [hf w, hf w', hSame]),
   fun h => ⟨Record, said, h, fun r => r, fun _ => rfl⟩⟩

/-- The dilemma in the form the entry gives. If truth is not fixed by what is
said, then any reading of "discourse" on which truth is fixed by discourse is
a reading on which discourse is not settled by what is said. This is one
direction of the theorem above. Its premise, that truth is not fixed by what
is said, is assumed and not proved.

Some feature always fixes truth, namely the whole situation, so the theorem
never lacks instances. For the same reason it says nothing about what the
feature is: nothing here ties it to practice or to inquiry. -/
theorem discourse_dilemma (said : World → Record)
    (IsTrue : World → Sentence → Prop) (hNot : ¬ FixedBy IsTrue said)
    {α : Type} (disc : World → α) (hFix : FixedBy IsTrue disc) :
    ¬ SettledBySaid said disc :=
  fun hSet => hNot ((fixed_by_something_said_iff said IsTrue).mp ⟨α, disc, hFix, hSet⟩)

/-- The premise of the dilemma follows from a pair of worlds that agree in
everything said and differ in whether some sentence is true. The entry's
case for such a pair is `c12`. -/
theorem two_worlds_refute_fixed_by_said (said : World → Record)
    (IsTrue : World → Sentence → Prop)
    (hPair : ∃ w w' s, said w = said w' ∧ IsTrue w s ∧ ¬ IsTrue w' s) :
    ¬ FixedBy IsTrue said :=
  fun hFix =>
    let ⟨w, w', s, hSame, hT, hN⟩ := hPair
    hN ((hFix w w' s hSame).mp hT)

end Dilemma

/-- A limit of the condition on verdicts, stated by the first audit from
another company's model, whose proof is used here. The condition can hold of
a practice whose operator is idle. In this practice `wasNotTrue t s` is `s`
itself, truth at a time is acceptance at that time, and the one sentence is
accepted and true at time 0 and at no other time. The condition on verdicts
holds because the practice never corrects itself. So the condition does not
by itself make the operator mean "was not true", and
`no_self_correction_gives_verdicts` should not be read as saying that the
verdicts of a practice that never corrects itself are reliable. -/
theorem verdicts_condition_with_idle_operator :
    ∃ P : Practice,
      (∀ t s, P.wasNotTrue t s = s) ∧ P.Reduction ∧ P.VerdictsFactive ∧
      (∃ s, P.Accepts 0 s ∧ P.TrueAt 0 s) := by
  refine ⟨{ Sentence := Unit, Accepts := fun t _ => t = 0, TrueAt := fun t _ => t = 0,
            wasNotTrue := fun _ s => s }, fun _ _ => rfl, fun _ _ => Iff.rfl, ?_, ⟨(), rfl, rfl⟩⟩
  apply no_self_correction_gives_verdicts
  rintro ⟨t, t', _, htt', ht0, ht'0⟩
  subst ht0; subst ht'0
  exact Nat.lt_irrefl 0 htt'

end Scandal.LanguageAndTruth.Acceptance

/-! ## Axiom report -/

open Scandal.LanguageAndTruth.Acceptance in
#print axioms hallucination_argument
open Scandal.LanguageAndTruth.Acceptance in
#print axioms premise_one_exactly
open Scandal.LanguageAndTruth.Acceptance in
#print axioms acceptable_falsehood_iff
open Scandal.LanguageAndTruth.Acceptance in
#print axioms reduction_gives_accepted_is_true
open Scandal.LanguageAndTruth.Acceptance in
#print axioms revises_gives_self_correction
open Scandal.LanguageAndTruth.Acceptance in
#print axioms self_correction_cost
open Scandal.LanguageAndTruth.Acceptance in
#print axioms no_self_correction_gives_verdicts
open Scandal.LanguageAndTruth.Acceptance in
#print axioms verdicts_iff_no_self_correction
open Scandal.LanguageAndTruth.Acceptance in
#print axioms timeless_reduction_forbids_change
open Scandal.LanguageAndTruth.Acceptance in
#print axioms realist_exit
open Scandal.LanguageAndTruth.Acceptance in
#print axioms relativist_exit
open Scandal.LanguageAndTruth.Acceptance in
#print axioms unrevising_exit
open Scandal.LanguageAndTruth.Acceptance in
#print axioms long_run_reduction_is_consistent
open Scandal.LanguageAndTruth.Acceptance in
#print axioms fixed_by_something_said_iff
open Scandal.LanguageAndTruth.Acceptance in
#print axioms discourse_dilemma
open Scandal.LanguageAndTruth.Acceptance in
#print axioms two_worlds_refute_fixed_by_said
open Scandal.LanguageAndTruth.Acceptance in
#print axioms verdicts_condition_with_idle_operator
