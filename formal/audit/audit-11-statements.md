# Audit 11: the statements the auditor asked to have run

The auditor cannot run Lean. It wrote four statements in its first reply (`audit-11-back-translation.md`, section B), three of them with proofs. Every one was run in Lean 4.34.1 at the end of the namespace of `Skepticism/Trilemma.lean` as it stood at merge commit `22c88f1`.

All four are true. Statements 1, 2, and 3 compile exactly as the auditor wrote them, proofs included. Statement 4 came with `sorry`, and it is proved by induction on the list, with the statement unchanged. The auditor was told these results at the head of the second request.

| No. | What it says | Result | Where it is now |
| --- | --- | --- | --- |
| 1 | The natural numbers are not `Listed`, and under the relation that never holds every number is unsupported and no sequence runs from supporter to supporter. So the third disjunct of `three_ways_out` can hold where there is no regress of support. | True as written. Lean lists `propext`, `Classical.choice`, `Quot.sound`, which come from `numbers_not_listed`. | `infinite_collection_without_series`. |
| 2 | If a member supports itself, there is a `Chain` from it to itself, so it is a circle in the file's sense. | True as written. Lean lists no axioms. | `self_support_is_circle`. The head comment of the file already said it. |
| 3 | In any collection with a member there is a claim that no member supports, or a circle, or a sequence in which each member is supported by the next and no member occurs twice. | True as written. Lean lists `propext`, `Classical.choice`, `Quot.sound`. | `three_ways_out_series`. |
| 4 | A type that contains a sequence without repetition is not `Listed`. | True. The auditor gave no proof. Lean lists `propext`, `Classical.choice`, `Quot.sound`. | `not_listed_of_series`, proved from `no_series_in_list`, which is ours. |

In the file the four stand under the names in the last column, with the binder `{α : Type}` left to the file's `variable` line and nothing else changed.

Two more theorems were added because of the auditor's remarks. `no_series_in_list` is the lemma for statement 4: no sequence without repetition has all its members in one list. `series_repeats` states the third premise of `skepticism-c11` in its own form: in a `Listed` type every sequence of members repeats a member. The auditor had observed in its second reply that the offered theorems prove their result without assuming that premise. In its third reply it read both statements and judged that `series_repeats` says more than the premise, since it does not require that each member be supported by the next.

## The statements as written

```lean
-- 1. Show `three_ways_out` holds via `¬ Listed α` on `Nat` even for the empty relation (no regress, no circle).
theorem audit_infinite_type_trivial_escape :
    let R : Nat → Nat → Prop := fun _ _ => False
    (¬ Listed Nat) ∧ (∀ a, ∀ b, ¬ R b a) ∧ (¬ ∃ a : Nat → Nat, ∀ n, R (a (n + 1)) (a n)) :=
  ⟨numbers_not_listed, fun _ _ h => h, fun ⟨_, hf⟩ => hf 0⟩

-- 2. Show a 1-step self-loop `R a a` suffices to satisfy the "circle" condition `Chain R a a`.
theorem audit_self_loop_is_circle {α : Type} (R : α → α → Prop) (a : α) (h : R a a) :
    Chain R a a :=
  Chain.one h

-- 3. Strengthened `three_ways_out`: replace `¬ Listed α` (infinite type) with an actual infinite R-regress.
theorem audit_strong_three_ways_out {α : Type} (R : α → α → Prop) (ne : Nonempty α) :
    (∃ a, ∀ b, ¬ R b a) ∨ (∃ a, Chain R a a) ∨
      (∃ f : Nat → α, (∀ n, R (f (n + 1)) (f n)) ∧ ∀ i j, i < j → f i ≠ f j) := by
  cases Classical.em (∃ a, ∀ b, ¬ R b a) with
  | inl h => exact Or.inl h
  | inr h =>
    have sup : ∀ a, ∃ b, R b a := fun a =>
      Classical.byContradiction fun hna => h ⟨a, fun b hb => hna ⟨b, hb⟩⟩
    cases Classical.em (∃ a, Chain R a a) with
    | inl hc => exact Or.inr (Or.inl hc)
    | inr hnc =>
      cases ne with
      | intro a₀ => exact Or.inr (Or.inr (let ⟨f, _, hr, hinj⟩ := endless_series R sup hnc a₀; ⟨f, hr, hinj⟩))

-- 4. Verify that an infinite regress directly implies `¬ Listed α` (linking `endless_series` to `Listed`).
theorem audit_regress_implies_not_listed {α : Type}
    (h : ∃ f : Nat → α, ∀ i j, i < j → f i ≠ f j) : ¬ Listed α := by
  sorry
```

## The proof of statement 4

```lean
theorem no_series_in_list (l : List α) :
    ∀ f : Nat → α, (∀ i j, i < j → f i ≠ f j) → ¬ ∀ n, f n ∈ l := by
  induction l with
  | nil =>
    intro f _ hmem
    cases hmem 0
  | cons a l ih =>
    intro f hinj hmem
    cases Classical.em (∃ i, f i = a) with
    | inl hex =>
      cases hex with
      | intro i hi =>
        apply ih (fun n => f (n + i + 1))
        · intro p q hpq
          exact hinj (p + i + 1) (q + i + 1) (by omega)
        · intro n
          cases List.mem_cons.mp (hmem (n + i + 1)) with
          | inl heq =>
            exact absurd (hi.trans heq.symm) (hinj i (n + i + 1) (by omega))
          | inr hl => exact hl
    | inr hno =>
      apply ih f hinj
      intro n
      cases List.mem_cons.mp (hmem n) with
      | inl heq => exact absurd ⟨n, heq⟩ hno
      | inr hl => exact hl

theorem audit_regress_implies_not_listed {α : Type}
    (h : ∃ f : Nat → α, ∀ i j, i < j → f i ≠ f j) : ¬ Listed α := by
  intro hl
  cases h with
  | intro f hinj =>
    cases hl with
    | intro l hmem => exact no_series_in_list l f hinj (fun n => hmem (f n))
```
