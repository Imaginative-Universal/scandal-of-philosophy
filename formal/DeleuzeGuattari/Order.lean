/-!
# Order among claims that depend on one another

Entry: `deleuze-guattari`. Claims `deleuze-guattari-c9`,
`deleuze-guattari-c10`, which the entry has withdrawn, and
`deleuze-guattari-c17`, which replaced it. Problem `deleuze-guattari-p2`.
Core Lean 4, no libraries.

The entry claims that in a body of claims held together by links of
dependence, no claim is ordered before another only if every claim depends
on every other (`c9`). It also claims that no account can hold all three of
the following: that the links among philosophical claims are reasons, that
within an argument reasons are asymmetric, and that no claim is ordered
before any other (`c10`). On December 27, 2026, after the first audit of
this file, the entry withdrew `c10` and put `c17` in its place: no account
that finds at least one link among philosophical claims can hold all three
of the following: that the links are reasons, that within an argument no
chain of reasons leads from a claim back to itself, and that within no
argument is one claim ordered before another. Part 4 proves `c17`.

Reading of the formal terms in parts 1 and 2, for `c9`.

* `link a b` says that a link of dependence runs from the claim `a` to the
  claim `b`, so that `a` rests directly on `b`. `link` is any relation.
* `Dep link a b` says that a chain of one or more links leads from `a` to
  `b`. This is "`a` depends on `b`". A claim depends on itself only if a
  chain leads back to it.
* `Before link a b` says that `b` depends on `a` and `a` does not depend on
  `b`. This is "`a` is ordered before `b`": the claim that is depended on
  comes first. Order in this sense is one-way dependence. It is not an
  order in time, it need not relate every two claims, and it need not have
  a first member.
* `Joined link a b` says that a chain of zero or more links, each followed
  in either direction, leads from `a` to `b`. `HeldTogether` says that
  every two claims are joined.
* `NoOrder` says that no claim is ordered before another, and `AllDepend`
  that every claim depends on every other claim. A body with one claim and
  no links meets `HeldTogether`, `NoOrder`, and `AllDepend`, and nothing in
  it depends on anything.

Reading in parts 3 and 4, for `c10`.

* An account (`Reasons`) has claims, arguments, a relation `link` among
  claims, and for each argument a relation `reason`. `reason g x y` says
  that in the argument `g` the claim `x` is offered as a reason for the
  claim `y`.
* `LinksAreReasons` says that wherever a link joins two claims, some
  argument offers one of them as a reason for the other. The direction of
  the link is not used, and the condition does not say that every reason
  is a link. It holds of any account that has no links.
* `Asymmetric` says that within any one argument, no claim is offered as a
  reason for a claim that is offered as a reason for it. This also excludes
  a claim offered as a reason for itself. It says nothing about two
  different arguments, and it holds of any account in which no reason is
  offered.
* "Ordered before, within an argument" is read in two ways. In part 3 it is
  an arbitrary relation `before`. The only assumption about it is the third
  premise of `c10`, here `OneWayReasonOrders`: if `x` is offered as a
  reason for `y` in `g` and `y` is not offered as a reason for `x` in `g`,
  then `x` is before `y` in `g`. In part 4 it is the order of part 1
  applied to the reasons of one argument, where `y` rests on `x` when `x`
  is offered as a reason for `y` (`OrderedIn`).

Contents.

1. `c9`: if the body is held together and no claim is ordered before
   another, every claim depends on every other
   (`no_order_only_if_all_depend`). The converse holds too, and every
   claim depends on every other exactly when the body is held together and
   has no order.
2. Models: two claims that rest on each other; two claims of which one
   rests on the other; two separate pairs, which have no order and are not
   held together; and three claims in a circle with no link returned.
3. `c10` with the first reading of "ordered before". Under the third
   premise, asymmetry and the absence of order leave no reasons, and so no
   links that are reasons (`reasons_cost_with_a_link`). That the account
   has at least one link is a hypothesis, and without it all three
   statements can hold (`without_links_or_reasons_all_three_hold`). Four
   more models: one for each of the three statements given up, and one in
   which the third premise fails.
4. `c10` with the second reading. A circle of three reasons within one
   argument meets all three statements, so with this reading the third
   premise is false and the result fails (`three_step_circle`). The result
   holds if "asymmetric" is strengthened to "no circle of reasons of any
   length within one argument" (`circle_free_reasons_cost`), which is `c17`
   (`circle_free_reasons_incompatibility` has its form), and with this
   reading that condition is the same as asymmetry together with the third
   premise (`no_circle_iff_asymmetry_and_third_premise`). Order within
   each argument does not give an order among the claims of the account
   (`order_within_arguments_is_not_order_overall`), and it is compatible
   with there being no order among the links in the sense of `c9`
   (`no_order_among_links_with_circle_free_reasons`).

Limits.

1. The proof of `c9` in the entry goes through the division of the claims
   into groups that depend on one another. The proof here is direct and
   does not construct that division.
2. In part 3 the result is close to its hypotheses. The third premise and
   the absence of order can both be true of some relation `before` exactly
   when every reason is returned within its argument
   (`order_can_be_withheld_iff_reasons_are_returned`), which is the denial
   of asymmetry wherever a reason is offered. What the result settles is
   that the three statements conflict if the third premise is granted. It
   gives no ground for the third premise.
3. The model in which the links are not reasons has no reasons at all, and
   every such model must lack them (`no_reason_is_given`). So in it the
   asymmetry of reasons holds for want of instances.
4. Asymmetry and the absence of circles are conditions on one argument at a
   time, as the wording of `c10` has it. They allow two arguments that run
   in opposite directions.
5. The absence of circles within arguments does not exclude a series of
   reasons that never ends. Order in the sense of part 1 does not imply a
   first claim, and a body that is held together and has some order may
   contain two claims that are neither ordered nor dependent on each other.
   The first audit of this file (audit 8) proved these three statements,
   and they are in the record of that audit and not in the file.
6. Whether the links among philosophical claims are reasons, and whether
   any author holds the three statements, are not formal matters.
7. `link` in parts 3 and 4 is not assumed to be the relation of dependence
   of part 1. The two parts are connected only through the order of part 1
   applied within an argument. So "no claim is ordered before another" in
   `c9` (`NoOrder link`) is not the third statement of `c10`
   (`NothingOrdered`), which speaks of order within arguments. The two can
   come apart (`no_order_among_links_with_circle_free_reasons`).
8. Excluded middle cannot be avoided in `c9`. The second reader of audit 8
   proved that the statement, taken for every relation `link`, implies the
   rule "not not p, so p" for every proposition. That proof is in the
   record of the audit and not in the file.
9. A docstring that says "uses excluded middle" reports what Lean lists for
   that theorem. The full report is printed at the end of the file.

Ladder level: validity certificate (`c9`, part 1) and cost theorem (`c10`
in part 3, `c17` in part 4), with counter-models in parts 2, 3, and 4.
-/

namespace Scandal.Order

/-! ## Part 1. Dependence and order (`c9`) -/

/-- `Dep link a b`: a chain of one or more links leads from `a` to `b`. -/
inductive Dep {C : Type} (link : C → C → Prop) : C → C → Prop where
  | one {a b : C} : link a b → Dep link a b
  | more {a b c : C} : Dep link a b → link b c → Dep link a c

/-- `a` is ordered before `b`: `b` depends on `a`, and `a` does not depend
on `b`. -/
def Before {C : Type} (link : C → C → Prop) (a b : C) : Prop :=
  Dep link b a ∧ ¬ Dep link a b

/-- A chain of zero or more links, each followed in either direction, leads
from `a` to `b`. -/
inductive Joined {C : Type} (link : C → C → Prop) : C → C → Prop where
  | here (a : C) : Joined link a a
  | step {a b c : C} : Joined link a b → (link b c ∨ link c b) →
      Joined link a c

/-- The body is held together: every two claims are joined. -/
def HeldTogether {C : Type} (link : C → C → Prop) : Prop :=
  ∀ a b, Joined link a b

/-- No claim is ordered before another. -/
def NoOrder {C : Type} (link : C → C → Prop) : Prop :=
  ∀ a b, ¬ Before link a b

/-- Every claim depends on every other claim. -/
def AllDepend {C : Type} (link : C → C → Prop) : Prop :=
  ∀ a b, a ≠ b → Dep link a b

theorem dep_trans {C : Type} {link : C → C → Prop} {a b c : C}
    (h1 : Dep link a b) (h2 : Dep link b c) : Dep link a c := by
  induction h2 with
  | one h => exact .more h1 h
  | more _ h ih => exact .more ih h

/-- The third premise of `c9`. If no claim is ordered before another, then
wherever a link runs from `a` to `b`, a chain leads back from `b` to `a`.
Uses excluded middle. -/
theorem link_leads_back {C : Type} (link : C → C → Prop)
    (hno : NoOrder link) {a b : C} (h : link a b) : Dep link b a :=
  Classical.byContradiction (fun hn => hno b a ⟨.one h, hn⟩)

/-- If no claim is ordered before another, two claims that are joined are
the same claim or depend on each other. Uses excluded middle. -/
theorem joined_gives_mutual_dependence {C : Type} (link : C → C → Prop)
    (hno : NoOrder link) {a b : C} (h : Joined link a b) :
    a = b ∨ (Dep link a b ∧ Dep link b a) := by
  induction h with
  | here => exact Or.inl rfl
  | @step b c _ hl ih =>
    have hbc : Dep link b c ∧ Dep link c b := by
      cases hl with
      | inl h => exact ⟨.one h, link_leads_back link hno h⟩
      | inr h => exact ⟨link_leads_back link hno h, .one h⟩
    cases ih with
    | inl e => rw [e]; exact Or.inr hbc
    | inr hab =>
      exact Or.inr ⟨dep_trans hab.1 hbc.1, dep_trans hbc.2 hab.2⟩

/-- `deleuze-guattari-c9`. If the body is held together and no claim is
ordered before another, every claim depends on every other. Uses excluded
middle. -/
theorem no_order_only_if_all_depend {C : Type} (link : C → C → Prop)
    (hheld : HeldTogether link) (hno : NoOrder link) : AllDepend link := by
  intro a b hne
  cases joined_gives_mutual_dependence link hno (hheld a b) with
  | inl e => exact absurd e hne
  | inr h => exact h.1

/-- The converse, which needs no assumption that the body is held
together. -/
theorem all_depend_gives_no_order {C : Type} (link : C → C → Prop)
    (hall : AllDepend link) : NoOrder link :=
  fun a b h =>
    (fun hne : ¬ a = b => h.2 (hall a b hne))
      (fun e => by rw [e] at h; exact h.2 h.1)

theorem no_order_iff_all_depend {C : Type} (link : C → C → Prop)
    (hheld : HeldTogether link) : NoOrder link ↔ AllDepend link :=
  ⟨no_order_only_if_all_depend link hheld, all_depend_gives_no_order link⟩

theorem dep_gives_joined {C : Type} {link : C → C → Prop} {a b : C}
    (h : Dep link a b) : Joined link a b := by
  induction h with
  | one h => exact .step (.here _) (Or.inl h)
  | more _ h ih => exact .step ih (Or.inl h)

theorem all_depend_gives_held_together {C : Type} (link : C → C → Prop)
    (hall : AllDepend link) : HeldTogether link := by
  intro a b
  by_cases e : a = b
  · rw [e]; exact .here b
  · exact dep_gives_joined (hall a b e)

/-- Every claim depends on every other exactly when the body is held
together and no claim is ordered before another. The statement is the
auditor's (audit 8). Uses excluded middle. -/
theorem all_depend_iff_held_together_and_no_order {C : Type}
    (link : C → C → Prop) :
    AllDepend link ↔ (HeldTogether link ∧ NoOrder link) :=
  ⟨fun h => ⟨all_depend_gives_held_together link h,
      all_depend_gives_no_order link h⟩,
   fun h => no_order_only_if_all_depend link h.1 h.2⟩

/-- Any two claims are related in one of three ways: each depends on the
other, one is ordered before the other, or neither depends on the other.
Uses excluded middle. -/
theorem dependence_cases {C : Type} (link : C → C → Prop) (a b : C) :
    (Dep link a b ∧ Dep link b a) ∨
      (Before link a b ∨ Before link b a) ∨
      (¬ Dep link a b ∧ ¬ Dep link b a) := by
  by_cases h1 : Dep link a b
  · by_cases h2 : Dep link b a
    · exact Or.inl ⟨h1, h2⟩
    · exact Or.inr (Or.inl (Or.inr ⟨h1, h2⟩))
  · by_cases h2 : Dep link b a
    · exact Or.inr (Or.inl (Or.inl ⟨h2, h1⟩))
    · exact Or.inr (Or.inr ⟨h1, h2⟩)

/-- Where every claim depends on every other and there are two claims,
each of the two depends on itself through the other. -/
theorem all_depend_gives_circles {C : Type} (link : C → C → Prop)
    (hall : AllDepend link) {a b : C} (hne : a ≠ b) : Dep link a a :=
  dep_trans (hall a b hne) (hall b a (fun e => hne e.symm))

/-- "Ordered before" relates no claim to itself and is transitive, for any
links. The statement is the auditor's (audit 8). -/
theorem before_is_a_strict_order {C : Type} (link : C → C → Prop) :
    (∀ a, ¬ Before link a a) ∧
    (∀ a b c, Before link a b → Before link b c → Before link a c) :=
  ⟨fun _ h => h.2 h.1,
   fun _ _ _ h1 h2 =>
     ⟨dep_trans h2.1 h1.1, fun h => h1.2 (dep_trans h h2.1)⟩⟩

/-! ## Part 2. Models for `c9` -/

/-- Two claims, each resting directly on the other. The body is held
together, no claim is ordered before another, and each depends on the
other. Uses excluded middle. -/
theorem mutual_pair :
    ∃ link : Bool → Bool → Prop,
      link true false ∧ HeldTogether link ∧ NoOrder link ∧ AllDepend link := by
  have hall : AllDepend (fun a b : Bool => a ≠ b) := fun _ _ hne => .one hne
  exact ⟨fun a b => a ≠ b, (by decide),
    all_depend_gives_held_together _ hall, all_depend_gives_no_order _ hall,
    hall⟩

/-- Two claims, one resting on the other. The body is held together, the
claim rested on is ordered before the other, and it is not the case that
every claim depends on every other. -/
theorem chain_pair :
    ∃ link : Bool → Bool → Prop,
      HeldTogether link ∧ Before link false true ∧ ¬ NoOrder link ∧
      ¬ AllDepend link := by
  have hstart : ∀ a b, Dep (fun a b : Bool => a = true ∧ b = false) a b →
      a = true := by
    intro a b h
    induction h with
    | one h => exact h.1
    | more _ _ ih => exact ih
  have hbefore : Before (fun a b : Bool => a = true ∧ b = false) false true :=
    ⟨.one ⟨rfl, rfl⟩, fun h => absurd (hstart _ _ h) (by decide)⟩
  refine ⟨fun a b => a = true ∧ b = false, fun a b => ?_, hbefore,
    fun hno => hno false true hbefore,
    fun hall => absurd (hstart _ _ (hall false true (by decide))) (by decide)⟩
  cases a <;> cases b
  · exact .here false
  · exact .step (.here false) (Or.inr ⟨rfl, rfl⟩)
  · exact .step (.here true) (Or.inl ⟨rfl, rfl⟩)
  · exact .here true

/-- Four claims in two pairs. Within each pair the two claims rest on each
other, and no link joins the pairs. -/
def twoPairs (a b : Bool × Bool) : Prop := a.1 = b.1 ∧ a.2 ≠ b.2

/-- The condition that the body is held together cannot simply be deleted
from `c9`. In the two separate pairs there are links, no claim is ordered
before another, the body is not held together, and it is not the case that
every claim depends on every other. The statement is the auditor's
(audit 8), and it replaces a model that had no links. Uses excluded
middle. -/
theorem two_separate_pairs :
    (∃ a b, a ≠ b ∧ twoPairs a b) ∧ NoOrder twoPairs ∧
      ¬ HeldTogether twoPairs ∧ ¬ AllDepend twoPairs := by
  have sym : ∀ a b, twoPairs a b → twoPairs b a :=
    fun a b h => ⟨h.1.symm, fun e => h.2 e.symm⟩
  have ds : ∀ a b, Dep twoPairs a b → Dep twoPairs b a := fun a b h => by
    induction h with
    | one h => exact .one (sym _ _ h)
    | more _ h ih => exact dep_trans (.one (sym _ _ h)) ih
  have hj : ∀ a b, Joined twoPairs a b → a.1 = b.1 := fun a b h => by
    induction h with
    | here => rfl
    | step _ h ih => exact ih.trans (h.elim (fun h => h.1) (fun h => h.1.symm))
  have nh : ¬ HeldTogether twoPairs := fun h =>
    absurd (hj _ _ (h (true, true) (false, true))) (by decide)
  exact ⟨⟨(true, true), (true, false), (by decide), rfl, (by decide)⟩,
    fun a b h => h.2 (ds _ _ h.1), nh,
    fun h => nh (all_depend_gives_held_together _ h)⟩

/-- Three claims. -/
inductive Three where
  | first
  | second
  | third

/-- The first rests on the second, the second on the third, and the third
on the first. -/
def circle : Three → Three → Prop
  | .first, .second => True
  | .second, .third => True
  | .third, .first => True
  | _, _ => False

theorem circle_all_depend : AllDepend circle := by
  have xy : circle .first .second := trivial
  have yz : circle .second .third := trivial
  have zx : circle .third .first := trivial
  intro a b hne
  cases a <;> cases b
  · exact absurd rfl hne
  · exact .one xy
  · exact .more (.one xy) yz
  · exact .more (.one yz) zx
  · exact absurd rfl hne
  · exact .one yz
  · exact .one zx
  · exact .more (.one zx) xy
  · exact absurd rfl hne

theorem circle_one_way : ∀ a b, circle a b → ¬ circle b a := by
  intro a b h h'
  cases a <;> cases b <;> first | exact h | exact h'

/-- Three claims in a circle. No link is returned by a link in the other
direction, the body is held together, no claim is ordered before another,
and every claim depends on every other. So the one case that `c9` leaves
does not require that claims rest directly on each other. Uses excluded
middle. -/
theorem three_claim_circle :
    ∃ link : Three → Three → Prop,
      (∀ a b, link a b → ¬ link b a) ∧ HeldTogether link ∧ NoOrder link ∧
      AllDepend link :=
  ⟨circle, circle_one_way, all_depend_gives_held_together _ circle_all_depend,
    all_depend_gives_no_order _ circle_all_depend, circle_all_depend⟩

/-! ## Part 3. Reasons and order (`c10`), with order left open -/

/-- An account: its claims, its arguments, the links it finds among claims,
and which claim is offered as a reason for which in each argument. Nothing
is assumed about any of these. -/
structure Reasons where
  Claim : Type
  Argument : Type
  link : Claim → Claim → Prop
  reason : Argument → Claim → Claim → Prop

/-- The first statement of `c10`: the links are reasons. Wherever a link
joins two claims, some argument offers one as a reason for the other. -/
def LinksAreReasons (R : Reasons) : Prop :=
  ∀ x y, R.link x y → ∃ g, R.reason g x y ∨ R.reason g y x

/-- The second statement: within an argument, reasons are asymmetric. -/
def Asymmetric (R : Reasons) : Prop :=
  ∀ g x y, R.reason g x y → ¬ R.reason g y x

/-- The third premise of `c10`, for a given relation `before`: a claim
offered as a reason for a second, and not the reverse, is before the second
within that argument. It gives a sufficient condition for `before` and no
necessary one. -/
def OneWayReasonOrders (R : Reasons)
    (before : R.Argument → R.Claim → R.Claim → Prop) : Prop :=
  ∀ g x y, R.reason g x y → ¬ R.reason g y x → before g x y

/-- The third statement of `c10`, for a given relation `before`: no claim
is before another in any argument. -/
def NothingOrdered (R : Reasons)
    (before : R.Argument → R.Claim → R.Claim → Prop) : Prop :=
  ∀ g x y, ¬ before g x y

/-- Under the third premise, if reasons are asymmetric and nothing is
ordered, no claim is offered as a reason for any claim in any argument. -/
theorem no_reason_is_given (R : Reasons)
    (before : R.Argument → R.Claim → R.Claim → Prop)
    (h3 : OneWayReasonOrders R before) (ha : Asymmetric R)
    (hn : NothingOrdered R before) : ∀ g x y, ¬ R.reason g x y :=
  fun g x y h => hn g x y (h3 g x y h (ha g x y h))

/-- Under the third premise, an account that holds the three statements has
no links among its claims. -/
theorem reasons_cost (R : Reasons)
    (before : R.Argument → R.Claim → R.Claim → Prop)
    (h3 : OneWayReasonOrders R before) (hl : LinksAreReasons R)
    (ha : Asymmetric R) (hn : NothingOrdered R before) :
    ∀ x y, ¬ R.link x y := by
  intro x y h
  cases hl x y h with
  | intro g hg =>
    cases hg with
    | inl hr => exact no_reason_is_given R before h3 ha hn g x y hr
    | inr hr => exact no_reason_is_given R before h3 ha hn g y x hr

/-- `deleuze-guattari-c10`, with "ordered before" read as any relation that
meets the third premise. If the account has at least one link among its
claims, it does not hold all three statements. That there is a link is a
hypothesis here and is not among the premises listed for the claim. An
account with no links and no reasons holds all three
(`without_links_or_reasons_all_three_hold`). An account with no links in
which some reason is still offered does not, by `no_reason_is_given`. The
proof is three steps long. -/
theorem reasons_cost_with_a_link (R : Reasons)
    (before : R.Argument → R.Claim → R.Claim → Prop)
    (h3 : OneWayReasonOrders R before) (hlink : ∃ x y, R.link x y) :
    ¬ (LinksAreReasons R ∧ Asymmetric R ∧ NothingOrdered R before) := by
  intro h
  cases hlink with
  | intro x hx =>
    cases hx with
    | intro y hxy => exact reasons_cost R before h3 h.1 h.2.1 h.2.2 x y hxy

/-- What the third premise and the third statement come to together. Some
relation `before` meets the third premise and orders nothing exactly when
every reason is returned within its argument. The statement is the
auditor's (audit 8). Uses excluded middle. -/
theorem order_can_be_withheld_iff_reasons_are_returned (R : Reasons) :
    (∃ before, OneWayReasonOrders R before ∧ NothingOrdered R before) ↔
      (∀ g x y, R.reason g x y → R.reason g y x) :=
  ⟨fun ⟨_, h, n⟩ g x y r =>
     Classical.byContradiction (fun hn => n g x y (h g x y r hn)),
   fun h => ⟨fun _ _ _ => False, fun g x y r hn => hn (h g x y r),
     fun _ _ _ h => h⟩⟩

/-- Giving up the third statement. An account with a link in which the
third premise, the first statement, and the second hold, and one claim is
before another. -/
theorem order_exit :
    ∃ (R : Reasons) (before : R.Argument → R.Claim → R.Claim → Prop),
      (∃ x y, R.link x y) ∧ OneWayReasonOrders R before ∧
      LinksAreReasons R ∧ Asymmetric R ∧ ¬ NothingOrdered R before :=
  ⟨⟨Bool, Unit, fun x y => x = true ∧ y = false,
      fun _ x y => x = true ∧ y = false⟩,
    fun _ x y => x = true ∧ y = false,
    ⟨true, false, rfl, rfl⟩, fun _ _ _ h _ => h,
    fun _ _ h => ⟨(), Or.inl h⟩,
    fun _ _ _ h h' => absurd (h.1.symm.trans h'.2 : true = false) (by decide),
    fun hn => hn () true false ⟨rfl, rfl⟩⟩

/-- Giving up the second statement. An account with a link in which the
third premise and the first statement hold, nothing is ordered, and two
claims are each offered as a reason for the other in one argument. -/
theorem asymmetry_exit :
    ∃ (R : Reasons) (before : R.Argument → R.Claim → R.Claim → Prop),
      (∃ x y, R.link x y) ∧ OneWayReasonOrders R before ∧
      LinksAreReasons R ∧ ¬ Asymmetric R ∧ NothingOrdered R before :=
  ⟨⟨Bool, Unit, fun x y => x ≠ y, fun _ x y => x ≠ y⟩, fun _ _ _ => False,
    ⟨true, false, by decide⟩, fun _ _ _ h h' => h' (fun e => h e.symm),
    fun _ _ h => ⟨(), Or.inl h⟩,
    fun ha => ha () true false (by decide) (by decide),
    fun _ _ _ h => h⟩

/-- Giving up the first statement. An account with a link that no reason
backs, in which the third premise and the second statement hold and
nothing is ordered. No reason is offered in this account, and by
`no_reason_is_given` that is so in every account of this kind. -/
theorem reasons_exit :
    ∃ (R : Reasons) (before : R.Argument → R.Claim → R.Claim → Prop),
      (∃ x y, R.link x y) ∧ OneWayReasonOrders R before ∧
      ¬ LinksAreReasons R ∧ Asymmetric R ∧ NothingOrdered R before :=
  ⟨⟨Bool, Unit, fun x y => x ≠ y, fun _ _ _ => False⟩, fun _ _ _ => False,
    ⟨true, false, by decide⟩, fun _ _ _ h _ => h,
    fun hl => (hl true false (by decide)).elim (fun _ hg => hg.elim id id),
    fun _ _ _ h _ => h,
    fun _ _ _ h => h⟩

/-- The third premise cannot simply be deleted. An account with a link
holds all three statements when `before` relates nothing although one
claim is offered as a reason for another and not the reverse. -/
theorem third_premise_cannot_be_deleted :
    ∃ (R : Reasons) (before : R.Argument → R.Claim → R.Claim → Prop),
      (∃ x y, R.link x y) ∧ ¬ OneWayReasonOrders R before ∧
      LinksAreReasons R ∧ Asymmetric R ∧ NothingOrdered R before :=
  ⟨⟨Bool, Unit, fun x y => x = true ∧ y = false,
      fun _ x y => x = true ∧ y = false⟩,
    fun _ _ _ => False,
    ⟨true, false, rfl, rfl⟩,
    fun h3 => h3 () true false ⟨rfl, rfl⟩
      (fun h => absurd (h.1 : false = true) (by decide)),
    fun _ _ h => ⟨(), Or.inl h⟩,
    fun _ _ _ h h' => absurd (h.1.symm.trans h'.2 : true = false) (by decide),
    fun _ _ _ h => h⟩

/-! ## Part 4. `c10` with the order of part 1 -/

/-- Within the argument `g`, the claim `y` rests on the claim `x` when `x`
is offered as a reason for `y`. The two places of the relation are in the
order of `link` in part 1: the claim that rests comes first. -/
def restsOn (R : Reasons) (g : R.Argument) (y x : R.Claim) : Prop :=
  R.reason g x y

/-- `x` is ordered before `y` within the argument `g`, in the sense of
part 1: `y` depends on `x` through the reasons of `g`, and `x` does not
depend on `y` through them. -/
def OrderedIn (R : Reasons) (g : R.Argument) (x y : R.Claim) : Prop :=
  Before (restsOn R g) x y

/-- Within no argument does a claim depend on itself through a chain of
reasons, of any length. -/
def NoCircle (R : Reasons) : Prop :=
  ∀ g x, ¬ Dep (restsOn R g) x x

theorem no_circle_gives_asymmetry (R : Reasons) (h : NoCircle R) :
    Asymmetric R :=
  fun g x y hxy hyx => h g x (.more (.one (hyx : restsOn R g x y)) hxy)

/-- Without circles, every claim offered as a reason for a second is
ordered before it within that argument, in the sense of part 1. So the
third premise of `c10` holds for that order. -/
theorem reason_orders_without_circles (R : Reasons) (h : NoCircle R) :
    ∀ g x y, R.reason g x y → OrderedIn R g x y :=
  fun g x _ hr => ⟨.one hr, fun hd => h g x (.more hd hr)⟩

/-- `c10` with the order of part 1 and with "no circle of reasons within an
argument" in place of "asymmetric". If the links are reasons and there is a
link, some claim is ordered before another within some argument. -/
theorem circle_free_reasons_cost (R : Reasons) (h : NoCircle R)
    (hl : LinksAreReasons R) (hlink : ∃ x y, R.link x y) :
    ∃ g x y, OrderedIn R g x y := by
  cases hlink with
  | intro x hx =>
    cases hx with
    | intro y hxy =>
      cases hl x y hxy with
      | intro g hg =>
        cases hg with
        | inl hr => exact ⟨g, x, y, reason_orders_without_circles R h g x y hr⟩
        | inr hr => exact ⟨g, y, x, reason_orders_without_circles R h g y x hr⟩

/-- `deleuze-guattari-c17` in its own form. An account with at least one
link cannot hold all three of the following: that the links are reasons,
that within an argument no chain of reasons leads from a claim back to
itself, and that within no argument is one claim ordered before another.
The statement and its proof are the outside reader's (audit 9). -/
theorem circle_free_reasons_incompatibility (R : Reasons)
    (hlink : ∃ x y, R.link x y) :
    ¬ (LinksAreReasons R ∧ NoCircle R ∧ NothingOrdered R (OrderedIn R)) :=
  fun ⟨hl, hc, hn⟩ =>
    let ⟨g, x, y, ho⟩ := circle_free_reasons_cost R hc hl hlink
    hn g x y ho

/-- With the order of part 1, the three statements of `c10` can be held
together. In this account one argument offers the first of three claims as
a reason for the third, the third for the second, and the second for the
first. There is a link, the links are reasons, no reason is returned, and
no claim is ordered before another within the argument, since each depends
on each. The third premise of `c10` is false of this order here. So for
this reading the claim needs more than asymmetry, and
`circle_free_reasons_cost` says what is enough. -/
theorem three_step_circle :
    ∃ R : Reasons, (∃ x y, R.link x y) ∧ LinksAreReasons R ∧ Asymmetric R ∧
      NothingOrdered R (OrderedIn R) ∧ ¬ OneWayReasonOrders R (OrderedIn R) := by
  have hno : NoOrder circle :=
    all_depend_gives_no_order circle circle_all_depend
  exact ⟨⟨Three, Unit, fun x y => circle y x, fun _ x y => circle y x⟩,
    ⟨.second, .first, trivial⟩,
    fun _ _ h => ⟨(), Or.inl h⟩,
    fun _ a b h h' => circle_one_way b a h h',
    fun _ => hno,
    fun h3 => hno .second .first (h3 () .second .first trivial (fun h => h))⟩

/-- Order within each argument is not order among the claims of the
account. In this account there are two claims and two arguments. Each
argument offers one of the claims as a reason for the other, and they run
in opposite directions. No argument has a circle, the links are reasons,
and each claim is ordered before the other in one of the arguments. When
the reasons of the two arguments are pooled, each claim depends on the
other and no claim is ordered before another. The statement follows the
auditor's (audit 8). -/
theorem order_within_arguments_is_not_order_overall :
    ∃ R : Reasons, (∃ x y, R.link x y) ∧ LinksAreReasons R ∧ NoCircle R ∧
      (∃ g g' x y, OrderedIn R g x y ∧ OrderedIn R g' y x) ∧
      NoOrder (fun y x => ∃ g, R.reason g x y) := by
  let R : Reasons :=
    ⟨Bool, Bool, fun x y => x ≠ y, fun g x y => x = g ∧ y ≠ g⟩
  have dst : ∀ g x y, Dep (restsOn R g) x y → x ≠ g ∧ y = g := fun g x y h => by
    induction h with
    | one h => exact ⟨h.2, h.1⟩
    | more _ h ih => exact ⟨ih.1, h.1⟩
  have nc : NoCircle R := fun g x h => (dst g x x h).1 (dst g x x h).2
  have r1 : R.reason true true false := ⟨rfl, by decide⟩
  have r2 : R.reason false false true := ⟨rfl, by decide⟩
  have ad : AllDepend (fun y x => ∃ g, R.reason g x y) :=
    fun (a b : Bool) h => .one ⟨b, rfl, h⟩
  exact ⟨R, ⟨true, false, (by decide : true ≠ false)⟩,
    fun x _ h => ⟨x, Or.inl ⟨rfl, fun e => h e.symm⟩⟩, nc,
    ⟨true, false, true, false,
      reason_orders_without_circles R nc true true false r1,
      reason_orders_without_circles R nc false false true r2⟩,
    all_depend_gives_no_order _ ad⟩

/-- The hypothesis that there is a link cannot simply be deleted from
`reasons_cost_with_a_link`. An account with two claims, no links, and no
reasons holds all three statements, and it meets the third premise, with
"ordered before" read as the order of part 4. Every one of the four
conditions holds here for want of instances. The statement is the
auditor's (audit 8, second stage). -/
theorem without_links_or_reasons_all_three_hold :
    ∃ R : Reasons, LinksAreReasons R ∧ Asymmetric R ∧
      OneWayReasonOrders R (OrderedIn R) ∧ NothingOrdered R (OrderedIn R) := by
  refine ⟨⟨Bool, Unit, fun _ _ => False, fun _ _ _ => False⟩,
    fun _ _ h => h.elim, fun _ _ _ h => h.elim, fun _ _ _ h => h.elim,
    fun g x y h => ?_⟩
  cases h.1 with
  | one k => exact k
  | more _ k => exact k

/-- The absence of order in the sense of `c9` and order within arguments
can hold together. In this account, which is the one of
`order_within_arguments_is_not_order_overall`, the two claims are held
together by their links, no claim is ordered before
another among the links, there is a link, every link is a reason, and the
reasons are asymmetric and free of circles within each argument. So the
third statement of `c10`, read as the absence of order among the links in
the sense of `c9`, does not conflict with the other two. The statement is
the auditor's (audit 8, second stage). The two arguments are not needed
for it. One argument with one reason would do, because `LinksAreReasons`
does not use the direction of a link; the outside reader of audit 9
pointed this out, and the proof is in the record of that audit. Uses
excluded middle. -/
theorem no_order_among_links_with_circle_free_reasons :
    ∃ R : Reasons, HeldTogether R.link ∧ NoOrder R.link ∧
      (∃ x y, R.link x y) ∧ LinksAreReasons R ∧ Asymmetric R ∧ NoCircle R := by
  let R : Reasons :=
    ⟨Bool, Bool, fun x y => x ≠ y, fun g x y => x = g ∧ y ≠ g⟩
  have ad : AllDepend R.link := fun _ _ h => .one h
  have dst : ∀ g x y, Dep (restsOn R g) x y → x ≠ g ∧ y = g := fun g x y h => by
    induction h with
    | one h => exact ⟨h.2, h.1⟩
    | more _ h ih => exact ⟨ih.1, h.1⟩
  have nc : NoCircle R := fun g x h => (dst g x x h).1 (dst g x x h).2
  exact ⟨R, all_depend_gives_held_together _ ad,
    all_depend_gives_no_order _ ad,
    ⟨true, false, (by decide : true ≠ false)⟩,
    fun x _ h => ⟨x, Or.inl ⟨rfl, fun e => h e.symm⟩⟩,
    no_circle_gives_asymmetry R nc, nc⟩

/-- With the order of part 1 applied within each argument, the absence of
circles is the same condition as asymmetry together with the third premise
of `c10`. So on this reading the third premise adds to asymmetry exactly
what turns it into the absence of circles. The statement is the auditor's
(audit 8, second stage). -/
theorem no_circle_iff_asymmetry_and_third_premise (R : Reasons) :
    NoCircle R ↔ (Asymmetric R ∧ OneWayReasonOrders R (OrderedIn R)) := by
  constructor
  · exact fun h => ⟨no_circle_gives_asymmetry R h,
      fun g x y r _ => reason_orders_without_circles R h g x y r⟩
  · intro ⟨ha, h3⟩ g x hd
    have key : ∀ x y, Dep (restsOn R g) x y → x = y → False := by
      intro x y h
      cases h with
      | one h => intro e; subst e; exact ha g _ _ h h
      | more h1 h2 =>
        intro e; subst e; exact (h3 g _ _ h2 (ha _ _ _ h2)).2 h1
    exact key x x hd rfl

/-! ## Axiom report -/

#print axioms no_order_only_if_all_depend
#print axioms all_depend_gives_no_order
#print axioms no_order_iff_all_depend
#print axioms all_depend_iff_held_together_and_no_order
#print axioms dependence_cases
#print axioms all_depend_gives_circles
#print axioms before_is_a_strict_order
#print axioms mutual_pair
#print axioms chain_pair
#print axioms two_separate_pairs
#print axioms three_claim_circle
#print axioms no_reason_is_given
#print axioms reasons_cost
#print axioms reasons_cost_with_a_link
#print axioms order_can_be_withheld_iff_reasons_are_returned
#print axioms order_exit
#print axioms asymmetry_exit
#print axioms reasons_exit
#print axioms third_premise_cannot_be_deleted
#print axioms no_circle_gives_asymmetry
#print axioms reason_orders_without_circles
#print axioms circle_free_reasons_cost
#print axioms circle_free_reasons_incompatibility
#print axioms three_step_circle
#print axioms order_within_arguments_is_not_order_overall
#print axioms without_links_or_reasons_all_three_hold
#print axioms no_order_among_links_with_circle_free_reasons
#print axioms no_circle_iff_asymmetry_and_third_premise

end Scandal.Order
