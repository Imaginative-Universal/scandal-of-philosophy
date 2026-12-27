/-!
# Transcendental arguments: validity, counterexamples with false belief, and one self-applying belief

Companion to the entry `transcendental-arguments`. Core Lean 4, no libraries.
Revised after a blind audit of the first version (2026-12-26), which found that
several names claimed more than the statements say.

Reading. `W` is a set of possible situations. A proposition is a set of
situations. `Bel p` is the proposition that `p` is believed. `Bel` is an
arbitrary operator: no believer and no laws of belief are assumed, except where
a theorem states an assumption.

What the file shows. Almost every result unfolds two definitions: an argument
from `P` to `Q` is valid when no situation has `P` without `Q`, and Stroud's
weakening move asserts that there is a situation with `P`, with belief in `Q`,
and without `Q`. The results are elementary. They are recorded so that the
entry's informal steps can be seen to be steps of logic and nothing more.

What the file does not show.
* It sets no limit on transcendental arguments beyond what validity already
  implies. The limit in the entry depends on a premise this file takes as a
  hypothesis: that the premise of the argument holds in several situations
  which differ from one another (the skeptical scenarios).
* Nothing here characterizes a transcendental argument, as opposed to any
  entailment from one proposition to another.
* `ConditionOfBelief` means only that belief entails `Q`. Nothing explanatory
  is included, and it holds vacuously where nothing is believed.
* The self-applying results (`error_cannot_be_falsely_believed` and its
  relatives) give no support to an external world. They say that the belief
  that some belief is false is never false, and that an identity of truth with
  belief fails wherever its denial is believed.
* Relativism in its usual form, on which a belief is true *for* its holder, is
  not addressed. `Measure` is the unrelativized doctrine that every belief of
  every agent is true.
* Because a proposition is a set of situations, propositions true in the same
  situations are identical, and every set of situations counts as a
  proposition. The self-applying results apply a quantifier over propositions
  to a proposition that contains that quantifier. Lean allows this. Predicative
  theories of propositions do not.
-/

namespace Scandal.TranscendentalArguments

/-- Propositions as sets of situations. -/
abbrev Proposition (W : Type) := W → Prop

variable {W : Type}

/-- Entailment from one premise to one conclusion: no situation has `P`
without `Q`. -/
def Valid (P Q : Proposition W) : Prop :=
  ∀ w, P w → Q w

/-- A counterexample with false belief: a situation in which `P` holds, `Q` is
believed, and `Q` is false. Stroud's weakening move asserts that such a
situation is possible. -/
def WeakeningSituation (Bel : Proposition W → Proposition W) (P Q : Proposition W) : Prop :=
  ∃ w, P w ∧ Bel Q w ∧ ¬ Q w

/-! ## Validity applied to several situations -/

/-- Validity applied to a family of situations: if `P` holds in each and the
argument from `P` to `Q` is valid, then `Q` holds in each. This is the
definition of `Valid` instantiated. -/
theorem valid_conclusion_holds_in_every_source {ι : Type} (src : ι → W) (P Q : Proposition W)
    (granted : ∀ i, P (src i)) (valid : Valid P Q) : ∀ i, Q (src i) :=
  fun i => valid (src i) (granted i)

/-- The same fact read as a limit: if `P` holds in every situation of the
family and `Q` fails in one of them, the argument from `P` to `Q` is not
valid. Only the situation in which `Q` fails is used: that `P` holds in the
others plays no part in the proof (audit 7). -/
theorem not_valid_of_fails_in_a_source {ι : Type} (src : ι → W) (P Q : Proposition W)
    (granted : ∀ i, P (src i)) (i : ι) (fails : ¬ Q (src i)) : ¬ Valid P Q :=
  fun valid => fails (valid (src i) (granted i))

/-- Two situations. If `P` holds in both and `F` holds in one and fails in the
other, then `P` entails neither `F` nor not-`F`. Each situation is a
counterexample to one of the two entailments. That such situations exist is a
hypothesis. -/
theorem no_valid_argument_separates (P F : Proposition W) (a b : W)
    (ha : P a) (hb : P b) (hFa : F a) (hFb : ¬ F b) :
    ¬ Valid P F ∧ ¬ Valid P (fun w => ¬ F w) :=
  ⟨fun h => hFb (h b hb), fun h => h a ha hFa⟩

/-! ## The weakening move asserts that a counterexample exists -/

/-- A valid argument has no counterexample, with or without false belief. -/
theorem valid_excludes_weakeningSituation (Bel : Proposition W → Proposition W)
    (P Q : Proposition W) (valid : Valid P Q) : ¬ WeakeningSituation Bel P Q :=
  fun ⟨w, hP, _, hnQ⟩ => hnQ (valid w hP)

/-- Suppose `P` entails that `Q` is believed (the modest result). Then every
counterexample to the argument from `P` to `Q` is a counterexample with false
belief, so the argument is valid exactly when there is none. This restates the
definition of validity under that hypothesis. Classical in one direction. -/
theorem valid_iff_no_weakeningSituation (Bel : Proposition W → Proposition W)
    (P Q : Proposition W) (modest : Valid P (Bel Q)) :
    Valid P Q ↔ ¬ WeakeningSituation Bel P Q :=
  ⟨valid_excludes_weakeningSituation Bel P Q,
   fun hn w hP => Classical.byContradiction fun hnQ => hn ⟨w, hP, modest w hP, hnQ⟩⟩

/-- The modest result does not entail the ambitious one. Model: two
situations; `Q` holds in one and fails in the other; what is believed, in
either situation, is whatever holds in the first. So `Q` is contingent, the
believer does not believe everything, belief in `Q` holds everywhere, and `Q`
fails in the second situation. -/
theorem modest_does_not_entail_ambitious :
    ∃ (Bel : Proposition Bool → Proposition Bool) (P Q : Proposition Bool),
      Valid P (Bel Q) ∧ WeakeningSituation Bel P Q ∧
      (∃ w, Q w) ∧ (∃ w, ¬ Q w) ∧ (∀ w, ¬ Bel (fun _ => False) w) :=
  ⟨fun p _ => p true, fun _ => True, fun w => w = true,
   fun _ _ => rfl,
   ⟨false, trivial, rfl, fun h => Bool.noConfusion h⟩,
   ⟨true, rfl⟩,
   ⟨false, fun h => Bool.noConfusion h⟩,
   fun _ h => h⟩

/-! ## Conclusions that cannot be falsely believed -/

/-- Belief in `Q` entails `Q`. Holds vacuously if `Q` is never believed. -/
def CannotBeFalselyBelieved (Bel : Proposition W → Proposition W) (Q : Proposition W) : Prop :=
  ∀ w, Bel Q w → Q w

/-- Any belief at all entails `Q`. Holds vacuously, for every `Q`, if nothing
is ever believed. -/
def ConditionOfBelief (Bel : Proposition W → Proposition W) (Q : Proposition W) : Prop :=
  ∀ (p : Proposition W) (w : W), Bel p w → Q w

/-- If any belief entails `Q`, then belief in `Q` entails `Q`. -/
theorem conditionOfBelief_cannot_be_falsely_believed
    (Bel : Proposition W → Proposition W) (Q : Proposition W)
    (h : ConditionOfBelief Bel Q) : CannotBeFalselyBelieved Bel Q :=
  fun w hB => h Q w hB

/-- If belief in `Q` entails `Q`, there is no counterexample with false belief
in `Q`, whatever the premise. -/
theorem no_weakeningSituation_of_cannot_be_falsely_believed
    (Bel : Proposition W → Proposition W) (P Q : Proposition W)
    (h : CannotBeFalselyBelieved Bel Q) : ¬ WeakeningSituation Bel P Q :=
  fun ⟨w, _, hB, hnQ⟩ => hnQ (h w hB)

/-- There is no counterexample with false belief in `Q` for any premise,
exactly when belief in `Q` entails `Q`. Nearly definitional: take the premise
that holds everywhere. Classical in one direction. -/
theorem no_weakeningSituation_for_any_premise_iff
    (Bel : Proposition W → Proposition W) (Q : Proposition W) :
    (∀ P : Proposition W, ¬ WeakeningSituation Bel P Q) ↔ CannotBeFalselyBelieved Bel Q :=
  ⟨fun h w hB => Classical.byContradiction fun hnQ => h (fun _ => True) ⟨w, trivial, hB, hnQ⟩,
   fun h P => no_weakeningSituation_of_cannot_be_falsely_believed Bel P Q h⟩

/-! ## One self-applying belief

`Error` says that some belief is false. `Diverge` says that belief and truth
fail to coincide somewhere, by error or by ignorance; a single unbelieved
truth makes it true. `Coincide` is the denial of `Diverge` (classically).
The results of this section are one fact in several forms: a belief that
would be an instance of what it says if it were false cannot be false. -/

/-- Some belief is false. -/
def Error (Bel : Proposition W → Proposition W) : Proposition W :=
  fun w => ∃ p : Proposition W, ¬ p w ∧ Bel p w

/-- Belief and truth differ somewhere: something is so and is not believed, or
something is believed and is not so. -/
def Diverge (Bel : Proposition W → Proposition W) : Proposition W :=
  fun w => ∃ p : Proposition W, (p w ∧ ¬ Bel p w) ∨ (¬ p w ∧ Bel p w)

/-- Every belief is true. One direction only: nothing is said about whether
every truth is believed. -/
def Infallible (Bel : Proposition W → Proposition W) : Proposition W :=
  fun w => ∀ p : Proposition W, Bel p w → p w

/-- What is so is exactly what is believed. This is a coincidence in extension
at one situation. A thesis that truth is nothing but acceptance entails it and
is not captured by it. -/
def Coincide (Bel : Proposition W → Proposition W) : Proposition W :=
  fun w => ∀ p : Proposition W, p w ↔ Bel p w

/-- Every counterexample with false belief is a situation in which some belief
is false. -/
theorem weakeningSituation_has_error (Bel : Proposition W → Proposition W)
    (P Q : Proposition W) (h : WeakeningSituation Bel P Q) : ∃ w, Error Bel w :=
  let ⟨w, _, hB, hnQ⟩ := h
  ⟨w, Q, hnQ, hB⟩

/-- Constructive core. If it is believed that some belief is false, it is not
the case that no belief is false: were the belief false, it would itself be a
false belief. -/
theorem error_not_falsely_believed (Bel : Proposition W → Proposition W) (w : W)
    (h : Bel (Error Bel) w) : ¬¬ Error Bel w :=
  fun hn => hn ⟨Error Bel, hn, h⟩

/-- Classical form: the belief that some belief is false is never false. -/
theorem error_cannot_be_falsely_believed (Bel : Proposition W → Proposition W) :
    CannotBeFalselyBelieved Bel (Error Bel) :=
  fun w h => Classical.byContradiction (error_not_falsely_believed Bel w h)

/-- A consequence in the manner of Prior (1961). Whoever believes that some
belief is false has a false belief other than that one. So a believer all of
whose other beliefs are true cannot have this belief. Classical. -/
theorem believed_error_has_another_witness (Bel : Proposition W → Proposition W) (w : W)
    (h : Bel (Error Bel) w) : ∃ p : Proposition W, ¬ p w ∧ Bel p w ∧ p ≠ Error Bel :=
  have hE : Error Bel w := error_cannot_be_falsely_believed Bel w h
  let ⟨p, hnp, hB⟩ := hE
  ⟨p, hnp, hB, fun heq => hnp (heq ▸ hE)⟩

/-- So there is no counterexample with false belief in `Error`, whatever the
premise. This does not say that any premise entails `Error`. -/
theorem no_weakeningSituation_for_error (Bel : Proposition W → Proposition W)
    (P : Proposition W) : ¬ WeakeningSituation Bel P (Error Bel) :=
  fun ⟨w, _, hB, hn⟩ => error_not_falsely_believed Bel w hB hn

/-- The same fact from the other side: if every belief is true, it is not
believed that some belief is false. Constructive. -/
theorem infallible_excludes_believed_error (Bel : Proposition W → Proposition W) (w : W)
    (h : Infallible Bel w) : ¬ Bel (Error Bel) w :=
  fun hB => let ⟨p, hnp, hBp⟩ := h (Error Bel) hB; hnp (h p hBp)

/-- The same fact for `Diverge`: the belief that belief and truth differ
somewhere is never false. Classical. Note that `Diverge` is true wherever one
truth is unbelieved, so this is weaker than the result for `Error`. -/
theorem diverge_cannot_be_falsely_believed (Bel : Proposition W → Proposition W) :
    CannotBeFalselyBelieved Bel (Diverge Bel) :=
  fun _ h => Classical.byContradiction fun hn => hn ⟨Diverge Bel, Or.inr ⟨hn, h⟩⟩

/-- The same fact for `Coincide`: if what is so is exactly what is believed,
it is not believed that the two differ. Constructive. Equivalently, where it
is believed that they differ, they do not coincide. -/
theorem coincide_excludes_believed_divergence
    (Bel : Proposition W → Proposition W) (w : W)
    (h : Coincide Bel w) : ¬ Bel (Diverge Bel) w := by
  intro hB
  have ⟨p, hp⟩ : Diverge Bel w := (h (Diverge Bel)).mpr hB
  cases hp with
  | inl hl => exact hl.2 ((h p).mp hl.1)
  | inr hr => exact hr.1 ((h p).mpr hr.2)

/-! ## Plato's argument against Protagoras, unrelativized -/

/-- Every belief of every agent is true. Truth here is absolute, so this is
universal infallibility and not relativism. With no agents it holds
trivially. -/
def Measure {A : Type} (Bel : A → Proposition W → Proposition W) : Proposition W :=
  fun w => ∀ (a : A) (p : Proposition W), Bel a p w → p w

/-- If some agent believes that `Measure` fails, it fails: were all beliefs
true, that one would be. The existence of a dissenter is a hypothesis.
Constructive. Compare *Theaetetus* 170a–171c. -/
theorem measure_fails_if_disbelieved {A : Type} (Bel : A → Proposition W → Proposition W)
    (w : W) (a : A) (h : Bel a (fun v => ¬ Measure Bel v) w) : ¬ Measure Bel w :=
  fun hM => hM a (fun v => ¬ Measure Bel v) h hM

/-- `Measure` is not inconsistent. It holds, with an agent present, where
nothing is believed. So the argument above refutes it only given dissent. -/
theorem measure_can_hold :
    ∃ (Bel : Unit → Proposition Unit → Proposition Unit) (w : Unit), Measure Bel w :=
  ⟨fun _ _ _ => False, (), fun _ _ h => h.elim⟩

/-- `Measure` can also hold where things are believed. Two agents and two
situations, and each agent believes in a situation exactly what holds there.
Every agent believes something and no agent believes the proposition that
holds nowhere. The statement and the proof are from the first audit by
another company's model, which pointed out that the model above meets
`Measure` only because nothing is believed in it. -/
theorem measure_can_hold_with_beliefs :
    ∃ (Bel : Bool → Proposition Bool → Proposition Bool) (w : Bool),
      Measure Bel w ∧ (∀ a, ∃ p, Bel a p w) ∧
      (∀ a v, ¬ Bel a (fun _ => False) v) := by
  refine ⟨fun _ p v => p v, true, fun _ _ h => h, ?_, ?_⟩
  · intro _; exact ⟨fun v => v = true, rfl⟩
  · intro _ _ h; exact h

#print axioms valid_conclusion_holds_in_every_source
#print axioms not_valid_of_fails_in_a_source
#print axioms no_valid_argument_separates
#print axioms valid_excludes_weakeningSituation
#print axioms valid_iff_no_weakeningSituation
#print axioms modest_does_not_entail_ambitious
#print axioms conditionOfBelief_cannot_be_falsely_believed
#print axioms no_weakeningSituation_of_cannot_be_falsely_believed
#print axioms no_weakeningSituation_for_any_premise_iff
#print axioms weakeningSituation_has_error
#print axioms error_not_falsely_believed
#print axioms error_cannot_be_falsely_believed
#print axioms believed_error_has_another_witness
#print axioms no_weakeningSituation_for_error
#print axioms infallible_excludes_believed_error
#print axioms diverge_cannot_be_falsely_believed
#print axioms coincide_excludes_believed_divergence
#print axioms measure_fails_if_disbelieved
#print axioms measure_can_hold

#print axioms measure_can_hold_with_beliefs

end Scandal.TranscendentalArguments
