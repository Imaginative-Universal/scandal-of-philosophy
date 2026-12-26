# Phase 1: blind back-translation

Written before opening anything in phase2/. `[checked]` means the flag was confirmed by a Lean proof (`/tmp/audit2/scratch/Probe.lean`, which compiles). The nine files build as delivered.

A flag that applies to every file: predicates such as `K`, `Bel`, `Rep`, `HeldTrue`, `FallsShort`, `Articulates`, `RelativeTo`, `Accepts` are arbitrary parameters. Only the constraints listed below are imposed on them. An existence theorem therefore shows only that a stated list of formal conditions does not entail another. It never shows that a philosophical position with the same name is coherent.

---

## 1. Fitch.lean

**`Proposition W`** (abbrev). A predicate on `W`. Propositions are sets of points, so two propositions true at the same points are one proposition.

**`Knowledge W`** (structure). An operator `K` from propositions to propositions with two constraints. `factive`: for every p and w, if `K p` holds at w then p holds at w. `distrib`: for every p, q, w, if `K(p∧q)` holds at w then `K p` and `K q` hold at w. Nothing says who knows, when, or by what means. No closure under consequence, no introduction for conjunction.

**`Knowable R k E`**. For every p in the class `E` and every w where p is true, there is a v with `R w v` and `K p` true at v. `R` is an arbitrary relation, not required to be reflexive. The same set of points p is what is known at v.

**`FitchClosed k E`**. Whenever p is in `E`, so is "p and not K p".

**`AllKnown k E`**. Every p in `E` true at w is known at w itself.

**`no_known_unknown_truth`**. For any p and v, `K(p ∧ ¬K p)` is false at v. Uses both `factive` and `distrib`. No axioms.

**`fitch_weak`**. If `E` is Fitch-closed and `Knowable R k E`, then for p in `E` true at w, it is not the case that `K p` fails at w (double negation).

**`fitch`**. Same hypotheses; `AllKnown k E`. Classical.

**`collapse`**. Same hypotheses; for p in `E` and any w, `p w ↔ K p w`. The converse half is just factivity and needs neither hypothesis.

**`stageK`, `stageKnowledge`**. Points are pairs (fact, stage) of booleans. `K p` holds at (f,s) iff s is `true` and p holds at both (f,false) and (f,true). The second definition packages this as a `Knowledge`.

**`AboutFacts p`**. The truth of p at (f,s) does not depend on s.

**`restriction_blocks_fitch`**. About that one model, with accessibility "same fact": facts are all knowable; not every true fact is known; the class of facts is not Fitch-closed.
*Shows*: there is an operator, a relation and a class for which restricted knowability holds and restricted omniscience fails.
*Does not show*: that restricting knowability to a philosophically motivated class avoids the collapse, nor that every non-closed restriction avoids it.

Flags.
- The third conjunct follows from the first two by `fitch` [checked]. It is not independent information.
- The model is an all-or-nothing one. At stage `false` nothing whatever is known; at stage `true` every true fact is known [checked]. "Unknown truth" is witnessed only because the early stage has an empty `K`. This is a choice, not forced.
- `K p` belongs to `AboutFacts` only if `K p` holds nowhere [checked]. So the restricted principle here says nothing about any proposition concerning what is known.

**`unrestricted_collapse`**. With `E` = every proposition, knowability gives omniscience.
Flags.
- It is an instance of `fitch`: the total class is trivially closed [checked]. The difference is the proof, which avoids `Classical.choice`. It works by applying knowability to the singleton "being exactly w", which exists only because a proposition is any set of points. That is an encoding dependence.
- The conclusion holds at every point; it is a claim within the model, with `K` factive and distributive by hypothesis.

**What a reader could wrongly take away.** That the paradox is escaped by restricting knowability to "ordinary" truths. The file shows one four-point model in which a restriction is consistent with an unknown truth. Also that "knowable" has been analysed: `R` and `K` are bare.

---

## 2. FitchPremises.lean

**`Factive`, `Distrib`**. The two constraints above, stated for a bare operator. **`Knowable R K`, `AllKnown K`**. As in file 1 with no restricting class.

**`agrees_with_fitch`**. For a `Knowledge` k, `k.K` is factive and distributive, and the unrestricted definitions here are equivalent to those in file 1 at the total class. Bookkeeping, true by unfolding.

**`factivity_needed`**. There is an operator on propositions over two points that is distributive, satisfies `Knowable` with everything accessible, is not factive, and is not omniscient.
*Witness*: `K p w` iff w = true and p holds somewhere. *Shows*: distribution and unrestricted knowability do not entail omniscience.
Flags.
- The witness is degenerate: at `true` it "knows" every satisfiable proposition, including a proposition and its negation [checked]; at `false` it knows nothing. **Not forced**: `K p w := p (not w)` is consistent, closed under conjunction, distributive, and meets all four conditions [checked].

**`distribution_needed`**. Same with factive, knowable, not distributive, not omniscient.
*Witness*: `K p w` iff p is true at w and (w = true, or p is exactly the singleton {false}). At `true` all truths are known. At `false` the only known proposition is {false}, the strongest truth there; its logical consequences, even the necessary truth, are not known.
Flags.
- The odd feature is **forced**: any factive operator satisfying unrestricted knowability must, at every point w, know the singleton {w}, and `R` must be reflexive [checked]. So without distribution the subject knows the complete truth about its world as one proposition and still misses something that follows from it. No less strange model exists.
- "p and unknown p" is known in this model for some p, which is the point.
- Both witnesses use the universal relation.

**What a reader could wrongly take away.** That each premise is philosophically indispensable. What is shown is formal non-redundancy, for an operator on sets of points, and one of the two countermodels is a state of believing everything possible, not a plausible account of knowledge or belief.

---

## 3. Nihilism.lean

**`nihilism_inconsistent`**. For any `T : Prop → Prop`, if every p implies `T p`, and no p has `T p`, contradiction.
Proof instantiates at `True`. Flags: the instance used is the trivial truth, not nihilism itself. So this is not a self-refutation; it is "something is so, so something is true". Only `T True` is needed, far less than capture. `T` ranges over Lean propositions, which are identified when equivalent, so `T` cannot distinguish two truths.

**`nihilism_refutes_both`**. Same hypotheses; for every q, both ¬q and ¬¬q. Proved directly, without going through `False`.

**`nihilism_entails_everything`**. Same hypotheses; for every q, q and `T q`.
Flags: hypotheses are jointly inconsistent, so this and the preceding theorem are vacuous as conditionals. This one is explosion applied to the first theorem and adds nothing. It is a fact about a logic with explosion.

**`capture_needed`**. There is a `T` false of everything and satisfying `T p → p`.
Witness: constantly false. Flags: release holds vacuously. **Forced**: any `T` meeting the first condition is the constantly false one [checked]. Shows only that dropping capture removes the inconsistency.

**`Val`**: three values t, b, f. **`Val.neg`**: swaps t and f, fixes b. **`Val.des`**: t and b are designated. **`Val.neg_neg`**: double negation is identity.

**`Sent`**: atoms, negation, and a truth-application `tr a`. No conjunction, conditional or quantifier, and no self-reference.

**`Model`**: a valuation where negation follows the table and **`tr a` has exactly the same value as `a`**.

**`Nihilism M`**: for every sentence a, `¬tr a` is designated. An infinite family of sentences; no single sentence says "nothing is true".

**`lp_nihilism_trivial`**. In any such model, every sentence is designated.
**`lp_nihilism_all_both`**. In any such model, every sentence has value b exactly.
**`lp_nihilism_has_model`**. The constant-b valuation is one. It is the only one [checked]; degenerate and forced given `Model`.
**`lp_no_explosion`**. Some model designates atom 0 and its negation but not atom 1. (Atom 0 is b, all other atoms f.) Nihilism fails in that model, so it shows the setting is not trivial in general.

Flags.
- **The triviality result depends on `v_tr`, identity of value.** Replace it by designation-only truth rules (`tr a` designated iff `a` designated) and nihilism has a **non-trivial** model with the same negation: let `tr a` be b when a is designated and f otherwise. In that model even both halves of the material T-biconditional (`¬tr a ∨ a`, `¬a ∨ tr a`) are designated, all `¬tr a` are designated, and atom 1 is not [checked]. So "in LP nihilism is trivial" is false without fully transparent truth. This is the most consequential flag in the file.
- No consequence relation is defined. All statements are about models of this one kind.

**What a reader could wrongly take away.** That nihilism refutes itself, and that going paraconsistent reduces it to triviality whatever the truth rules. Neither is shown.

---

## 4. TranscendentalArguments.lean

**`Proposition`**: as before. **`Valid P Q`**: at every point, P implies Q. Truth-preservation at all points of `W`; no notion of form or of a priori necessity.

**`WeakeningSituation Bel P Q`**: some point has P true, `Bel Q` true, and Q false. `Bel` is an arbitrary operator.

**`valid_conclusion_holds_in_every_source`**. If P holds at each point in an indexed family and P implies Q everywhere, Q holds at each. Instantiation.
**`not_valid_of_fails_in_a_source`**. Contrapositive for one member. The premise P is needed only at that member; granting it at all is more than used.
**`no_valid_argument_separates`**. If P holds at a and b, F at a and not at b, then P does not entail F and P does not entail not-F. Elementary countermodel fact. All force is in granting two such points.

**`valid_excludes_weakeningSituation`**. Valid implies no weakening situation.
**`valid_iff_no_weakeningSituation`**. *Given* that P implies `Bel Q` everywhere, P implies Q iff no weakening situation. Classical. Under the hypothesis the right side is just "not (P and not Q)" at any point, so this is close to a restatement.

**`modest_does_not_entail_ambitious`**. There are `Bel`, P, Q on two points with P implying `Bel Q`, a weakening situation, Q contingent, and the contradiction never believed.
Witness: `Bel p` holds everywhere iff p holds at `true`; P always true; Q = "being `true`". The subject at `false` believes exactly what is true at `true`.
Shows: the inference schema is not valid for arbitrary `Bel`. Does not show anything about any particular Q, and does not show it for Q satisfying `ConditionOfBelief`.

**`CannotBeFalselyBelieved Bel Q`**: everywhere, `Bel Q` implies Q. This is definitionally `Valid (Bel Q) Q` [checked]. "Cannot" is over the points of `W`.
**`ConditionOfBelief Bel Q`**: everywhere, if any p is believed, Q holds.
**`conditionOfBelief_cannot_be_falsely_believed`**. The second implies the first. Instantiate p with Q.
**`no_weakeningSituation_of_cannot_be_falsely_believed`**. The first excludes weakening situations for every P.
**`no_weakeningSituation_for_any_premise_iff`**. No weakening situation for any P iff `CannotBeFalselyBelieved`. Close to the definition (take P always true).
Flag: with P implying `Bel Q`, `CannotBeFalselyBelieved` gives P implies Q [checked]; the file does not state this obvious corollary.

**`Error`**: some false proposition is believed at w. **`Diverge`**: some proposition is true and not believed, or false and believed. **`Infallible`**: everything believed is true. **`Coincide`**: true iff believed, for every proposition.
Flags: `Infallible` is the negation of `Error` [checked]. `Diverge` includes mere ignorance, so it is much weaker than error; `Coincide` is infallibility plus omniscience.

**`weakeningSituation_has_error`**. A weakening situation contains an error.
**`error_not_falsely_believed`**. If error is believed at w, it is not the case that there is no error at w.
**`error_cannot_be_falsely_believed`**. The same without the double negation. **`no_weakeningSituation_for_error`**. Same content again, via the definition. Three theorems, one fact.
**`believed_error_has_another_witness`**. If error is believed at w, some believed falsehood at w is a proposition other than `Error`.
**`infallible_excludes_believed_error`**. Where all beliefs are true, error is not believed.
**`diverge_cannot_be_falsely_believed`**, **`coincide_excludes_believed_divergence`**. Analogues for the weaker notion.
Flags: none of these proves that there is error. All are conditional on error being *believed*. The `Error` proposition quantifies over all propositions including itself; that is available because propositions are sets of points.

**`Measure Bel`**: at w, for every agent in `A` and proposition, what the agent believes is true. It is `Infallible` for every agent, by definition [checked]. If `A` is empty it holds vacuously.
**`measure_fails_if_disbelieved`**. If some agent believes at w that `Measure` fails, it fails at w. Holds for one believer; says nothing if nobody believes it.
**`measure_can_hold`**. There is a one-agent, one-point case where it holds.
Flag: witness has an agent who believes **nothing**. Degenerate and **not forced**: an agent on two points who believes exactly the truths also satisfies it, including a contingent belief [checked].

**What a reader could wrongly take away.** That a transcendental argument for error succeeds or that Q is shown immune to doubt. What is shown: if a proposition is such that believing it makes it true, no situation of false belief in it exists. That error exists is not proved.

---

## 5. ExternalWorld/Trace.lean

**`Reading`** (structure). A type of things; arbitrary predicates `Rep`, `Persists`, `Lawful`, `BeliefInTrace` on it; and an arbitrary proposition `KnowsPastOrder`. No constraint of any kind. `KnowsPastOrder` has no internal structure: no subject, no past, no order.

**`IsTrace x`**: persists and lawful. Not required to be a trace *of* anything. **`K`**: `KnowsPastOrder`. **`T`**: material conditional, if `KnowsPastOrder` then some thing is a trace. **`F`**: no `Rep` thing is a trace. **`TBelief`**: if `KnowsPastOrder`, some `Rep` thing has `BeliefInTrace`. **`Conclusion`**: some thing is not `Rep`, persists, is lawful.

**`trace_argument`**. K, T, F imply Conclusion.
**`conclusion_iff_trace_exists`**. Given F, Conclusion iff a trace exists. So K and T do nothing but yield a trace.

**`belief_in_trace_does_not_suffice`**. A reading with K, TBelief, F, not Conclusion. Witness: one thing, which is `Rep`, no traces, belief true of it.
**`K_cannot_be_dropped`**. T, F, not Conclusion. Witness: `KnowsPastOrder` false, no traces, so T is vacuous and F is vacuous.
**`T_cannot_be_dropped`**. K, F, not Conclusion. Same with `KnowsPastOrder` true; F vacuous.
**`F_cannot_be_dropped`**. K, T, not Conclusion. One thing that is `Rep` and a trace. Not degenerate.
Flags.
- F and not-Conclusion together exclude all traces [checked], so F is vacuous in the first three witnesses, and T is vacuous in the second. **Forced** by the logic. But the witnesses also make every thing `Rep`, which is not forced.
- `BeliefInTrace` is unrelated to `IsTrace`. The "belief" theorem is `T_cannot_be_dropped` with an extra arbitrary predicate.

**`Item`**: three labels. **`premises_silent_on_space_and_subject`**. A reading and two arbitrary predicates `Spatial`, `PartOfSubject`, with K, T, F, something spatial, some trace, and every trace is non-spatial, part of the subject and not `Rep`. Witness: impression is `Rep`, body is `Spatial`, process is the one trace and `PartOfSubject`.
Flag: the two predicates do not occur in the premises, so non-entailment is immediate from vocabulary.

**`Dynamics State`**: a function giving the state at step n from a starting state, equal to the start at step 0. Deterministic. **`Correct d F J k`**: for every start, J holds of the state at k iff F holds of the **starting** state. **`Responsive d F J k`**: any two starts on which J agrees at step k agree about F.
**`correct_is_responsive`**. As named.
Flags.
- F is any property of the starting state. Nothing about temporal **order** of past representations appears.
- `Responsive` is not "correct" weakened to something tracking: it holds iff J is correct, or J is **always wrong**, or F has the same truth value for every start [checked].
- J is a property of the whole state at k, not of a representation, belief or subject.

**`LocalInTime`**: one fixed step function produces every next state. Flag: this includes sameness of law over time. A memoryless process with a time-varying law fails it [checked], so "not local" covers more than action across a gap.
**`Retains d F j`**: two starts reaching the same state at j agree about F. The **whole** state; it says that the state determines F, not that any item stores it. At j = 0 it holds trivially [checked].

**`local_agreement`**. Under locality, agreement at j persists.
**`responsive_needs_retention`**. Local plus responsive at k implies retained at every j ≤ k.
**`lost_fact_admits_no_responsive_judgment`**. Contrapositive.
**`erasing_system`**. A local two-state system that goes to `false` after step 0; from step 1 on no J is responsive.
**`locality_cannot_be_dropped`**. A non-local system correct at 2 that has not retained F at 1. Witness: state set to `false` at step 1 and restored at step 2. **Forced** by the first result that such a system be non-local.
**`ResponsiveOn`, `RetainsOn`**: restricted to starts satisfying C. **`responsive_needs_retention_on`**: same theorem on C. C is unrestricted; if it allows one start everything is trivial.

**`World`** (structure). A state type, a local dynamics, a type of things, which things exist in a state, a boolean content for thing in state, and extensionality: a state is fixed by what exists in it and the content of what exists.
**`World.ExistsAt`**, **`World.Persists`**: exists at step n; exists at two different steps. **Persistence is identity of the label x in `Thing` across steps.**

**`relayWorld`**. States (i,v). Exactly thing i exists, with content v. Each step replaces i by i+1 and keeps v. **`relayFact`, `relayJudgment`**: both are "v is true".
**`relay`**. Four conjuncts: judgment correct at every k; exactly one thing at each step; successive states differ; nothing persists.
**`relay_content_is_constant`**. The content of the existing thing is the starting content always. True by unfolding.
Flags.
- The second component of the state is literally identical at every step [checked]. "Nothing persists" is true because `Persists` quantifies over `Thing` and content is not a `Thing`. The constant item is classified as content by the encoding.
- Successive states differ only in the counter.
- The things' identities are stipulated by the numbering. Nothing in the model rules out redescribing the sequence as one thing.
- The fact is "the start's boolean is true", not a past order.

**`relayReading a Rep`**. A `Reading` from that world: `Lawful` constantly true, `BeliefInTrace` constantly false, `KnowsPastOrder` := the judgment is correct at every step for every start, `Rep` arbitrary.
**`relay_reading`**. K true, F true, T false, Conclusion false, for every `Rep`.
Flags: F is vacuous, forced. "Knowledge" here is only reliable correctness of a state property. T's falsity follows immediately from K true and no persisting label.

**What a reader could wrongly take away.** That knowledge of past order has been shown possible without anything permanent. Shown: a property of a starting state can be read off later states while no `Thing` label recurs, in a model where the information-bearing component is constant. Also that non-responsive means unknowable: always-wrong judgments count as responsive.

---

## 6. ExternalWorld/Gap.lean

**`RepsRetain d F j`**. For states that are pairs `M × E`: two starts whose **first** component agrees at j agree about F. `M` and `E` are arbitrary types. Nothing makes `M` representations or `E` external.

**`gap_needs_outer`**. Local, F-responsive at k, j ≤ k, two starts with the same first component at j, F true of one and false of the other: then second components differ at j.
**`only_representations_leaves_no_gap`**. If `E` has at most one element, local plus responsive at k gives `RepsRetain` at all j ≤ k.
Flags: both are `responsive_needs_retention` plus "pairs differ iff a component differs". "Outer" means only "the rest of the state". It does not say anything persists in `E`, that `E` is non-mental, or spatial, or unconscious.

**`gap_is_needed`**. A local system on `(Bool × Nat) × Unit` in which a J is responsive at all k, `M` retains F at all j, states at different steps always differ, and `E` never differs. Witness: boolean constant, counter increasing.
Shows: responsiveness and locality alone do not force differences in `E`. Flag: `M` never repeats only because of the counter; its boolean never changes. Here the first component contains a constant part.
**`locality_needed_for_gap`**. A system responsive at 2 with a gap at 1 and no difference in `E`. Witness: reset at step 1, restored at step 2. The statement does not say the system is non-local; that follows [checked].
**`responsiveness_needed_for_gap`**. A local system with a gap at 1, no difference in `E`, no J responsive at any step ≥ 1. Witness: erased after step 0.
**`sleeperStep`, `sleeperRun`**. Pairs of optional booleans; (some v, _) → (none, some v) → (some v, some v). Iteration of that.
**`sleeper`**. A local system, F responsive at 2, two starts with the same first component at 1, F differing, second components differing at 1.
Flags: the witness J is actually correct, but the theorem states only responsive. In the witness the second slot starts empty, fills at step 1. The final conjunct is implied by the others through `gap_needs_outer`. Shows only that the hypotheses are jointly satisfiable. The gap is a first component equal to `none`.

**What a reader could wrongly take away.** That something outer, enduring or external is required to bridge gaps. Shown: whatever first components do not determine, second components must, at that one step.

---

## 7. LanguageAndTruth/Acceptance.lean

**`hallucination_argument`**. If some sentence is `Acceptable` and not `IsTrue`, then `IsTrue` and `Acceptable` are not coextensive. One line. The existence of the case is a hypothesis.
**`premise_one_exactly`**. If `IsTrue` is coextensive with D, "every A is true" iff "every A is D". Substitution.
**`acceptable_falsehood_iff`**. Same hypothesis: some A is untrue iff some A is not D. Substitution.

**`Practice`**. Sentences; time-indexed `Accepts`, `TrueAt`, both arbitrary; and `wasNotTrue t s`, an arbitrary function to sentences.
**`AcceptedIsTrue`**: accepted at t implies true at t. **`Reduction`**: true at t iff accepted at t. **`SelfCorrects`**: some s accepted at t, not accepted at a later t′, and `wasNotTrue t s` accepted at t′. **`VerdictsFactive`**: whenever `wasNotTrue t s` is true at any t′, s is not true at t.

**`reduction_gives_accepted_is_true`**. Half of an iff.
**`self_correction_cost`**. `AcceptedIsTrue`, `SelfCorrects`, `VerdictsFactive` are inconsistent.
Flag: t < t′ and the later non-acceptance are not used [checked]. The conflict is between accepting s and at any time accepting the verdict against it. Change of mind is irrelevant to the contradiction.
**`timeless_reduction_forbids_change`**. If a time-independent truth predicate is coextensive with acceptance at every time, acceptance never changes.

**`Sent`**: base, and `wasNot n s`. **`realTrue`**: base is false, `wasNot n s` is the negation of s; **the index n is ignored** [checked]. **`revises`**: at time 0 only base is accepted; afterwards only `wasNot 0 base`.
**`revises_corrects_itself`**. That practice self-corrects from 0 to 1.
**`realist_exit`**. `SelfCorrects`, `VerdictsFactive`, not `AcceptedIsTrue`: `revises` with `realTrue`.
**`relativist_exit`**. `Reduction`, `SelfCorrects`, not `VerdictsFactive`: `TrueAt` is `revises`.
**`unrevising_exit`**. `Reduction`, `VerdictsFactive`, not `SelfCorrects`, and some verdict accepted. Acceptance is `realTrue` at all times. Flag: acceptance never changes, and the verdict is on a sentence never accepted.
In each case the negated condition is **forced** by `self_correction_cost`.

**`EventuallyAccepted Accepts s`**: from some step on, s is always accepted.
**`long_run_reduction_is_consistent`**. A practice whose truth at any t is eventual acceptance, that self-corrects, has factive verdicts and accepts an untruth.
Witness: base at step 0, then exactly the `realTrue` sentences from step 1 on. Flag: acceptance is **defined from** an independent truth predicate after step 0, so equality with eventual acceptance is built in. One mistake, then perfection. The model is consistent, and does not show that long-run acceptance constitutes truth. No idealisation, inquiry or evidence occurs.

**`FixedBy IsTrue disc`**: worlds with the same `disc` agree on every sentence's truth. **`SettledBySaid said disc`**: `disc` is a function of `said`.
**`fixed_by_something_said_iff`**. Some quantity both fixes truth and is a function of `said` iff `said` fixes truth. Composition of functions; right to left takes `said` itself.
**`discourse_dilemma`**. If `said` does not fix truth, then any `disc` that fixes truth is not a function of `said`.
**`two_worlds_refute_fixed_by_said`**. Two worlds with the same record and different truth refute `FixedBy`. Unfolds the negated definition.
Flags: this is all supervenience, not constitution, meaning or metaphysical dependence. The substantive premise, truth not fixed by the record, is assumed. If `said` is injective truth is trivially fixed [checked], so everything turns on what counts as part of the record.

**What a reader could wrongly take away.** That truth cannot be acceptance. Shown: three conditions conflict, each can be given up; and assuming truth outruns the record, whatever fixes it does too.

---

## 8. LanguageAndTruth/Illusion.lean

**`Frame`**. Sentences; "ways"; arbitrary `IsHowThingsAre` on ways, `FallsShort` and `Articulates` between sentences and ways, `HeldTrue` on sentences.
**`Illusory s`**: some way that is how things are, of which s falls short. **`TruthIsIllusion`**: every held sentence is illusory. **`NoRealityApart`**: every way that is how things are is articulated by some held sentence. **`Fit`**: articulating excludes falling short. **`OneWay`**: at most one way is how things are (not at least one). **`SomethingHeld`**. **`IllusoryByEveryMeasure`**, **`TruthIsIllusionByEveryMeasure`**: falls short of *every* way that is how things are; vacuous if there is none [checked].

**`illusion_conflict`**. The five conditions are inconsistent.
**`illusion_by_every_measure_conflict`**. The stronger illusion claim, `NoRealityApart`, `Fit`, and at least one way are inconsistent. Drops `OneWay` and `SomethingHeld`, adds existence of a way.

**`skeptical_exit`**. All but `NoRealityApart`. Two sentences, one way; the held one falls short, the other articulates it and is not held.
**`idealist_exit`**. All but `TruthIsIllusion`. The held sentence articulates the one way.
**`perspectivist_exit`**. All but `OneWay`. Two sentences and two ways, both ways are how things are, each sentence articulates its own and falls short of the other.
**`falling_short_exit`**. All but `Fit`. One sentence, one way, which it both articulates and falls short of.
**`nothing_held_leaves_no_way_things_are`**. If nothing is held and `NoRealityApart`, no way is how things are.
**`nothing_held_exit`**. All but `SomethingHeld`. All predicates constantly false, every condition vacuous. **Forced** as to `IsHowThingsAre`, by the theorem before it; the other constantly false predicates are not forced.
Flags.
- The truth of held sentences is nowhere defined. "Illusion" is only falling short of something, and "true" occurs only in the label `HeldTrue`.
- In every model where the other four hold and `OneWay` fails, there are two distinct ways that are how things are [checked].

**`TruthTalk`**. Sentences with arbitrary `Holds`, `T`, `HeldTrue`.
**`nothing_is_true_does_not_hold`**. If holding implies T, and θ's holding implies nothing is T, θ does not hold. Uses θ itself. Its hypothesis is one-directional: θ implies nothing is true.
**`error_theory_does_not_hold_if_held`**. Same with "nothing held is T", needing that θ itself is held.
**`unheld_error_theory_is_consistent`**. A model with T equal to `Holds`, θ holding iff nothing held is T, θ holding, θ not held, something held. Two sentences: θ, which holds and is not held; another, which is held and does not hold. Not degenerate, though tiny.
Flag: these show θ does not hold, not that "something is true" is held or known.

**What a reader could wrongly take away.** That "truth is an illusion" is self-contradictory. It is inconsistent only with four other conditions, one of which (`OneWay`) can be avoided by the "every measure" version.

---

## 9. LanguageAndTruth/Dependence.lean

**`Setting`**. Facts; vocabularies; arbitrary `RelativeTo`; `useFact`, giving each vocabulary at most one fact.
**`EveryFactRelative`**: each fact is relative to some vocabulary. **`UseIsFact`**: each vocabulary has a use fact. **`DependsOn x y`**: x is relative to some vocabulary whose use fact is y. **`Grounded`**: that relation is well-founded, ruling out loops and infinite descent both.

**`dependence_conflict`**. The three conditions and one fact are inconsistent.
Flags: nothing about vocabularies is used beyond composition of the two relations. Without a fact all three hold, with no vocabularies either [checked]. "Relative to" is treated as dependence on the use fact: that step is a definition, not a premise. `UseIsFact` is needed only for vocabularies some fact is relative to.

**`exception_exit`**. `UseIsFact`, `Grounded`, not `EveryFactRelative`, some fact. Witness: one fact, relative to nothing. **No fact is relative to anything**, so grounding is vacuous. Not forced: a two-fact model in which one fact depends on the other works [checked].
**`declining_exit`**. `EveryFactRelative`, `Grounded`, not `UseIsFact`. Witness: one fact, one vocabulary with no use fact. Dependence is empty, grounding vacuous. Not forced [checked, same kind of model].
**`circle_exit`**. Both first conditions, not grounded, a fact depending on itself. One fact.
**`regress_exit`**. Both first conditions, not grounded, a numbering that strictly increases along dependence, so no loops. Facts are numbers, n depends on n+1.
Flag: ungroundedness is forced in the last two.

**What a reader could wrongly take away.** That relativism about facts is refuted. Shown: it needs a loop, a regress, or a vocabulary without a use fact. Also that the exits describe interesting positions: the first is a model in which no fact is relative at all.
