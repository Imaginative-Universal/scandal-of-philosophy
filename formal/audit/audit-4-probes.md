# Audit 4: the auditor's Lean

The fourth auditor wrote the Lean below to test its findings. Both files compiled with Lean 4.34.1 against the files as they stood when audited, with comments stripped. They are kept here as a record. They are not among the proof files, and the workflow does not build them.

Two changes made after the audit affect them. The theorem `factivity_everywhere_needed` was renamed `factivity_at_actual_not_enough`, and `VerdictsFactive` in `LanguageAndTruth/Acceptance.lean` was narrowed to the form the auditor calls `VFAccepted` in the second file. So the parts about `Acceptance.lean` no longer compile unchanged against the current files.

Names beginning `P.` in the audit's texts refer to the first file and names beginning `P2.` to the second.

## Probe4.lean

```lean
import FitchPremises
import Nihilism
import TranscendentalArgumentsClassical
import ExternalWorld.Gap
import ExternalWorld.OrderedRelay
import LanguageAndTruth.Acceptance
import LanguageAndTruth.Dependence

namespace P
/-! Acceptance -/
section
open Scandal.LanguageAndTruth.Acceptance
/-- Under Reduction, VerdictsFactive IS the denial of SelfCorrects. -/
theorem vf_iff_not_sc (P : Practice) (hR : P.Reduction) :
    P.VerdictsFactive ↔ ¬ P.SelfCorrects :=
  ⟨fun hV hS => self_correction_cost P (reduction_gives_accepted_is_true P hR) hS hV,
   fun hn t t' s hlt hA hT _ => hn ⟨t, t', s, hlt, hA, (hR _ _).mp hT⟩⟩
/-- The older, unnarrowed condition. -/
def VFAll (P : Practice) : Prop :=
  ∀ t t' s, t < t' → P.TrueAt t' (P.wasNotTrue t s) → ¬ P.TrueAt t s
theorem vfall_iff_under_reduction (P : Practice) (hR : P.Reduction) :
    VFAll P ↔ P.VerdictsFactive :=
  ⟨fun h t t' s hl _ ht => h t t' s hl ht,
   fun h t t' s hl ht hts => h t t' s hl ((hR _ _).mp hts) ht hts⟩
/-- same with only AcceptedIsTrue: narrowed VF is equivalent to "no acceptance is ever followed by a TRUE verdict" -/
theorem vf_iff_under_ait (P : Practice) (hA : P.AcceptedIsTrue) :
    P.VerdictsFactive ↔ ¬ ∃ t t' s, t < t' ∧ P.Accepts t s ∧ P.TrueAt t' (P.wasNotTrue t s) :=
  ⟨fun h ⟨t,t',s,hl,ha,hv⟩ => h t t' s hl ha hv (hA t s ha),
   fun h t t' s hl ha hv _ => h ⟨t,t',s,hl,ha,hv⟩⟩
end

/-! Dependence -/
section
open Scandal.LanguageAndTruth.Dependence
/-- grounded + every fact relative + a fact → some fact has a vocabulary with no use-fact -/
theorem bottom (S : Setting) (h1 : S.EveryFactRelative) (h3 : S.Grounded) (x : S.Fact) :
    ∃ x v, S.RelativeTo x v ∧ S.useFact v = none :=
  Classical.byContradiction fun hn => dependence_conflict S h1
    (fun x v hv => match h : S.useFact v with
      | some y => ⟨y, rfl⟩
      | none => (hn ⟨x, v, hv, h⟩).elim) h3 x
theorem none_forces (S : Setting) (h : ∀ v, S.useFact v = none) : S.Grounded :=
  ⟨fun a => Acc.intro a fun y hy => (no_use_facts_no_dependence S h a y hy).elim⟩
end

/-! Fitch -/
section
open Scandal.FitchPremises
def shift (p : Nat → Prop) : Nat → Prop
  | 0 => ∀ v, p v
  | n+1 => p n
/-- factive at world 0, distributive, consistent everywhere, all knowable, not omniscient at 0 -/
theorem consistent_variant : Distrib shift ∧ Knowable (fun _ _ => True) shift ∧
    (∀ p, shift p 0 → p 0) ∧ ¬ (∀ p : Nat → Prop, p 0 → shift p 0) ∧
    (∀ p w, ¬ (shift p w ∧ shift (fun x => ¬ p x) w)) := by
  refine ⟨?_, fun p w h => ⟨w+1, trivial, h⟩, fun p h => h 0, fun h => ?_, ?_⟩
  · intro p q w h
    cases w with
    | zero => exact ⟨fun v => (h v).1, fun v => (h v).2⟩
    | succ n => exact h
  · exact absurd (h (fun x => x = 0) rfl 1) (by decide)
  · intro p w h
    cases w with
    | zero => exact h.2 0 (h.1 0)
    | succ n => exact h.2 h.1
/-- The authors' operator: world true holds contradictory beliefs -/
theorem authors_inconsistent :
    let K : (Bool → Prop) → Bool → Prop :=
      fun p w => (w = false ∧ ∀ v, p v) ∨ (w = true ∧ ∃ v, p v)
    K (fun x => x = false) true ∧ K (fun x => ¬ x = false) true :=
  ⟨Or.inr ⟨rfl, false, rfl⟩, Or.inr ⟨rfl, true, by decide⟩⟩
/-- forced on Bool: consistency + the other conditions → omniscient at false -/
theorem bool_forces (K : (Bool → Prop) → Bool → Prop) (hD : Distrib K)
    (hK : Knowable (fun _ _ => True) K) (hF : ∀ p, K p false → p false)
    (hC : ∀ p w, ¬ (K p w ∧ K (fun x => ¬ p x) w)) :
    ∀ p : Bool → Prop, p false → K p false := by
  intro p hp
  have hsing : K (fun x => x = false) false := by
    have ⟨v, _, hv⟩ := hK (fun x => x = false) false rfl
    have ⟨u, _, hu⟩ := hK (fun x => ¬ x = false) true (by decide)
    cases v with
    | false => exact hv
    | true =>
      cases u with
      | false => exact absurd rfl (hF _ hu)
      | true => exact (hC _ _ ⟨hv, hu⟩).elim
  have e : (fun x => x = false) = (fun x => p x ∧ x = false) := by
    funext x; exact propext ⟨fun h => ⟨h ▸ hp, h⟩, fun h => h.2⟩
  rw [e] at hsing
  exact (hD _ _ _ hsing).1
/-- factivity at the worlds reachable from w is all collapse at w needs (with a Distrib) -/
theorem local_collapse {W : Type} (R : W → W → Prop) (K : (W → Prop) → W → Prop)
    (hD : Distrib K) (hK : Knowable R K) (w : W) (hF : ∀ p v, R w v → K p v → p v)
    (p : W → Prop) (hp : p w) : K p w :=
  Classical.byContradiction fun hn => by
    have ⟨v, hr, hv⟩ := hK (fun x => p x ∧ ¬ K p x) w ⟨hp, hn⟩
    have h := hD _ _ _ hv
    exact hF _ v hr h.2 h.1
end

/-! Nihilism -/
section
open Scandal.Nihilism
/-- material conditionals + nihilism, any sentence not `both`: some truth ascription is designated -/
theorem glut_forced (M : Valuation) (h : M.Nihilism)
    (hc : ∀ a, ((M.v a).imp (M.v (.tr a))).des) (a : Sent) (ha : M.v a = .t) :
    M.v (.tr a) = .b := by
  have h1 := h a; have h2 := hc a
  rw [M.v_not] at h1; rw [ha] at h2
  cases ht : M.v (.tr a) with
  | t => rw [ht] at h1; exact h1.elim
  | b => rfl
  | f => rw [ht] at h2; exact h2.elim
theorem glut_forced' (M : Valuation) (h : M.Nihilism)
    (hc : ∀ a, ((M.v a).imp (M.v (.tr a))).des) (c : Sent) :
    M.v c = .b ∨ M.v (.tr c) = .b ∨ M.v (.tr (.not c)) = .b := by
  cases hv : M.v c with
  | b => exact Or.inl rfl
  | t => exact Or.inr (Or.inl (glut_forced M h hc c hv))
  | f => exact Or.inr (Or.inr (glut_forced M h hc (.not c) (by rw [M.v_not, hv]; rfl)))
/-- under nihilism the DenialRule just says every negation is designated -/
theorem rule_under_nihilism (M : Valuation) (h : M.Nihilism) :
    M.DenialRule ↔ ∀ a, (M.v (.not a)).des :=
  ⟨fun r a => r a (h a), fun r a _ => r a⟩
/-- Release conditional is automatic under nihilism -/
theorem release_auto (M : Valuation) (h : M.Nihilism) (a : Sent) :
    ((M.v (.tr a)).imp (M.v a)).des := by
  have h1 := h a; rw [M.v_not] at h1
  cases hx : M.v (.tr a) <;> cases hy : M.v a <;> rw [hx] at h1 <;> first | exact h1.elim | exact trivial
/-- positive rules a ⊢ Ta , Ta ⊢ a , and ¬a ⊢ ¬Ta, with nihilism, non-trivially -/
theorem positive_rules_not_enough : ∃ M : Valuation, M.Nihilism ∧
    (∀ a, (M.v a).des ↔ (M.v (.tr a)).des) ∧
    (∀ a, (M.v (.not a)).des → (M.v (.not (.tr a))).des) ∧ ¬ (M.v (.atom 0)).des := by
  let v : Sent → Val := fun s =>
    Sent.rec (motive := fun _ => Val) (fun _ => Val.f) (fun _ ih => ih.neg)
      (fun _ ih => match ih with | .f => .f | _ => .b) s
  have hn : ∀ a, (v (.not (.tr a))).des := by
    intro a
    show (Val.neg (match v a with | .f => Val.f | _ => Val.b)).des
    cases v a <;> exact trivial
  refine ⟨⟨v, fun _ => rfl⟩, hn, ?_, fun a _ => hn a, fun h => h⟩
  intro a
  show (v a).des ↔ (match v a with | .f => Val.f | _ => Val.b).des
  cases v a <;> exact Iff.rfl
end

/-! OrderedRelay -/
section
open Scandal.ExternalWorld.OrderedRelay Scandal.ExternalWorld.Trace
/-- Same dynamics, other inventory: a "log entry" thing = (index from the bottom, value). -/
def EntryIn (s : OState) (x : Nat × Bool) : Prop := entry s.2.2.reverse x.1 = some x.2
theorem entry_append (L : List Bool) (z : Bool) : ∀ i v, entry L i = some v → entry (L ++ [z]) i = some v := by
  induction L with
  | nil => intro i v h; cases h
  | cons y ys ih => intro i v h; cases i with
    | zero => exact h
    | succ i => exact ih i v h
/-- every entry, once in the log, is in the log at the next step: entries persist -/
theorem entry_step (a : OState) (n : Nat) (x) (h : EntryIn (orun a n) x) : EntryIn (orun a (n+1)) x := by
  show entry (present (orun a n).2.1 :: (orun a n).2.2).reverse x.1 = some x.2
  rw [List.reverse_cons]; exact entry_append _ _ _ _ h
theorem entries_persist : ∃ a, OrderFact a ∧ ∃ x y m n, m ≠ n ∧ x.1 < y.1 ∧
    EntryIn (orun a m) x ∧ EntryIn (orun a n) x ∧ EntryIn (orun a m) y ∧ EntryIn (orun a n) y :=
  ⟨(0,[true,false],[]), ⟨rfl, rfl⟩, (0,true), (1,false), 2, 3, by decide, by decide, rfl, rfl, rfl, rfl⟩
/-- reading with that inventory makes T and the Conclusion TRUE for the same dynamics (Rep := none) -/
def otherReading (a : OState) : Reading where
  Thing := Nat × Bool
  Rep := fun _ => False
  Persists := fun x => ∃ m n, m ≠ n ∧ EntryIn (orun a m) x ∧ EntryIn (orun a n) x
  Lawful := fun _ => True
  KnowsPastOrder := ∀ n, Correct odyn OrderFact (OrderJudgment n) (n + 2)
  BeliefInTrace := fun _ => False
theorem other_reading : ∃ a, OrderFact a ∧ (otherReading a).K ∧ (otherReading a).T ∧
    (otherReading a).F ∧ (otherReading a).Conclusion :=
  ⟨(0,[true,false],[]), ⟨rfl, rfl⟩, ordered_relay.2.1,
   fun _ => ⟨(0,true), ⟨2,3, by decide, rfl, rfl⟩, trivial⟩, fun _ h => h.elim,
   ⟨(0,true), fun h => h, ⟨2,3, by decide, rfl, rfl⟩, trivial⟩⟩
/-- the reading's K holds for a run with no order to be known -/
example : ¬ OrderFact (0,[],[]) := fun h => Bool.noConfusion h.1
/-- "true then false" includes "true then nothing left" -/
example : OrderFact (0,[true],[]) := ⟨rfl, rfl⟩
/-- the whole future experience is already in the starting state -/
example (a b : OState) (h : a.2.1 = b.2.1) : OrderFact a ↔ OrderFact b := by
  unfold OrderFact experienceAt orun ostep orun; rw [h]
/-- in the ORIGINAL relay-type inventory the state could be carried by ANY dynamics: tag states with a clock
    and nothing persists, whatever the rest is -/
theorem clock_trick {S : Type} (step : S → S) :
    let run : Nat × S → Nat → Nat × S := fun a n => (a.1 + n, Nat.rec a.2 (fun _ s => step s) n)
    ∀ a x, ¬ ∃ m n, m ≠ n ∧ x = (run a m).1 ∧ x = (run a n).1 :=
  fun a _ ⟨_, _, hne, hm, hn⟩ => hne (Nat.add_left_cancel (hm.symm.trans hn))
/-- no single n-free judgment on the log alone is correct at two different later times -/
theorem no_fixed_log_judgment : ¬ ∃ J : List Bool → Prop, ∀ n, Correct odyn OrderFact (fun s => J s.2.2) (n+2) := by
  intro ⟨J, h⟩
  have h1 : J [false, true, false] ↔ OrderFact (0,[false,true,false],[]) := by
    have := h 1 (0,[false,true,false],[]); exact this.trans Iff.rfl |> fun _ => by
      have k := h 0 (0,[true,false],[false]); exact ⟨fun j => absurd (h 1 (0,[false,true,false],[])|>.mp j) (fun f => Bool.noConfusion f.1), fun f => Bool.noConfusion f.1⟩
  have h2 := (h 0 (0,[true,false],[false])).mpr ⟨rfl, rfl⟩
  exact Bool.noConfusion (h1.mp h2).1
/-- even using the whole state (counter included), a single fixed judgment fails, as the counter's start is unknown -/
theorem no_fixed_judgment : ¬ ∃ J : OState → Prop, ∀ n, Correct odyn OrderFact J (n+2) := by
  intro ⟨J, h⟩
  have h1 := (h 0 (1,[true,false],[false])).mpr ⟨rfl, rfl⟩
  have h2 := (h 1 (0,[false,true,false],[])).mp h1
  exact Bool.noConfusion h2.1
end

/-! Gap -/
section
open Scandal.ExternalWorld.Trace Scandal.ExternalWorld.Gap
theorem outer_from_on {M E : Type} (d : Dynamics (M × E))
    (hL : LocalInTime d) (F J : M × E → Prop) (k : Nat)
    (hR : Responsive d F J k) (j : Nat) (hjk : j ≤ k) (a b : M × E)
    (hS : (d.state a j).1 = (d.state b j).1) (hFa : F a) (hFb : ¬ F b) :
    (d.state a j).2 ≠ (d.state b j).2 :=
  gap_needs_outer_on d hL (fun _ => True) F J k (fun a b _ _ => hR a b) j hjk a b trivial trivial hS hFa hFb
/-- pairwise content: only the judgment differing at k matters -/
theorem pair_form {M E : Type} (d : Dynamics (M × E)) (hL : LocalInTime d) (J : M × E → Prop)
    (k j : Nat) (hjk : j ≤ k) (a b : M × E) (hS : (d.state a j).1 = (d.state b j).1)
    (hJ : ¬ (J (d.state a k) ↔ J (d.state b k))) : (d.state a j).2 ≠ (d.state b j).2 := by
  intro hE
  have h := local_agreement d hL a b j (Prod.ext hS hE) (k - j)
  rw [Nat.add_sub_cancel' hjk] at h
  exact hJ (by rw [h])
end
/-! Classical -/
section
open Scandal.TranscendentalArgumentsClassical
/-- the negative form of "cannot be falsely believed" is constructive -/
theorem negative_form {W : Type} (Bel : Proposition W → Proposition W) :
   ¬ ∃ w, Bel (Error Bel) w ∧ ¬ Error Bel w := fun ⟨w,h,n⟩ => error_not_false_where_believed Bel w h n
/-- if Error were itself decidable at w, no classical axiom needed -/
theorem local_dec {W : Type} (Bel : Proposition W → Proposition W) (w) (d : Error Bel w ∨ ¬ Error Bel w)
   (h : Bel (Error Bel) w) : Error Bel w := d.elim id fun hn => (error_not_false_where_believed Bel w h hn).elim
end
end P
#print axioms P.consistent_variant
#print axioms P.vf_iff_not_sc
#print axioms P.bool_forces
#print axioms P.no_fixed_judgment
#print axioms Scandal.LanguageAndTruth.Dependence.every_fact_depends
#print axioms Scandal.ExternalWorld.OrderedRelay.log_is_past
#print axioms Scandal.ExternalWorld.OrderedRelay.entry_of_past
#print axioms Scandal.ExternalWorld.OrderedRelay.counter_at
#print axioms Scandal.ExternalWorld.OrderedRelay.ostate_ext
#print axioms Scandal.LanguageAndTruth.Acceptance.revises_corrects_itself
#print axioms Scandal.Nihilism.Val.neg_neg
```

## Probe4b.lean

```lean
import FitchPremises
import Nihilism
import TranscendentalArguments
import TranscendentalArgumentsClassical
import ExternalWorld.OrderedRelay
import LanguageAndTruth.Acceptance
namespace P2
section Fitch
open Scandal.FitchPremises
/-- Unrestricted propositions: distribution AT w ALONE + factivity where w's truths are known + knowability
    give omniscience at w. No excluded middle. -/
theorem distribution_at_actual_suffices {W : Type} (R : W → W → Prop) (K : (W → Prop) → W → Prop)
    (hK : Knowable R K) (w : W) (hF : ∀ p v, R w v → K p v → p v)
    (hD : ∀ p q : W → Prop, K (fun x => p x ∧ q x) w → K p w ∧ K q w)
    (q : W → Prop) (hq : q w) : K q w := by
  have ⟨v, hr, hv⟩ := hK (fun x => x = w) w rfl
  have hvw : v = w := hF _ v hr hv
  rw [hvw] at hv
  have e : (fun x => x = w) = (fun x => q x ∧ x = w) := by
    funext x; exact propext ⟨fun h => ⟨h ▸ hq, h⟩, fun h => h.2⟩
  rw [e] at hv
  exact (hD _ _ hv).1
end Fitch
section LP
open Scandal.Nihilism
/-- the DenialRule restricted to negations -/
def NegRule (M : Valuation) : Prop := ∀ a, (M.v (.not (.tr (.not a)))).des → (M.v (.not (.not a))).des
theorem rule_gives_neg (M : Valuation) (h : M.DenialRule) : NegRule M := fun a => h (.not a)
theorem neg_rule_suffices (M : Valuation) (r : NegRule M) (h : M.Nihilism) : ∀ c, (M.v c).des := by
  intro c
  have := r c (h (.not c)); rw [M.v_not, M.v_not, Val.neg_neg] at this; exact this
/-- strictly weaker: atoms t with T-atom f, everything else transparent-ish -/
theorem neg_rule_strictly_weaker : ∃ M : Valuation, NegRule M ∧ ¬ M.DenialRule := by
  let v : Sent → Val := fun s =>
    Sent.rec (motive := fun _ => Val) (fun _ => Val.t) (fun _ ih => ih.neg)
      (fun a ih => match a with | .not _ => ih | _ => Val.f) s
  refine ⟨⟨v, fun _ => rfl⟩, fun a h => h, fun h => ?_⟩
  exact h (.atom 0) trivial
/-- conversely, given nihilism, triviality is exactly what the rule adds -/
theorem trivial_iff_rule (M : Valuation) (h : M.Nihilism) : (∀ c, (M.v c).des) ↔ M.DenialRule :=
  ⟨fun t a _ => t _, fun r c => by rw [lp_one_rule_suffices M r h c]; trivial⟩
/-- the rule implies the capture conditional but not the release conditional -/
theorem rule_gives_capture (M : Valuation) (r : M.DenialRule) (a : Sent) :
    ((M.v a).imp (M.v (.tr a))).des := by
  have h := r a; rw [M.v_not, M.v_not] at h
  cases hx : M.v a <;> cases hy : M.v (.tr a) <;> rw [hx, hy] at h <;> first | exact trivial | exact h trivial
theorem rule_not_release : ∃ M : Valuation, M.DenialRule ∧ ¬ ∀ a, ((M.v (.tr a)).imp (M.v a)).des :=
  ⟨⟨fun s => Sent.rec (motive := fun _ => Val) (fun _ => .f) (fun _ ih => ih.neg) (fun _ _ => .t) s, fun _ => rfl⟩,
   fun _ h => h.elim, fun h => h (.atom 0)⟩
end LP
section TA
open Scandal.TranscendentalArgumentsClassical
/-- validity as the ledger words it: no possible situation with P and not Q -/
def ValidNeg {W : Type} (P Q : Proposition W) : Prop := ¬ ∃ w, P w ∧ ¬ Q w
/-- "cannot be falsely believed" as worded -/
def NotFalselyBelieved {W : Type} (Bel : Proposition W → Proposition W) (Q : Proposition W) : Prop :=
  ¬ ∃ w, Bel Q w ∧ ¬ Q w
theorem c4_constructive {W : Type} (Bel : Proposition W → Proposition W) (P Q : Proposition W)
    (modest : Valid P (Bel Q)) : ValidNeg P Q ↔ ¬ WeakeningSituation Bel P Q :=
  ⟨fun h ⟨w,p,_,n⟩ => h ⟨w,p,n⟩, fun h ⟨w,p,n⟩ => h ⟨w,p,modest w p,n⟩⟩
theorem c4_constructive_allneg {W : Type} (Bel : Proposition W → Proposition W) (P Q : Proposition W)
    (modest : ValidNeg P (Bel Q)) : ValidNeg P Q ↔ ¬ WeakeningSituation Bel P Q :=
  ⟨fun h ⟨w,p,_,n⟩ => h ⟨w,p,n⟩, fun h ⟨w,p,n⟩ => modest ⟨w,p,fun b => h ⟨w,p,b,n⟩⟩⟩
theorem c6_constructive {W : Type} (Bel : Proposition W → Proposition W) (Q : Proposition W) :
    (∀ P : Proposition W, ¬ WeakeningSituation Bel P Q) ↔ NotFalselyBelieved Bel Q :=
  ⟨fun h ⟨w,b,n⟩ => h (fun _ => True) ⟨w,trivial,b,n⟩, fun h _ ⟨w,_,b,n⟩ => h ⟨w,b,n⟩⟩
theorem c7_constructive {W : Type} (Bel : Proposition W → Proposition W) :
    NotFalselyBelieved Bel (Error Bel) ∧ NotFalselyBelieved Bel (Diverge Bel) :=
  ⟨fun ⟨w,b,n⟩ => error_not_false_where_believed Bel w b n,
   fun ⟨w,b,n⟩ => diverge_not_false_where_believed Bel w b n⟩
/-- the five equivalences, packaged -/
theorem five :
  ((∀ p : Prop, p ∨ ¬ p) ↔ ∀ (Bel : Proposition Unit → Proposition Unit) P Q, Valid P (Bel Q) → ¬ WeakeningSituation Bel P Q → Valid P Q) ∧
  ((∀ p : Prop, p ∨ ¬ p) ↔ ∀ (Bel : Proposition Unit → Proposition Unit) Q, (∀ P, ¬ WeakeningSituation Bel P Q) → CannotBeFalselyBelieved Bel Q) ∧
  ((∀ p : Prop, p ∨ ¬ p) ↔ ∀ Bel : Proposition Unit → Proposition Unit, CannotBeFalselyBelieved Bel (Error Bel)) ∧
  ((∀ p : Prop, p ∨ ¬ p) ↔ ∀ (Bel : Proposition Unit → Proposition Unit) w, Bel (Error Bel) w → ∃ p : Proposition Unit, ¬ p w ∧ Bel p w ∧ p ≠ Error Bel) ∧
  ((∀ p : Prop, p ∨ ¬ p) ↔ ∀ Bel : Proposition Unit → Proposition Unit, CannotBeFalselyBelieved Bel (Diverge Bel)) :=
  ⟨⟨fun em B P Q => valid_of_no_weakeningSituation_of_em em B P Q, em_of_valid_of_no_weakeningSituation⟩,
   ⟨fun em B Q => cannot_be_falsely_believed_of_no_weakeningSituation_of_em em B Q, em_of_cannot_be_falsely_believed_of_no_weakeningSituation⟩,
   em_iff_error_cannot_be_falsely_believed,
   ⟨fun em B w => believed_error_has_another_witness_of_em em B w, em_of_believed_error_has_another_witness⟩,
   ⟨fun em B => diverge_cannot_be_falsely_believed_of_em em B, em_of_diverge_cannot_be_falsely_believed⟩⟩
end TA
section Relay
open Scandal.ExternalWorld.Trace Scandal.ExternalWorld.OrderedRelay
/-- A log whose every entry is inverted at every step -/
def fstep (s : OState) : OState := (s.1 + 1, s.2.1.tail, (present s.2.1 :: s.2.2).map not)
def frun (a : OState) : Nat → OState | 0 => a | n+1 => fstep (frun a n)
def fdyn : Dynamics OState := { state := frun, start := fun _ => rfl }
def fj (n : Nat) (b : Bool) : Bool := Nat.rec b (fun _ x => !x) n
theorem fj_succ (n b) : fj (n+1) b = !(fj n b) := rfl
theorem fj_not (n b) : fj n (!b) = !(fj n b) := by induction n with
  | zero => rfl
  | succ n ih => rw [fj_succ, fj_succ, ih]
theorem fj_inj (n x y) (h : fj n x = fj n y) : x = y := by
  induction n with
  | zero => exact h
  | succ n ih => apply ih; rw [fj_succ, fj_succ] at h; cases h1 : fj n x <;> cases h2 : fj n y <;> rw [h1,h2] at h <;> first | rfl | cases h
theorem entry_map (L : List Bool) : ∀ i, entry (L.map not) i = (entry L i).map not := by
  induction L with
  | nil => intro i; rfl
  | cons x xs ih => intro i; cases i with
    | zero => rfl
    | succ i => exact ih i
theorem fentry0 (a : OState) (n) : entry (frun a (n+2)).2.2 (n+1) = some (fj (n+2) (present a.2.1)) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    show entry ((present (frun a (n+2)).2.1 :: (frun a (n+2)).2.2).map not) (n+2) = _
    rw [entry_map]; show (entry (frun a (n+2)).2.2 (n+1)).map not = _
    rw [ih]; rfl
theorem fentry1 (a : OState) (n) : entry (frun a (n+2)).2.2 n = some (fj (n+1) (present a.2.1.tail)) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    show entry ((present (frun a (n+2)).2.1 :: (frun a (n+2)).2.2).map not) (n+1) = _
    rw [entry_map]; show (entry (frun a (n+2)).2.2 n).map not = _
    rw [ih]; rfl
/-- local in time, judgment correct about the same OrderFact from moment 2 on, and every recorded value changes at every step:
    no entry recurs. So recurrence of entries is NOT forced by retention. -/
theorem flipping_ordered_relay : LocalInTime fdyn ∧
    (∀ n, ∃ J, Correct fdyn OrderFact J (n + 2)) ∧
    (∀ a n i v, entry (frun a n).2.2 i = some v → entry (frun a (n+1)).2.2 (i+1) = some (!v)) := by
  refine ⟨⟨fun _ => fstep, fun _ _ => rfl⟩, fun n => ⟨fun s => entry s.2.2 (n+1) = some (fj (n+2) true) ∧ entry s.2.2 n = some (fj (n+1) false), ?_⟩, ?_⟩
  · intro a
    show (entry (frun a (n+2)).2.2 (n+1) = _ ∧ entry (frun a (n+2)).2.2 n = _) ↔ (present a.2.1 = true ∧ present a.2.1.tail = false)
    rw [fentry0, fentry1]
    exact ⟨fun h => ⟨fj_inj _ _ _ (Option.some.inj h.1), fj_inj _ _ _ (Option.some.inj h.2)⟩,
      fun h => by rw [h.1, h.2]; exact ⟨rfl, rfl⟩⟩
  · intro a n i v h
    show entry ((present (frun a n).2.1 :: (frun a n).2.2).map not) (i+1) = _
    rw [entry_map]; show (entry (frun a n).2.2 i).map not = _
    rw [h]; rfl
/-- a false OrderFact does not tell which came first: same kinds, or reversed -/
example : ¬ OrderFact (0,[true,true],[]) ∧ ¬ OrderFact (0,[false,true],[]) ∧ ¬ OrderFact (0,[false,false],[]) :=
  ⟨fun h => Bool.noConfusion h.2, fun h => Bool.noConfusion h.1, fun h => Bool.noConfusion h.1⟩
/-- and the file's own judgment gives the same verdict (no) on "same" and on "reversed" -/
example (n) (J := OrderJudgment n) (hJ : J = OrderJudgment n) : ¬ J (orun (0,[true,true],[]) (n+2)) ∧ ¬ J (orun (0,[false,true],[]) (n+2)) := by
  subst hJ
  exact ⟨fun h => Bool.noConfusion ((order_judgment_correct n _).mp h).2, fun h => Bool.noConfusion ((order_judgment_correct n _).mp h).1⟩
end Relay
section Acc
open Scandal.LanguageAndTruth.Acceptance
/-- only verdicts the practice ACCEPTS: what c17 says ("such later verdicts") -/
def VFAccepted (P : Practice) : Prop := ∀ t t' s, t < t' → P.Accepts t s → P.Accepts t' (P.wasNotTrue t s) →
  P.TrueAt t' (P.wasNotTrue t s) → ¬ P.TrueAt t s
theorem still_conflict (P : Practice) (hA : P.AcceptedIsTrue) (hS : P.SelfCorrects) (hV : VFAccepted P) : False :=
  let ⟨t,t',s,hl,ha,hv⟩ := hS; hV t t' s hl ha hv (hA _ _ hv) (hA _ _ ha)
theorem narrower : (∀ P : Practice, P.VerdictsFactive → VFAccepted P) ∧ ∃ P : Practice, VFAccepted P ∧ ¬ P.VerdictsFactive :=
  ⟨fun _ h t t' s hl ha _ => h t t' s hl ha,
   ⟨{Sentence := Bool, Accepts := fun _ s => s = false, TrueAt := fun _ _ => True, wasNotTrue := fun _ _ => true},
    fun _ _ _ _ _ h => (by cases h), fun h => h 0 1 false Nat.zero_lt_one rfl trivial trivial⟩⟩
end Acc
end P2
#print axioms P2.distribution_at_actual_suffices
#print axioms P2.neg_rule_suffices
#print axioms P2.neg_rule_strictly_weaker
#print axioms P2.five
#print axioms P2.c4_constructive
#print axioms P2.flipping_ordered_relay
#print axioms P2.narrower
```
