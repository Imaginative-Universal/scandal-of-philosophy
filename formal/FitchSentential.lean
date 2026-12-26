/-!
# Fitch's knowability argument over a language of sentences

Entry: `truth`, section "The retreat to ideal agreement". Claim `truth-c1`.
Written with that entry, after the first outside audit found that
`Fitch.lean` assumes more than the claim lists. Core Lean 4, no libraries.

Why a second file. In `Fitch.lean` a proposition is a set of possible
situations. Two consequences follow there that Fitch did not assume: whatever
follows from an accepted proposition is accepted, and every set of situations
has to be knowable. Here acceptance applies to sentences, and neither is
assumed. On the first, part 5 has a model in which distribution holds and
acceptance is not closed under entailment. Closure does follow here once all
three premises are assumed (`closure_from_premises`), as a result of the
argument and not as something assumed in it. On the second, the file has no
theorem.

Reading of the formal terms.

* `Sent` is a language with atoms, negation, conjunction, and an operator
  `acc a`, read "`a` is accepted". "Known" may be read for "accepted"
  throughout. The comments speak of "the subject" who accepts. Nothing in
  the file requires one thinker: `acc a` may be read "someone at some time
  accepts `a`", and then `collapse` says that each truth is accepted by
  someone, not that one thinker accepts them all.
* `W` is a set of possible situations. `R w v` says that situation `v` is
  possible relative to `w`. Nothing is assumed about `R`.
* `M.holds a w` says that the sentence `a` holds in situation `w`. Negation
  and conjunction have their usual clauses. Which sentences of the form
  `acc a` hold in which situations is left open, apart from the premises
  named in each theorem.
* *Factivity*: in every situation, if `acc a` holds then `a` holds.
* *Distribution*: in every situation, if `acc (a and b)` holds then `acc a`
  and `acc b` hold.
* *Knowability*: if `a` holds in a situation, then `acc a` holds in some
  situation possible relative to it. The same sentence is evaluated again in
  that second situation: what is accepted there is that things are so
  there, not that they were so in the first situation. This is assumed for
  every sentence of the language, sentences about acceptance included, and
  for nothing else.

What the file contains.

1. The argument: `fitch_weak` without excluded middle and `fitch` with it.
   Then `collapse`: under the three premises a sentence is accepted in a
   situation exactly when it holds there.
2. The same argument from premises about one situation and the situations
   possible relative to it (`fitch_weak_at`, `fitch_at`), and from the single
   instances of the premises that the argument uses for one sentence
   (`fitch_instance`).
3. Models in which the three premises hold together.
4. Models in which two premises hold and the conclusion fails, one for each
   premise, and one more for knowability restricted to sentences that do not
   mention acceptance.
5. A model in which factivity and distribution hold, knowability fails, and
   acceptance is not closed under entailment.
6. The result for any language that has the three operations.

Limits.

1. By `collapse`, every subject of whom the three premises are true accepts,
   in each situation and of each sentence, either it or its negation. So the
   models of part 3 show that the premises are consistent, also with several
   situations that differ and also when no situation is possible relative to
   itself. None of them shows a subject of limited knowledge, and none
   could.
2. Each model of part 4 shows that the other two premises do not give the
   conclusion. None shows that the conclusion requires the premise, or that
   no weaker premise would serve.
3. Negation is evaluated situation by situation: `not a` holds exactly
   where `a` does not. With excluded middle in the reasoning about models
   this makes negation classical. `fitch_weak` uses the clause without
   excluded middle. The file does not treat an intuitionistic semantics for
   the language, and it has no theorem that the step from `fitch_weak` to
   `fitch` cannot be made without excluded middle.
4. The language has no quantifiers and no words for possibility or time.
   This loses nothing for the argument: `fitch_any_language` gives the same
   result for any language that has the three operations, whatever else it
   has.
5. Whether any philosopher holds the premises is a separate question, not
   settled by this file.

Ladder level: validity certificate (parts 1, 2, and 6) and counter-model
(parts 4 and 5).
-/

namespace Scandal.FitchSentential

/-- Sentences: atoms, negation, conjunction, and "it is accepted that". -/
inductive Sent where
  | atom (n : Nat)
  | not (a : Sent)
  | and (a b : Sent)
  | acc (a : Sent)

/-- An assignment of sentences to the situations in which they hold, with
the usual clauses for negation and conjunction and no clause for `acc`. -/
structure Model (W : Type) where
  holds : Sent → W → Prop
  holds_not : ∀ a w, holds (.not a) w ↔ ¬ holds a w
  holds_and : ∀ a b w, holds (.and a b) w ↔ (holds a w ∧ holds b w)

variable {W : Type}

/-- Factivity, in every situation. -/
def Factive (M : Model W) : Prop :=
  ∀ a w, M.holds (.acc a) w → M.holds a w

/-- Distribution over conjunction, in every situation. -/
def Distributes (M : Model W) : Prop :=
  ∀ a b w, M.holds (.acc (.and a b)) w →
    (M.holds (.acc a) w ∧ M.holds (.acc b) w)

/-- Knowability: if a sentence holds in a situation, then that same sentence
is accepted in some situation possible relative to it. The accepted sentence
is evaluated in the situation in which it is accepted, not in the first
one. -/
def Knowable (R : W → W → Prop) (M : Model W) : Prop :=
  ∀ a w, M.holds a w → ∃ v, R w v ∧ M.holds (.acc a) v

/-! ## Part 1. The argument -/

/-- The core step. In no situation is the sentence "`a`, and `a` is not
accepted" itself accepted. Uses factivity and distribution in that
situation. -/
theorem fitch_conjunction_never_accepted (M : Model W) (hf : Factive M)
    (hd : Distributes M) (a : Sent) (v : W) :
    ¬ M.holds (.acc (.and a (.not (.acc a)))) v := by
  intro h
  have h12 := hd a (.not (.acc a)) v h
  have h3 := hf (.not (.acc a)) v h12.2
  exact (M.holds_not (.acc a) v).mp h3 h12.1

/-- Fitch's result without excluded middle. Under factivity, distribution,
and knowability, there is no situation and no sentence such that the
sentence holds there and is not accepted there. -/
theorem fitch_weak (R : W → W → Prop) (M : Model W) (hf : Factive M)
    (hd : Distributes M) (hk : Knowable R M) (a : Sent) (w : W) :
    ¬ (M.holds a w ∧ ¬ M.holds (.acc a) w) := by
  intro h
  have hconj : M.holds (.and a (.not (.acc a))) w :=
    (M.holds_and a (.not (.acc a)) w).mpr
      ⟨h.1, (M.holds_not (.acc a) w).mpr h.2⟩
  cases hk (.and a (.not (.acc a))) w hconj with
  | intro v hv => exact fitch_conjunction_never_accepted M hf hd a v hv.2

/-- Fitch's result with excluded middle. Under factivity, distribution, and
knowability, every sentence that holds in a situation is accepted in that
situation. This is `truth-c1` with each premise taken of every situation.
`fitch_at` gives it for one situation from less. -/
theorem fitch (R : W → W → Prop) (M : Model W) (hf : Factive M)
    (hd : Distributes M) (hk : Knowable R M) (a : Sent) (w : W) :
    M.holds a w → M.holds (.acc a) w := by
  intro ha
  exact Classical.byContradiction
    (fun hna => fitch_weak R M hf hd hk a w ⟨ha, hna⟩)

/-- Under the three premises, with excluded middle, a sentence is accepted
in a situation exactly when it holds there. -/
theorem collapse (R : W → W → Prop) (M : Model W) (hf : Factive M)
    (hd : Distributes M) (hk : Knowable R M) (a : Sent) (w : W) :
    M.holds (.acc a) w ↔ M.holds a w :=
  ⟨hf a w, fitch R M hf hd hk a w⟩

/-! ## Part 2. The same argument from fewer assumptions

The theorems of part 1 assume each premise of every situation and every
sentence. The argument uses less. -/

/-- The result for one situation `w`, without excluded middle. Knowability is
assumed of the sentences that hold in `w`, and factivity and distribution of
the situations possible relative to `w`. -/
theorem fitch_weak_at (R : W → W → Prop) (M : Model W) (w : W)
    (hf : ∀ a v, R w v → M.holds (.acc a) v → M.holds a v)
    (hd : ∀ a b v, R w v → M.holds (.acc (.and a b)) v →
      (M.holds (.acc a) v ∧ M.holds (.acc b) v))
    (hk : ∀ a, M.holds a w → ∃ v, R w v ∧ M.holds (.acc a) v) (a : Sent) :
    ¬ (M.holds a w ∧ ¬ M.holds (.acc a) w) := by
  intro h
  have hconj : M.holds (.and a (.not (.acc a))) w :=
    (M.holds_and a (.not (.acc a)) w).mpr
      ⟨h.1, (M.holds_not (.acc a) w).mpr h.2⟩
  cases hk (.and a (.not (.acc a))) hconj with
  | intro v hv =>
    have h12 := hd a (.not (.acc a)) v hv.1 hv.2
    have h3 := hf (.not (.acc a)) v hv.1 h12.2
    exact (M.holds_not (.acc a) v).mp h3 h12.1

/-- The result for one situation `w`, with excluded middle. Under the same
hypotheses as `fitch_weak_at`, every sentence that holds in `w` is accepted
in `w`. This is `truth-c1` with knowability taken of what is true in `w`
only, and factivity and distribution of the situations possible relative to
`w`. -/
theorem fitch_at (R : W → W → Prop) (M : Model W) (w : W)
    (hf : ∀ a v, R w v → M.holds (.acc a) v → M.holds a v)
    (hd : ∀ a b v, R w v → M.holds (.acc (.and a b)) v →
      (M.holds (.acc a) v ∧ M.holds (.acc b) v))
    (hk : ∀ a, M.holds a w → ∃ v, R w v ∧ M.holds (.acc a) v) (a : Sent) :
    M.holds a w → M.holds (.acc a) w := by
  intro ha
  exact Classical.byContradiction
    (fun hna => fitch_weak_at R M w hf hd hk a ⟨ha, hna⟩)

/-- Factivity in `w` itself is not among the hypotheses of the two theorems
above. With excluded middle it follows from two of them: knowability of what
holds in `w`, and factivity in the situations possible relative to `w`. So
those theorems do not cover a subject who accepts something false in `w`. -/
theorem factivity_at_follows (R : W → W → Prop) (M : Model W) (w : W)
    (hf : ∀ a v, R w v → M.holds (.acc a) v → M.holds a v)
    (hk : ∀ a, M.holds a w → ∃ v, R w v ∧ M.holds (.acc a) v) (a : Sent) :
    M.holds (.acc a) w → M.holds a w := by
  intro h
  refine Classical.byContradiction (fun hn => ?_)
  have hconj : M.holds (.and (.acc a) (.not a)) w :=
    (M.holds_and (.acc a) (.not a) w).mpr ⟨h, (M.holds_not a w).mpr hn⟩
  cases hk (.and (.acc a) (.not a)) hconj with
  | intro v hv =>
    have h2 := (M.holds_and (.acc a) (.not a) v).mp
      (hf (.and (.acc a) (.not a)) v hv.1 hv.2)
    exact (M.holds_not a v).mp h2.2 (hf a v hv.1 h2.1)

/-- The argument for one sentence `a` and one situation `w`, from the single
instances of the premises that it uses. Knowability is assumed of one
sentence, "`a`, and `a` is not accepted", in `w`. Distribution is assumed
for that sentence and factivity for "`a` is not accepted", both in the
situations possible relative to `w`. No excluded middle. -/
theorem fitch_instance (R : W → W → Prop) (M : Model W) (a : Sent) (w : W)
    (hf : ∀ v, R w v → M.holds (.acc (.not (.acc a))) v →
      M.holds (.not (.acc a)) v)
    (hd : ∀ v, R w v → M.holds (.acc (.and a (.not (.acc a)))) v →
      (M.holds (.acc a) v ∧ M.holds (.acc (.not (.acc a))) v))
    (hk : M.holds (.and a (.not (.acc a))) w →
      ∃ v, R w v ∧ M.holds (.acc (.and a (.not (.acc a)))) v) :
    ¬ (M.holds a w ∧ ¬ M.holds (.acc a) w) := by
  intro h
  have hconj : M.holds (.and a (.not (.acc a))) w :=
    (M.holds_and a (.not (.acc a)) w).mpr
      ⟨h.1, (M.holds_not (.acc a) w).mpr h.2⟩
  cases hk hconj with
  | intro v hv =>
    have h12 := hd v hv.1 hv.2
    exact (M.holds_not (.acc a) v).mp (hf v hv.1 h12.2) h12.1

/-! ## Part 3. The premises can hold together

By `collapse`, the subject of every model in this part accepts exactly what
holds. The models differ in how many situations there are and in which
situations are possible relative to which. -/

/-- Truth in a one-situation model whose subject accepts exactly what
holds. -/
def holdsOmniscient : Sent → Prop
  | .atom _ => True
  | .not a => ¬ holdsOmniscient a
  | .and a b => holdsOmniscient a ∧ holdsOmniscient b
  | .acc a => holdsOmniscient a

/-- The three premises are jointly satisfiable, so the theorems of parts 1
and 2 are not true for want of cases. In this model, which has one
situation, some sentence holds and some sentence does not. -/
theorem premises_have_a_model :
    ∃ (M : Model Unit) (R : Unit → Unit → Prop),
      Factive M ∧ Distributes M ∧ Knowable R M ∧
      M.holds (.atom 0) () ∧ ¬ M.holds (.not (.atom 0)) () :=
  ⟨⟨fun a _ => holdsOmniscient a, fun _ _ => Iff.rfl, fun _ _ _ => Iff.rfl⟩,
   fun _ _ => True,
   fun _ _ h => h,
   fun _ _ _ h => h,
   fun _ _ h => ⟨(), trivial, h⟩,
   trivial,
   fun h => h trivial⟩

/-- Truth in a model with two situations, `true` and `false`. The atom
numbered 0 holds in both and every other atom holds in `true` only. In each
situation the subject accepts exactly what holds there. -/
def holdsTwo : Sent → Bool → Prop
  | .atom n, w => n = 0 ∨ w = true
  | .not a, w => ¬ holdsTwo a w
  | .and a b, w => holdsTwo a w ∧ holdsTwo b w
  | .acc a, w => holdsTwo a w

/-- The three premises hold together in a model with two situations that
differ, each possible relative to each. The atom numbered 1 holds and is
accepted in one situation, and neither holds nor is accepted in the other. -/
theorem premises_have_a_model_with_two_situations :
    ∃ (M : Model Bool) (R : Bool → Bool → Prop),
      (∀ w v, R w v) ∧
      Factive M ∧ Distributes M ∧ Knowable R M ∧
      M.holds (.atom 1) true ∧ M.holds (.acc (.atom 1)) true ∧
      ¬ M.holds (.atom 1) false ∧ ¬ M.holds (.acc (.atom 1)) false := by
  have hno : ¬ holdsTwo (.atom 1) false := by
    intro h
    cases h with
    | inl h => cases h
    | inr h => cases h
  exact ⟨⟨holdsTwo, fun _ _ => Iff.rfl, fun _ _ _ => Iff.rfl⟩,
    fun _ _ => True,
    fun _ _ => trivial,
    fun _ _ h => h,
    fun _ _ _ h => h,
    fun _ w h => ⟨w, trivial, h⟩,
    Or.inr rfl, Or.inr rfl, hno, hno⟩

/-- Truth in a model whose situations are the assignments of truth values
to the atoms. In each situation the subject accepts exactly what holds
there. -/
def holdsVal : Sent → (Nat → Bool) → Prop
  | .atom n, w => w n = true
  | .not a, w => ¬ holdsVal a w
  | .and a b, w => holdsVal a w ∧ holdsVal b w
  | .acc a, w => holdsVal a w

/-- A number greater than the number of every atom in the sentence. -/
def bound : Sent → Nat
  | .atom n => n + 1
  | .not a => bound a
  | .and a b => max (bound a) (bound b)
  | .acc a => bound a

/-- Two assignments that agree on every atom numbered below the bound of a
sentence agree on the sentence. -/
theorem agree : ∀ (a : Sent) (w v : Nat → Bool),
    (∀ n, n < bound a → w n = v n) → (holdsVal a w ↔ holdsVal a v)
  | .atom n, w, v, h => by
    show w n = true ↔ v n = true
    rw [h n (Nat.lt_succ_self n)]
  | .not a, w, v, h => not_congr (agree a w v h)
  | .and a b, w, v, h => and_congr
      (agree a w v
        (fun n hn => h n (Nat.lt_of_lt_of_le hn (Nat.le_max_left _ _))))
      (agree b w v
        (fun n hn => h n (Nat.lt_of_lt_of_le hn (Nat.le_max_right _ _))))
  | .acc a, w, v, h => agree a w v h

/-- The three premises hold together in a model in which no situation is
possible relative to itself and any two situations differ on some sentence.
So knowability can hold without each situation supplying its own witness:
here what holds in a situation is accepted in a different one. -/
theorem premises_have_a_model_irreflexive :
    ∃ (W : Type) (M : Model W) (R : W → W → Prop), (∀ w, ¬ R w w) ∧
      Factive M ∧ Distributes M ∧ Knowable R M ∧
      (∀ w v, w ≠ v → ∃ a, ¬ (M.holds a w ↔ M.holds a v)) := by
  refine ⟨Nat → Bool, ⟨holdsVal, fun _ _ => Iff.rfl, fun _ _ _ => Iff.rfl⟩,
    fun w v => w ≠ v, fun _ h => h rfl, fun _ _ h => h, fun _ _ _ h => h,
    ?_, ?_⟩
  · intro a w h
    refine ⟨fun n => if n = bound a then !(w n) else w n, ?_, ?_⟩
    · intro e
      have := congrFun e (bound a)
      simp at this
    · refine (agree a w _ (fun n hn => ?_)).mp h
      simp [Nat.ne_of_lt hn]
  · intro w v h
    refine Classical.byContradiction (fun hn => h (funext (fun n => ?_)))
    have : holdsVal (.atom n) w ↔ holdsVal (.atom n) v :=
      Classical.byContradiction (fun h' => hn ⟨.atom n, h'⟩)
    simp only [holdsVal] at this
    exact Bool.eq_iff_iff.mpr this

/-! ## Part 4. No premise can simply be deleted

In each model below two premises hold, with real cases, and a sentence
holds without being accepted. -/

/-- Truth in a model with two situations. The atom numbered 0 holds in both
and every other atom holds in `true` only. In both situations the subject
accepts exactly the sentences that hold in both. -/
def holdsBoth : Sent → Bool → Prop
  | .atom n, w => n = 0 ∨ w = true
  | .not a, w => ¬ holdsBoth a w
  | .and a b, w => holdsBoth a w ∧ holdsBoth b w
  | .acc a, _ => holdsBoth a true ∧ holdsBoth a false

/-- Knowability cannot simply be deleted. In this model factivity and
distribution hold, the subject accepts a conjunction of two different
sentences, and the atom numbered 1 holds in a situation without being
accepted there. Knowability fails in the model whatever is counted as
possible relative to what. -/
theorem knowability_needed :
    ∃ M : Model Bool, Factive M ∧ Distributes M ∧
      M.holds (.acc (.and (.atom 0) (.not (.acc (.atom 1))))) true ∧
      M.holds (.atom 1) true ∧ ¬ M.holds (.acc (.atom 1)) true ∧
      ∀ R, ¬ Knowable R M := by
  have hno : ¬ holdsBoth (.atom 1) false := by
    intro h
    cases h with
    | inl h => cases h
    | inr h => cases h
  have hf : Factive ⟨holdsBoth, fun _ _ => Iff.rfl, fun _ _ _ => Iff.rfl⟩ := by
    intro a w h
    cases w with
    | false => exact h.2
    | true => exact h.1
  have hd : Distributes
      ⟨holdsBoth, fun _ _ => Iff.rfl, fun _ _ _ => Iff.rfl⟩ :=
    fun _ _ _ h => ⟨⟨h.1.1, h.2.1⟩, ⟨h.1.2, h.2.2⟩⟩
  have hna : ¬ holdsBoth (.acc (.atom 1)) true := fun h => hno h.2
  exact ⟨_, hf, hd,
    ⟨⟨Or.inl rfl, hna⟩, ⟨Or.inl rfl, fun h => hno h.2⟩⟩,
    Or.inr rfl, hna,
    fun R hk => fitch_weak R _ hf hd hk (.atom 1) true ⟨Or.inr rfl, hna⟩⟩

theorem not_true_iff (b : Bool) : (!b) = true ↔ ¬ b = true := by
  cases b
  · exact ⟨fun _ h => (by cases h), fun _ => rfl⟩
  · exact ⟨fun h => (by cases h), fun h => (h rfl).elim⟩

theorem and_true_iff (b c : Bool) :
    (b && c) = true ↔ (b = true ∧ c = true) := by
  cases b <;> cases c
  · exact ⟨fun h => (by cases h), fun h => h.1⟩
  · exact ⟨fun h => (by cases h), fun h => h.1⟩
  · exact ⟨fun h => (by cases h), fun h => h.2⟩
  · exact ⟨fun _ => ⟨rfl, rfl⟩, fun _ => rfl⟩

/-- Truth value of a sentence in a model with two situations, in which every
atom holds in both. In `true` the subject accepts exactly what holds there.
In `false` the subject accepts exactly the sentences that hold in `false`
and do not hold in `true`. -/
def evalD : Sent → Bool → Bool
  | .atom _, _ => true
  | .not a, w => !(evalD a w)
  | .and a b, w => evalD a w && evalD b w
  | .acc a, w => cond w (evalD a true) (evalD a false && !(evalD a true))

theorem evalD_factive (a : Sent) (w : Bool) (h : evalD (.acc a) w = true) :
    evalD a w = true := by
  cases w with
  | true => exact h
  | false =>
    have h' : (evalD a false && !(evalD a true)) = true := h
    exact ((and_true_iff _ _).mp h').1

theorem evalD_knowable (a : Sent) (w : Bool) (h : evalD a w = true) :
    ∃ v, evalD (.acc a) v = true := by
  cases ht : evalD a true with
  | true => exact ⟨true, ht⟩
  | false =>
    cases w with
    | true =>
      rw [ht] at h
      cases h
    | false =>
      refine ⟨false, ?_⟩
      show (evalD a false && !(evalD a true)) = true
      rw [h, ht]
      rfl

/-- Distribution cannot simply be deleted. In this model factivity and
knowability hold, with every situation possible relative to every situation.
In the situation `false` the subject accepts Fitch's conjunction, "the atom
numbered 0 holds and is not accepted", and does not accept its first
conjunct, which holds there. -/
theorem distribution_needed :
    ∃ (M : Model Bool) (R : Bool → Bool → Prop),
      (∀ w v, R w v) ∧ Factive M ∧ Knowable R M ∧
      M.holds (.acc (.and (.atom 0) (.not (.acc (.atom 0))))) false ∧
      M.holds (.atom 0) false ∧ ¬ M.holds (.acc (.atom 0)) false := by
  refine ⟨⟨fun a w => evalD a w = true,
      fun a w => not_true_iff (evalD a w),
      fun a b w => and_true_iff (evalD a w) (evalD b w)⟩,
    fun _ _ => True, fun _ _ => trivial, ?_, ?_, ?_, ?_, ?_⟩
  · exact evalD_factive
  · intro a w h
    exact (evalD_knowable a w h).elim (fun v hv => ⟨v, trivial, hv⟩)
  · exact rfl
  · exact rfl
  · intro h
    have h' : false = true := h
    cases h'

/-- Truth in a model with two situations. The atom numbered 0 holds in both
and every other atom holds in `true` only. In each situation the subject
accepts exactly the sentences that hold in the other situation. -/
def holdsSwap : Sent → Bool → Prop
  | .atom n, w => n = 0 ∨ w = true
  | .not a, w => ¬ holdsSwap a w
  | .and a b, w => holdsSwap a w ∧ holdsSwap b w
  | .acc a, w => holdsSwap a (!w)

/-- Factivity cannot simply be deleted. In this model distribution and
knowability hold, with every situation possible relative to every situation.
The subject never accepts both a sentence and its negation, and it accepts a
conjunction of two different sentences. The atom numbered 1 holds in the
situation `true` without being accepted there. In the situation `false` the
subject accepts Fitch's conjunction for that atom, which does not hold
there, so factivity fails. -/
theorem factivity_needed :
    ∃ (M : Model Bool) (R : Bool → Bool → Prop),
      (∀ w v, R w v) ∧ Distributes M ∧ Knowable R M ∧
      (∀ a w, ¬ (M.holds (.acc a) w ∧ M.holds (.acc (.not a)) w)) ∧
      M.holds (.acc (.and (.atom 0) (.atom 1))) false ∧
      M.holds (.atom 1) true ∧ ¬ M.holds (.acc (.atom 1)) true ∧
      M.holds (.acc (.and (.atom 1) (.not (.acc (.atom 1))))) false ∧
      ¬ M.holds (.and (.atom 1) (.not (.acc (.atom 1)))) false := by
  have hno : ¬ holdsSwap (.atom 1) false := by
    intro h
    cases h with
    | inl h => cases h
    | inr h => cases h
  refine ⟨⟨holdsSwap, fun _ _ => Iff.rfl, fun _ _ _ => Iff.rfl⟩,
    fun _ _ => True, fun _ _ => trivial,
    fun _ _ _ h => h, ?_, fun _ _ h => h.2 h.1,
    ⟨Or.inl rfl, Or.inr rfl⟩, Or.inr rfl, hno,
    ⟨Or.inr rfl, hno⟩, fun h => hno h.1⟩
  intro a w h
  refine ⟨!w, trivial, ?_⟩
  show holdsSwap a (!(!w))
  rw [Bool.not_not]
  exact h

/-- The sentences in which `acc` does not occur. -/
def accFree : Sent → Prop
  | .atom _ => True
  | .not a => accFree a
  | .and a b => accFree a ∧ accFree b
  | .acc _ => False

/-- Truth in a model with two situations in which every atom holds in both.
In `true` the subject accepts exactly what holds there, and in `false` it
accepts nothing. -/
def holdsLater : Sent → Bool → Prop
  | .atom _, _ => True
  | .not a, w => ¬ holdsLater a w
  | .and a b, w => holdsLater a w ∧ holdsLater b w
  | .acc a, w => w = true ∧ holdsLater a w

theorem later_agree : ∀ a, accFree a →
    (holdsLater a false ↔ holdsLater a true)
  | .atom _, _ => Iff.rfl
  | .not a, h => not_congr (later_agree a h)
  | .and a b, h => and_congr (later_agree a h.1) (later_agree b h.2)
  | .acc _, h => h.elim

/-- Knowability restricted to sentences that do not mention acceptance does
not give the conclusion. In this model factivity and distribution hold,
every such sentence that holds in a situation is accepted in some situation,
and the atom numbered 0 holds in the situation `false` without being
accepted there. In `false` the subject accepts nothing, so factivity and
distribution have their cases in `true` only. -/
theorem restricted_knowability_insufficient :
    ∃ (M : Model Bool) (R : Bool → Bool → Prop), Factive M ∧ Distributes M ∧
      (∀ a w, accFree a → M.holds a w → ∃ v, R w v ∧ M.holds (.acc a) v) ∧
      M.holds (.acc (.and (.atom 0) (.atom 1))) true ∧
      M.holds (.atom 0) false ∧ ¬ M.holds (.acc (.atom 0)) false := by
  refine ⟨⟨holdsLater, fun _ _ => Iff.rfl, fun _ _ _ => Iff.rfl⟩,
    fun _ _ => True,
    fun _ _ h => h.2, fun _ _ _ h => ⟨⟨h.1, h.2.1⟩, ⟨h.1, h.2.2⟩⟩, ?_,
    ⟨rfl, trivial, trivial⟩, trivial, fun h => (by cases h.1)⟩
  intro a w ha h
  refine ⟨true, trivial, rfl, ?_⟩
  cases w with
  | false => exact (later_agree a ha).mp h
  | true => exact h

/-! ## Part 5. Distribution is not closure under entailment -/

/-- The sentences built from the atom numbered 0 by conjunction alone. -/
def conjOfZero : Sent → Prop
  | .atom n => n = 0
  | .not _ => False
  | .and a b => conjOfZero a ∧ conjOfZero b
  | .acc _ => False

/-- Truth in a one-situation model in which every atom holds and the subject
accepts exactly the sentences built from the atom numbered 0 by
conjunction. -/
def holdsSome : Sent → Prop
  | .atom _ => True
  | .not a => ¬ holdsSome a
  | .and a b => holdsSome a ∧ holdsSome b
  | .acc a => conjOfZero a

theorem conjOfZero_holds : ∀ a : Sent, conjOfZero a → holdsSome a
  | .atom _, _ => trivial
  | .not _, h => h.elim
  | .and a b, h => ⟨conjOfZero_holds a h.1, conjOfZero_holds b h.2⟩
  | .acc _, h => h.elim

/-- In every model and every situation, a sentence and its double negation
hold together or fail together. The second direction uses excluded
middle. -/
theorem double_negation_holds_alike (M : Model W) (a : Sent) (w : W) :
    M.holds a w ↔ M.holds (.not (.not a)) w :=
  ⟨fun h => (M.holds_not (.not a) w).mpr
      (fun hn => (M.holds_not a w).mp hn h),
   fun h => Classical.byContradiction
      (fun hn => (M.holds_not (.not a) w).mp h ((M.holds_not a w).mpr hn))⟩

/-- Under all three premises, with excluded middle, acceptance is closed
under entailment: if `b` holds wherever `a` holds, then `b` is accepted
wherever `a` is. This is a result of the argument, by way of `fitch`, and
not something distribution gives alone. -/
theorem closure_from_premises (R : W → W → Prop) (M : Model W)
    (hf : Factive M) (hd : Distributes M) (hk : Knowable R M) (a b : Sent)
    (h : ∀ w, M.holds a w → M.holds b w) (w : W) :
    M.holds (.acc a) w → M.holds (.acc b) w :=
  fun ha => fitch R M hf hd hk b w (h w (hf a w ha))

/-- Factivity and distribution, as stated here, do not make acceptance
closed under entailment. In this model both hold. The subject accepts the
conjunction of the atom numbered 0 with itself, and that atom. It does not
accept the atom's double negation, which by `double_negation_holds_alike`
holds in exactly the same situations of every model. Knowability fails in
the model whatever is counted as possible relative to what, as it must by
`closure_from_premises`. With propositions as sets of situations, as in
`Fitch.lean`, a proposition and its double negation are the same set, so
there is no such model there. -/
theorem distribution_without_closure :
    ∃ M : Model Unit, Factive M ∧ Distributes M ∧
      M.holds (.acc (.and (.atom 0) (.atom 0))) () ∧
      M.holds (.acc (.atom 0)) () ∧
      ¬ M.holds (.acc (.not (.not (.atom 0)))) () ∧
      ∀ R, ¬ Knowable R M := by
  have hf : Factive
      ⟨fun a (_ : Unit) => holdsSome a, fun _ _ => Iff.rfl,
        fun _ _ _ => Iff.rfl⟩ :=
    fun a _ h => conjOfZero_holds a h
  have hd : Distributes
      ⟨fun a (_ : Unit) => holdsSome a, fun _ _ => Iff.rfl,
        fun _ _ _ => Iff.rfl⟩ :=
    fun _ _ _ h => h
  exact ⟨_, hf, hd, ⟨rfl, rfl⟩, rfl, fun h => h,
    fun R hk => fitch_weak R _ hf hd hk (.not (.not (.atom 0))) ()
      ⟨fun hn => hn trivial, fun h => h⟩⟩

/-! ## Part 6. Any language with the three operations -/

/-- The sentence of a language `L` that corresponds to a sentence of `Sent`,
when every atom is read as the one sentence `p` of `L`. -/
def translate {L : Type} (n : L → L) (c : L → L → L) (k : L → L) (p : L) :
    Sent → L
  | .atom _ => p
  | .not a => n (translate n c k p a)
  | .and a b => c (translate n c k p a) (translate n c k p b)
  | .acc a => k (translate n c k p a)

/-- The result for any language. Let `L` be a language with a negation `n`,
a conjunction `c`, and an acceptance operator `k`, whatever else it has, and
let `T` say which sentences of `L` hold in which situations, with the usual
clauses for `n` and `c`. If factivity, distribution, and knowability hold
for every sentence of `L`, then every sentence of `L` that holds in a
situation is accepted there. Uses excluded middle. -/
theorem fitch_any_language {L W : Type} (n : L → L) (c : L → L → L)
    (k : L → L) (T : L → W → Prop)
    (hn : ∀ a w, T (n a) w ↔ ¬ T a w)
    (hc : ∀ a b w, T (c a b) w ↔ (T a w ∧ T b w))
    (R : W → W → Prop)
    (hf : ∀ a w, T (k a) w → T a w)
    (hd : ∀ a b w, T (k (c a b)) w → T (k a) w ∧ T (k b) w)
    (hk : ∀ a w, T a w → ∃ v, R w v ∧ T (k a) v) (p : L) (w : W) :
    T p w → T (k p) w :=
  fitch R
    ⟨fun s w => T (translate n c k p s) w, fun _ _ => hn _ _,
      fun _ _ _ => hc _ _ _⟩
    (fun _ _ h => hf _ _ h) (fun _ _ _ h => hd _ _ _ h)
    (fun _ _ h => hk _ _ h) (.atom 0) w

#print axioms fitch_conjunction_never_accepted
#print axioms fitch_weak
#print axioms fitch
#print axioms collapse
#print axioms fitch_weak_at
#print axioms fitch_at
#print axioms factivity_at_follows
#print axioms fitch_instance
#print axioms premises_have_a_model
#print axioms premises_have_a_model_with_two_situations
#print axioms agree
#print axioms premises_have_a_model_irreflexive
#print axioms knowability_needed
#print axioms not_true_iff
#print axioms and_true_iff
#print axioms evalD_factive
#print axioms evalD_knowable
#print axioms distribution_needed
#print axioms factivity_needed
#print axioms later_agree
#print axioms restricted_knowability_insufficient
#print axioms conjOfZero_holds
#print axioms double_negation_holds_alike
#print axioms closure_from_premises
#print axioms distribution_without_closure
#print axioms fitch_any_language

end Scandal.FitchSentential
