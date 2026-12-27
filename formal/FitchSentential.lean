/-!
# Fitch's knowability argument over a language of sentences

Entry: `truth`, section "The retreat to ideal agreement". Claim `truth-c1`.
Written with that entry, after the first outside audit found that
`Fitch.lean` assumes more than the claim lists. Core Lean 4, no libraries.
Read twice with its comments removed: by a model of the company that wrote
it (audit 6) and by a model of another company (audit 7). The theorems that
come from those readings say so.

Why a second file. In `Fitch.lean` a proposition is a set of possible
situations. Two consequences follow there that Fitch did not assume: whatever
follows from an accepted proposition is accepted, and every set of situations
has to be knowable. Here acceptance applies to sentences, and neither is
assumed. On the first, part 5 has a model in which distribution holds and
acceptance is not closed under entailment. Closure does follow here once all
three premises are assumed (`closure_from_premises`), as a result of the
argument and not as something assumed in it. On the second, part 7 has a
model of the three premises with a set of situations that no sentence
expresses, so the premises here say nothing of that set
(`premises_leave_a_set_unexpressed`). The model is a pair of situations that
no sentence tells apart.

Reading of the formal terms.

* `Sent` is a language with atoms, negation, conjunction, and an operator
  `acc a`, read "`a` is accepted". "Known" may be read for "accepted"
  throughout. The comments speak of "the subject" who accepts. Nothing in
  the file requires one thinker: `acc a` may be read "someone accepts `a`",
  and then `collapse` says that each truth is accepted by someone, not that
  one thinker accepts them all. The reading "someone at some time accepts
  `a`" is safe only for sentences whose truth does not change with time
  inside a situation. Of a sentence that is true at one time and false at
  another, factivity is false on that reading (audit 7).
* `W` is a set of possible situations. `R w v` says that situation `v` is
  possible relative to `w`. Nothing is assumed about `R`, and in the
  premises of part 1 it restricts nothing
  (`knowable_for_some_relation_iff_total`).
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
   possible relative to it (`fitch_weak_at`, `fitch_at`), from the premises
   in the scope that the wording of `truth-c1` gives them
   (`fitch_as_worded`), and from the single instances of the premises that
   the argument uses for one sentence (`fitch_instance`).
3. Models in which the three premises hold together.
4. Models in which two premises hold and the conclusion fails, one for each
   premise, and two more for knowability restricted to sentences that do not
   mention acceptance.
5. A model in which factivity and distribution hold, knowability fails, and
   acceptance is not closed under entailment.
6. The result for any language that has the three operations.
7. Two models that mark what the file does not cover: the three premises
   with a set of situations that no sentence expresses, and acceptance
   indexed by moments.

Limits.

1. By `collapse`, every subject of whom the three premises are true accepts,
   in each situation and of each sentence, either it or its negation. So the
   models of part 3 show that the premises are consistent, also with several
   situations that differ and also when no situation is possible relative to
   itself. None of them shows a subject of limited knowledge, and none
   could (`no_model_separates_acceptance_from_truth`).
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
   `fitch_any_language` gives the same result for a richer language, under
   two conditions that are premises of that theorem. Negation and
   conjunction must have their usual clauses in every situation, and
   knowability must hold in the form used here, with the same sentence
   accepted in the second situation. For a language with tenses, or with a
   word for the actual situation, that form is a strong demand: a subject
   who later accepts that things were so does not accept the same sentence.
   The file does not cover knowability indexed in that way.
   `indexed_acceptance_escapes` in part 7 is a model in which acceptance is
   indexed by moments, the three premises hold in the indexed form, and a
   truth is not accepted at moment 0 (audit 7).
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
The entry words knowability of one situation. `fitch_as_worded` has the
premises in that scope, and `fitch_at` gives the same from less. -/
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

/-- The relation of relative possibility restricts nothing in `Knowable`.
Knowability holds for some relation exactly if it holds for the relation
that relates every situation to every situation. The relation matters only
where factivity and distribution are assumed of the related situations
alone, as in part 2. The statement is the outside auditor's (audit 7). -/
theorem knowable_for_some_relation_iff_total (M : Model W) :
    (∃ R : W → W → Prop, Knowable R M) ↔ Knowable (fun _ _ => True) M :=
  ⟨fun ⟨_, h⟩ a w ha => let ⟨v, _, hv⟩ := h a w ha; ⟨v, trivial, hv⟩,
   fun h => ⟨_, h⟩⟩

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
`w`. The entry states factivity and distribution of every possible
situation, which is more than is assumed here. `fitch_as_worded` states the
result with the premises in the entry's scope. -/
theorem fitch_at (R : W → W → Prop) (M : Model W) (w : W)
    (hf : ∀ a v, R w v → M.holds (.acc a) v → M.holds a v)
    (hd : ∀ a b v, R w v → M.holds (.acc (.and a b)) v →
      (M.holds (.acc a) v ∧ M.holds (.acc b) v))
    (hk : ∀ a, M.holds a w → ∃ v, R w v ∧ M.holds (.acc a) v) (a : Sent) :
    M.holds a w → M.holds (.acc a) w := by
  intro ha
  exact Classical.byContradiction
    (fun hna => fitch_weak_at R M w hf hd hk a ⟨ha, hna⟩)

/-- The result from the premises of `truth-c1` in the scope its wording
gives them: factivity and distribution of every situation, and knowability
of what holds in the one situation `w`. It follows from `fitch_at`, which
assumes less. The statement is the outside auditor's (audit 7), written as
the literal match for the claim. Uses excluded middle. -/
theorem fitch_as_worded (R : W → W → Prop) (M : Model W) (hf : Factive M)
    (hd : Distributes M) (w : W)
    (hk : ∀ a, M.holds a w → ∃ v, R w v ∧ M.holds (.acc a) v) (a : Sent) :
    M.holds a w → M.holds (.acc a) w :=
  fitch_at R M w (fun a v _ h => hf a v h) (fun a b v _ h => hd a b v h) hk a

/-- Factivity in `w` itself is not among the hypotheses of `fitch_weak_at`
and `fitch_at`. With excluded middle it follows from two of them: knowability of what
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
here the witness is a different situation. What holds in a situation is
accepted in that situation too, as `collapse` requires of every model of the
three premises, and the witness differs from it only in an atom that does
not occur in the sentence. -/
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

/-- No model of the three premises separates acceptance from truth, in any
situation or for any sentence. This is `collapse` said of all models at
once. So each model in this part has to make the subject accept exactly
what holds, and that is not a defect of the models chosen. The statement is
the outside auditor's (audit 7). Uses excluded middle. -/
theorem no_model_separates_acceptance_from_truth :
    ¬ ∃ (W : Type) (M : Model W) (R : W → W → Prop),
      Factive M ∧ Distributes M ∧ Knowable R M ∧
      ∃ a w, ¬ (M.holds (.acc a) w ↔ M.holds a w) :=
  fun ⟨_, M, R, hf, hd, hk, a, w, h⟩ => h (collapse R M hf hd hk a w)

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
distribution have their cases in `true` only. In `true` the subject accepts
every sentence that holds there (`later_accepts_all_in_true`), so this model
has a situation of complete knowledge.
`restricted_knowability_no_complete_situation` gives a model that has
none. -/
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

/-- In the situation `true` of the model above, a sentence is accepted
exactly if it holds. The statement is the outside auditor's (audit 7). -/
theorem later_accepts_all_in_true (a : Sent) :
    holdsLater (.acc a) true ↔ holdsLater a true :=
  ⟨fun h => h.2, fun h => ⟨rfl, h⟩⟩

/-- How deeply `acc` is nested in a sentence. -/
def accDepth : Sent → Nat
  | .atom _ => 0
  | .not a => accDepth a
  | .and a b => max (accDepth a) (accDepth b)
  | .acc a => accDepth a + 1

/-- Truth in a model whose situations are numbered stages. Every atom holds
at every stage. At stage `w` the subject accepts the sentences that hold
there and in which `acc` is nested fewer than `w` times. -/
def holdsStage : Sent → Nat → Prop
  | .atom _, _ => True
  | .not a, w => ¬ holdsStage a w
  | .and a b, w => holdsStage a w ∧ holdsStage b w
  | .acc a, w => accDepth a < w ∧ holdsStage a w

theorem accFree_depth : ∀ a, accFree a → accDepth a = 0
  | .atom _, _ => rfl
  | .not a, h => accFree_depth a h
  | .and a b, h => by
    show max (accDepth a) (accDepth b) = 0
    rw [accFree_depth a h.1, accFree_depth b h.2]
    rfl
  | .acc _, h => h.elim

theorem stage_agree : ∀ a, accFree a →
    ∀ w v, (holdsStage a w ↔ holdsStage a v)
  | .atom _, _, _, _ => Iff.rfl
  | .not a, h, w, v => not_congr (stage_agree a h w v)
  | .and a b, h, w, v =>
    and_congr (stage_agree a h.1 w v) (stage_agree b h.2 w v)
  | .acc _, h, _, _ => h.elim

/-- The atom numbered 0 with `acc` applied `k` times. -/
def iterAcc : Nat → Sent
  | 0 => .atom 0
  | k + 1 => .acc (iterAcc k)

theorem iterAcc_depth : ∀ k, accDepth (iterAcc k) = k
  | 0 => rfl
  | k + 1 => by
    show accDepth (iterAcc k) + 1 = k + 1
    rw [iterAcc_depth k]

/-- "Accepted `k` times over" holds at stage `w` exactly if `k` is at most
`w`. -/
theorem iterAcc_holds : ∀ k w, holdsStage (iterAcc k) w ↔ k ≤ w
  | 0, w => ⟨fun _ => Nat.zero_le w, fun _ => trivial⟩
  | k + 1, w => by
    show (accDepth (iterAcc k) < w ∧ holdsStage (iterAcc k) w) ↔ k + 1 ≤ w
    rw [iterAcc_depth k]
    exact ⟨fun h => h.1,
      fun h => ⟨h, (iterAcc_holds k w).mpr (Nat.le_of_lt h)⟩⟩

/-- Knowability restricted to sentences that do not mention acceptance, in a
model with no situation of complete knowledge. The situations are stages
0, 1, 2, and so on, and a later stage is possible relative to an earlier
one, so no stage is possible relative to itself. Factivity and distribution
hold, every sentence without `acc` that holds at a stage is accepted at the
next, a conjunction is accepted at stage 1, and at every stage some sentence
holds that is not accepted there: at stage `w` it is "accepted `w` times
over" said of the atom numbered 0. The statement, with the idea of the
model, is the outside auditor's (audit 7); the stages and the relation are
fixed here where the auditor left them open. -/
theorem restricted_knowability_no_complete_situation :
    ∃ (M : Model Nat) (R : Nat → Nat → Prop), (∀ w, ¬ R w w) ∧
      Factive M ∧ Distributes M ∧
      (∀ a w, accFree a → M.holds a w → ∃ v, R w v ∧ M.holds (.acc a) v) ∧
      M.holds (.acc (.and (.atom 0) (.atom 1))) 1 ∧
      ∀ w, ∃ a, M.holds a w ∧ ¬ M.holds (.acc a) w := by
  refine ⟨⟨holdsStage, fun _ _ => Iff.rfl, fun _ _ _ => Iff.rfl⟩,
    fun w v => w < v, fun w => Nat.lt_irrefl w,
    fun _ _ h => h.2,
    fun a b w h =>
      ⟨⟨Nat.lt_of_le_of_lt (Nat.le_max_left _ _) h.1, h.2.1⟩,
       ⟨Nat.lt_of_le_of_lt (Nat.le_max_right _ _) h.1, h.2.2⟩⟩,
    ?_, ⟨Nat.zero_lt_one, trivial, trivial⟩, ?_⟩
  · intro a w ha h
    refine ⟨w + 1, Nat.lt_succ_self w, ?_, (stage_agree a ha w (w + 1)).mp h⟩
    show accDepth a < w + 1
    rw [accFree_depth a ha]
    exact Nat.succ_pos w
  · intro w
    exact ⟨iterAcc w, (iterAcc_holds w w).mpr (Nat.le_refl w),
      fun h => Nat.not_succ_le_self w ((iterAcc_holds (w + 1) w).mp h)⟩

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
situation is accepted there. Uses excluded middle. The usual clauses for
`n` and `c` in every situation are hypotheses, and so is knowability in the
form of this file, with the same sentence accepted in the second situation.
A language with tenses, or with a word for the actual situation, need not
meet them (limit 4). -/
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

/-! ## Part 7. Two marks of what the file does not cover

Both statements were asked for by the outside auditor (audit 7). -/

/-- Truth in a model with two situations that no sentence tells apart: every
atom holds in both, and in each the subject accepts exactly what holds
there. -/
def holdsTwin : Sent → Bool → Prop
  | .atom _, _ => True
  | .not a, w => ¬ holdsTwin a w
  | .and a b, w => holdsTwin a w ∧ holdsTwin b w
  | .acc a, w => holdsTwin a w

theorem twin_agree : ∀ a, holdsTwin a true ↔ holdsTwin a false
  | .atom _ => Iff.rfl
  | .not a => not_congr (twin_agree a)
  | .and a b => and_congr (twin_agree a) (twin_agree b)
  | .acc a => twin_agree a

/-- The three premises hold in a model with a set of situations that no
sentence of the language expresses. Knowability here is about sentences, so
it says nothing of that set, where `Fitch.lean` requires every set of
situations to be knowable. The model is degenerate in one respect: its two
situations satisfy the same sentences, and the set is one of the two. It
shows that the premises do not force every set to be expressible. It does
not show a rich model with that feature. -/
theorem premises_leave_a_set_unexpressed :
    ∃ (W : Type) (M : Model W) (R : W → W → Prop) (S : W → Prop),
      Factive M ∧ Distributes M ∧ Knowable R M ∧
      ¬ ∃ a : Sent, ∀ w, M.holds a w ↔ S w := by
  refine ⟨Bool, ⟨holdsTwin, fun _ _ => Iff.rfl, fun _ _ _ => Iff.rfl⟩,
    fun _ _ => True, fun w => w = true,
    fun _ _ h => h, fun _ _ _ h => h, fun _ w h => ⟨w, trivial, h⟩, ?_⟩
  intro ⟨a, h⟩
  have hft : false = true :=
    (h false).mp ((twin_agree a).mp ((h true).mpr rfl))
  cases hft

/-- Acceptance indexed by moments. A subject accepts a proposition at a
moment, and what is accepted keeps its truth value from moment to moment.
In this model the subject accepts nothing at moment 0 and every truth at
each later moment. Factivity and distribution hold at every moment, every
truth is accepted at some later moment, one truth is not accepted at moment
0, and at moment 1 the subject accepts the conjunction of that truth with
the statement that it was not accepted at moment 0. Fitch's conjunction is
therefore accepted without contradiction once "not accepted" is tied to a
moment, and the argument of this file does not reach a principle of
knowability so indexed. Limits: a proposition here is a bare truth value,
so the model says nothing about which truths a subject of limited knowledge
accepts, and it is no model of `Sent`. The auditor's statement had two
further quantified items that played no part; they are left out here and
kept in the record of the audit. -/
theorem indexed_acceptance_escapes :
    ∃ acceptsAt : Nat → Prop → Prop,
      (∀ v (P : Prop), acceptsAt v P → P) ∧
      (∀ v (P Q : Prop), acceptsAt v (P ∧ Q) → acceptsAt v P ∧ acceptsAt v Q) ∧
      (∀ t (P : Prop), P → ∃ v, t < v ∧ acceptsAt v P) ∧
      ¬ acceptsAt 0 True ∧
      acceptsAt 1 (True ∧ ¬ acceptsAt 0 True) :=
  ⟨fun v P => 0 < v ∧ P,
   fun _ _ h => h.2,
   fun _ _ _ h => ⟨⟨h.1, h.2.1⟩, ⟨h.1, h.2.2⟩⟩,
   fun t _ hP => ⟨t + 1, Nat.lt_succ_self t, Nat.succ_pos t, hP⟩,
   fun h => Nat.lt_irrefl 0 h.1,
   ⟨Nat.zero_lt_one, trivial, fun h => Nat.lt_irrefl 0 h.1⟩⟩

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
#print axioms knowable_for_some_relation_iff_total
#print axioms fitch_as_worded
#print axioms no_model_separates_acceptance_from_truth
#print axioms later_accepts_all_in_true
#print axioms restricted_knowability_no_complete_situation
#print axioms premises_leave_a_set_unexpressed
#print axioms indexed_acceptance_escapes

end Scandal.FitchSentential
