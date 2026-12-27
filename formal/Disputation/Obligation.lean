/-!
# Burley's rules for an obligation

Entry: `disputation`. Claims `disputation-c2` and `disputation-c3`. Problem
`disputation-p1`. Core Lean 4, no libraries.

The entry claims that a respondent who follows Burley's rules never grants a
contradiction if the thesis laid down is consistent, whether or not the
thesis is true and however long the opponent continues (`c2`). It adds that
the exercise is for that reason a case in which a false thesis survives
every objection (`c3`).

Reading of the formal terms.

* A sentence is built from numbered atoms with "not", "and", and "or". An
  assignment gives each atom a truth value, and the truth tables give the
  rest.
* `Consistent Γ` says that some assignment makes every sentence in the list
  `Γ` true. `Follows Γ a` says that every assignment that makes every
  sentence in `Γ` true makes `a` true. The file has no rules of derivation,
  so "consistent" here does not mean that no contradiction can be derived.
  For classical propositional logic the two agree by the completeness
  theorem, which is not proved here.
* The respondent's commitments are a list: the thesis, each sentence
  conceded, and the negation of each sentence denied. A doubt adds nothing
  and leaves no record.
* An exercise is given by a sequence of proposals and a sequence of answers,
  one of each for every natural number. `stage thesis prop ans n` is the
  list of commitments after the first `n` answers. The sequences are
  arbitrary, so a theorem that speaks of every sequence of proposals and
  every sequence of answers covers an opponent who chooses each proposal in
  view of the answers so far. A theorem that says that for every sequence
  of proposals there are answers covers such an opponent only because the
  answers it supplies do not depend on later proposals. Part 2 therefore
  also treats directly an opponent who chooses each proposal from the whole
  record of proposals and answers, doubts included.
* `K a` says that the respondent knows `a` to be true. `K` is any property
  of sentences. It does not change during the exercise, and nothing is
  assumed about it unless a theorem says so. It is read sentence by
  sentence: "he knows its negation to be true" means that `K` holds of the
  negation, and a respondent who knows `b` is not thereby taken to know
  "not not b". So when "not b" is proposed and neither it nor `b` follows
  from the commitments, a respondent who knows `b` and nothing else must
  doubt (proved in the record of audit 8, not in the file).
* `Burley K Γ a r` says that `r` is the answer Burley's rules require to
  the proposal `a` when the commitments are `Γ`. The answer is "concede" if
  `a` follows from `Γ` and "deny" if its negation follows. If neither
  follows, it is "concede" if the respondent knows `a` to be true, "deny"
  if he knows its negation to be true, and "doubt" if he knows neither.
  `RespectsRelevance` is the first two clauses alone.
* "Never grants a contradiction" is read: at every stage reached by
  following the rules, the commitments are consistent. A consistent list
  contains no sentence together with its negation
  (`consistent_has_no_contradictory_pair`).

Contents.

1. The result: if the thesis is consistent and the answers before a step
   follow the rules, the commitments at that step are consistent
   (`burley_never_grants_contradiction`). Only the first two clauses of the
   rules are used.
2. The rules allow at most one answer. If the thesis is consistent, a
   respondent whose knowledge contains no sentence together with its
   negation can always follow them, also against an opponent who chooses
   each proposal from the whole record of proposals and answers so far.
3. Burley's moral. If the respondent knows "not P, or Q" and `Q` is
   compatible with the thesis `P`, the opponent obtains `Q` in two steps.
   If moreover `Q` does not follow from `P` and the respondent knows that
   `Q` is false, then asked in the other order the same two sentences are
   both denied. A respondent who knows exactly the truths and defends a
   false thesis is brought to concede any sentence compatible with it. A
   respondent who knows nothing is committed only to what follows from the
   thesis.
4. Any consistent thesis survives, whatever the facts are, and so does a
   thesis that is false and known by the respondent to be false.
5. If relevance is judged against the thesis alone, the commitments can
   become inconsistent, and the rules can require conceding two sentences
   and denying their conjunction, also when neither sentence is relevant
   to the thesis.
6. The induction of part 1 uses two properties of consistency and
   consequence. They are stated for an arbitrary logic, and a three-valued
   logic is shown in which the second fails and a denial that respects the
   first two rules makes consistent commitments inconsistent. In that
   logic the commitments stay consistent under all three rules if the
   respondent takes no sentence of the lowest value for a fact, and with
   another negation on the same three values the second condition holds
   and the first two rules are enough again.

Limits.

1. Consistency and consequence are defined by truth tables, as said above.
2. The rules are the three general rules as the entry reports them from the
   Stanford Encyclopedia of Philosophy. Burley's text was not read, and it
   has rules for special cases that are not treated here.
3. The rules are stated in terms of what does follow, not of what the
   respondent takes to follow. A respondent who misjudges what follows is
   not modeled.
4. Part 1 and the uniqueness of the answer hold for any `K`. The rest of
   part 2 assumes that `K` holds of no sentence together with its negation,
   and that condition cannot simply be deleted (record of audit 8). In part
   3 the knowledge that matters is named in the hypotheses. If `K` holds
   only of truths, the hypotheses of `order_of_questions_matters` can be
   met only when the thesis is false (record of audit 8). The examples
   `rome_and_the_bishop`, `thesis_only_relevance_can_lose_consistency`, and
   `two_conceded_and_their_conjunction_denied` take the respondent to know
   the truth value of every sentence, so that he never doubts.
   `false_thesis_survives` has a respondent who knows one sentence only.
5. Staying consistent does not show that the rules were followed. A
   respondent who doubts every proposal never adds a commitment. The first
   audit of this file (audit 8) proved this and the exact condition under
   which an answer keeps the commitments consistent; both are in the record
   of that audit and not in the file.
6. Part 5 has two examples. Answers judged against the thesis alone do not
   always lead to inconsistency. Only that one feature of the later rules
   called the new response is formalized, and no text of those rules was
   read.
7. The two properties of part 6 do not ensure that the rules can be
   followed, and part 6 has no counterpart of
   `rules_can_always_be_followed`.
8. For `c3` the file shows that the thesis stays among the commitments and
   that they stay consistent, with a respondent who knows the thesis to be
   false. What an objector with evidence from outside could do, and the
   reading of Mill in that claim's premises, are not formal matters.
9. The file proves consistency at each step. Both readers of audit 8 also
   proved that one assignment makes true all the commitments of an endless
   exercise in which the rules are followed. Those proofs are in the record
   of the audit and not in the file.
10. A docstring that says "uses excluded middle" reports what Lean lists
   for that theorem. Lean's report does not tell excluded middle from the
   principle of choice. The full report is printed at the end of the file.

Ladder level: validity certificate (parts 1, 2, 3, and 6, and the first
result of part 4) and counter-model (the second result of part 4, part 5,
and the three-valued logic of part 6).
-/

namespace Scandal.Obligation

/-- Sentences: numbered atoms, negation, conjunction, and disjunction. -/
inductive Sent where
  | atom (n : Nat)
  | not (a : Sent)
  | and (a b : Sent)
  | or (a b : Sent)

/-- The truth value of a sentence under an assignment of truth values to
the atoms, by the truth tables. -/
def eval (v : Nat → Bool) : Sent → Bool
  | .atom n => v n
  | .not a => !(eval v a)
  | .and a b => eval v a && eval v b
  | .or a b => eval v a || eval v b

/-- The assignment `v` makes every sentence in the list true. -/
def Sat (v : Nat → Bool) (Γ : List Sent) : Prop :=
  ∀ a, a ∈ Γ → eval v a = true

/-- Some assignment makes every sentence in the list true. -/
def Consistent (Γ : List Sent) : Prop :=
  ∃ v, Sat v Γ

/-- Every assignment that makes every sentence in `Γ` true makes `a` true.
Every sentence follows from a list that is not consistent. -/
def Follows (Γ : List Sent) (a : Sent) : Prop :=
  ∀ v, Sat v Γ → eval v a = true

/-- The three answers. -/
inductive Answer where
  | concede
  | deny
  | doubt

/-- The commitments after an answer to the proposal `a`. Conceding adds
`a`, denying adds its negation, and doubting adds nothing. -/
def commit (Γ : List Sent) (a : Sent) : Answer → List Sent
  | .concede => a :: Γ
  | .deny => .not a :: Γ
  | .doubt => Γ

/-- The commitments after the first `n` answers of an exercise that begins
with the thesis alone. -/
def stage (thesis : Sent) (prop : Nat → Sent) (ans : Nat → Answer) :
    Nat → List Sent
  | 0 => [thesis]
  | n + 1 => commit (stage thesis prop ans n) (prop n) (ans n)

/-- The first two of Burley's rules: what follows from the commitments is
conceded, and that whose negation follows is denied. If neither follows,
any answer meets the condition. If the commitments are not consistent, no
answer meets it (`no_answer_on_inconsistent_commitments`). -/
def RespectsRelevance (Γ : List Sent) (a : Sent) (r : Answer) : Prop :=
  (Follows Γ a → r = .concede) ∧ (Follows Γ (.not a) → r = .deny)

/-- Burley's three rules, for a respondent who knows the sentences of which
`K` holds. The third rule applies when neither the proposal nor its
negation follows from the commitments. -/
def Burley (K : Sent → Prop) (Γ : List Sent) (a : Sent) (r : Answer) : Prop :=
  (Follows Γ a → r = .concede) ∧
  (Follows Γ (.not a) → r = .deny) ∧
  (¬ Follows Γ a → ¬ Follows Γ (.not a) →
    (K a → r = .concede) ∧ (K (.not a) → r = .deny) ∧
    (¬ K a → ¬ K (.not a) → r = .doubt))

/-! ## Part 1. The result -/

theorem sat_cons (v : Nat → Bool) (a : Sent) (Γ : List Sent) :
    Sat v (a :: Γ) ↔ (eval v a = true ∧ Sat v Γ) :=
  ⟨fun h => ⟨h a (List.mem_cons.mpr (Or.inl rfl)),
      fun b hb => h b (List.mem_cons.mpr (Or.inr hb))⟩,
   fun h b hb => by
     cases List.mem_cons.mp hb with
     | inl e => rw [e]; exact h.1
     | inr m => exact h.2 b m⟩

/-- If `a` does not follow from `Γ`, some assignment makes `Γ` true and `a`
false. Uses excluded middle. -/
theorem valuation_of_not_follows (Γ : List Sent) (a : Sent)
    (h : ¬ Follows Γ a) : ∃ v, Sat v Γ ∧ eval v a = false :=
  Classical.byContradiction (fun hne => h (fun v hv => by
    cases hev : eval v a with
    | true => rfl
    | false => exact absurd ⟨v, hv, hev⟩ hne))

/-- If the negation of `a` does not follow from `Γ`, then `Γ` with `a`
added is consistent. Uses excluded middle. -/
theorem addition_keeps_consistency (Γ : List Sent) (a : Sent)
    (h : ¬ Follows Γ (.not a)) : Consistent (a :: Γ) := by
  cases valuation_of_not_follows Γ (.not a) h with
  | intro v hv =>
    refine ⟨v, (sat_cons v a Γ).mpr ⟨?_, hv.1⟩⟩
    have h2 : (!(eval v a)) = false := hv.2
    cases hev : eval v a with
    | true => rfl
    | false => rw [hev] at h2; exact absurd h2 (by decide)

/-- If `a` does not follow from `Γ`, then `Γ` with the negation of `a`
added is consistent. Uses excluded middle. -/
theorem denial_keeps_consistency (Γ : List Sent) (a : Sent)
    (h : ¬ Follows Γ a) : Consistent (.not a :: Γ) := by
  cases valuation_of_not_follows Γ a h with
  | intro v hv =>
    refine ⟨v, (sat_cons v (.not a) Γ).mpr ⟨?_, hv.1⟩⟩
    show (!(eval v a)) = true
    rw [hv.2]; rfl

/-- One step. If the commitments are consistent and the answer respects
the first two rules, the commitments after the answer are consistent. Where
neither the proposal nor its negation follows, this holds of any answer.
Uses excluded middle. -/
theorem step_keeps_consistency (Γ : List Sent) (a : Sent) (r : Answer)
    (hc : Consistent Γ) (hr : RespectsRelevance Γ a r) :
    Consistent (commit Γ a r) := by
  cases r with
  | concede =>
    exact addition_keeps_consistency Γ a (fun hf => by
      have e : Answer.concede = Answer.deny := hr.2 hf
      cases e)
  | deny =>
    exact denial_keeps_consistency Γ a (fun hf => by
      have e : Answer.deny = Answer.concede := hr.1 hf
      cases e)
  | doubt => exact hc

/-- If the thesis is consistent and every answer before step `n` respects
the first two rules, the commitments at step `n` are consistent. Nothing is
assumed about the answers from step `n` on, about the third rule, or about
which sentences are true. Uses excluded middle. -/
theorem relevance_never_grants_contradiction (thesis : Sent)
    (prop : Nat → Sent) (ans : Nat → Answer) (h0 : Consistent [thesis]) :
    ∀ n, (∀ m, m < n →
        RespectsRelevance (stage thesis prop ans m) (prop m) (ans m)) →
      Consistent (stage thesis prop ans n)
  | 0, _ => h0
  | n + 1, h =>
    step_keeps_consistency _ _ _
      (relevance_never_grants_contradiction thesis prop ans h0 n
        (fun m hm => h m (Nat.lt_succ_of_lt hm)))
      (h n (Nat.lt_succ_self n))

theorem burley_respects_relevance (K : Sent → Prop) (Γ : List Sent)
    (a : Sent) (r : Answer) (h : Burley K Γ a r) : RespectsRelevance Γ a r :=
  ⟨h.1, h.2.1⟩

/-- `disputation-c2`. If the thesis is consistent and every answer before
step `n` is the one Burley's rules require, the commitments at step `n` are
consistent. This holds for every `n`, every sequence of proposals, and
every `K`, and no hypothesis says whether the thesis is true. The
statement covers the steps at which the rules have been followed so far. It
does not say that they can be followed, which is
`rules_can_always_be_followed`. Uses excluded middle. -/
theorem burley_never_grants_contradiction (K : Sent → Prop) (thesis : Sent)
    (prop : Nat → Sent) (ans : Nat → Answer) (h0 : Consistent [thesis])
    (n : Nat)
    (hr : ∀ m, m < n → Burley K (stage thesis prop ans m) (prop m) (ans m)) :
    Consistent (stage thesis prop ans n) :=
  relevance_never_grants_contradiction thesis prop ans h0 n
    (fun m hm => burley_respects_relevance K _ _ _ (hr m hm))

/-- A consistent list does not contain a sentence together with its
negation. The converse is false. -/
theorem consistent_has_no_contradictory_pair (Γ : List Sent)
    (h : Consistent Γ) (a : Sent) : ¬ (a ∈ Γ ∧ Sent.not a ∈ Γ) := by
  intro hp
  cases h with
  | intro v hv =>
    have h1 : eval v a = true := hv a hp.1
    have h2 : (!(eval v a)) = true := hv (.not a) hp.2
    rw [h1] at h2
    exact absurd h2 (by decide)

/-- The thesis is among the commitments at every step, whatever is proposed
and whatever is answered, because nothing is ever removed. -/
theorem thesis_stays (thesis : Sent) (prop : Nat → Sent)
    (ans : Nat → Answer) : ∀ n, thesis ∈ stage thesis prop ans n
  | 0 => List.mem_cons.mpr (Or.inl rfl)
  | n + 1 => by
    have ih := thesis_stays thesis prop ans n
    show thesis ∈ commit (stage thesis prop ans n) (prop n) (ans n)
    cases ans n with
    | concede => exact List.mem_cons.mpr (Or.inr ih)
    | deny => exact List.mem_cons.mpr (Or.inr ih)
    | doubt => exact ih

/-- If the commitments are not consistent, no answer respects the first two
rules, since every sentence and its negation then follow. The statement is
the auditor's (audit 8). -/
theorem no_answer_on_inconsistent_commitments (Γ : List Sent) (a : Sent)
    (h : ¬ Consistent Γ) : ¬ ∃ r, RespectsRelevance Γ a r := by
  intro ⟨r, hr⟩
  have f : ∀ b, Follows Γ b := fun b v hv => absurd ⟨v, hv⟩ h
  have e : Answer.concede = Answer.deny := (hr.1 (f _)).symm.trans (hr.2 (f _))
  cases e

/-- If the first two rules are respected at every step of an endless
exercise, every stage is consistent, with no assumption about the thesis.
An exercise that begins from an inconsistent thesis has no such answers. So
a statement of `c2` that assumed the rules followed at every step would
already contain its conclusion, and the results above assume them only for
the steps before the one in question. The statement is the auditor's
(audit 8). Uses excluded middle. -/
theorem endless_rule_following_implies_consistency (thesis : Sent)
    (prop : Nat → Sent) (ans : Nat → Answer)
    (hr : ∀ n, RespectsRelevance (stage thesis prop ans n) (prop n) (ans n)) :
    ∀ n, Consistent (stage thesis prop ans n) := fun n =>
  Classical.byContradiction (fun h =>
    no_answer_on_inconsistent_commitments _ (prop n) h ⟨ans n, hr n⟩)

/-! ## Part 2. The rules fix the answer and can always be followed -/

theorem not_both_follow (Γ : List Sent) (a : Sent) (hc : Consistent Γ) :
    ¬ (Follows Γ a ∧ Follows Γ (.not a)) := by
  intro h
  cases hc with
  | intro v hv =>
    have h1 : eval v a = true := h.1 v hv
    have h2 : (!(eval v a)) = true := h.2 v hv
    rw [h1] at h2
    exact absurd h2 (by decide)

/-- Burley's rules allow at most one answer, for any `K` and any
commitments. The statement is the auditor's (audit 8). Uses excluded
middle. -/
theorem burley_answer_is_unique (K : Sent → Prop) (Γ : List Sent) (a : Sent)
    (r r' : Answer) (h : Burley K Γ a r) (h' : Burley K Γ a r') : r = r' := by
  by_cases h1 : Follows Γ a
  · rw [h.1 h1, h'.1 h1]
  · by_cases h2 : Follows Γ (.not a)
    · rw [h.2.1 h2, h'.2.1 h2]
    · have k := h.2.2 h1 h2
      have k' := h'.2.2 h1 h2
      by_cases h3 : K a
      · rw [k.1 h3, k'.1 h3]
      · by_cases h4 : K (.not a)
        · rw [k.2.1 h4, k'.2.1 h4]
        · rw [k.2.2 h3 h4, k'.2.2 h3 h4]

open Classical in
/-- The answer found by asking in order: does the proposal follow, does its
negation follow, is it known to be true, is its negation known to be true.
It depends on the commitments, the proposal, and `K` only. -/
noncomputable def burleyAnswer (K : Sent → Prop) (Γ : List Sent) (a : Sent) :
    Answer :=
  if Follows Γ a then .concede
  else if Follows Γ (.not a) then .deny
  else if K a then .concede
  else if K (.not a) then .deny
  else .doubt

/-- If the commitments are consistent and the respondent does not know both
`a` and its negation, `burleyAnswer` is the answer the rules require. Uses
excluded middle and the axiom of choice. -/
theorem burleyAnswer_follows_rules (K : Sent → Prop) (Γ : List Sent)
    (a : Sent) (hc : Consistent Γ) (hK : ¬ (K a ∧ K (.not a))) :
    Burley K Γ a (burleyAnswer K Γ a) := by
  have hnb := not_both_follow Γ a hc
  unfold burleyAnswer
  by_cases h1 : Follows Γ a
  · rw [ite_eq_left h1]
    exact ⟨fun _ => rfl, fun h2 => absurd ⟨h1, h2⟩ hnb,
      fun hn _ => absurd h1 hn⟩
  · rw [ite_eq_right h1]
    by_cases h2 : Follows Γ (.not a)
    · rw [ite_eq_left h2]
      exact ⟨fun h => absurd h h1, fun _ => rfl, fun _ hn => absurd h2 hn⟩
    · rw [ite_eq_right h2]
      by_cases h3 : K a
      · rw [ite_eq_left h3]
        exact ⟨fun h => absurd h h1, fun h => absurd h h2,
          fun _ _ => ⟨fun _ => rfl, fun h4 => absurd ⟨h3, h4⟩ hK,
            fun hn _ => absurd h3 hn⟩⟩
      · rw [ite_eq_right h3]
        by_cases h4 : K (.not a)
        · rw [ite_eq_left h4]
          exact ⟨fun h => absurd h h1, fun h => absurd h h2,
            fun _ _ => ⟨fun h => absurd h h3, fun _ => rfl,
              fun _ hn => absurd h4 hn⟩⟩
        · rw [ite_eq_right h4]
          exact ⟨fun h => absurd h h1, fun h => absurd h h2,
            fun _ _ => ⟨fun h => absurd h h3, fun h => absurd h h4,
              fun _ _ => rfl⟩⟩

/-- The commitments after `n` steps when every answer is `burleyAnswer`. -/
noncomputable def burleyStage (K : Sent → Prop) (thesis : Sent)
    (prop : Nat → Sent) : Nat → List Sent
  | 0 => [thesis]
  | n + 1 =>
    commit (burleyStage K thesis prop n) (prop n)
      (burleyAnswer K (burleyStage K thesis prop n) (prop n))

/-- The answer that `burleyAnswer` gives at step `n` of that exercise. -/
noncomputable def burleyRun (K : Sent → Prop) (thesis : Sent)
    (prop : Nat → Sent) (n : Nat) : Answer :=
  burleyAnswer K (burleyStage K thesis prop n) (prop n)

theorem burleyStage_is_stage (K : Sent → Prop) (thesis : Sent)
    (prop : Nat → Sent) :
    ∀ n, stage thesis prop (burleyRun K thesis prop) n =
      burleyStage K thesis prop n
  | 0 => rfl
  | n + 1 => by
    show commit (stage thesis prop (burleyRun K thesis prop) n) (prop n)
        (burleyRun K thesis prop n) =
      commit (burleyStage K thesis prop n) (prop n)
        (burleyAnswer K (burleyStage K thesis prop n) (prop n))
    rw [burleyStage_is_stage K thesis prop n]
    rfl

theorem burleyStage_consistent (K : Sent → Prop)
    (hK : ∀ a, ¬ (K a ∧ K (.not a))) (thesis : Sent)
    (h0 : Consistent [thesis]) (prop : Nat → Sent) :
    ∀ n, Consistent (burleyStage K thesis prop n)
  | 0 => h0
  | n + 1 =>
    step_keeps_consistency _ _ _
      (burleyStage_consistent K hK thesis h0 prop n)
      (burley_respects_relevance K _ _ _
        (burleyAnswer_follows_rules K _ _
          (burleyStage_consistent K hK thesis h0 prop n) (hK _)))

/-- The rules can always be followed. If the respondent knows no sentence
together with its negation and the thesis is consistent, then for every
sequence of proposals there is a sequence of answers that the rules require
at every step. The answers are those of `burleyAnswer`, so each depends
only on the commitments so far and the sentence proposed. The condition on
`K` excludes contradictory pairs and nothing else. Uses excluded middle and
the axiom of choice. -/
theorem rules_can_always_be_followed (K : Sent → Prop)
    (hK : ∀ a, ¬ (K a ∧ K (.not a))) (thesis : Sent)
    (h0 : Consistent [thesis]) (prop : Nat → Sent) :
    ∃ ans : Nat → Answer,
      ∀ n, Burley K (stage thesis prop ans n) (prop n) (ans n) := by
  refine ⟨burleyRun K thesis prop, fun n => ?_⟩
  rw [burleyStage_is_stage K thesis prop n]
  exact burleyAnswer_follows_rules K _ _
    (burleyStage_consistent K hK thesis h0 prop n) (hK _)

/-- The exercise against an opponent who chooses each proposal by the rule
`opp` from the whole record so far, which lists every sentence proposed
with the answer it received, doubts included, the latest first. The
respondent answers by `burleyAnswer`. The value after `n` steps is the
record together with the commitments. The definition is the auditor's
(audit 8, second stage). -/
noncomputable def play (K : Sent → Prop)
    (opp : List (Sent × Answer) → Sent) (thesis : Sent) :
    Nat → List (Sent × Answer) × List Sent
  | 0 => ([], [thesis])
  | n + 1 =>
    let s := play K opp thesis n
    let r := burleyAnswer K s.2 (opp s.1)
    ((opp s.1, r) :: s.1, commit s.2 (opp s.1) r)

/-- If the thesis is consistent and the respondent knows no sentence
together with its negation, then against an opponent who chooses each
proposal in view of every earlier proposal and answer, the respondent who
answers by `burleyAnswer` follows the rules at every step, and his
commitments are consistent at every step. The opponent's rule is arbitrary.
The statement is the auditor's (audit 8, second stage). It replaces one in
which the opponent saw the commitments only and so was not told of doubts.
Uses excluded middle and the axiom of choice. -/
theorem rules_can_be_followed_against_any_opponent (K : Sent → Prop)
    (hK : ∀ a, ¬ (K a ∧ K (.not a))) (thesis : Sent)
    (h0 : Consistent [thesis]) (opp : List (Sent × Answer) → Sent) :
    ∀ n, Consistent (play K opp thesis n).2 ∧
      Burley K (play K opp thesis n).2 (opp (play K opp thesis n).1)
        (burleyAnswer K (play K opp thesis n).2
          (opp (play K opp thesis n).1))
  | 0 => ⟨h0, burleyAnswer_follows_rules K _ _ h0 (hK _)⟩
  | n + 1 => by
    have ih := rules_can_be_followed_against_any_opponent K hK thesis h0 opp n
    have hc : Consistent (play K opp thesis (n + 1)).2 :=
      step_keeps_consistency _ _ _ ih.1
        (burley_respects_relevance K _ _ _ ih.2)
    exact ⟨hc, burleyAnswer_follows_rules K _ _ hc (hK _)⟩

/-! ## Part 3. Burley's moral, and the order of the questions

The thesis is `P`, and the opponent wants `Q`. -/

/-- If the negation of `Q` does not follow from the thesis `P`, and the
respondent knows "not P, or Q", the rules require him to concede "not P, or
Q" when it is proposed first. A respondent who knows that the thesis is
false is in a position to know this disjunction, but the hypothesis is the
knowledge of the disjunction itself. Uses excluded middle. -/
theorem known_disjunction_is_conceded (K : Sent → Prop) (P Q : Sent)
    (hcompat : ¬ Follows [P] (.not Q)) (hK : K (.or (.not P) Q)) :
    ∀ r, Burley K [P] (.or (.not P) Q) r → r = .concede := by
  intro r hr
  by_cases h1 : Follows [P] (.or (.not P) Q)
  · exact hr.1 h1
  · have h2 : ¬ Follows [P] (.not (.or (.not P) Q)) := fun h =>
      hcompat (fun v hv => by
        have hP : eval v P = true := hv P (List.mem_cons.mpr (Or.inl rfl))
        have h3 : (!(!(eval v P) || eval v Q)) = true := h v hv
        rw [hP] at h3
        exact h3)
    exact (hr.2.2 h1 h2).1 hK

/-- Once "not P, or Q" has been conceded, `Q` follows from the commitments
and the rules require the respondent to concede it, whatever he knows and
whether or not `Q` is true. -/
theorem sentence_is_then_conceded (K : Sent → Prop) (P Q : Sent) :
    ∀ r, Burley K [.or (.not P) Q, P] Q r → r = .concede := by
  intro r hr
  refine hr.1 (fun v hv => ?_)
  have hP : eval v P = true :=
    hv P (List.mem_cons.mpr (Or.inr (List.mem_cons.mpr (Or.inl rfl))))
  have h3 : (!(eval v P) || eval v Q) = true :=
    hv (.or (.not P) Q) (List.mem_cons.mpr (Or.inl rfl))
  rw [hP] at h3
  exact h3

/-- If `Q` does not follow from the thesis `P`, and the respondent knows
that `Q` is false, the rules require him to deny `Q` when it is proposed
first. Uses excluded middle. -/
theorem sentence_asked_first_is_denied (K : Sent → Prop) (P Q : Sent)
    (hnf : ¬ Follows [P] Q) (hK : K (.not Q)) :
    ∀ r, Burley K [P] Q r → r = .deny := by
  intro r hr
  by_cases h2 : Follows [P] (.not Q)
  · exact hr.2.1 h2
  · exact (hr.2.2 hnf h2).2.1 hK

/-- Once `Q` has been denied, the negation of "not P, or Q" follows from
the commitments, and the rules require the respondent to deny that
sentence, whatever he knows. -/
theorem disjunction_is_then_denied (K : Sent → Prop) (P Q : Sent) :
    ∀ r, Burley K [.not Q, P] (.or (.not P) Q) r → r = .deny := by
  intro r hr
  refine hr.2.1 (fun v hv => ?_)
  have hP : eval v P = true :=
    hv P (List.mem_cons.mpr (Or.inr (List.mem_cons.mpr (Or.inl rfl))))
  have hQ : (!(eval v Q)) = true :=
    hv (.not Q) (List.mem_cons.mpr (Or.inl rfl))
  show (!(!(eval v P) || eval v Q)) = true
  rw [hP]
  exact hQ

/-- The order of the questions decides the answers. Let `Q` and its
negation both fail to follow from the thesis `P`, and let the respondent
know "not P, or Q" and know that `Q` is false. Take two exercises with the
thesis `P`. In the first the opponent proposes "not P, or Q" and then `Q`.
In the second he proposes the same two sentences in the other order. If
the first two answers of each are the ones the rules require, the first
exercise ends with both sentences conceded and the second with both
denied. So the respondent concedes `Q`, which he knows to be false, in one
order and denies it in the other. The form of the statement, with whole
exercises, follows the auditor's (audit 8). Uses excluded middle. -/
theorem order_of_questions_matters (K : Sent → Prop) (P Q : Sent)
    (hcompat : ¬ Follows [P] (.not Q)) (hnf : ¬ Follows [P] Q)
    (hK1 : K (.or (.not P) Q)) (hK2 : K (.not Q))
    (prop prop' : Nat → Sent) (ans ans' : Nat → Answer)
    (hp0 : prop 0 = .or (.not P) Q) (hp1 : prop 1 = Q)
    (hq0 : prop' 0 = Q) (hq1 : prop' 1 = .or (.not P) Q)
    (h0 : Burley K (stage P prop ans 0) (prop 0) (ans 0))
    (h1 : Burley K (stage P prop ans 1) (prop 1) (ans 1))
    (h0' : Burley K (stage P prop' ans' 0) (prop' 0) (ans' 0))
    (h1' : Burley K (stage P prop' ans' 1) (prop' 1) (ans' 1)) :
    stage P prop ans 2 = [Q, .or (.not P) Q, P] ∧
    stage P prop' ans' 2 = [.not (.or (.not P) Q), .not Q, P] := by
  have a0 : ans 0 = .concede := by
    rw [hp0] at h0
    exact known_disjunction_is_conceded K P Q hcompat hK1 _ h0
  have s1 : stage P prop ans 1 = [.or (.not P) Q, P] := by
    show commit [P] (prop 0) (ans 0) = _
    rw [a0, hp0]; rfl
  have a1 : ans 1 = .concede := by
    rw [s1, hp1] at h1
    exact sentence_is_then_conceded K P Q _ h1
  have b0 : ans' 0 = .deny := by
    rw [hq0] at h0'
    exact sentence_asked_first_is_denied K P Q hnf hK2 _ h0'
  have t1 : stage P prop' ans' 1 = [.not Q, P] := by
    show commit [P] (prop' 0) (ans' 0) = _
    rw [b0, hq0]; rfl
  have b1 : ans' 1 = .deny := by
    rw [t1, hq1] at h1'
    exact disjunction_is_then_denied K P Q _ h1'
  constructor
  · show commit (stage P prop ans 1) (prop 1) (ans 1) = _
    rw [s1, a1, hp1]; rfl
  · show commit (stage P prop' ans' 1) (prop' 1) (ans' 1) = _
    rw [t1, b1, hq1]; rfl

/-- The entry's example. There are an assignment of the facts and two
sentences, "you are in Rome" and "you are a bishop", both false, that meet
the hypotheses of `order_of_questions_matters` when the respondent knows
exactly the sentences that are true. Such a respondent knows the truth
value of every sentence and never doubts. -/
theorem rome_and_the_bishop :
    ∃ (fact : Nat → Bool) (rome bishop : Sent),
      eval fact rome = false ∧ eval fact bishop = false ∧
      ¬ Follows [rome] (.not bishop) ∧ ¬ Follows [rome] bishop ∧
      eval fact (.or (.not rome) bishop) = true ∧
      eval fact (.not bishop) = true := by
  have hcompat : ¬ Follows [Sent.atom 0] (.not (.atom 1)) := fun h => by
    have h1 : (!true) = true := h (fun _ => true) (fun a ha => by
      cases List.mem_cons.mp ha with
      | inl e => rw [e]; rfl
      | inr m => cases m)
    exact absurd h1 (by decide)
  have hnf : ¬ Follows [Sent.atom 0] (.atom 1) := fun h => by
    have h1 : Nat.beq 1 0 = true := h (fun n => Nat.beq n 0) (fun a ha => by
      cases List.mem_cons.mp ha with
      | inl e => rw [e]; rfl
      | inr m => cases m)
    exact absurd h1 (by decide)
  exact ⟨fun _ => false, .atom 0, .atom 1, rfl, rfl, hcompat, hnf, rfl, rfl⟩

/-- Burley's moral for a respondent who knows exactly the truths. Let the
thesis `P` be false, and let `Q` be any sentence whose negation does not
follow from `P`. If the opponent proposes "not P, or Q" and then `Q`, and
the first two answers are the ones the rules require, then `Q` is among the
commitments after the second answer. Nothing is assumed about whether `Q`
is true. The statement is the auditor's (audit 8, second stage). Uses
excluded middle. -/
theorem false_thesis_yields_any_compatible_sentence (fact : Nat → Bool)
    (P Q : Sent) (hP : eval fact P = false)
    (hc : ¬ Follows [P] (.not Q)) (prop : Nat → Sent) (ans : Nat → Answer)
    (p0 : prop 0 = .or (.not P) Q) (p1 : prop 1 = Q)
    (h : ∀ m, m < 2 →
      Burley (fun a => eval fact a = true) (stage P prop ans m) (prop m)
        (ans m)) :
    Q ∈ stage P prop ans 2 := by
  have h0 := h 0 (by decide)
  have h1 := h 1 (by decide)
  rw [p0] at h0
  have hk : eval fact (.or (.not P) Q) = true := by
    show (!(eval fact P) || eval fact Q) = true
    rw [hP]; rfl
  have a0 := known_disjunction_is_conceded _ P Q hc hk _ h0
  have st : stage P prop ans 1 = [.or (.not P) Q, P] := by
    show commit [P] (prop 0) (ans 0) = _
    rw [a0, p0]; rfl
  rw [st, p1] at h1
  have a1 := sentence_is_then_conceded _ P Q _ h1
  show Q ∈ commit (stage P prop ans 1) (prop 1) (ans 1)
  rw [a1, p1]
  exact List.mem_cons.mpr (Or.inl rfl)

/-- The moral depends on what the respondent knows. If he knows nothing,
then at any step before which the rules were followed, every one of his
commitments follows from the thesis alone. So no sentence is obtained from
him that the thesis does not already imply. The statement is the auditor's
(audit 8, second stage). Uses excluded middle. -/
theorem one_who_knows_nothing_grants_only_consequences (thesis : Sent)
    (prop : Nat → Sent) (ans : Nat → Answer) :
    ∀ n : Nat,
      (∀ m, m < n →
        Burley (fun _ => False) (stage thesis prop ans m) (prop m) (ans m)) →
      ∀ a, a ∈ stage thesis prop ans n → Follows [thesis] a := by
  intro n
  induction n with
  | zero => exact fun _ a ha v hv => hv a ha
  | succ n ih =>
    intro h a ha
    have ih := ih fun m hm => h m (Nat.lt_succ_of_lt hm)
    have b := h n (Nat.lt_succ_self n)
    have tr : ∀ x, Follows (stage thesis prop ans n) x → Follows [thesis] x :=
      fun x f v hv => f v fun y hy => ih y hy v hv
    change a ∈ commit (stage thesis prop ans n) (prop n) (ans n) at ha
    by_cases f1 : Follows (stage thesis prop ans n) (prop n)
    · rw [b.1 f1] at ha
      cases List.mem_cons.mp ha with
      | inl e => rw [e]; exact tr _ f1
      | inr e => exact ih a e
    · by_cases f2 : Follows (stage thesis prop ans n) (.not (prop n))
      · rw [b.2.1 f2] at ha
        cases List.mem_cons.mp ha with
        | inl e => rw [e]; exact tr _ f2
        | inr e => exact ih a e
      · rw [(b.2.2 f1 f2).2.2 id id] at ha
        exact ih a ha

/-! ## Part 4. A false thesis survives -/

/-- Any consistent thesis survives. Let the respondent know only truths,
whatever the facts are and however much or little he knows. If the thesis
is consistent, then for every sequence of proposals the rules can be
followed at every step, and at any step before which they were followed
the commitments are consistent and contain the thesis. No hypothesis says
whether the thesis is true. That the thesis is among the commitments holds
of every exercise (`thesis_stays`). Uses excluded middle and the axiom of
choice. -/
theorem consistent_thesis_survives (fact : Nat → Bool) (K : Sent → Prop)
    (hK : ∀ a, K a → eval fact a = true) (thesis : Sent)
    (h0 : Consistent [thesis]) :
    (∀ prop : Nat → Sent, ∃ ans : Nat → Answer,
      ∀ n, Burley K (stage thesis prop ans n) (prop n) (ans n)) ∧
    (∀ (prop : Nat → Sent) (ans : Nat → Answer) (n : Nat),
      (∀ m, m < n → Burley K (stage thesis prop ans m) (prop m) (ans m)) →
      Consistent (stage thesis prop ans n) ∧
        thesis ∈ stage thesis prop ans n) :=
  ⟨fun prop => rules_can_always_be_followed K
      (fun a h => by
        have h1 : eval fact a = true := hK a h.1
        have h2 : (!(eval fact a)) = true := hK (.not a) h.2
        rw [h1] at h2
        exact absurd h2 (by decide))
      thesis h0 prop,
   fun prop ans n hr =>
     ⟨burley_never_grants_contradiction K thesis prop ans h0 n hr,
       thesis_stays thesis prop ans n⟩⟩

/-- `disputation-c3`, the formal part. There are facts, a respondent, and a
thesis such that the thesis is false, the respondent knows only truths and
knows that the thesis is false, there is a sentence of which he knows
neither it nor its negation, and the thesis survives in the sense of
`consistent_thesis_survives`. The respondent of this model knows one
sentence, the negation of the thesis. Uses excluded middle and the axiom of
choice. -/
theorem false_thesis_survives :
    ∃ (fact : Nat → Bool) (K : Sent → Prop) (thesis : Sent),
      eval fact thesis = false ∧
      (∀ a, K a → eval fact a = true) ∧ K (.not thesis) ∧
      (∃ a, ¬ K a ∧ ¬ K (.not a)) ∧
      (∀ prop : Nat → Sent, ∃ ans : Nat → Answer,
        ∀ n, Burley K (stage thesis prop ans n) (prop n) (ans n)) ∧
      (∀ (prop : Nat → Sent) (ans : Nat → Answer) (n : Nat),
        (∀ m, m < n → Burley K (stage thesis prop ans m) (prop m) (ans m)) →
        Consistent (stage thesis prop ans n) ∧
          thesis ∈ stage thesis prop ans n) := by
  have h0 : Consistent [Sent.atom 0] :=
    ⟨fun _ => true, fun a ha => by
      cases List.mem_cons.mp ha with
      | inl e => rw [e]; rfl
      | inr m => cases m⟩
  have hK : ∀ a, a = Sent.not (.atom 0) → eval (fun _ => false) a = true :=
    fun a e => by rw [e]; rfl
  have hs := consistent_thesis_survives (fun _ => false)
    (fun a => a = Sent.not (.atom 0)) hK (.atom 0) h0
  exact ⟨fun _ => false, fun a => a = Sent.not (.atom 0), .atom 0, rfl, hK,
    rfl, ⟨.atom 1, (fun e => by cases e), (fun e => by cases e)⟩, hs.1, hs.2⟩

/-! ## Part 5. Relevance judged against the thesis alone -/

/-- The proposals of the example: "not atom 0, or atom 1", then atom 1,
then atom 0 from then on. -/
def thesisOnlyProposals : Nat → Sent
  | 0 => .or (.not (.atom 0)) (.atom 1)
  | 1 => .atom 1
  | _ => .atom 0

/-- The answers of the example: concede, deny, then concede from then
on. -/
def thesisOnlyAnswers : Nat → Answer
  | 0 => .concede
  | 1 => .deny
  | _ => .concede

/-- If each answer is the one the three rules require when relevance is
judged against the thesis alone, and not against the earlier answers, the
commitments can become inconsistent. In this example the thesis is atom 0,
both atoms are false, and the respondent knows exactly the truths. He
concedes "not atom 0, or atom 1" because it is true, denies atom 1 because
it is false, and his commitments after those two answers have no assignment
that makes them all true. It is one example and does not show that such
answers always end in inconsistency. Later medieval rules that judged
relevance in this way are not otherwise treated. -/
theorem thesis_only_relevance_can_lose_consistency :
    ∃ (fact : Nat → Bool) (thesis : Sent) (prop : Nat → Sent)
      (ans : Nat → Answer),
      Consistent [thesis] ∧
      (∀ n, Burley (fun a => eval fact a = true) [thesis] (prop n) (ans n)) ∧
      ¬ Consistent (stage thesis prop ans 2) := by
  have hall : Sat (fun _ => true) [Sent.atom 0] := fun a ha => by
    cases List.mem_cons.mp ha with
    | inl e => rw [e]; rfl
    | inr m => cases m
  have hzero : Sat (fun n => Nat.beq n 0) [Sent.atom 0] := fun a ha => by
    cases List.mem_cons.mp ha with
    | inl e => rw [e]; rfl
    | inr m => cases m
  have hn0 : ¬ Follows [Sent.atom 0] (.not (.atom 0)) := fun h =>
    absurd (h (fun _ => true) hall : (!true) = true) (by decide)
  have hn1 : ¬ Follows [Sent.atom 0] (.atom 1) := fun h =>
    absurd (h (fun n => Nat.beq n 0) hzero : Nat.beq 1 0 = true) (by decide)
  have hd : ¬ Follows [Sent.atom 0] (.not (.or (.not (.atom 0)) (.atom 1))) :=
    fun h => absurd (h (fun _ => true) hall : (!(!true || true)) = true)
      (by decide)
  refine ⟨fun _ => false, .atom 0, thesisOnlyProposals, thesisOnlyAnswers,
    ⟨fun _ => true, hall⟩, fun n => ?_, ?_⟩
  · match n with
    | 0 =>
      exact ⟨fun _ => rfl, fun h => absurd h hd,
        fun _ _ => ⟨fun _ => rfl, fun h => absurd h (by decide),
          fun h _ => absurd rfl h⟩⟩
    | 1 =>
      exact ⟨fun h => absurd h hn1, fun _ => rfl,
        fun _ _ => ⟨fun h => absurd h (by decide), fun _ => rfl,
          fun _ h => absurd rfl h⟩⟩
    | _ + 2 =>
      exact ⟨fun _ => rfl, fun h => absurd h hn0,
        fun h _ => absurd (fun v hv => hv (.atom 0)
          (List.mem_cons.mpr (Or.inl rfl))) h⟩
  · intro ⟨v, hv⟩
    have h0 : v 0 = true :=
      hv (.atom 0) (List.mem_cons.mpr (Or.inr (List.mem_cons.mpr
        (Or.inr (List.mem_cons.mpr (Or.inl rfl))))))
    have h1 : (!(v 0) || v 1) = true :=
      hv (.or (.not (.atom 0)) (.atom 1))
        (List.mem_cons.mpr (Or.inr (List.mem_cons.mpr (Or.inl rfl))))
    have h2 : (!(v 1)) = true :=
      hv (.not (.atom 1)) (List.mem_cons.mpr (Or.inl rfl))
    rw [h0] at h1
    have h1' : v 1 = true := h1
    rw [h1'] at h2
    exact absurd h2 (by decide)

/-- With relevance judged against the thesis alone, the rules can require
the respondent to concede two sentences and to deny their conjunction. The
thesis is atom 0, both atoms are false, and the respondent knows exactly
the truths. Judged against the thesis, atom 0 must be conceded, "not atom
0, or atom 1" must be conceded, and the conjunction of the two must be
denied. The entry reports this as the price that the new response
accepted. The statement is the auditor's (audit 8, second stage). -/
theorem two_conceded_and_their_conjunction_denied :
    ∃ (fact : Nat → Bool) (thesis a b : Sent), Consistent [thesis] ∧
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
  refine ⟨fun _ => false, .atom 0, .atom 0,
    .or (.not (.atom 0)) (.atom 1), ⟨fun _ => true, s1 _ rfl⟩, ?_, ?_, ?_⟩
  · exact fun r h =>
      h.1 fun v hv => hv _ (List.mem_cons.mpr (Or.inl rfl))
  · exact fun r h =>
      (h.2.2
        (fun f => absurd (f (fun n => Nat.beq n 0) (s1 _ rfl)) (by decide))
        (fun f => absurd (f (fun _ => true) (s1 _ rfl)) (by decide))).1 rfl
  · exact fun r h =>
      (h.2.2
        (fun f => absurd (f (fun n => Nat.beq n 0) (s1 _ rfl)) (by decide))
        (fun f => absurd (f (fun _ => true) (s1 _ rfl)) (by decide))).2.1 rfl

/-- The same with two sentences that are both irrelevant to the thesis. In
the example above one of the two conceded sentences is the thesis itself,
as the outside reader of audit 9 remarked. Here the thesis is atom 0, both
atoms are false, and the respondent knows exactly the truths. Neither "not
atom 0, or atom 1" nor "not atom 0, or not atom 1" follows from the thesis,
and neither has a negation that follows from it. Both are true, so both
must be conceded. Their conjunction must be denied, because its negation
follows from the thesis. The statement is ours and no audit has read
it. -/
theorem two_irrelevant_conceded_and_their_conjunction_denied :
    ∃ (fact : Nat → Bool) (thesis a b : Sent), Consistent [thesis] ∧
      ¬ Follows [thesis] a ∧ ¬ Follows [thesis] (.not a) ∧
      ¬ Follows [thesis] b ∧ ¬ Follows [thesis] (.not b) ∧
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
  have na : ¬ Follows [Sent.atom 0] (.or (.not (.atom 0)) (.atom 1)) :=
    fun f => absurd (f (fun n => Nat.beq n 0) (s1 _ rfl)) (by decide)
  have nna : ¬ Follows [Sent.atom 0]
      (.not (.or (.not (.atom 0)) (.atom 1))) :=
    fun f => absurd (f (fun _ => true) (s1 _ rfl)) (by decide)
  have nb : ¬ Follows [Sent.atom 0]
      (.or (.not (.atom 0)) (.not (.atom 1))) :=
    fun f => absurd (f (fun _ => true) (s1 _ rfl)) (by decide)
  have nnb : ¬ Follows [Sent.atom 0]
      (.not (.or (.not (.atom 0)) (.not (.atom 1)))) :=
    fun f => absurd (f (fun n => Nat.beq n 0) (s1 _ rfl)) (by decide)
  refine ⟨fun _ => false, .atom 0, .or (.not (.atom 0)) (.atom 1),
    .or (.not (.atom 0)) (.not (.atom 1)), ⟨fun _ => true, s1 _ rfl⟩,
    na, nna, nb, nnb, ?_, ?_, ?_⟩
  · exact fun r h => (h.2.2 na nna).1 rfl
  · exact fun r h => (h.2.2 nb nnb).1 rfl
  · exact fun r h => h.2.1 fun v hv => by
      have h0 : v 0 = true := hv (.atom 0) (List.mem_cons.mpr (Or.inl rfl))
      show (!((!(v 0) || v 1) && (!(v 0) || !(v 1)))) = true
      rw [h0]
      cases v 1 <;> rfl

/-! ## Part 6. What the induction uses

The third premise of `disputation-c2` is that a consistent set from which
neither a sentence nor its contradictory follows stays consistent when
either is added. This part states the result for any sentences, any
operation taken as negation, and any notions of consistency and consequence
that have that property and one more. -/

/-- The commitments after an answer, for any type of sentences and any
operation `neg` on it. Nothing is assumed about `neg`. -/
def commitIn {S : Type} (neg : S → S) (Γ : List S) (a : S) :
    Answer → List S
  | .concede => a :: Γ
  | .deny => neg a :: Γ
  | .doubt => Γ

/-- The commitments after the first `n` answers, in the same setting. -/
def stageIn {S : Type} (neg : S → S) (thesis : S) (prop : Nat → S)
    (ans : Nat → Answer) : Nat → List S
  | 0 => [thesis]
  | n + 1 => commitIn neg (stageIn neg thesis prop ans n) (prop n) (ans n)

/-- The result from two conditions on consistency and consequence. First,
adding a sentence that follows from a consistent list keeps it consistent.
Second, if neither a sentence nor its negation follows from a consistent
list, adding either keeps it consistent. If the thesis is consistent and
every answer before step `n` respects the first two rules, the commitments
at step `n` are consistent. The first condition is not among the premises
listed for `disputation-c2`. The entry's prose proof uses it. The statement
in this form, for the steps before `n`, is the auditor's (audit 8). Uses
excluded middle. -/
theorem consistency_from_two_conditions {S : Type} (neg : S → S)
    (Con : List S → Prop) (Fol : List S → S → Prop)
    (hA : ∀ Γ a, Con Γ → Fol Γ a → Con (a :: Γ))
    (hB : ∀ Γ a, Con Γ → ¬ Fol Γ a → ¬ Fol Γ (neg a) →
      Con (a :: Γ) ∧ Con (neg a :: Γ))
    (thesis : S) (prop : Nat → S) (ans : Nat → Answer) (h0 : Con [thesis]) :
    ∀ n, (∀ m, m < n →
        (Fol (stageIn neg thesis prop ans m) (prop m) → ans m = .concede) ∧
        (Fol (stageIn neg thesis prop ans m) (neg (prop m)) →
          ans m = .deny)) →
      Con (stageIn neg thesis prop ans n)
  | 0, _ => h0
  | n + 1, h => by
    have ih := consistency_from_two_conditions neg Con Fol hA hB thesis prop
      ans h0 n (fun m hm => h m (Nat.lt_succ_of_lt hm))
    have hn := h n (Nat.lt_succ_self n)
    show Con (commitIn neg (stageIn neg thesis prop ans n) (prop n) (ans n))
    cases hans : ans n with
    | concede =>
      rw [hans] at hn
      by_cases h1 : Fol (stageIn neg thesis prop ans n) (prop n)
      · exact hA _ _ ih h1
      · have h2 : ¬ Fol (stageIn neg thesis prop ans n) (neg (prop n)) :=
          fun h => by
            have e : Answer.concede = Answer.deny := hn.2 h
            cases e
        exact (hB _ _ ih h1 h2).1
    | deny =>
      rw [hans] at hn
      by_cases h2 : Fol (stageIn neg thesis prop ans n) (neg (prop n))
      · exact hA _ _ ih h2
      · have h1 : ¬ Fol (stageIn neg thesis prop ans n) (prop n) :=
          fun h => by
            have e : Answer.deny = Answer.concede := hn.1 h
            cases e
        exact (hB _ _ ih h1 h2).2
    | doubt => exact ih

/-- Consistency and consequence by truth tables meet the first
condition. -/
theorem truth_tables_meet_first_condition (Γ : List Sent) (a : Sent)
    (hc : Consistent Γ) (hf : Follows Γ a) : Consistent (a :: Γ) := by
  cases hc with
  | intro v hv => exact ⟨v, (sat_cons v a Γ).mpr ⟨hf v hv, hv⟩⟩

/-- They meet the second condition, which is the third premise of
`disputation-c2`. The consistency of the list need not be assumed, because
it follows from either of the other two hypotheses. Uses excluded
middle. -/
theorem truth_tables_meet_second_condition (Γ : List Sent) (a : Sent)
    (h1 : ¬ Follows Γ a) (h2 : ¬ Follows Γ (.not a)) :
    Consistent (a :: Γ) ∧ Consistent (.not a :: Γ) :=
  ⟨addition_keeps_consistency Γ a h2, denial_keeps_consistency Γ a h1⟩

theorem stage_is_stageIn (thesis : Sent) (prop : Nat → Sent)
    (ans : Nat → Answer) :
    ∀ n, stage thesis prop ans n = stageIn Sent.not thesis prop ans n
  | 0 => rfl
  | n + 1 => by
    show commit (stage thesis prop ans n) (prop n) (ans n) =
      commitIn Sent.not (stageIn Sent.not thesis prop ans n) (prop n) (ans n)
    rw [stage_is_stageIn thesis prop ans n]
    cases ans n <;> rfl

/-! A logic in which the second condition fails. The three statements that
follow are the auditor's (audit 8). The sentences are the three truth
values 0, 1, and 2 themselves, ordered as numbers. The negation of 0 is 2,
and the negation of 1 and of 2 is 0. A list is consistent when its least
member is not 0, and a value follows from a list when it is at least the
least member. The empty list counts as having least member 2. -/

/-- Negation on the three values. -/
def neg3 (x : Fin 3) : Fin 3 := if x = 0 then 2 else 0

/-- The least member of a list of values, or 2 for the empty list. -/
def meet3 : List (Fin 3) → Fin 3
  | [] => 2
  | a :: Γ => if a ≤ meet3 Γ then a else meet3 Γ

/-- Consistency for the three values. -/
def Con3 (Γ : List (Fin 3)) : Prop := meet3 Γ ≠ 0

/-- Consequence for the three values. -/
def Fol3 (Γ : List (Fin 3)) (a : Fin 3) : Prop := meet3 Γ ≤ a

/-- The three-valued logic meets the first condition. -/
theorem three_values_meet_first_condition :
    ∀ Γ a, Con3 Γ → Fol3 Γ a → Con3 (a :: Γ) := by
  intro Γ a h h'
  unfold Con3 Fol3 at *
  simp only [meet3]
  revert h h'
  generalize meet3 Γ = m
  revert m a
  decide

/-- It does not meet the second condition. Neither the middle value nor
its negation follows from the list whose only member is the top value, and
adding the negation makes the list inconsistent. -/
theorem three_values_fail_second_condition :
    ¬ ∀ Γ a, Con3 Γ → ¬ Fol3 Γ a → ¬ Fol3 Γ (neg3 a) →
      Con3 (a :: Γ) ∧ Con3 (neg3 a :: Γ) := fun h =>
  (h [2] 1 (by unfold Con3; decide) (by unfold Fol3; decide)
    (by unfold Fol3; decide)).2 (by decide)

/-- In that logic a denial that respects the first two rules makes
consistent commitments inconsistent. The thesis is the top value, the
opponent proposes the middle value, and the respondent denies it. So the
result of part 1 does not hold for every logic, and the second condition
cannot simply be deleted from `consistency_from_two_conditions`. No rule
requires the denial: neither the middle value nor its negation follows
from the thesis, and the first two rules then leave the answer open (the
outside reader of audit 9 remarked on this). -/
theorem three_valued_denial_loses_consistency :
    ∃ (thesis : Fin 3) (prop : Nat → Fin 3) (ans : Nat → Answer),
      Con3 [thesis] ∧
      (Fol3 (stageIn neg3 thesis prop ans 0) (prop 0) → ans 0 = .concede) ∧
      (Fol3 (stageIn neg3 thesis prop ans 0) (neg3 (prop 0)) →
        ans 0 = .deny) ∧
      ¬ Con3 (stageIn neg3 thesis prop ans 1) :=
  ⟨2, fun _ => 1, fun _ => .deny, (by unfold Con3; decide),
    fun h => absurd h (by unfold Fol3; decide), fun _ => rfl,
    fun h => h (by decide)⟩

/-! What the outside reader of audit 9 added about the three values. The
loss of consistency above needs an answer that the third rule would not
allow to a respondent who takes nothing of the value 0 for a fact
(`three_valued_sound_knowledge_keeps_consistency`), and it does not occur
with the negation `negK` defined below
(`kleene_negation_keeps_consistency`). -/

/-- The lesser of two values that are not 0 is not 0. -/
theorem least_of_two_not_bottom : ∀ a m : Fin 3, a ≠ 0 → m ≠ 0 →
    (if a ≤ m then a else m) ≠ 0 := by decide

/-- With all three rules the commitments stay consistent in the
three-valued logic, if the respondent takes no sentence of the value 0 for
a fact. `K` is any property of the three values that does not hold of 0.
The third rule is stated as in `Burley`. With a `K` that holds of nothing,
the respondent doubts whenever neither the proposal nor its negation
follows, and that case is the statement of the outside reader of audit 9.
The general form is ours and no audit has read it. Uses excluded
middle. -/
theorem three_valued_sound_knowledge_keeps_consistency (K : Fin 3 → Prop)
    (hK : ∀ x, K x → x ≠ 0) (thesis : Fin 3) (prop : Nat → Fin 3)
    (ans : Nat → Answer) (h0 : Con3 [thesis]) :
    ∀ n, (∀ m, m < n →
      (Fol3 (stageIn neg3 thesis prop ans m) (prop m) → ans m = .concede) ∧
      (Fol3 (stageIn neg3 thesis prop ans m) (neg3 (prop m)) →
        ans m = .deny) ∧
      (¬ Fol3 (stageIn neg3 thesis prop ans m) (prop m) →
        ¬ Fol3 (stageIn neg3 thesis prop ans m) (neg3 (prop m)) →
        (K (prop m) → ans m = .concede) ∧
        (K (neg3 (prop m)) → ans m = .deny) ∧
        (¬ K (prop m) → ¬ K (neg3 (prop m)) → ans m = .doubt))) →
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
      · have k := hn.2.2 f1 f2
        by_cases k1 : K (prop n)
        · rw [k.1 k1]
          exact least_of_two_not_bottom _ _ (hK _ k1) ihn
        · by_cases k2 : K (neg3 (prop n))
          · rw [k.2.1 k2]
            exact least_of_two_not_bottom _ _ (hK _ k2) ihn
          · rw [k.2.2 k1 k2]; exact ihn

/-- Another negation on the three values. It exchanges 0 and 2 and leaves 1
where it is, as the negation of Kleene's and of Łukasiewicz's three-valued
logics does. The definition is the outside reader's (audit 9). -/
def negK (x : Fin 3) : Fin 3 := 2 - x

/-- With that negation, and with consistency and consequence as before, the
second condition holds. So three values alone do not produce the failure
above. It depends on the negation that sends the middle value to 0. The
statement and its proof are the outside reader's (audit 9). -/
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

/-- So with that negation the first two rules keep the three-valued
commitments consistent, by `consistency_from_two_conditions`. The statement
is ours and no audit has read it. Uses excluded middle. -/
theorem kleene_negation_keeps_consistency (thesis : Fin 3)
    (prop : Nat → Fin 3) (ans : Nat → Answer) (h0 : Con3 [thesis]) :
    ∀ n, (∀ m, m < n →
        (Fol3 (stageIn negK thesis prop ans m) (prop m) → ans m = .concede) ∧
        (Fol3 (stageIn negK thesis prop ans m) (negK (prop m)) →
          ans m = .deny)) →
      Con3 (stageIn negK thesis prop ans n) :=
  consistency_from_two_conditions negK Con3 Fol3
    three_values_meet_first_condition kleene_neg_meets_second_condition
    thesis prop ans h0

/-! ## Axiom report -/

#print axioms relevance_never_grants_contradiction
#print axioms burley_never_grants_contradiction
#print axioms consistent_has_no_contradictory_pair
#print axioms thesis_stays
#print axioms no_answer_on_inconsistent_commitments
#print axioms endless_rule_following_implies_consistency
#print axioms burley_answer_is_unique
#print axioms rules_can_always_be_followed
#print axioms rules_can_be_followed_against_any_opponent
#print axioms known_disjunction_is_conceded
#print axioms sentence_is_then_conceded
#print axioms sentence_asked_first_is_denied
#print axioms disjunction_is_then_denied
#print axioms order_of_questions_matters
#print axioms rome_and_the_bishop
#print axioms false_thesis_yields_any_compatible_sentence
#print axioms one_who_knows_nothing_grants_only_consequences
#print axioms consistent_thesis_survives
#print axioms false_thesis_survives
#print axioms thesis_only_relevance_can_lose_consistency
#print axioms two_conceded_and_their_conjunction_denied
#print axioms two_irrelevant_conceded_and_their_conjunction_denied
#print axioms consistency_from_two_conditions
#print axioms truth_tables_meet_first_condition
#print axioms truth_tables_meet_second_condition
#print axioms three_values_meet_first_condition
#print axioms three_values_fail_second_condition
#print axioms three_valued_denial_loses_consistency
#print axioms three_valued_sound_knowledge_keeps_consistency
#print axioms kleene_neg_meets_second_condition
#print axioms kleene_negation_keeps_consistency

end Scandal.Obligation
