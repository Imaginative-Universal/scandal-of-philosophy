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

Ladder level of these results: validity certificate (Part 1, `nihilism_*`,
and Part 2) and counter-model (`capture_needed`, `lp_no_explosion`). The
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

#print axioms nihilism_inconsistent
#print axioms nihilism_refutes_both
#print axioms nihilism_entails_everything
#print axioms capture_needed
#print axioms lp_nihilism_trivial
#print axioms lp_nihilism_all_both
#print axioms lp_nihilism_has_model
#print axioms lp_no_explosion

end Scandal.Nihilism
