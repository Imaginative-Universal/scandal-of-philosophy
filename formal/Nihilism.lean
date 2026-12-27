/-!
# "Nothing is true" and the capture principle, machine-checked

Entry: `truth`, section "Deflationism: nothing to unmask". Claim `truth-c4`.
Problem `truth-p2`. Written with that entry. Core Lean 4, no libraries. The
method session corrected the cross-reference in the next paragraph and changed
nothing else.

`LanguageAndTruth/Illusion.lean` has a related result for a single sentence
that says nothing is true (`nothing_is_true_does_not_hold`). This file shows
that capture alone is enough, that release alone is not, and what happens in
a logic without explosion.

Part 1 reads statements as propositions and the truth predicate as a map `T`
from propositions to propositions. *Capture* says: if `p`, then it is true
that `p`. *Release* says: if it is true that `p`, then `p`. *Nihilism* says:
for every `p`, it is not true that `p`.

Part 2 drops the rule that anything follows from a contradiction. It uses the
three-valued logic LP, in which a statement can be both true and false, with a
*transparent* truth predicate: "it is true that `a`" always has the same value
as `a`.

Part 3 asks how much of that transparency is needed. One rule is enough:
whenever "it is not true that `a`" is assertible, so is "not `a`". The
material conditionals between `a` and "it is true that `a`" are not enough
when statements of the form "it is true that `a`" may be both true and false.
Under nihilism, the conditional from `a` to "it is true that `a`" forces some
statement of that form to be both true and false. So a nihilist who counts
every such statement as false only cannot hold that conditional for every
statement, and the instance that fails is `a` = "it is not true that `b`".
The fourth audit added, in Lean of its own that is not in this file, that
under nihilism the one rule is equivalent to every statement's being
assertible, so it names no premise independent of the conclusion.

An earlier version of Part 3 ended with a theorem named
`lp_false_only_truth_capture_suffices`, which said that when every truth
attribution is false only, the conditional from `a` to "it is true that `a`"
makes every statement both true and false. The first audit by another
company's model found that its two hypotheses cannot hold together, so it
showed nothing about any valuation. It has been replaced by the three
theorems at the end of Part 3.

Ladder level of these results: validity certificate (Part 1, `nihilism_*`,
Part 2, `lp_one_rule_suffices`, `lp_capture_forces_assertible_truth`,
`lp_capture_forces_some_glut`, and
`lp_false_only_truth_excludes_capture`) and counter-model (`capture_needed`,
`lp_no_explosion`, `lp_material_conditionals_not_enough`,
`lp_false_only_nihilism_has_model`). The
trusted base is the reading above. Whether any philosopher holds the premises
is a separate question, not settled by this file.
-/

namespace Scandal.Nihilism

/-! ## Part 1. Ordinary logic -/

/-- With capture, nihilism is inconsistent. No classical axiom is used. -/
theorem nihilism_inconsistent (T : Prop → Prop)
    (capture : ∀ p : Prop, p → T p) (nihil : ∀ p : Prop, ¬ T p) : False :=
  nihil True (capture True trivial)

/-- The form the entry gives: for any `q`, nihilism and capture yield both
"not `q`" and "not not `q`". -/
theorem nihilism_refutes_both (T : Prop → Prop)
    (capture : ∀ p : Prop, p → T p) (nihil : ∀ p : Prop, ¬ T p) (q : Prop) :
    ¬ q ∧ ¬ ¬ q :=
  ⟨fun hq => nihil q (capture q hq), fun hnq => nihil (¬ q) (capture (¬ q) hnq)⟩

/-- So with capture, nihilism entails every statement, and by capture again
it entails that every statement is true. -/
theorem nihilism_entails_everything (T : Prop → Prop)
    (capture : ∀ p : Prop, p → T p) (nihil : ∀ p : Prop, ¬ T p) (q : Prop) :
    q ∧ T q :=
  (nihilism_inconsistent T capture nihil).elim

/-- Capture cannot be dropped: nihilism together with release has a model.
This is the position of the nihilist who rejects capture. The model is not an
artifact of the encoding. Nihilism says that `T` holds of nothing, so every
model of it has an empty `T`, and release then holds because it has no
instances. -/
theorem capture_needed :
    ∃ T : Prop → Prop, (∀ p, ¬ T p) ∧ (∀ p, T p → p) :=
  ⟨fun _ => False, fun _ h => h, fun _ h => h.elim⟩

/-! ## Part 2. The logic LP with a transparent truth predicate -/

/-- The three values of LP: true only, both true and false, false only. -/
inductive Val where
  | t | b | f
  deriving DecidableEq

/-- Negation swaps true-only and false-only and leaves "both" fixed. -/
def Val.neg : Val → Val
  | .t => .f
  | .b => .b
  | .f => .t

/-- A statement is assertible (designated) when it is at least true. -/
def Val.des : Val → Prop
  | .f => False
  | _ => True

theorem Val.neg_neg (x : Val) : x.neg.neg = x := by
  cases x <;> rfl

/-- A small language: atoms, negation, and "it is true that". -/
inductive Sent where
  | atom (n : Nat)
  | not (a : Sent)
  | tr (a : Sent)

/-- An LP valuation with a transparent truth predicate. -/
structure Model where
  v : Sent → Val
  v_not : ∀ a, v (.not a) = (v a).neg
  v_tr : ∀ a, v (.tr a) = v a

/-- Nihilism in a model: for every statement `a`, "it is not true that `a`"
is assertible. -/
def Nihilism (M : Model) : Prop :=
  ∀ a, (M.v (.not (.tr a))).des

/-- In LP with a transparent truth predicate, nihilism makes every statement
assertible. The proof uses double negation and never uses explosion. -/
theorem lp_nihilism_trivial (M : Model) (h : Nihilism M) :
    ∀ c, (M.v c).des := by
  intro c
  have hc := h (.not c)
  rw [M.v_not, M.v_tr, M.v_not, Val.neg_neg] at hc
  exact hc

/-- More exactly: under nihilism every statement is both true and false. -/
theorem lp_nihilism_all_both (M : Model) (h : Nihilism M) :
    ∀ c, M.v c = .b := by
  intro c
  have h1 := lp_nihilism_trivial M h c
  have h2 := h c
  rw [M.v_not, M.v_tr] at h2
  cases hv : M.v c with
  | t => rw [hv] at h2; exact h2.elim
  | b => rfl
  | f => rw [hv] at h1; exact h1.elim

/-- Such a model exists, so nihilism is not refuted in LP. It is satisfied
only in the trivial way. -/
theorem lp_nihilism_has_model : ∃ M : Model, Nihilism M :=
  ⟨⟨fun _ => .b, fun _ => rfl, fun _ => rfl⟩, fun _ => trivial⟩

/-- LP does not have the rule that anything follows from a contradiction:
there is a model in which a statement and its negation are both assertible
and another statement is not. So the result above does not come from that
rule. -/
theorem lp_no_explosion :
    ∃ M : Model, (M.v (.atom 0)).des ∧ (M.v (.not (.atom 0))).des ∧
      ¬ (M.v (.atom 1)).des := by
  let v : Sent → Val := fun s =>
    Sent.rec (motive := fun _ => Val)
      (fun n => if n = 0 then Val.b else Val.f)
      (fun _ ih => ih.neg)
      (fun _ ih => ih) s
  refine ⟨⟨v, fun _ => rfl, fun _ => rfl⟩, ?_, ?_, ?_⟩
  · exact trivial
  · exact trivial
  · intro h; exact h

/-! ## Part 3. How much of transparency the LP result needs

Part 2 assumes that "it is true that `a`" has the same value as `a`. Two
audits of this file found that less is enough and that much less is not. Both
findings are stated and checked here.
-/

/-- A valuation that respects negation. Nothing is assumed about the truth
predicate. -/
structure Valuation where
  v : Sent → Val
  v_not : ∀ a, v (.not a) = (v a).neg

/-- Nihilism for such a valuation: for every statement `a`, "it is not true
that `a`" is assertible. -/
def Valuation.Nihilism (M : Valuation) : Prop :=
  ∀ a, (M.v (.not (.tr a))).des

/-- The one rule: whenever "it is not true that `a`" is assertible, so is
"not `a`". This is capture in contraposed form, as a rule about what is
assertible. -/
def Valuation.DenialRule (M : Valuation) : Prop :=
  ∀ a, (M.v (.not (.tr a))).des → (M.v (.not a)).des

/-- The one rule is enough. With it, nihilism gives every statement the value
"both", so every statement is assertible. -/
theorem lp_one_rule_suffices (M : Valuation) (rule : M.DenialRule)
    (h : M.Nihilism) : ∀ c, M.v c = .b := by
  intro c
  have h1 : (M.v (.not c)).des := rule c (h c)
  have h2 : (M.v (.not (.not c))).des := rule (.not c) (h (.not c))
  rw [M.v_not, M.v_not, Val.neg_neg] at h2
  rw [M.v_not] at h1
  cases hv : M.v c with
  | t => rw [hv] at h1; exact h1.elim
  | b => rfl
  | f => rw [hv] at h2; exact h2.elim

/-- Full transparency gives the rule, so the result of Part 2 is a special
case of `lp_one_rule_suffices`. -/
theorem transparency_gives_rule (M : Model) :
    (Valuation.mk M.v M.v_not).DenialRule := by
  intro a
  show (M.v (.not (.tr a))).des → (M.v (.not a)).des
  intro h
  rw [M.v_not, M.v_tr] at h
  rw [M.v_not]
  exact h

/-- Disjunction in LP takes the higher of two values, where true-only is
above "both" and "both" is above false-only. -/
def Val.or : Val → Val → Val
  | .t, _ => .t
  | _, .t => .t
  | .b, _ => .b
  | _, .b => .b
  | .f, .f => .f

/-- LP's material conditional: "not `x`, or `y`". -/
def Val.imp (x y : Val) : Val := x.neg.or y

/-- The material conditionals between a statement and the statement that it
is true are not enough. There is a valuation on which both conditionals are
assertible for every statement and nihilism holds, and on which some
statement is not assertible. In it every statement of the form "it is true
that `a`" has the value "both" and every atom is false only. The reason is
that in LP a material conditional and its first half do not together yield
its second half. -/
theorem lp_material_conditionals_not_enough :
    ∃ M : Valuation, M.Nihilism ∧
      (∀ a, ((M.v (.tr a)).imp (M.v a)).des ∧
        ((M.v a).imp (M.v (.tr a))).des) ∧
      ¬ (M.v (.atom 0)).des := by
  let v : Sent → Val := fun s =>
    Sent.rec (motive := fun _ => Val)
      (fun _ => Val.f)
      (fun _ ih => ih.neg)
      (fun _ _ => Val.b) s
  refine ⟨⟨v, fun _ => rfl⟩, ?_, ?_, ?_⟩
  · intro a
    exact trivial
  · intro a
    constructor
    · show ((Val.b).neg.or (v a)).des
      generalize v a = x
      cases x <;> exact trivial
    · show ((v a).neg.or Val.b).des
      generalize v a = x
      cases x <;> exact trivial
  · intro h
    exact h

/-- On any valuation where the material conditional from `a` to "it is true
that `a`" is assertible for every `a`, some statement of the form "it is true
that `a`" is assertible. Nihilism is not assumed. The statement is from the
first audit by another company's model. -/
theorem lp_capture_forces_assertible_truth (M : Valuation)
    (capture : ∀ a, ((M.v a).imp (M.v (.tr a))).des) :
    ∃ a, (M.v (.tr a)).des := by
  cases h0 : M.v (.tr (.atom 0)) with
  | t => exact ⟨.atom 0, by rw [h0]; trivial⟩
  | b => exact ⟨.atom 0, by rw [h0]; trivial⟩
  | f =>
    refine ⟨.not (.tr (.atom 0)), ?_⟩
    have hc := capture (.not (.tr (.atom 0)))
    rw [M.v_not, h0] at hc
    cases h1 : M.v (.tr (.not (.tr (.atom 0)))) with
    | t => trivial
    | b => trivial
    | f => rw [h1] at hc; exact hc.elim

/-- The valuation above counts every statement of the form "it is true that
`a`" as both true and false, so that the nihilist asserts of each statement
both that it is not true and that it is true. Not every statement of that
form has to get that value, but one at least does. On any valuation where
nihilism holds and the material conditional from `a` to "it is true that `a`"
is assertible for every `a`, some statement of the form "it is true that `a`"
is both true and false. The hypotheses can be met: the valuation of
`lp_material_conditionals_not_enough` meets them. -/
theorem lp_capture_forces_some_glut (M : Valuation) (h : M.Nihilism)
    (capture : ∀ a, ((M.v a).imp (M.v (.tr a))).des) :
    ∃ a, M.v (.tr a) = .b := by
  have n0 := h (.atom 0)
  rw [M.v_not] at n0
  cases h0 : M.v (.tr (.atom 0)) with
  | t => rw [h0] at n0; exact n0.elim
  | b => exact ⟨.atom 0, h0⟩
  | f =>
    have c1 := capture (.not (.tr (.atom 0)))
    have n1 := h (.not (.tr (.atom 0)))
    rw [M.v_not, h0] at c1
    rw [M.v_not] at n1
    cases h1 : M.v (.tr (.not (.tr (.atom 0)))) with
    | t => rw [h1] at n1; exact n1.elim
    | b => exact ⟨.not (.tr (.atom 0)), h1⟩
    | f => rw [h1] at c1; exact c1.elim

/-- So a nihilist who counts every statement of the form "it is true that
`a`" as false only cannot hold the material conditional from `a` to "it is
true that `a`" for every `a`. The instance that fails is `a` = "it is not
true that `b`", for any `b`: that statement is true only, and the statement
that it is true is false only. This replaces the earlier
`lp_false_only_truth_capture_suffices`, whose two hypotheses were this
hypothesis and that conditional for every statement, and which therefore
held of no valuation. -/
theorem lp_false_only_truth_excludes_capture (M : Valuation)
    (strict : ∀ a, M.v (.tr a) = .f) (b : Sent) :
    ¬ ((M.v (.not (.tr b))).imp (M.v (.tr (.not (.tr b))))).des := by
  intro h
  rw [strict, M.v_not, strict] at h
  exact h

/-- The hypothesis of `lp_false_only_truth_excludes_capture` can be met, and
what it leaves standing is not trivial. There is a valuation on which every
statement of the form "it is true that `a`" is false only, nihilism holds,
the material conditional from "it is true that `a`" to `a` is assertible for
every `a`, and some statement is not assertible. In it every atom is false
only. This is one valuation. It does not show that a nihilist of this kind
has to give atoms that value. -/
theorem lp_false_only_nihilism_has_model :
    ∃ M : Valuation, (∀ a, M.v (.tr a) = .f) ∧ M.Nihilism ∧
      (∀ a, ((M.v (.tr a)).imp (M.v a)).des) ∧
      ¬ (M.v (.atom 0)).des := by
  let v : Sent → Val := fun s =>
    Sent.rec (motive := fun _ => Val)
      (fun _ => Val.f)
      (fun _ ih => ih.neg)
      (fun _ _ => Val.f) s
  refine ⟨⟨v, fun _ => rfl⟩, fun _ => rfl, ?_, ?_, ?_⟩
  · intro a
    exact trivial
  · intro a
    show ((Val.f).neg.or (v a)).des
    generalize v a = x
    cases x <;> exact trivial
  · intro h
    exact h

#print axioms nihilism_inconsistent
#print axioms nihilism_refutes_both
#print axioms nihilism_entails_everything
#print axioms capture_needed
#print axioms lp_nihilism_trivial
#print axioms lp_nihilism_all_both
#print axioms lp_nihilism_has_model
#print axioms lp_no_explosion
#print axioms lp_one_rule_suffices
#print axioms transparency_gives_rule
#print axioms lp_material_conditionals_not_enough
#print axioms lp_capture_forces_assertible_truth
#print axioms lp_capture_forces_some_glut
#print axioms lp_false_only_truth_excludes_capture
#print axioms lp_false_only_nihilism_has_model

end Scandal.Nihilism
