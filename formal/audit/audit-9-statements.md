# Audit 9: the statements the auditor asked to have run

The auditor cannot run Lean. It wrote five statements at the end of its second reply (`audit-9-comparison.md`, item 5), four of them with proofs. Every one was run in Lean 4.34.1.

All five are true. Statements 1, 2, 4, and 5 compile exactly as the auditor wrote them, proofs included, against the files of merge commit `8cc7ed4`. Statement 3 came with `sorry` and with the account to try, and it is proved below with that account.

| No. | What it says | Result | Where it is now |
| --- | --- | --- | --- |
| 1 | On the three values of `Disputation/Obligation.lean`, with the negation that exchanges 0 and 2 and leaves 1 in place, and with consistency and consequence as in the file, the second condition of `consistency_from_two_conditions` holds. | True as written. Lean lists `propext` only. | `negK` and `kleene_neg_meets_second_condition` in `Disputation/Obligation.lean`. `kleene_negation_keeps_consistency`, which is ours, draws the consequence: with that negation the first two rules keep the commitments consistent. |
| 2 | In the three-valued logic of the file, a respondent who follows the first two rules and doubts whenever neither the proposal nor its negation follows keeps the commitments consistent. | True as written. | A case of `three_valued_sound_knowledge_keeps_consistency` in the same file, which is ours: all three rules, and a respondent who takes no sentence of the value 0 for a fact. The derivation of the auditor's statement from it is below. |
| 3 | Everything that `no_order_among_links_with_circle_free_reasons` asserts is true of an account with one argument and one reason. | True. The auditor gave no proof. | Not made a theorem. The comment on that theorem now says so. The proof is below. |
| 4 | An account with at least one link cannot hold that the links are reasons, that no argument has a circle of reasons, and that nothing is ordered within any argument. | True as written. Lean lists no axioms. | `circle_free_reasons_incompatibility` in `DeleuzeGuattari/Order.lean`. This is `deleuze-guattari-c17` in the claim's own form. |
| 5 | A body of one claim with no links is held together, has no order, and has every claim depending on every other, and nothing in it depends on anything. | True as written. Lean lists no axioms. | Not made a theorem. The header of `DeleuzeGuattari/Order.lean` already said so, in a comment the auditor did not see. |

Three more statements were run because of remarks in the auditor's text.

| What it says | Result | Where it is now |
| --- | --- | --- |
| In the three-valued logic, with all three rules, a respondent who takes the value 0 for a fact can be brought to inconsistent commitments by one denial. | True. | Below, as `three_valued_false_fact_loses_consistency`. Not in a proof file. |
| The auditor's remark that `two_conceded_and_their_conjunction_denied` is also true of "atom 0 or atom 1" and "not atom 0, or atom 1". | True. The first of the two sentences still follows from the thesis. | Below, as `two_conceded_with_the_auditors_sentences`. |
| Two sentences that are both irrelevant to the thesis must be conceded, and their conjunction denied. | True. | `two_irrelevant_conceded_and_their_conjunction_denied` in `Disputation/Obligation.lean`, which is ours. |

## The statements as written

The file below compiles with `lake env lean` against the proof files of merge commit `8cc7ed4`. The statements and proofs are the auditor's, character for character. Against the files as they stand after this audit, statements 1 and 4 no longer compile beside them, because the files now contain them under the same names.

```lean
import Disputation.Obligation
import DeleuzeGuattari.Order

/-! Audit 9. The auditor's statements 1, 2, 4, and 5, as written. This file
compiles against the proof files of merge commit `8cc7ed4`. -/

-- Statement 1
namespace Scandal.Obligation
def negK (x : Fin 3) : Fin 3 := 2 - x

theorem kleene_neg_meets_second_condition :
    ∀ Γ a, Con3 Γ → ¬ Fol3 Γ a → ¬ Fol3 Γ (negK a) →
      Con3 (a :: Γ) ∧ Con3 (negK a :: Γ) := by
  intro Γ a hc h1 h2
  unfold Con3 Fol3 negK at *
  simp only [meet3]
  revert hc h1 h2
  generalize meet3 Γ = m
  revert m a
  decide
end Scandal.Obligation

-- Statement 2
namespace Scandal.Obligation
theorem three_valued_doubt_keeps_consistency (thesis : Fin 3)
    (prop : Nat → Fin 3) (ans : Nat → Answer) (h0 : Con3 [thesis]) :
    ∀ n, (∀ m, m < n →
      (Fol3 (stageIn neg3 thesis prop ans m) (prop m) → ans m = .concede) ∧
      (Fol3 (stageIn neg3 thesis prop ans m) (neg3 (prop m)) → ans m = .deny) ∧
      (¬ Fol3 (stageIn neg3 thesis prop ans m) (prop m) →
       ¬ Fol3 (stageIn neg3 thesis prop ans m) (neg3 (prop m)) → ans m = .doubt)) →
    Con3 (stageIn neg3 thesis prop ans n) := by
  intro n
  induction n with
  | zero => exact fun _ => h0
  | succ n ih =>
    intro h
    have ihn := ih (fun m hm => h m (Nat.lt_succ_of_lt hm))
    have hn := h n (Nat.lt_succ_self n)
    show Con3 (commitIn neg3 _ (prop n) (ans n))
    by_cases f1 : Fol3 (stageIn neg3 thesis prop ans n) (prop n)
    · rw [hn.1 f1]; exact three_values_meet_first_condition _ _ ihn f1
    · by_cases f2 : Fol3 (stageIn neg3 thesis prop ans n) (neg3 (prop n))
      · rw [hn.2.1 f2]; exact three_values_meet_first_condition _ _ ihn f2
      · rw [hn.2.2 f1 f2]; exact ihn
end Scandal.Obligation

-- Statement 4
namespace Scandal.Order
theorem circle_free_reasons_incompatibility (R : Reasons)
    (hlink : ∃ x y, R.link x y) :
    ¬ (LinksAreReasons R ∧ NoCircle R ∧ NothingOrdered R (OrderedIn R)) :=
  fun ⟨hl, hc, hn⟩ =>
    let ⟨g, x, y, ho⟩ := circle_free_reasons_cost R hc hl hlink
    hn g x y ho
end Scandal.Order

-- Statement 5
namespace Scandal.Order
theorem one_claim_vacuous_all_depend :
    HeldTogether (fun _ _ : Unit => False) ∧
    NoOrder (fun _ _ : Unit => False) ∧
    AllDepend (fun _ _ : Unit => False) ∧
    ¬ ∃ a b : Unit, Dep (fun _ _ : Unit => False) a b :=
  ⟨fun () () => .here (),
   fun () () h => h.2 h.1,
   fun () () hne => absurd rfl hne,
   fun ⟨(), (), h⟩ => by cases h with | one k => exact k | more _ k => exact k⟩
end Scandal.Order
```

## The other statements, with proofs

This file compiles against the proof files as they stand after the audit.

```lean
import Disputation.Obligation
import DeleuzeGuattari.Order

/-! Audit 9. Statements that are not in the proof files, each with a proof.
This file compiles against the proof files as they stand after the audit. -/

namespace Scandal.Order

/-- The auditor's third statement, which it gave with `sorry` and with the
account to try. The proof is ours and uses that account: one argument that
offers one reason. -/
theorem single_argument_suffices_for_no_order_among_links :
    ∃ R : Reasons, R.Argument = Unit ∧ HeldTogether R.link ∧ NoOrder R.link ∧
      (∃ x y, R.link x y) ∧ LinksAreReasons R ∧ Asymmetric R ∧ NoCircle R := by
  let R : Reasons :=
    ⟨Bool, Unit, fun x y => x ≠ y, fun _ x y => x = true ∧ y = false⟩
  have ad : AllDepend R.link := fun _ _ h => .one h
  have dst : ∀ g x y, Dep (restsOn R g) x y → x = false ∧ y = true :=
    fun g x y h => by
      induction h with
      | one h => exact ⟨h.2, h.1⟩
      | more _ h ih => exact ⟨ih.1, h.1⟩
  have nc : NoCircle R := fun g x h =>
    absurd ((dst g x x h).1.symm.trans (dst g x x h).2) (by decide)
  refine ⟨R, rfl, all_depend_gives_held_together _ ad,
    all_depend_gives_no_order _ ad, ⟨true, false, (by decide : true ≠ false)⟩,
    ?_, no_circle_gives_asymmetry R nc, nc⟩
  intro x y h
  refine ⟨(), ?_⟩
  cases x <;> cases y
  · exact absurd rfl h
  · exact Or.inr ⟨rfl, rfl⟩
  · exact Or.inl ⟨rfl, rfl⟩
  · exact absurd rfl h

end Scandal.Order

namespace Scandal.Obligation

/-- The auditor's second statement follows from
`three_valued_sound_knowledge_keeps_consistency`, taken for a respondent
who knows nothing. -/
theorem doubt_case_from_the_general_form (thesis : Fin 3)
    (prop : Nat → Fin 3) (ans : Nat → Answer) (h0 : Con3 [thesis]) :
    ∀ n, (∀ m, m < n →
      (Fol3 (stageIn neg3 thesis prop ans m) (prop m) → ans m = .concede) ∧
      (Fol3 (stageIn neg3 thesis prop ans m) (neg3 (prop m)) → ans m = .deny) ∧
      (¬ Fol3 (stageIn neg3 thesis prop ans m) (prop m) →
       ¬ Fol3 (stageIn neg3 thesis prop ans m) (neg3 (prop m)) → ans m = .doubt)) →
    Con3 (stageIn neg3 thesis prop ans n) :=
  fun n h =>
    three_valued_sound_knowledge_keeps_consistency (fun _ => False)
      (fun _ k => k.elim) thesis prop ans h0 n
      (fun m hm => ⟨(h m hm).1, (h m hm).2.1,
        fun f1 f2 => ⟨fun k => k.elim, fun k => k.elim,
          fun _ _ => (h m hm).2.2 f1 f2⟩⟩)

/-- Ours. With all three rules and a respondent who takes the value 0 for a
fact, one denial makes the three-valued commitments inconsistent. So the
condition on `K` in `three_valued_sound_knowledge_keeps_consistency` cannot
simply be deleted. -/
theorem three_valued_false_fact_loses_consistency :
    ∃ (K : Fin 3 → Prop) (thesis : Fin 3) (prop : Nat → Fin 3)
      (ans : Nat → Answer),
      Con3 [thesis] ∧
      (Fol3 (stageIn neg3 thesis prop ans 0) (prop 0) → ans 0 = .concede) ∧
      (Fol3 (stageIn neg3 thesis prop ans 0) (neg3 (prop 0)) → ans 0 = .deny) ∧
      (¬ Fol3 (stageIn neg3 thesis prop ans 0) (prop 0) →
       ¬ Fol3 (stageIn neg3 thesis prop ans 0) (neg3 (prop 0)) →
        (K (prop 0) → ans 0 = .concede) ∧ (K (neg3 (prop 0)) → ans 0 = .deny) ∧
        (¬ K (prop 0) → ¬ K (neg3 (prop 0)) → ans 0 = .doubt)) ∧
      ¬ Con3 (stageIn neg3 thesis prop ans 1) :=
  ⟨fun x => x = 0, 2, fun _ => 1, fun _ => .deny, (by unfold Con3; decide),
    fun h => absurd h (by unfold Fol3; decide), fun _ => rfl,
    fun _ _ => ⟨fun h => absurd h (by decide), fun _ => rfl,
      fun _ h => absurd (by decide) h⟩,
    fun h => h (by decide)⟩

/-- The auditor's remark on `two_conceded_and_their_conjunction_denied`: the
statement is also true of "atom 0 or atom 1" and "not atom 0, or atom 1".
Here the first of the two still follows from the thesis. -/
theorem two_conceded_with_the_auditors_sentences :
    ∃ (fact : Nat → Bool) (thesis a b : Sent), Consistent [thesis] ∧
      a = .or (.atom 0) (.atom 1) ∧ b = .or (.not (.atom 0)) (.atom 1) ∧
      Follows [thesis] a ∧
      (∀ r, Burley (fun x => eval fact x = true) [thesis] a r →
        r = .concede) ∧
      (∀ r, Burley (fun x => eval fact x = true) [thesis] b r →
        r = .concede) ∧
      (∀ r, Burley (fun x => eval fact x = true) [thesis] (.and a b) r →
        r = .deny) := by
  have s1 : ∀ v : Nat → Bool, v 0 = true → Sat v [Sent.atom 0] :=
    fun v h a ha => by
      cases List.mem_cons.mp ha with
      | inl e => rw [e]; exact h
      | inr m => cases m
  have fa : Follows [Sent.atom 0] (.or (.atom 0) (.atom 1)) := fun v hv => by
    have h0 : v 0 = true := hv (.atom 0) (List.mem_cons.mpr (Or.inl rfl))
    show (v 0 || v 1) = true
    rw [h0]; rfl
  refine ⟨fun _ => false, .atom 0, _, _, ⟨fun _ => true, s1 _ rfl⟩, rfl, rfl,
    fa, fun r h => h.1 fa, ?_, ?_⟩
  · exact fun r h =>
      (h.2.2
        (fun f => absurd (f (fun n => Nat.beq n 0) (s1 _ rfl)) (by decide))
        (fun f => absurd (f (fun _ => true) (s1 _ rfl)) (by decide))).1 rfl
  · exact fun r h =>
      (h.2.2
        (fun f => absurd (f (fun n => Nat.beq n 0) (s1 _ rfl)) (by decide))
        (fun f => absurd (f (fun _ => true) (s1 _ rfl)) (by decide))).2.1 rfl

end Scandal.Obligation
```
