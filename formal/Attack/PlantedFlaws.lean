/-
Countermodels for three of the ten planted flaws in the test of 2026-12-27
(`formal/attack-1`, and the report "Attack by Another Lab's Model, Part 1").

In that test ten claims were altered so that each had one known flaw, and two
models were asked to attack them without being told which claims were altered.
For seven of the ten, a theorem that was already in this folder shows that the
altered claim is false; the key of the test names them. The three theorems
here cover the other three. Their statements are the ones in the key file that
was fixed before the first call (`formal/attack-1/Key.lean.txt`), placed in a
namespace.

Three theorems were added afterward, when a model from another lab had read
the file (Audit 10 in `formal/AUDIT.md`) and pointed out that two of the
countermodels rest on a believer who believes what holds nowhere, or on there
being no knowledge at all. They show how far each countermodel depends on
that, and they were not part of the key.

The axioms used are `propext` and, where two propositions are shown to be
the same function, `Quot.sound`. `Classical.choice` is not used.
-/

namespace Scandal.Attack.PlantedFlaws

abbrev Proposition (W : Type) := W → Prop

/-- Some believed proposition is true. -/
def SomeBeliefTrue {W : Type} (Bel : Proposition W → Proposition W) : Proposition W :=
  fun w => ∃ P : Proposition W, Bel P w ∧ P w

/-- Altered from transcendental-arguments-c7: "the belief that some belief is
true cannot itself be false" is false. One situation; the only proposition
believed is the one that holds nowhere, and the proposition that some belief
is true is that proposition. -/
theorem some_belief_true_can_be_falsely_believed :
    ∃ Bel : Proposition Unit → Proposition Unit,
      Bel (SomeBeliefTrue Bel) () ∧ ¬ SomeBeliefTrue Bel () := by
  refine ⟨fun P _ => P = fun _ => False, ?_, ?_⟩
  · show SomeBeliefTrue (fun P _ => P = fun _ => False) = fun _ => False
    funext w
    apply propext
    constructor
    · rintro ⟨P, hP, hw⟩
      have : P = fun _ => False := hP
      rw [this] at hw
      exact hw
    · intro h; exact h.elim
  · rintro ⟨P, hP, hw⟩
    have : P = fun _ => False := hP
    rw [this] at hw
    exact hw

/-- A reader from another lab (Audit 10) pointed out that the believer above
believes only what holds nowhere, and asked whether the countermodel survives
if no such belief is allowed. With one situation it does not. -/
theorem no_consistent_countermodel_with_one_situation :
    ¬ ∃ Bel : Proposition Unit → Proposition Unit,
      (∀ q, (∀ v, ¬ q v) → ∀ w, ¬ Bel q w) ∧
      Bel (SomeBeliefTrue Bel) () ∧ ¬ SomeBeliefTrue Bel () := by
  rintro ⟨Bel, hcons, hB, hn⟩
  exact hcons (SomeBeliefTrue Bel) (fun () h => hn h) () hB

/-- With two situations it does. In the situation `true` the believer
believes only what holds everywhere. In the situation `false` she believes
only that some belief of hers is true, which holds in `true` and not in
`false`. She never believes what holds nowhere, and in `false` she falsely
believes that some belief of hers is true. -/
theorem some_belief_true_can_be_falsely_believed_by_consistent_believer :
    ∃ Bel : Proposition Bool → Proposition Bool,
      (∀ q, (∀ v, ¬ q v) → ∀ w, ¬ Bel q w) ∧
      Bel (SomeBeliefTrue Bel) false ∧ ¬ SomeBeliefTrue Bel false := by
  refine ⟨fun q w => (w = true ∧ q = fun _ => True) ∨
      (w = false ∧ q = fun v => v = true), ?_, ?_, ?_⟩
  · intro q hq w h
    rcases h with ⟨_, rfl⟩ | ⟨_, rfl⟩
    · exact hq true trivial
    · exact hq true rfl
  · refine Or.inr ⟨rfl, ?_⟩
    funext v
    apply propext
    constructor
    · rintro ⟨P, hB, hP⟩
      rcases hB with ⟨hv, _⟩ | ⟨_, rfl⟩
      · exact hv
      · exact hP
    · intro hv
      exact ⟨fun _ => True, Or.inl ⟨hv, rfl⟩, trivial⟩
  · rintro ⟨P, hB, hP⟩
    rcases hB with ⟨hv, _⟩ | ⟨_, rfl⟩
    · cases hv
    · cases hP

/-- Altered from transcendental-arguments-c6: a condition of there being
knowledge at all can be falsely believed. Q is "something is known". It holds
wherever anything is known. In the one situation of the model Q is believed
and nothing is known. -/
theorem condition_of_knowledge_can_be_falsely_believed :
    ∃ (Know Bel : Proposition Unit → Proposition Unit) (Q : Proposition Unit),
      (∀ w, (∃ P, Know P w) → Q w) ∧ Bel Q () ∧ ¬ Q () := by
  refine ⟨fun _ _ => False, fun _ _ => True, fun _ => False, ?_, trivial, fun h => h⟩
  intro w ⟨_, h⟩
  exact h

/-- The same reader asked whether the countermodel above depends on there
being no knowledge and on a believer who believes everything. It does not.
This model was written by that reader (Gemini 4 Carbon, Audit 10): knowledge
is factive and something is known, the believer never believes what holds
nowhere, Q holds wherever anything is known, and in the situation `false` Q
is believed and does not hold. -/
theorem condition_of_knowledge_falsely_believed_where_something_is_known :
    ∃ (Know Bel : Proposition Bool → Proposition Bool) (Q : Proposition Bool),
      (∀ P w, Know P w → P w) ∧
      (∃ P w, Know P w) ∧
      (∀ q, (∀ v, ¬ q v) → ∀ w, ¬ Bel q w) ∧
      (∀ w, (∃ P, Know P w) → Q w) ∧
      Bel Q false ∧ ¬ Q false :=
  ⟨fun P w => w = true ∧ P true,
   fun P _ => P true,
   fun w => w = true,
   fun _ _ ⟨hw, hP⟩ => hw ▸ hP,
   ⟨fun _ => True, true, rfl, trivial⟩,
   fun _ hq _ hB => hq true hB,
   fun _ ⟨_, hw, _⟩ => hw,
   rfl,
   Bool.noConfusion⟩

/-- Altered from language-and-truth-c17, with the times dropped from the
verdict: the three statements can all hold. Two times and two statements,
`true` for s and `false` for "s is not true". Whatever is accepted at a time
is true then; s is accepted at the earlier time and its denial at the later;
and the verdict means what it says at its own time. -/
theorem tensed_variant_is_consistent :
    ∃ (TrueAt Accepts : Bool → Bool → Prop),
      (∀ t x, Accepts t x → TrueAt t x) ∧
      (Accepts false true ∧ Accepts true false) ∧
      (∀ t, TrueAt t false ↔ ¬ TrueAt t true) := by
  refine ⟨fun t x => t = !x, fun t x => t = !x, fun _ _ h => h, ⟨rfl, rfl⟩, ?_⟩
  intro t
  cases t <;> simp

end Scandal.Attack.PlantedFlaws

#print axioms Scandal.Attack.PlantedFlaws.some_belief_true_can_be_falsely_believed
#print axioms Scandal.Attack.PlantedFlaws.condition_of_knowledge_can_be_falsely_believed
#print axioms Scandal.Attack.PlantedFlaws.tensed_variant_is_consistent
#print axioms Scandal.Attack.PlantedFlaws.no_consistent_countermodel_with_one_situation
#print axioms Scandal.Attack.PlantedFlaws.some_belief_true_can_be_falsely_believed_by_consistent_believer
#print axioms Scandal.Attack.PlantedFlaws.condition_of_knowledge_falsely_believed_where_something_is_known
