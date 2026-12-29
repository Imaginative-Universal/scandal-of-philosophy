/-
Whether a human being has only one substantial form.

Formal part of a control run of the project's method on a question that is
regarded as dead (December 27, 2026). Lean 4.34.1, core library only.

Part 1 states Aquinas's argument for a single substantial form
(Summa theologiae I, q. 76, a. 4) and shows which of its premises each
opponent gives up. Part 2 states the argument the affirmative put in its
place in the disputation (A1). Part 3 states the argument from the cell
that outlives the human being (N1) together with the case of the
separated blastomere, on which both closing statements rest.

A session of Claude Opus 5.6 that was given the statements without their
comments read them back (`back-translation.md` beside this file). The
file was revised after its report: models were renamed so that their
names claim no more than the file proves, an empty clause was replaced,
and two theorems that say the same thing are marked as such. No model
from another company has audited these statements, so no claim that
cites this file can have the status `checked`.
-/

namespace SubstantialForms

/-! ## Part 1. The argument for a single substantial form -/

/-- The forms of one thing.
`present f`: the form `f` is in the thing.
`actualThrough g f`: the subject that `f` informs is already an actual
thing through the form `g`.
`substantial f`: `f` is a substantial form of the thing. -/
structure Setting (Form : Type) where
  present : Form → Prop
  actualThrough : Form → Form → Prop
  substantial : Form → Prop

/-- Of two different forms in one thing, one informs a subject that is
already actual through the other. Aquinas argues for this by excluding
forms that lie side by side with no order between them (q. 76 a. 3).
The condition says only that the two are related in at least one
direction. It does not say that the relation is an order. -/
def Comparable {Form : Type} (s : Setting Form) : Prop :=
  ∀ f g, s.present f → s.present g → f ≠ g →
    s.actualThrough f g ∨ s.actualThrough g f

/-- A form whose subject is already actual through another form gives
being only in a certain respect, so it is not a substantial form
(q. 76 a. 4). -/
def FirstActOnly {Form : Type} (s : Setting Form) : Prop :=
  ∀ f g, s.present f → s.present g → s.actualThrough g f → ¬ s.substantial f

/-- Aquinas's conclusion follows from the two premises: a thing has at
most one substantial form. -/
theorem at_most_one_substantial_form {Form : Type} (s : Setting Form)
    (hComp : Comparable s) (hFirst : FirstActOnly s) :
    ∀ f g, s.present f → s.present g → s.substantial f → s.substantial g →
      ¬ f ≠ g := by
  intro f g hf hg sf sg hne
  cases hComp f g hf hg hne with
  | inl h => exact hFirst g f hg hf h sg
  | inr h => exact hFirst f g hf hg h sf

/-- Two forms, one subordinate to the other: the subject of `true` is
already actual through `false`, and both are stipulated to be
substantial. This is the shape of the pluralist's position, with `true`
for the soul and `false` for a lower form. The file does not show that
any author held it. The forms are comparable, so `Comparable` alone does
not give the conclusion: `FirstActOnly` cannot simply be deleted. -/
def subordinate : Setting Bool where
  present := fun _ => True
  actualThrough := fun g f => g = false ∧ f = true
  substantial := fun _ => True

theorem subordinate_ordered : Comparable subordinate := by
  intro f g _ _ hne
  cases f <;> cases g
  · exact absurd rfl hne
  · exact Or.inl ⟨rfl, rfl⟩
  · exact Or.inr ⟨rfl, rfl⟩
  · exact absurd rfl hne

theorem subordinate_two_forms :
    subordinate.present false ∧ subordinate.present true ∧
    subordinate.substantial false ∧ subordinate.substantial true ∧ false ≠ true :=
  ⟨trivial, trivial, trivial, trivial, Bool.false_ne_true⟩

theorem subordinate_not_firstActOnly : ¬ FirstActOnly subordinate := by
  intro h
  exact h true false trivial trivial ⟨rfl, rfl⟩ trivial

/-- Two forms with no relation between them, both stipulated to be
substantial. `FirstActOnly` holds only because nothing falls under it,
and there are two substantial forms, so `Comparable` cannot simply be
deleted either. Nothing in the model says that the two forms are in the
same matter. -/
def unrelated : Setting Bool where
  present := fun _ => True
  actualThrough := fun _ _ => False
  substantial := fun _ => True

theorem unrelated_firstActOnly : FirstActOnly unrelated := by
  intro _ _ _ _ h
  exact absurd h (fun x => x)

theorem unrelated_not_ordered : ¬ Comparable unrelated := by
  intro h
  cases h false true trivial trivial Bool.false_ne_true with
  | inl x => exact x
  | inr x => exact x

theorem unrelated_two_forms :
    unrelated.present false ∧ unrelated.present true ∧
    unrelated.substantial false ∧ unrelated.substantial true ∧
    false ≠ true :=
  ⟨trivial, trivial, trivial, trivial, Bool.false_ne_true⟩

/-- Two forms each of which informs a subject already actual through the
other, both stipulated to be substantial. This is the shape of what the
affirmative conceded about a heart shared by twins: one portion of
matter actual by two souls at once. The forms are comparable and
`FirstActOnly` fails. -/
def reciprocal : Setting Bool where
  present := fun _ => True
  actualThrough := fun g f => g ≠ f
  substantial := fun _ => True

theorem reciprocal_comparable : Comparable reciprocal := by
  intro f g _ _ hne
  exact Or.inl hne

theorem reciprocal_not_firstActOnly : ¬ FirstActOnly reciprocal := by
  intro h
  exact h true false trivial trivial Bool.false_ne_true trivial

/-! ## Part 2. The affirmative's replacement for Aquinas's step (A1)

Suppose a form other than the soul makes matter an actual body `B`, and
the soul is the act of `B`. `H` is the human being. -/

/-- What the pluralist about the whole body would have to hold together.
`thinks x`: `x` thinks in its own right.
`actualOfAKind x`: `x` is actually a thing of some kind.
`subjectOfSoul x`: the soul informs `x`.
`completeWithoutSoul x`: `x` is what it is without the soul.
`soulSubstantialTo x`: the soul is a substantial form of `x`, and not an
accident of it. -/
structure BodyCase (Thing : Type) where
  B : Thing
  H : Thing
  thinks : Thing → Prop
  actualOfAKind : Thing → Prop
  subjectOfSoul : Thing → Prop
  completeWithoutSoul : Thing → Prop
  soulSubstantialTo : Thing → Prop

/-- The eight claims below cannot all be held. They are the claims A1
uses against a second form of the whole body. No form appears in the
statement: that a form other than the soul is what makes the body
actual of a kind is the reading given to `hBodyActual`. `hOneThinker`
speaks of every thing of the type, so the type is to be read as the
things in one human being. -/
theorem second_form_of_whole_body_costs {Thing : Type} (c : BodyCase Thing)
    (hBodyActual : c.actualOfAKind c.B)
    (hBodySubject : c.subjectOfSoul c.B)
    (hBodyComplete : c.completeWithoutSoul c.B)
    (hCharacterized : ∀ x, c.actualOfAKind x → c.subjectOfSoul x → c.thinks x)
    (hHumanThinks : c.thinks c.H)
    (hOneThinker : ∀ x y, c.thinks x → c.thinks y → x = y)
    (hOutside : ∀ x, c.completeWithoutSoul x → ¬ c.soulSubstantialTo x)
    (hSoul : c.soulSubstantialTo c.H) : False := by
  have hB : c.thinks c.B := hCharacterized c.B hBodyActual hBodySubject
  have hEq : c.B = c.H := hOneThinker c.B c.H hB hHumanThinks
  have hComplete : c.completeWithoutSoul c.H := hEq ▸ hBodyComplete
  exact hOutside c.H hComplete hSoul

/-- Three things for the model below: the body, the human being, and
something else that does not think. -/
inductive Three where
  | body | human | other
  deriving DecidableEq

/-- The negative's answer to A1 is that the body is a component of the
human being, and that a component which thinks is no second thinker. In
this model the body and the human being both think and are different,
so the claim of one thinker is false in it. What holds is the weaker
claim that any two thinkers are the same or stand as component to
whole, where the only component is the body in the human being. The
other seven claims of `second_form_of_whole_body_costs` hold. So the
claim of one thinker cannot simply be deleted from that theorem, and
the weaker claim does not give its conclusion. -/
def twoThinkers : BodyCase Three where
  B := Three.body
  H := Three.human
  thinks := fun x => x = Three.body ∨ x = Three.human
  actualOfAKind := fun _ => True
  subjectOfSoul := fun x => x = Three.body
  completeWithoutSoul := fun x => x = Three.body
  soulSubstantialTo := fun x => x = Three.human

/-- `component x y`: `x` is the body and `y` the human being. -/
def component (x y : Three) : Prop := x = Three.body ∧ y = Three.human

theorem twoThinkers_other_claims_hold :
    twoThinkers.actualOfAKind twoThinkers.B ∧
    twoThinkers.subjectOfSoul twoThinkers.B ∧
    twoThinkers.completeWithoutSoul twoThinkers.B ∧
    (∀ x, twoThinkers.actualOfAKind x → twoThinkers.subjectOfSoul x →
      twoThinkers.thinks x) ∧
    twoThinkers.thinks twoThinkers.H ∧
    (∀ x, twoThinkers.completeWithoutSoul x →
      ¬ twoThinkers.soulSubstantialTo x) ∧
    twoThinkers.soulSubstantialTo twoThinkers.H := by
  refine ⟨trivial, rfl, rfl, ?_, Or.inr rfl, ?_, rfl⟩
  · intro x _ hx
    exact Or.inl hx
  · intro x hx hs
    have h1 : x = Three.body := hx
    have h2 : x = Three.human := hs
    rw [h1] at h2
    exact Three.noConfusion h2

theorem twoThinkers_not_one_thinker :
    ¬ (∀ x y, twoThinkers.thinks x → twoThinkers.thinks y → x = y) := by
  intro h
  have : Three.body = Three.human := h Three.body Three.human (Or.inl rfl) (Or.inr rfl)
  exact Three.noConfusion this

theorem twoThinkers_component_clause :
    ∀ x y, twoThinkers.thinks x → twoThinkers.thinks y →
      x = y ∨ component x y ∨ component y x := by
  intro x y hx hy
  cases hx with
  | inl hx => cases hy with
    | inl hy => exact Or.inl (hx.trans hy.symm)
    | inr hy => exact Or.inr (Or.inl ⟨hx, hy⟩)
  | inr hx => cases hy with
    | inl hy => exact Or.inr (Or.inr ⟨hy, hx⟩)
    | inr hy => exact Or.inl (hx.trans hy.symm)

/-- The clause about components is not empty: if the third thing thought
as well, the clause would fail. -/
theorem component_clause_can_fail :
    ¬ (∀ x y : Three, True → True → x = y ∨ component x y ∨ component y x) := by
  intro h
  cases h Three.other Three.human trivial trivial with
  | inl h => exact Three.noConfusion h
  | inr h => cases h with
    | inl h => exact Three.noConfusion h.1
    | inr h => exact Three.noConfusion h.2

/-! ## Part 3. The cell that outlives the human being (N1)

A case is a part of a living thing that goes on living after the whole
is lost: a muscle cell after a man's death, or a cell separated from a
four-cell embryo. -/

/-- `after c`: after the loss of the whole, the part lives by a form of
its own.
`before c`: that form was in the part before the loss.
`altered c`: at the loss, something acted on the part and changed it. -/
structure Cases (Case : Type) where
  after : Case → Prop
  before : Case → Prop
  altered : Case → Prop

/-- The principle N1 relies on: a form does not begin to be in matter on
which nothing has acted. -/
def NoFormWithoutAlteration {Case : Type} (k : Cases Case) : Prop :=
  ∀ c, k.after c → ¬ k.before c → k.altered c

/-- N1: given the principle, it is not the case that a part which lives
on unaltered lacked its form beforehand. (With classical logic: it had
the form beforehand. In the muscle cell that form is not the soul, so
it would be a second substantial form.) -/
theorem form_was_not_absent_before {Case : Type} (k : Cases Case)
    (hPrinciple : NoFormWithoutAlteration k) (c : Case)
    (hAfter : k.after c) (hUnaltered : ¬ k.altered c) : ¬ ¬ k.before c := by
  intro hNot
  exact hUnaltered (hPrinciple c hAfter hNot)

/-- The affirmative's rejoinder. Whoever holds the principle for every
case, and grants that some part lives on unaltered, cannot also say that
its form was absent beforehand. Applied to a separated blastomere, the
last claim is what "one organism before the cut, and not five" comes to;
the statement itself speaks of an arbitrary case. This theorem and
`form_was_not_absent_before` say the same thing in two arrangements and
count as one result. -/
theorem principle_costs_the_blastomere {Case : Type} (k : Cases Case)
    (hPrinciple : NoFormWithoutAlteration k) (blastomere : Case)
    (hAfter : k.after blastomere) (hUnaltered : ¬ k.altered blastomere)
    (hOneOrganism : ¬ k.before blastomere) : False :=
  hUnaltered (hPrinciple blastomere hAfter hOneOrganism)

/-- Two cases: `false` is the muscle cell and `true` the blastomere. -/
structure Restricted where
  k : Cases Bool
  excused : Bool → Prop

/-- A principle restricted by an excusing condition: a form may begin in
unaltered matter where the condition holds. -/
def RestrictedPrinciple (r : Restricted) : Prop :=
  ∀ c, r.k.after c → ¬ r.k.before c → r.k.altered c ∨ r.excused c

/-- A model in which the restricted principle holds, the form of case
`false` was there before, and the form of case `true` was not. The
excusing condition is stipulated to hold of exactly the case that lacked
its form, so the model shows only that this combination is consistent.
It has the shape of the negative's account, on which the excuse is that
a form of the same kind was already in act throughout the part. -/
def restrictedOneWay : Restricted where
  k := { after := fun _ => True
         before := fun c => c = false
         altered := fun _ => False }
  excused := fun c => c = true

theorem restrictedOneWay_holds :
    RestrictedPrinciple restrictedOneWay ∧
    restrictedOneWay.k.before false ∧ ¬ restrictedOneWay.k.before true := by
  refine ⟨?_, rfl, ?_⟩
  · intro c _ hNot
    cases c
    · exact absurd rfl hNot
    · exact Or.inr rfl
  · intro h
    have h' : true = false := h
    exact absurd h'.symm Bool.false_ne_true

/-- A model in which the restricted principle holds and neither form
was there before. Every case is excused, which alone makes the
restricted principle true. It has the shape of the affirmative's
account, on which the excuse is that the whole had made the part able
to live alone. -/
def restrictedOtherWay : Restricted where
  k := { after := fun _ => True
         before := fun _ => False
         altered := fun _ => False }
  excused := fun _ => True

theorem restrictedOtherWay_holds :
    RestrictedPrinciple restrictedOtherWay ∧
    ¬ restrictedOtherWay.k.before false ∧ ¬ restrictedOtherWay.k.before true :=
  ⟨fun _ _ _ => Or.inr trivial, fun h => h, fun h => h⟩

/-- The two models side by side: a principle restricted by an excusing
condition, with nothing said about when the condition holds, leaves
open whether the form of case `false` was there before. -/
theorem restriction_does_not_decide :
    (∃ r : Restricted, RestrictedPrinciple r ∧ r.k.before false) ∧
    (∃ r : Restricted, RestrictedPrinciple r ∧ ¬ r.k.before false) :=
  ⟨⟨restrictedOneWay, restrictedOneWay_holds.1, restrictedOneWay_holds.2.1⟩,
   ⟨restrictedOtherWay, restrictedOtherWay_holds.1, restrictedOtherWay_holds.2.1⟩⟩

end SubstantialForms

open SubstantialForms in
#print axioms at_most_one_substantial_form
open SubstantialForms in
#print axioms second_form_of_whole_body_costs
open SubstantialForms in
#print axioms form_was_not_absent_before
open SubstantialForms in
#print axioms principle_costs_the_blastomere
