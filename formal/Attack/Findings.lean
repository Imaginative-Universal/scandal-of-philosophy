/-
Checks made after the test of 2026-12-27 (`formal/attack-1`), to compare two
objections that Gemini 4 Carbon raised against sound claims with the proof
files, and two more added after Gemini read this file (Audit 10). None of
these theorems was part of the key written before the test. A third
check, `believed_denial_excludes_coincide`, is in
`TranscendentalArgumentsClassical.lean`.

No axioms are used.
-/
import TranscendentalArgumentsClassical

namespace Scandal.Attack.Findings

open Scandal.TranscendentalArgumentsClassical in
/-- Against transcendental-arguments-c6 as first worded. With the file's own
definition of the weakening situation, which includes the premise `P`, it is
not true of each premise taken singly that the move fails for `Q` exactly
when `Q` cannot be falsely believed: against a premise that holds nowhere the
move fails for every `Q`, also for one that is falsely believed. The theorem
the claim cites quantifies over all premises on the left of "exactly when". -/
theorem per_premise_reading_fails :
    ∃ (Bel : Proposition Unit → Proposition Unit) (P Q : Proposition Unit),
      ¬ WeakeningSituation Bel P Q ∧ ¬ NeverFalselyBelieved Bel Q :=
  ⟨fun _ _ => True, fun _ => False, fun _ => False,
   fun ⟨_, hP, _⟩ => hP,
   fun h => h ⟨(), trivial, fun hf => hf⟩⟩

open Scandal.TranscendentalArgumentsClassical in
/-- The same, for a reader who distrusts a believer of everything and a
premise that holds nowhere (Audit 10). Two situations; the premise and the
conclusion are both "this is the situation `true`"; the believer believes
what holds in `true`, so she never believes what holds nowhere. The move
fails against this premise, and in `false` the conclusion is falsely
believed. -/
theorem per_premise_reading_fails_for_consistent_believer :
    ∃ (Bel : Proposition Bool → Proposition Bool) (P Q : Proposition Bool),
      Consistent Bel ∧ (∃ w, P w) ∧
      ¬ WeakeningSituation Bel P Q ∧ ¬ NeverFalselyBelieved Bel Q :=
  ⟨fun q _ => q true, fun w => w = true, fun w => w = true,
   fun _ hq _ hB => hq true hB,
   ⟨true, rfl⟩,
   fun ⟨_, hP, _, hn⟩ => hn hP,
   fun h => h ⟨false, rfl, Bool.noConfusion⟩⟩

/-- Against the first premise of truth-c4 as first worded, "for every
ordinary statement p, if p then it is true that p". If Capture is restricted
to a class of statements and nothing says that the class has a member that
holds, the restricted principle is consistent with the statement that
nothing is true. -/
theorem restricted_capture_is_consistent :
    ∃ (T O : Prop → Prop), (∀ p, O p → p → T p) ∧ (∀ p, ¬ T p) :=
  ⟨fun _ => False, fun _ => False, fun _ h _ => h, fun _ h => h⟩

/-- The limit of that finding, stated by the reader from another lab
(Gemini 4 Carbon, Audit 10): once some statement of the restricted class
holds, restricted Capture and the statement that nothing is true cannot both
hold. So the first wording needed one more premise, that some ordinary
statement holds, and was not beyond repair. -/
theorem restricted_capture_inconsistent_given_an_ordinary_truth :
    ¬ ∃ (T O : Prop → Prop),
      (∃ p : Prop, O p ∧ p) ∧ (∀ p, O p → p → T p) ∧ (∀ p, ¬ T p) := by
  rintro ⟨T, O, ⟨p, hOp, hp⟩, hcap, hnihil⟩
  exact hnihil p (hcap p hOp hp)

end Scandal.Attack.Findings

#print axioms Scandal.Attack.Findings.per_premise_reading_fails
#print axioms Scandal.Attack.Findings.restricted_capture_is_consistent
#print axioms Scandal.Attack.Findings.per_premise_reading_fails_for_consistent_believer
#print axioms Scandal.Attack.Findings.restricted_capture_inconsistent_given_an_ordinary_truth
