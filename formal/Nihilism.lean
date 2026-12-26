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
When every such statement is false only, one of those conditionals is enough.
The fourth audit added, in Lean of its own that is not in this file, that
under nihilism the one rule is equivalent to every statement's being
assertible, so it names no premise independent of the conclusion.

Ladder level of these results: validity certificate (Part 1, `nihilism_*`,
Part 2, `lp_one_rule_suffices`, and `lp_false_only_truth_capture_suffices`)
and counter-model (`capture_needed`, `lp_no_explosion`,
`lp_material_conditionals_not_enough`). The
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

/-- The valuation above counts every statement of the form "it is true that
`a`" as both true and false, so that the nihilist asserts of each statement
both that it is not true and that it is true. Some departure of that kind is
needed. If every such statement is false only, the material conditional from
`a` to "it is true that `a`" is enough by itself: every statement is then
both true and false. The theorem does not show that every truth attribution
has to be both true and false for the valuation above to work. (The second
half of this comment was reworded by the session that keeps the proofs.) -/
theorem lp_false_only_truth_capture_suffices (M : Valuation)
    (strict : ∀ a, M.v (.tr a) = .f)
    (capture : ∀ a, ((M.v a).imp (M.v (.tr a))).des) : ∀ c, M.v c = .b := by
  intro c
  have h1 := capture c
  have h2 := capture (.not c)
  rw [strict c] at h1
  rw [strict (.not c), M.v_not] at h2
  cases hv : M.v c with
  | t => rw [hv] at h1; exact h1.elim
  | b => rfl
  | f => rw [hv] at h2; exact h2.elim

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
#print axioms lp_false_only_truth_capture_suffices

end Scandal.Nihilism
