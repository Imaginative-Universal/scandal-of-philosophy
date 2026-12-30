/-!
# The three ways out of a demand for support

Entry: `skepticism`. Claim `skepticism-c11`, which replaced `skepticism-c3`
on December 30, 2026. Problem `skepticism-p1`. Core Lean 4, no libraries.

The entry claims that if every member of a collection of claims that has
at least one member is supported by some member of the collection, then
the collection is infinite or contains a circle of support, so that a
finite collection that has at least one member and no circle contains a
claim that no member supports. The earlier claim, `skepticism-c3`, did not
say that the collection has a member, and `empty_collection` below is why
it was withdrawn. This is the part of
Agrippa's trilemma that can be proved. The file proves it and shows that it
fails for a collection with no members and for an infinite one.

Reading of the formal terms.

* The members of the collection are the elements of a type `α`. Nothing is
  assumed about what a claim is.
* `R b a` is read "`b` supports `a`". `R` is any relation between members.
  Nothing is assumed about it: a member may support itself, two members may
  support each other, and support need not pass along from one step to the
  next.
* `Chain R a b` says that there are members `a = x₀, x₁, …, xₙ = b`, with
  `n` at least 1, such that each supports the next. A circle of support is a
  member `a` with `Chain R a a`. A member that supports itself is a circle
  of length 1.
* `Listed α` says that some finite list contains every member. That is the
  sense of "finite" here. The list may repeat members.
* `Nonempty α` says that the collection has a member. The theorems need it,
  and `empty_collection` shows why.
* An endless series is a sequence `f` of members, one for every natural
  number, in which `f (n + 1)` supports `f n` and no member occurs twice.

What the file does not show. It does not show that an unsupported claim, a
circle, or an endless series is a defect. It does not show that only a
member of the collection can support a member, which the skeptical argument
also needs. The theorems use classical logic, and `endless_series` picks a
supporter for each member by the axiom of choice.
-/

namespace Scandal.Skepticism.Trilemma

variable {α : Type}

/-- `Chain R a b`: `a` supports a member that supports a member … that
supports `b`, in one or more steps. -/
inductive Chain (R : α → α → Prop) : α → α → Prop
  | one {a b : α} : R a b → Chain R a b
  | more {a b c : α} : R a b → Chain R b c → Chain R a c

/-- Two chains that meet make one chain. -/
theorem Chain.append {R : α → α → Prop} {a b c : α}
    (h₁ : Chain R a b) (h₂ : Chain R b c) : Chain R a c := by
  induction h₁ with
  | one h => exact Chain.more h h₂
  | more h _ ih => exact Chain.more h (ih h₂)

/-- Some finite list contains every member. -/
def Listed (α : Type) : Prop := ∃ l : List α, ∀ a : α, a ∈ l

/-- A relation that never holds between a member and itself, and that
passes along, has in every nonempty list a member to which no member of the
list bears it. -/
theorem exists_first (T : α → α → Prop) (irrefl : ∀ a, ¬ T a a)
    (trans : ∀ a b c, T a b → T b c → T a c) (l : List α) (hne : l ≠ []) :
    ∃ m, m ∈ l ∧ ∀ x, x ∈ l → ¬ T x m := by
  induction l with
  | nil => exact absurd rfl hne
  | cons a l ih =>
    cases l with
    | nil =>
      refine ⟨a, by simp, ?_⟩
      intro x hx hxa
      have hxeq : x = a := by simpa using hx
      rw [hxeq] at hxa
      exact irrefl a hxa
    | cons b l =>
      have hne' : b :: l ≠ [] := by simp
      cases ih hne' with
      | intro m hm =>
        cases Classical.em (T a m) with
        | inl ham =>
          refine ⟨a, by simp, ?_⟩
          intro x hx hxa
          cases List.mem_cons.mp hx with
          | inl hxeq =>
            rw [hxeq] at hxa
            exact irrefl a hxa
          | inr hxl => exact hm.2 x hxl (trans x a m hxa ham)
        | inr ham =>
          refine ⟨m, List.mem_cons_of_mem a hm.1, ?_⟩
          intro x hx hxm
          cases List.mem_cons.mp hx with
          | inl hxeq =>
            rw [hxeq] at hxm
            exact ham hxm
          | inr hxl => exact hm.2 x hxl hxm

/-- **The theorem asked for by `skepticism-p1`.** In a finite collection
that has a member, if every member is supported by some member, there is a
circle of support. -/
theorem circle_of_all_supported (R : α → α → Prop) (fin : Listed α)
    (ne : Nonempty α) (sup : ∀ a, ∃ b, R b a) : ∃ a, Chain R a a := by
  apply Classical.byContradiction
  intro hno
  have irrefl : ∀ a, ¬ Chain R a a := fun a h => hno ⟨a, h⟩
  cases fin with
  | intro l hl =>
    cases ne with
    | intro a₀ =>
      have hne : l ≠ [] := by
        intro h
        have h₀ := hl a₀
        rw [h] at h₀
        cases h₀
      cases exists_first (Chain R) irrefl (fun _ _ _ h₁ h₂ => Chain.append h₁ h₂) l hne with
      | intro m hm =>
        cases sup m with
        | intro b hb => exact hm.2 b (hl b) (Chain.one hb)

/-- The second half of `skepticism-c11`. A finite collection that has a
member and contains no circle of support contains a claim that no member
supports. -/
theorem unsupported_of_no_circle (R : α → α → Prop) (fin : Listed α)
    (ne : Nonempty α) (nocircle : ¬ ∃ a, Chain R a a) : ∃ a, ∀ b, ¬ R b a := by
  apply Classical.byContradiction
  intro hno
  apply nocircle
  apply circle_of_all_supported R fin ne
  intro a
  apply Classical.byContradiction
  intro hna
  exact hno ⟨a, fun b hb => hna ⟨b, hb⟩⟩

/-- The first half of `skepticism-c11`. For a collection that has a member:
if every member is supported by some member, the collection is not finite
or it contains a circle. -/
theorem infinite_or_circle (R : α → α → Prop) (ne : Nonempty α)
    (sup : ∀ a, ∃ b, R b a) : ¬ Listed α ∨ ∃ a, Chain R a a := by
  cases Classical.em (Listed α) with
  | inl fin => exact Or.inr (circle_of_all_supported R fin ne sup)
  | inr nfin => exact Or.inl nfin

/-- The three ways out, for any collection that has a member: a claim that
no member supports, a circle, or a collection that is not finite. -/
theorem three_ways_out (R : α → α → Prop) (ne : Nonempty α) :
    (∃ a, ∀ b, ¬ R b a) ∨ (∃ a, Chain R a a) ∨ ¬ Listed α := by
  cases Classical.em (Listed α) with
  | inr nfin => exact Or.inr (Or.inr nfin)
  | inl fin =>
    cases Classical.em (∃ a, Chain R a a) with
    | inl hc => exact Or.inr (Or.inl hc)
    | inr hnc => exact Or.inl (unsupported_of_no_circle R fin ne hnc)

/-! ## The third way out as an endless series -/

/-- A series that starts at `a₀` and takes at each step the supporter that
`pick` names. -/
def series (pick : α → α) (a₀ : α) : Nat → α
  | 0 => a₀
  | n + 1 => pick (series pick a₀ n)

/-- In such a series a later member is joined to an earlier one by a chain
of support. -/
theorem series_chain (R : α → α → Prop) (pick : α → α)
    (hpick : ∀ a, R (pick a) a) (a₀ : α) (n k : Nat) :
    Chain R (series pick a₀ (n + k + 1)) (series pick a₀ n) := by
  induction k with
  | zero => exact Chain.one (hpick _)
  | succ k ih => exact Chain.more (hpick _) ih

/-- If every member is supported by some member and there is no circle,
then from any member an endless series of supporters starts, and no member
occurs in it twice. -/
theorem endless_series (R : α → α → Prop) (sup : ∀ a, ∃ b, R b a)
    (nocircle : ¬ ∃ a, Chain R a a) (a₀ : α) :
    ∃ f : Nat → α, f 0 = a₀ ∧ (∀ n, R (f (n + 1)) (f n)) ∧
      ∀ i j, i < j → f i ≠ f j := by
  let pick : α → α := fun a => Classical.choose (sup a)
  have hpick : ∀ a, R (pick a) a := fun a => Classical.choose_spec (sup a)
  refine ⟨series pick a₀, rfl, fun n => hpick _, ?_⟩
  intro i j hij heq
  have hk : ∃ k, j = i + k + 1 := ⟨j - i - 1, by omega⟩
  cases hk with
  | intro k hk =>
    have hc := series_chain R pick hpick a₀ i k
    rw [← hk, ← heq] at hc
    exact nocircle ⟨_, hc⟩

/-! ## Why the conditions are needed -/

/-- A collection with no members is finite, every member of it is supported
by a member whatever the relation of support is, and it has neither a
circle nor an unsupported claim. So the theorems above fail without
`Nonempty`. -/
theorem empty_collection (R : Empty → Empty → Prop) :
    Listed Empty ∧ (∀ a : Empty, ∃ b, R b a) ∧
      (¬ ∃ a : Empty, Chain R a a) ∧ ¬ ∃ a : Empty, ∀ b : Empty, ¬ R b a :=
  ⟨⟨[], fun a => a.elim⟩, fun a => a.elim,
    fun h => h.elim fun a _ => a.elim, fun h => h.elim fun a _ => a.elim⟩

/-- On the natural numbers let `n + 1` support `n`. -/
def next (b a : Nat) : Prop := b = a + 1

/-- A chain of such steps goes down. -/
theorem next_chain_down {a b : Nat} (h : Chain next a b) : b < a := by
  induction h with
  | one h => unfold next at h; omega
  | more h _ ih => unfold next at h; omega

/-- An infinite collection in which every member is supported by a member
and there is no circle. So the theorems above fail without finiteness. -/
theorem numbers_no_circle :
    (∀ a : Nat, ∃ b, next b a) ∧ ¬ ∃ a : Nat, Chain next a a :=
  ⟨fun a => ⟨a + 1, rfl⟩, fun ⟨a, h⟩ => Nat.lt_irrefl a (next_chain_down h)⟩

/-- The natural numbers cannot be put in one finite list, so that
collection is infinite in the sense of `Listed`. -/
theorem numbers_not_listed : ¬ Listed Nat := by
  intro h
  exact numbers_no_circle.2
    (circle_of_all_supported next h ⟨0⟩ numbers_no_circle.1)

end Scandal.Skepticism.Trilemma

#print axioms Scandal.Skepticism.Trilemma.circle_of_all_supported
#print axioms Scandal.Skepticism.Trilemma.unsupported_of_no_circle
#print axioms Scandal.Skepticism.Trilemma.infinite_or_circle
#print axioms Scandal.Skepticism.Trilemma.three_ways_out
#print axioms Scandal.Skepticism.Trilemma.endless_series
#print axioms Scandal.Skepticism.Trilemma.empty_collection
#print axioms Scandal.Skepticism.Trilemma.numbers_no_circle
#print axioms Scandal.Skepticism.Trilemma.numbers_not_listed
