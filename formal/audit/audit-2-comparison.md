# Phase 2: comparison

`[checked]` = confirmed in Lean, in `/tmp/audit2/scratch/Probe.lean` (written in Phase 1) or `Probe2.lean` (written now). Both compile. back-translation.md was not changed after Phase 2 began.

---

## Part A: statements against claims

### Truth

**truth-c1** (Fitch, FitchPremises). **Matches**, if "every truth" ranges over all sets of situations: `unrestricted_collapse`, or `fitch` at the total class. For any narrower range of propositions, the theorem (`fitch`) has a hypothesis the claim does not list: the class contains "p and not-K p" whenever it contains p. The theorems also carry a relation `R`, which is harmless because any relation is allowed. The claim's words "could be accepted" are represented by an unconstrained relation and operator. `factivity_needed` and `distribution_needed` support listing those two premises.

**truth-c4** (Nihilism). **Matches**: `nihilism_inconsistent`, `nihilism_entails_everything`. The premises are the claim's. The second half is only explosion applied to the first. The proof uses `True`, not the nihilist's own statement, so it is not a self-refutation result; the claim does not say it is.

**truth-p2** (Nihilism). **Weaker**: `lp_nihilism_trivial`. The "yes" is obtained for a language of atoms, negation and `tr`. It is a statement about valuations, not a derivation in a proof system. "No statement is true" is the infinite family `¬tr a`, not one statement. The result needs the problem's word "transparent" in the strong form of identical value. With only designation-level truth rules, and even with both halves of the material T-biconditional designated, nihilism has a non-trivial LP model [checked].

**truth-c10** (Illusion). **Different**: `illusion_conflict`. The claim says two theses conflict. The theorem says five conditions conflict, and `perspectivist_exit` shows the two theses with `Fit` and something held are consistent. The theorem's `Fit`, `OneWay` and `SomethingHeld` are not among the claim's premises. The claim's premises "the only standards are internal, and meeting them is being true" and "failing another language's standard is an illusion only if it is a mistake" are not in the theorem.

### Transcendental arguments

**c1**. **Matches** its first half: `valid_conclusion_holds_in_every_source`, `not_valid_of_fails_in_a_source`, `no_valid_argument_separates`. The second half needs Plurality, which enters only as the hypothesis `granted`; nothing about experience, sources or which conclusions vary is formalized. The ledger says this.

**c4**. **Matches** its first half: `valid_iff_no_weakeningSituation`, same premises. Nothing bears on "so the move needs support as much as the premise it replaces".

**c6**. **Matches**: `no_weakeningSituation_for_any_premise_iff` and `conditionOfBelief_cannot_be_falsely_believed`.

**c7**. **Matches**: `error_cannot_be_falsely_believed`, `no_weakeningSituation_for_error`, `coincide_excludes_believed_divergence`. The "community" is covered only by reading the single operator `Bel` as the community's acceptance. `measure_fails_if_disbelieved` is a different, many-believer statement (each believer infallible), not the identity of truth with acceptance. `infallible_excludes_believed_error` and `believed_error_has_another_witness` state the awkward consequences the ledger already lists.

**p1**. **Matches**, with one gap. The axiom printouts show which *proofs* use classical logic. They do not show which steps *need* it, which is what the test asks to be reported.

**p2**. **Nothing bears on it** in this file. No theorem relativizes truth to a community. The nearest item in the project is `relativist_exit` in Acceptance.lean, with times in place of communities.

**p6**. **Nothing bears on it**. No scenario is modelled.

**p7**. **Nothing bears on it**. `ConditionOfBelief` is defined, but no proposition about anything besides the believer is shown to satisfy it or to fail it.

### External world

**c4** (Trace). **Weaker**: `trace_argument`. In the claim the persisting thing stands "in lawful relations to" my representations. In the theorem `Lawful` is a one-place predicate; no relation to representations, or to the past, appears in T or in the conclusion. "I know the temporal order" is an unanalysed letter.

**c5**. **Different**: `belief_in_trace_does_not_suffice` says that if the substitution is made, the conclusion does not follow. That is the ledger's second *objection* to c5. The claim is that the substitution is *not available*. No theorem says a belief in a trace fails to make a judgment responsive.

**c7**. **Matches**, trivially: `premises_silent_on_space_and_subject`. `Spatial` and `PartOfSubject` are free labels absent from the premises. The brain and process cases are not modelled.

**c8**. **Nothing bears on it**. No scenario is modelled.

**c10**. **Nothing bears on it**. Proof, reliability and circularity do not occur.

**c18**. **Matches** on the claim's stated reading of persistence: `responsive_needs_retention` (carried at each moment), `relay`, `relay_reading`. Differences: `LocalInTime` demands one step function for all times, stronger than the claim's locality premise [checked]; "the past" is one yes-or-no property of the starting state; the component that holds the fact never changes and escapes being a persisting thing because content is not classed as a `Thing`. Kant's relay hands on a state, so that last point is a place where a critic will press.

**c19** (Gap). **Weaker**: `gap_needs_outer`. The theorem says second components differ between two histories. "Carried by something" goes beyond that, as the ledger's fourth objection concedes. Hypotheses the claim does not list: responsiveness over **all** possible starting states, not a relevant range (there is no restricted version in Gap.lean, although Trace.lean has the lemma for it); a time-invariant law; determinism and discrete time (the last two conceded). K drops out and is replaced by R. The two components are not marked as representations and non-representations.

**p1**. **Matches**: `trace_argument`, `belief_in_trace_does_not_suffice`. The belief premise is a replacement for T, not a weakening of it, contrary to the question's wording.

**p4**. **Matches**: `premises_silent_on_space_and_subject`, one model serving both cases. Trivial.

**p5**. **Nothing bears on it**.

**p11**. **Weaker**. First definition: `relay` and `relay_reading` give the model, with K read as correctness about one yes-or-no fact. Second definition: no theorem, as the report says, so the test is half met.

**p12**. **Matches**: `gap_needs_outer`; `gap_is_needed`, `locality_needed_for_gap`, `responsiveness_needed_for_gap`. `locality_needed_for_gap` does not state that its system is non-local, though that follows [checked]. The same strengthened hypotheses as for c19 apply.

### Language and truth

**c2** (Illusion). **Different; this is the worst mismatch.** The ledger's clause (a) is "there is no way things are apart from the articulations of a language". `NoRealityApart` says every way things are is articulated by some sentence **held true**. With the ledger's wording, any sentence, the premises are **consistent**: the file's own `skeptical_exit` model satisfies them all [checked]. The conflict therefore needs either a stronger clause (a) or a premise that what articulates is held true. The entry's prose has the same gap: it says the first way out "keeps a reality that no language articulates", but in the model a sentence does articulate it. `SomethingHeld` is also missing from the ledger's premises.

**c12** (Acceptance). **Weaker**: `hallucination_argument`, `premise_one_exactly`, `acceptable_falsehood_iff` give the conditional core. That no defender means fluency, and that the filed citations were accepted and false, are not in the file and could not be. `long_run_reduction_is_consistent` is consistent with, but does not state, "does not reach acceptance in the long run".

**c13**. **Weaker**: `discourse_dilemma`, `fixed_by_something_said_iff`. The theorem speaks of truth supervening on something that is a function of what is said. The claim speaks of truth being an *effect* of discourse and language being its *ground*. The claim's premises that inquiry includes looking and measuring, and that these are not sayings, have no counterpart.

**c17**. **Weaker**: `self_correction_cost`. It assumes two things the claim does not: that the earlier sentence is no longer accepted later, and that verdicts are correct for *every* pair of times and not only about earlier times. The proof needs neither, and the claim as worded is provable in one line [checked].

**c19** (Dependence). **Matches**, with small differences: `dependence_conflict`. It assumes at least one fact, which the claim leaves tacit. It assumes every vocabulary, used or not, has a use fact; only those some fact is relative to are needed [checked].

**p2**. **Matches** as to validity. As to the definition, `premise_one_exactly` gives a condition (A entails the defender's property), not a definition of acceptability any defender holds.

**p3**. **Different**. `nothing_is_true_does_not_hold` and `unheld_error_theory_is_consistent` concern a truth predicate satisfying capture. No deflationist position is stated, and no trilemma.

**p11**. **Weaker** than the question, though it meets the literal test. `dependence_conflict` with four models. Two gaps. (1) That failure of groundedness is always a circle or an endless series is not a theorem in the file. (2) `declining_exit` drops "every vocabulary has a use fact". In the entry that is the conclusion of Kripke's skeptic. "Declining the question" in the entry is Rorty's refusal to assert dependence at all, which would drop the first condition or the relation itself. The model is not a model of declining.

---

## Part B: reports against statements

### findings-external-world.md

1. "Its second premise … has this much formal support: where the total state does not determine the past fact, no judgment at all is responsive to it." **False as stated.** `lost_fact_admits_no_responsive_judgment` requires `LocalInTime`. `locality_cannot_be_dropped`, in the same file, is a counterexample to the sentence [checked]. Even repaired, it gives c5's premise no support: a belief is part of the total state and could be what determines the fact. The theorem does not distinguish belief from anything else.
2. "The report's result about belief was a single example. It is now the general statement above." The general theorem is not about belief, as the report says itself in the c5 bullet. The result about belief, `belief_in_trace_does_not_suffice`, is still a single example.
3. "*Locality in time* says that the state at each moment is fixed by the state just before." The definition says more: the *same* step function at every moment. A memoryless system with a changing law does not satisfy it [checked]. The theorem for changing laws is true [checked] and not in the file.
4. "…the series of total states is fixed step by step under locality and each state determines the fact, which is what `responsive_needs_retention` says." That theorem says only the second half, and only up to the moment of the judgment. The first half is its hypothesis. On this reading persistence comes from locality alone, with no contribution from K, which the report should say.
5. "`relay` and `relay_reading` give a model in which the premises hold and nothing persists." The premises of p11 include knowledge of the temporal order of past states. What holds is correctness about one property of the starting state. No order is represented in either file, and the report never says so. The same applies to "premise T does not follow from K, read as correct judgment about the past" and to "formal counterpart of `c18`".
6. "in the relay world K and F hold". F holds vacuously, since there are no traces. The report discloses this for the Part 1 readings and not here.
7. "The state changes at every step", and "at each step it is replaced by a new thing". Accurate about the definition, but the part of the state that holds the fact is identical at every step, and only the counter moves [checked]. That nothing persists rests on content not being a `Thing`. The report's only caveat is about momentary stages, a different objection.

Not mentioned:
- **Nothing is said about what Gap.lean establishes.** Names are listed, and c19 and p12 say "See Gap.lean". Missing: that `M` and `E` are bare labels; that the conclusion is a difference between two histories and does not say anything exists or persists; that responsiveness is over all starts.
- "Responsive" is satisfied by a judgment that is always wrong, and by any judgment if the fact never varies [checked]. The report says only "weaker than being correct".
- c8 is omitted. Nothing bears on it.
- `Lawful` relates the trace to nothing, so the c4 conclusion loses "lawful relations to them".
- T is vacuous in the `K_cannot_be_dropped` reading (forced).

### findings-language-and-truth.md

1. "The entry's four exits are the first four." The entry's first exit "keeps a reality that no language articulates". In `skeptical_exit` a sentence does articulate it, as the report's table says.
2. "Clause (a) appears here as condition 2. That is weaker than a claim that reality depends on language." Misleading. It is *stronger* than the entry's own clause (a) in requiring the articulating sentence to be **held true**, and with that dropped the conditions are consistent [checked]. This is the caveat the report needed and does not give.
3. "The wording of c17 in the entry matches the theorem." It does not. See c17 above: withdrawal is an extra hypothesis, and factivity is assumed for all pairs of times.
4. "if it is true at some time that a sentence was not true at an *earlier* time, then it was not true at that time". `VerdictsFactive` has no "earlier"; it covers the same and later times. The theorem stated assumes more than the report says.
5. "So c13 says the same as the claim that truth is not fixed by what is said." Only after "effect" and "ground" are translated into supervenience and functional dependence. c13 also has premises about looking and measuring that this drops. The general caveat about "identify" does not cover this.
6. "This answers the question in p2 about the definition: the notion … is the defender's own." By `premise_one_exactly` the first premise holds for any A that entails the defender's D, as the report's preceding bullet says. And it does not supply a definition; it says whatever the defender means will do.
7. "a model for each way out" (Dependence). In the exception and declining models **no fact depends on anything**, so well-foundedness is empty. In the first no fact is relative to a vocabulary, which is not the entry's exit (use facts alone excepted). Better models exist [checked]. `declining_exit` does not model declining: see p11.
8. "The model for the third exit from the cost theorem was degenerate and has been replaced." The replacement is still degenerate: acceptance never changes at any time, and the accepted verdict concerns a sentence never accepted. This is not forced. A model with changing acceptance and verdicts about past times exists [checked].
9. "The theorem about the two-world premise did not mention that premise. It has been replaced by the equivalence in Part 4." The equivalence does not mention it either. `two_worlds_refute_fixed_by_said` does, and it only unfolds a negated definition.

Not mentioned: `discourse_dilemma`, the theorem that actually states c13's dilemma, and that its key premise (truth is not fixed by the record) is assumed; the time index in the model language is ignored by its truth predicate; in `nothing_held_exit` every condition holds vacuously; that every failure of well-foundedness is a circle or an endless series is not proved.

### findings-truth.md

1. "If the claim is to cite this file it needs the fourth premise". **Wrong.** Unrestricted truth-c1 is `unrestricted_collapse`, and it is also an instance of `fitch`, because the class of all propositions is trivially closed [checked]. The fourth premise is needed only if the claim is restricted to a narrower class.
2. "So the objection from Williamson stands as a statement about the published proof, and the file neither supports nor answers it." The file does bear on it. `unrestricted_collapse` reaches "every truth is known" with no `Classical.choice`, only `propext` and `Quot.sound` [checked]. On this reading of propositions, with knowability unrestricted, giving up excluded middle does not stop the collapse. The report states the two halves separately and draws the opposite moral.
3. "`restriction_blocks_fitch`: the condition on E is needed." One model shows it cannot be deleted. It does not show that nothing weaker would do. The report makes this caveat for FitchPremises and not here.
4. "The same argument is `language-and-truth-c2` … It rests on five conditions". truth-c10 as written has three premises, two of which the Lean lacks, and the Lean has `OneWay` and `Fit`, which c10 lacks. truth-c10 as worded is contradicted by the perspectivist model unless the entry's informal reply is accepted. The "held true" gap in clause (a) carries over.

Not mentioned:
- **Nihilism.lean gets no findings.** Missing above all: the LP triviality result depends on fully transparent truth and fails for weaker truth rules [checked]; "nothing is true" is a schema; "entails every statement" is explosion.
- `factivity_needed` uses an operator that at one point accepts a proposition and its negation, and at the other accepts nothing. Not forced [checked].
- In `distribution_needed`, the subject knows the complete truth about its world as one proposition. Forced [checked].
- In `restriction_blocks_fitch`, at the early stage *nothing* is known. "One is unknown" understates this. Also, no proposition about what is known belongs to E unless it is false everywhere [checked].

### Sentences in the ledgers and sections that are affected

- truth-p2: "awaits audit". The result is right as far as it goes; add the fragment and the transparency condition.
- language-and-truth, `#self-refutation`: "keeps a reality that no language articulates" should be "that nothing we hold true articulates", or clause (a) should be changed to match the Lean.
