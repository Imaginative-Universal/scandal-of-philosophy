# Audit 7: the statements the auditor asked to have run

The auditor cannot run Lean. It wrote ten statements with its blind reading (`audit-7-back-translation.md`, section D) and five with its comparison (`audit-7-comparison.md`, section 5). It gave statements without proofs, as it had been asked to. Every one was run in Lean 4.34.1 against the files of merge commit `43a2a14` with the changes described in `AUDIT.md`.

All fifteen statements are true as the auditor wrote them. Each is proved below from a theorem that is now in the files, except statement 1.10, which is proved directly. The numbers give the reply and the position in it.

Before its ten statements, the auditor sketched one more, with a `sorry` in it, and withdrew it: that in the flipping relay the entry for every moment persists once its inversions are undone. That statement has not been proved. Statement 1.1 is the form the auditor kept, and it is proved for the oldest entry.

| No. | What it says | Where it is now |
| --- | --- | --- |
| 1.1 | In the flipping relay, from a fresh start, some entry with its inversions undone exists at two moments. | `something_persists_under_flipping` in `ExternalWorld/FreshStart.lean`, with the auditor's definition as `FlippedLogItem`. |
| 1.2 | On fresh starts the total state of the ordered relay retains the fact at every moment. | `fresh_relay_retains`, same file. |
| 1.3 | On fresh starts one judgment that is given no moment is correct at every moment from 2 on. | `one_judgment_for_every_moment`, same file. |
| 1.4 | A fresh start may carry a number other than 0. | `fresh_start_with_any_number`, same file, in a more general form: a fresh start may carry any number. |
| 1.5 | One reading with K, T, and F admits labels on which the trace is neither spatial nor part of the subject, and labels on which it is both. | `one_reading_both_answers`, same file. |
| 1.6 | No model of the three premises has a sentence and a situation in which acceptance and truth differ. | `no_model_separates_acceptance_from_truth` in `FitchSentential.lean`. |
| 1.7 | Knowability holds for some relation exactly if it holds for the relation that relates everything to everything. | `knowable_for_some_relation_iff_total`, same file. |
| 1.8 | In the situation `true` of the model for restricted knowability, a sentence is accepted exactly if it holds. | `later_accepts_all_in_true`, same file. |
| 1.9 | There is a model of factivity, distribution, and knowability restricted to sentences that do not mention acceptance, in which every situation has a truth that is not accepted there. | `restricted_knowability_no_complete_situation`, same file. The auditor left the set of situations open and suggested the natural numbers. The theorem fixes them, adds that no stage is possible relative to itself, and adds that a conjunction is accepted at stage 1. |
| 1.10 | A premise that holds in one situation where the conclusion fails is enough to make an argument invalid. | Not made a theorem. The comments on `not_valid_of_fails_in_a_source` and `not_noCounterexample_of_fails_in_a_source` now say that only the one situation is used. |
| 2.1 | With validity as "no counterexample", that the conclusion holds in every source is equivalent, asserted for all cases, to the rule that what is not false is true. | `common_to_every_source_iff_dne` in `TranscendentalArgumentsClassical.lean`, with `noCounterexample_conclusion_not_false_in_any_source` beside it for what does follow without that rule. No axioms. |
| 2.2 | Fitch's result from factivity and distribution of every situation and knowability of what holds in one. | `fitch_as_worded` in `FitchSentential.lean`. |
| 2.3 | With acceptance indexed by moments, factivity, distribution, and knowability at a later moment hold together with a truth that is not accepted at moment 0. | `indexed_acceptance_escapes`, same file. The auditor's statement also quantified over two items, `holdsAt` and `accAt`, that play no part in it. They are left out of the theorem, which adds that at moment 1 the conjunction "this is so and was not accepted at moment 0" is accepted. |
| 2.4 | Every history of a system that is local in time is a series of stages each fixed by the one before. | `stage_series_from_locality_alone` in `ExternalWorld/FreshStart.lean`. |
| 2.5 | There is a model of the three premises with a set of situations that no sentence defines. | `premises_leave_a_set_unexpressed` in `FitchSentential.lean`. The model has two situations that satisfy the same sentences. |

## The statements as written, with their proofs

The file below compiles against the proof files with `lake env lean`. The statements are the auditor's, character for character, apart from the removal of the comments it wrote inside statement 2.3. The excerpt that the auditor was given is repeated at the top, so that its statements about `Excerpt` compile as written. The one warning Lean gives is that `holdsAt` in statement 2.3 is never used.

```lean
import FitchSentential
import ExternalWorld.FreshStart
import TranscendentalArgumentsClassical

/-! Audit 7. The auditor's statements, as written, each closed with a proof.
The excerpt the auditor was given is repeated first, so that its statements
about `Excerpt` compile as written. -/

namespace Excerpt

abbrev Proposition (W : Type) := W → Prop

def Valid {W : Type} (P Q : Proposition W) : Prop :=
  ∀ w, P w → Q w

def NoCounterexample {W : Type} (P Q : Proposition W) : Prop :=
  ¬ ∃ w, P w ∧ ¬ Q w

theorem noCounterexample_of_valid {W : Type} (P Q : Proposition W)
    (h : Valid P Q) : NoCounterexample P Q :=
  fun ⟨w, hP, hnQ⟩ => hnQ (h w hP)

theorem valid_conclusion_holds_in_every_source {W ι : Type} (src : ι → W) (P Q : Proposition W)
    (granted : ∀ i, P (src i)) (valid : Valid P Q) : ∀ i, Q (src i) :=
  fun i => valid (src i) (granted i)

theorem not_valid_of_fails_in_a_source {W ι : Type} (src : ι → W) (P Q : Proposition W)
    (granted : ∀ i, P (src i)) (i : ι) (fails : ¬ Q (src i)) : ¬ Valid P Q :=
  fun valid => fails (valid (src i) (granted i))

theorem not_noCounterexample_of_fails_in_a_source
    {W ι : Type} {src : ι → W} {P Q : Proposition W}
    (hP : ∀ i, P (src i)) (i : ι) (hQ : ¬ Q (src i)) :
    ¬ NoCounterexample P Q :=
  fun hnc => hnc ⟨src i, hP i, hQ⟩

end Excerpt

/-- Part 1, statement 1. -/
theorem audit_flipped_something_persists
    (a : Scandal.ExternalWorld.OrderedRelay.OState)
    (ha : Scandal.ExternalWorld.OrderedRelay.Fresh a) :
    ∃ (x : Nat × Bool) (m n : Nat), m ≠ n ∧
      (let s := Scandal.ExternalWorld.OrderedRelay.fdyn.state a m
       x.1 < s.2.2.length ∧
       Scandal.ExternalWorld.OrderedRelay.entry s.2.2 (s.2.2.length - 1 - x.1) =
         some (Scandal.ExternalWorld.OrderedRelay.fj (s.2.2.length - x.1) x.2)) ∧
      (let s := Scandal.ExternalWorld.OrderedRelay.fdyn.state a n
       x.1 < s.2.2.length ∧
       Scandal.ExternalWorld.OrderedRelay.entry s.2.2 (s.2.2.length - 1 - x.1) =
         some (Scandal.ExternalWorld.OrderedRelay.fj (s.2.2.length - x.1) x.2)) :=
  Scandal.ExternalWorld.OrderedRelay.something_persists_under_flipping a ha

/-- Part 1, statement 2. -/
theorem audit_fresh_odyn_retains_all_steps (j : Nat) :
    Scandal.ExternalWorld.Trace.RetainsOn
      Scandal.ExternalWorld.OrderedRelay.odyn
      Scandal.ExternalWorld.OrderedRelay.Fresh
      Scandal.ExternalWorld.OrderedRelay.OrderFact j :=
  Scandal.ExternalWorld.OrderedRelay.fresh_relay_retains j

/-- Part 1, statement 3. -/
theorem audit_single_judgment_all_times_on_fresh :
    ∃ J : Scandal.ExternalWorld.OrderedRelay.OState → Prop,
      ∀ n a, Scandal.ExternalWorld.OrderedRelay.Fresh a →
        (J (Scandal.ExternalWorld.OrderedRelay.odyn.state a (n + 2)) ↔
          Scandal.ExternalWorld.OrderedRelay.OrderFact a) :=
  Scandal.ExternalWorld.OrderedRelay.one_judgment_for_every_moment

/-- Part 1, statement 4. -/
theorem audit_fresh_allows_nonzero_counter :
    ∃ a : Scandal.ExternalWorld.OrderedRelay.OState,
      Scandal.ExternalWorld.OrderedRelay.Fresh a ∧ a.1 ≠ 0 :=
  let ⟨a, hf, h1⟩ := Scandal.ExternalWorld.OrderedRelay.fresh_start_with_any_number 1
  ⟨a, hf, fun h0 => Nat.succ_ne_zero 0 (h1.symm.trans h0)⟩

/-- Part 1, statement 5. -/
theorem audit_same_reading_both_spatial_and_nonspatial :
    ∃ r : Scandal.ExternalWorld.Trace.Reading,
      r.K ∧ r.T ∧ r.F ∧ (∃ x, r.Rep x) ∧ (∃ x, r.IsTrace x) ∧
      (∃ Spatial PartOfSubject : r.Thing → Prop,
        (∃ x, Spatial x) ∧ (∃ x, PartOfSubject x) ∧
        ∀ x, r.IsTrace x → ¬ Spatial x ∧ ¬ PartOfSubject x ∧ ¬ r.Rep x) ∧
      (∃ Spatial PartOfSubject : r.Thing → Prop,
        (∃ x, ¬ Spatial x ∧ ¬ PartOfSubject x) ∧
        ∀ x, r.IsTrace x → Spatial x ∧ PartOfSubject x ∧ ¬ r.Rep x) :=
  Scandal.ExternalWorld.Trace.one_reading_both_answers

/-- Part 1, statement 6. -/
theorem audit_no_noncollapsed_model :
    ¬ ∃ (W : Type) (M : Scandal.FitchSentential.Model W) (R : W → W → Prop),
      Scandal.FitchSentential.Factive M ∧
      Scandal.FitchSentential.Distributes M ∧
      Scandal.FitchSentential.Knowable R M ∧
      ∃ a w, ¬ (M.holds (.acc a) w ↔ M.holds a w) :=
  Scandal.FitchSentential.no_model_separates_acceptance_from_truth

/-- Part 1, statement 7. -/
theorem audit_relation_R_is_eliminable {W : Type} (M : Scandal.FitchSentential.Model W) :
    (∃ R : W → W → Prop, Scandal.FitchSentential.Knowable R M) ↔
      Scandal.FitchSentential.Knowable (fun _ _ => True) M :=
  Scandal.FitchSentential.knowable_for_some_relation_iff_total M

/-- Part 1, statement 8. -/
theorem audit_holdsLater_collapses_at_true (a : Scandal.FitchSentential.Sent) :
    Scandal.FitchSentential.holdsLater (.acc a) true ↔
      Scandal.FitchSentential.holdsLater a true :=
  Scandal.FitchSentential.later_accepts_all_in_true a

/-- Part 1, statement 9. -/
theorem audit_restricted_knowability_no_omniscient_world :
    ∃ (W : Type) (M : Scandal.FitchSentential.Model W) (R : W → W → Prop),
      Scandal.FitchSentential.Factive M ∧
      Scandal.FitchSentential.Distributes M ∧
      (∀ a w, Scandal.FitchSentential.accFree a → M.holds a w →
        ∃ v, R w v ∧ M.holds (.acc a) v) ∧
      ∀ w, ∃ a, M.holds a w ∧ ¬ M.holds (.acc a) w :=
  let ⟨M, R, _, hf, hd, hk, _, h⟩ :=
    Scandal.FitchSentential.restricted_knowability_no_complete_situation
  ⟨Nat, M, R, hf, hd, hk, h⟩

/-- Part 1, statement 10. -/
theorem audit_not_valid_pointwise {W ι : Type} (src : ι → W)
    (P Q : Excerpt.Proposition W) (i : ι)
    (granted_at_i : P (src i)) (fails : ¬ Q (src i)) :
    ¬ Excerpt.Valid P Q :=
  fun valid => fails (valid (src i) granted_at_i)

/-- Part 2, statement 1. -/
theorem audit_noCounterexample_to_common_is_classical :
    (∀ (W ι : Type) (src : ι → W) (P Q : Excerpt.Proposition W),
      (∀ i, P (src i)) → Excerpt.NoCounterexample P Q → ∀ i, Q (src i)) ↔
    (∀ R : Prop, ¬ ¬ R → R) :=
  ⟨fun h R hR => h Unit Unit (fun _ => ()) (fun _ => True) (fun _ => R)
      (fun _ => trivial) (fun ⟨_, _, hn⟩ => hR hn) (),
   fun dne _ _ src _ Q hP h i =>
    dne (Q (src i)) (fun hQ => h ⟨src i, hP i, hQ⟩)⟩

/-- Part 2, statement 2. -/
theorem audit_truth_c1_exact {W : Type} (R : W → W → Prop)
    (M : Scandal.FitchSentential.Model W)
    (hf : Scandal.FitchSentential.Factive M)
    (hd : Scandal.FitchSentential.Distributes M)
    (w : W)
    (hk : ∀ a, M.holds a w → ∃ v, R w v ∧ M.holds (.acc a) v)
    (a : Scandal.FitchSentential.Sent) :
    M.holds a w → M.holds (.acc a) w :=
  Scandal.FitchSentential.fitch_as_worded R M hf hd w hk a

/-- Part 2, statement 3, with the auditor's comments removed. -/
theorem audit_temporal_indexed_knowability_no_collapse :
    ∃ (holdsAt : Nat → Nat → Prop) (accAt : Nat → (Nat → Prop) → Prop),
      (∀ v (P : Nat → Prop), accAt v P → P v) ∧
      (∃ (acceptsAt : Nat → Prop → Prop),
        (∀ v (P : Prop), acceptsAt v P → P) ∧
        (∀ v (P Q : Prop), acceptsAt v (P ∧ Q) → acceptsAt v P ∧ acceptsAt v Q) ∧
        (∀ t (P : Prop), P → ∃ v, t < v ∧ acceptsAt v P) ∧
        ¬ acceptsAt 0 True) :=
  let ⟨acc, h1, h2, h3, h4, _⟩ := Scandal.FitchSentential.indexed_acceptance_escapes
  ⟨fun _ _ => True, fun _ _ => False, fun _ _ h => h.elim, acc, h1, h2, h3, h4⟩

/-- Part 2, statement 4. -/
theorem audit_p11_stage_series_from_locality_alone {State : Type}
    (d : Scandal.ExternalWorld.Trace.Dynamics State)
    (hLocal : Scandal.ExternalWorld.Trace.LocalInTime d) :
    ∃ step : Nat → State → State,
      ∀ a, ∃ stages : Nat → State,
        stages 0 = a ∧
        (∀ n, stages (n + 1) = step n (stages n)) ∧
        (∀ n, stages n = d.state a n) :=
  Scandal.ExternalWorld.Trace.stage_series_from_locality_alone d hLocal

/-- Part 2, statement 5. -/
theorem audit_undefinable_proposition_in_sentential_model :
    ∃ (W : Type) (M : Scandal.FitchSentential.Model W) (R : W → W → Prop)
      (S : W → Prop),
      Scandal.FitchSentential.Factive M ∧
      Scandal.FitchSentential.Distributes M ∧
      Scandal.FitchSentential.Knowable R M ∧
      ¬ ∃ a : Scandal.FitchSentential.Sent, ∀ w, M.holds a w ↔ S w :=
  Scandal.FitchSentential.premises_leave_a_set_unexpressed
```
