/-!
# Transcendental arguments: the ceiling, the weakening move, and the peritrope

Companion to the entry `transcendental-arguments`. Core Lean 4, no libraries.

Reading. `W` is a set of possible situations. A proposition is a set of
situations. `Bel p` is the proposition that `p` is believed by a thinker, or
accepted by a community: the reading is left open. Nothing is assumed about
`Bel` except where a theorem states it.

A transcendental argument from `P` to `Q` is valid when `Q` holds in every
situation in which `P` holds. The weakening move (Stroud 1968) is the claim
that there is a situation in which `P` holds and `Q` is believed and `Q` is
false.

Limits of the model. Because a proposition is a set of situations, two
propositions true in the same situations are one proposition, so `Bel` cannot
tell them apart. The theorems below do not use that fact. The file certifies
that the stated conclusions follow from the stated premises. Whether the
premises are true, and above all whether the skeptical scenarios are possible
situations in which the premise of a given transcendental argument holds, is
not settled here.

Ladder level of the results: validity certificates, one counter-model, and one
cost theorem (`no_valid_argument_separates`).
-/

namespace Scandal.TranscendentalArguments

/-- Propositions as sets of situations. -/
abbrev Proposition (W : Type) := W → Prop

variable {W : Type}

/-- The argument from `P` to `Q` is valid: no situation has `P` without `Q`. -/
def Valid (P Q : Proposition W) : Prop :=
  ∀ w, P w → Q w

/-- The situation that the weakening move describes: `P` holds, `Q` is
believed, and `Q` is false. -/
def Weakening (Bel : Proposition W → Proposition W) (P Q : Proposition W) : Prop :=
  ∃ w, P w ∧ Bel Q w ∧ ¬ Q w

/-! ## The ceiling -/

/-- The ceiling. Let `src` be a family of situations, the possible sources of
the experience that `P` reports, and suppose `P` holds in each. Then the
conclusion of any valid argument from `P` is true in every one of them. -/
theorem ceiling {ι : Type} (src : ι → W) (P Q : Proposition W)
    (granted : ∀ i, P (src i)) (valid : Valid P Q) : ∀ i, Q (src i) :=
  fun i => valid (src i) (granted i)

/-- Cost form. If `P` holds in two situations and `F` holds in one of them and
fails in the other, then no valid argument from `P` concludes `F`, and none
concludes not-`F`. Constructive. -/
theorem no_valid_argument_separates (P F : Proposition W) (a b : W)
    (ha : P a) (hb : P b) (hFa : F a) (hFb : ¬ F b) :
    ¬ Valid P F ∧ ¬ Valid P (fun w => ¬ F w) :=
  ⟨fun h => hFb (h b hb), fun h => h a ha hFa⟩

/-! ## The weakening move is a claim about what is possible -/

/-- A valid argument leaves no situation of the kind the weakening move
describes. Constructive. -/
theorem valid_excludes_weakening (Bel : Proposition W → Proposition W)
    (P Q : Proposition W) (valid : Valid P Q) : ¬ Weakening Bel P Q :=
  fun ⟨w, hP, _, hnQ⟩ => hnQ (valid w hP)

/-- Suppose the modest result holds: `P` requires that `Q` be believed. Then
the ambitious argument from `P` to `Q` is valid exactly when the situation the
weakening move describes does not exist. Classical in one direction. -/
theorem valid_iff_no_weakening (Bel : Proposition W → Proposition W)
    (P Q : Proposition W) (modest : Valid P (Bel Q)) :
    Valid P Q ↔ ¬ Weakening Bel P Q :=
  ⟨valid_excludes_weakening Bel P Q,
   fun hn w hP => Classical.byContradiction fun hnQ => hn ⟨w, hP, modest w hP, hnQ⟩⟩

/-- The weakening move is not empty: there are a `Bel`, a `P` and a `Q` for
which the situation it describes exists. Two-line counter-model to the idea
that modest arguments are always ambitious ones. -/
theorem weakening_possible_for_some :
    ∃ (Bel : Proposition Unit → Proposition Unit) (P Q : Proposition Unit),
      Valid P (Bel Q) ∧ Weakening Bel P Q :=
  ⟨fun _ _ => True, fun _ => True, fun _ => False,
   fun _ _ => trivial, ⟨(), trivial, trivial, fun h => h⟩⟩

/-! ## Where the weakening move fails -/

/-- `Q` cannot be falsely believed. -/
def CannotBeFalselyBelieved (Bel : Proposition W → Proposition W) (Q : Proposition W) : Prop :=
  ∀ w, Bel Q w → Q w

/-- `Q` is a condition of there being belief at all: wherever anything is
believed, `Q` holds. -/
def ConditionOfBelief (Bel : Proposition W → Proposition W) (Q : Proposition W) : Prop :=
  ∀ (p : Proposition W) (w : W), Bel p w → Q w

/-- A condition of there being belief at all cannot be falsely believed. -/
theorem conditionOfBelief_cannot_be_falsely_believed
    (Bel : Proposition W → Proposition W) (Q : Proposition W)
    (h : ConditionOfBelief Bel Q) : CannotBeFalselyBelieved Bel Q :=
  fun w hB => h Q w hB

/-- If `Q` cannot be falsely believed, the weakening move fails for `Q`
whatever the premise. Constructive. -/
theorem no_weakening_of_cannot_be_falsely_believed
    (Bel : Proposition W → Proposition W) (P Q : Proposition W)
    (h : CannotBeFalselyBelieved Bel Q) : ¬ Weakening Bel P Q :=
  fun ⟨w, _, hB, hnQ⟩ => hnQ (h w hB)

/-- The exact criterion. The weakening move fails for `Q` against every
premise just in case `Q` cannot be falsely believed. Classical in one
direction. -/
theorem weakening_fails_iff (Bel : Proposition W → Proposition W) (Q : Proposition W) :
    (∀ P : Proposition W, ¬ Weakening Bel P Q) ↔ CannotBeFalselyBelieved Bel Q :=
  ⟨fun h w hB => Classical.byContradiction fun hnQ => h (fun _ => True) ⟨w, trivial, hB, hnQ⟩,
   fun h P => no_weakening_of_cannot_be_falsely_believed Bel P Q h⟩

/-- So the weakening move fails for every condition of there being belief at
all. This is the entry's "privileged class", with belief in place of language. -/
theorem no_weakening_for_condition_of_belief
    (Bel : Proposition W → Proposition W) (P Q : Proposition W)
    (h : ConditionOfBelief Bel Q) : ¬ Weakening Bel P Q :=
  no_weakening_of_cannot_be_falsely_believed Bel P Q
    (conditionOfBelief_cannot_be_falsely_believed Bel Q h)

/-! ## The contrast the move is stated in -/

/-- Belief and truth diverge somewhere: something is so and is not believed,
or something is believed and is not so. -/
def Diverge (Bel : Proposition W → Proposition W) : Proposition W :=
  fun w => ∃ p : Proposition W, (p w ∧ ¬ Bel p w) ∨ (¬ p w ∧ Bel p w)

/-- Every situation of the kind the weakening move describes, for any `Q`, is
a situation in which belief and truth diverge. So whoever makes the move for
some `Q` is committed to the possibility of divergence. -/
theorem weakening_commits_to_divergence (Bel : Proposition W → Proposition W)
    (Q : Proposition W) (w : W) (hB : Bel Q w) (hnQ : ¬ Q w) : Diverge Bel w :=
  ⟨Q, Or.inr ⟨hnQ, hB⟩⟩

/-- Constructive core. If it is believed that belief and truth diverge, it is
not the case that they do not: were the belief false, it would itself be a
believed falsehood. -/
theorem diverge_not_falsely_believed (Bel : Proposition W → Proposition W) (w : W)
    (h : Bel (Diverge Bel) w) : ¬¬ Diverge Bel w :=
  fun hn => hn ⟨Diverge Bel, Or.inr ⟨hn, h⟩⟩

/-- Classical form. The belief that belief and truth diverge cannot be false. -/
theorem diverge_cannot_be_falsely_believed (Bel : Proposition W → Proposition W) :
    CannotBeFalselyBelieved Bel (Diverge Bel) :=
  fun w h => Classical.byContradiction (diverge_not_falsely_believed Bel w h)

/-- So the weakening move fails for the divergence of belief and truth,
whatever the premise. Constructive. -/
theorem no_weakening_for_divergence (Bel : Proposition W → Proposition W)
    (P : Proposition W) : ¬ Weakening Bel P (Diverge Bel) :=
  fun ⟨w, _, hB, hn⟩ => diverge_not_falsely_believed Bel w hB hn

/-! ## The peritrope -/

/-- Truth is acceptance: what is so is exactly what is believed. -/
def TruthIsBelief (Bel : Proposition W → Proposition W) : Proposition W :=
  fun w => ∀ p : Proposition W, p w ↔ Bel p w

/-- If truth is acceptance, it is not accepted that the two diverge.
Constructive. -/
theorem truthIsBelief_excludes_believed_divergence
    (Bel : Proposition W → Proposition W) (w : W)
    (h : TruthIsBelief Bel w) : ¬ Bel (Diverge Bel) w := by
  intro hB
  have ⟨p, hp⟩ : Diverge Bel w := (h (Diverge Bel)).mpr hB
  cases hp with
  | inl hl => exact hl.2 ((h p).mp hl.1)
  | inr hr => exact hr.1 ((h p).mpr hr.2)

/-- Contrapositive: if it is accepted that truth and acceptance diverge, then
truth is not acceptance. Constructive. -/
theorem believed_divergence_refutes_truthIsBelief
    (Bel : Proposition W → Proposition W) (w : W)
    (hB : Bel (Diverge Bel) w) : ¬ TruthIsBelief Bel w :=
  fun h => truthIsBelief_excludes_believed_divergence Bel w h hB

/-- The measure doctrine for many believers: whatever anyone believes is so. -/
def Measure {A : Type} (Bel : A → Proposition W → Proposition W) : Proposition W :=
  fun w => ∀ (a : A) (p : Proposition W), Bel a p w → p w

/-- The peritrope (Plato, *Theaetetus* 170a–171c), in unrelativized form. If
anyone believes that the measure doctrine is false, it is false.
Constructive. -/
theorem peritrope {A : Type} (Bel : A → Proposition W → Proposition W) (w : W) (a : A)
    (h : Bel a (fun v => ¬ Measure Bel v) w) : ¬ Measure Bel w :=
  fun hM => hM a (fun v => ¬ Measure Bel v) h hM

#print axioms ceiling
#print axioms no_valid_argument_separates
#print axioms valid_excludes_weakening
#print axioms valid_iff_no_weakening
#print axioms weakening_possible_for_some
#print axioms conditionOfBelief_cannot_be_falsely_believed
#print axioms no_weakening_of_cannot_be_falsely_believed
#print axioms weakening_fails_iff
#print axioms no_weakening_for_condition_of_belief
#print axioms weakening_commits_to_divergence
#print axioms diverge_not_falsely_believed
#print axioms diverge_cannot_be_falsely_believed
#print axioms no_weakening_for_divergence
#print axioms truthIsBelief_excludes_believed_divergence
#print axioms believed_divergence_refutes_truthIsBelief
#print axioms peritrope

end Scandal.TranscendentalArguments
