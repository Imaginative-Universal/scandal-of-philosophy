# Phase 1: blind back-translation

Written before opening phase2/. "[checked]" means confirmed with a Lean probe (scratch/Probe.lean, scratch/Probe2.lean). "Forced" / "avoidable" refers to degeneracy of a witness. The scratch copies are byte-identical to lean/ [checked].

## Fitch.lean

- **Proposition W**: a predicate on an arbitrary type W ("worlds"). Extensional: propositions true at the same points are identical (via propext/funext).
- **Knowledge W**: an operator K on predicates such that (factive) K p at w implies p at w, and (distrib) K(p and q) at w implies K p and K q at w. Nothing about agents, evidence, justification, or closure. K may be constantly false or the identity.
- **Knowable R k E**: every p in class E, wherever true at w, is K'd at some R-related v. R is arbitrary: no reflexivity, no link to possibility or time. The K at v is of the same predicate p.
- **FitchClosed k E**: if p is in E then "p and not-K p" is in E.
- **AllKnown k E**: every p in E is K'd wherever it is true.
- **no_known_unknown_truth**: "p and not-K p" is K'd nowhere.
- **fitch_weak**: with E Fitch-closed and Knowable, truth of p in E gives not-not-K p.
- **fitch**: same, with K p (classical).
- **collapse**: for p in E, p holds at w iff K p holds at w. Immediate from `fitch` plus factivity.
- **stageK / stageKnowledge**: four points (fact bit, stage bit). K p holds at (f, late) iff p holds at both stages of f; or anywhere if p holds everywhere. So the early stage knows only necessities; the late stage knows everything that is stage-invariant.
- **AboutFacts p**: truth of p does not depend on the stage bit.
- **restriction_blocks_fitch**: for this ONE four-point model: every AboutFacts truth is K'd at some point with the same fact bit; not all are K'd where true; AboutFacts is not Fitch-closed; "True" is K'd everywhere. A single model, not a general theorem that restriction works, though the name reads as one. The witness is not vacuous, but the late knower is omniscient about the class: knowability is satisfied by one ideal stage.
- **unrestricted_collapse**: if every predicate whatsoever is Knowable then every truth is K'd. It is just `fitch` at E = everything (closure is then trivial) [checked: P1]; the new content is a proof without the axiom of choice, using the maximally specific predicate "x = w" and extensionality.

Flags: `fitch`'s hypotheses are jointly satisfiable only where K is truth on E (that is the theorem); identity K satisfies them [checked: P1b]. "Knowable" carries no modal content beyond "some related point".

## FitchPremises.lean

- **Factive, Distrib**: the two Knowledge fields as separate predicates. **Knowable, AllKnown**: Fitch.lean's notions with E = everything.
- **agrees_with_fitch**: bookkeeping: these definitions match the earlier ones.
- **factivity_needed**: there is an operator on Bool-predicates that distributes, makes every truth K'd somewhere (R total), is not factive, does not K every truth, and never K's both p and not-p at one point. Witness: K p at w := p at the OTHER point. Each point has exactly the other point's truths. Non-vacuous, but it is "belief" that is right about the wrong world; no contingent-truth tracking.
- **distribution_needed**: there is a factive operator, every truth K'd somewhere, not distributive, not everything K'd. Witness: omniscient at `true`; at `false`, K's p only when p is exactly the predicate {false}. At `false` it does not K the trivial truth. That oddity is avoidable: a three-point operator with the same features K's "True" everywhere [checked: P3].

Flags: both show independence only with R the total relation and E everything. "Needed" means "cannot simply be deleted", not that no weaker condition would do.

## Nihilism.lean

- **nihilism_inconsistent**: no T on Lean's Props satisfies both "p implies T p for all p" and "T p for no p". One-step: apply both to True. Trivial.
- **nihilism_refutes_both**: the same hypotheses give not-q and not-not-q. The hypotheses are contradictory, so this has no more content than the previous one (though the proof does not go through ex falso explicitly).
- **nihilism_entails_everything**: same hypotheses give q and T q for any q: plain explosion from the first theorem.
- **capture_needed**: the constantly false T satisfies "nothing is T" and, vacuously, "T p implies p". The witness is forced: "nothing is T" leaves only the constant-false T.
- **Val, neg, des, neg_neg**: three values t, b, f; negation swaps t/f and fixes b; designated = t or b; double negation is identity.
- **Sent**: atoms, negation, tr. NO conjunction, disjunction, conditional, quantifier, or self-reference.
- **Model**: a valuation with v(not a) = neg v(a) and v(tr a) = v(a), i.e. fully transparent truth.
- **Nihilism M**: every sentence "not tr a" is designated. A schema over all sentences, not a sentence of the language.
- **lp_nihilism_trivial**: then every sentence is designated.
- **lp_nihilism_all_both**: indeed every sentence has value b.
- **lp_nihilism_has_model**: the all-b valuation. Degenerate, but forced (previous theorem).
- **lp_no_explosion**: a valuation with atom 0 both-valued and atom 1 false: "atom 0", "not atom 0" designated, atom 1 not. Nothing to do with Nihilism.

Flag (important): the triviality result rests on value-identity v(tr a) = v(a), which is much stronger than the premise "capture" of the first theorems. With capture only (a designated implies tr a designated) there is a Nihilism valuation in which atom 0 is undesignated [checked: P2]. Release only: likewise [checked: P2b]. Even capture AND release AND the designated material biconditional "tr a iff a" for every a, together with Nihilism, do not force triviality [checked: P2c; valuation: tr a = f if a = f, else b]. So the result is about transparent truth, not about "T-schema in LP". Also "LP" here is a negation-and-T fragment.

## ExternalWorld/Trace.lean

- **Reading**: a type of things with four unrelated predicates (Rep, Persists, Lawful, BeliefInTrace) and one bare proposition KnowsPastOrder. No time, no knower, no content for "past order", no law.
- **IsTrace**: Persists and Lawful. **K**: the bare proposition. **T**: K implies there is an x that Persists and is Lawful. **F**: nothing Rep is a trace. **TBelief**: K implies some Rep thing has BeliefInTrace. **Conclusion**: some x is not Rep, Persists, is Lawful.
- **trace_argument**: K, T, F give Conclusion. Modus ponens plus one instantiation. Nothing says the x lies outside a subject or in space.
- **conclusion_iff_trace_exists**: given F, Conclusion iff some trace exists. So K and T contribute nothing but the existence of a trace.
- **belief_in_trace_does_not_suffice**: a model with K, TBelief, F, not Conclusion. One thing, Rep, nothing persists or is lawful, so F holds vacuously of traces. No trace is forced: (F and a trace) gives the Conclusion. The one-element domain and total Rep are avoidable.
- **K_cannot_be_dropped**: KnowsPastOrder := False, so T holds vacuously. Forced. **T_cannot_be_dropped**: K true, no trace: forced that there is none. **F_cannot_be_dropped**: one thing which is Rep and a trace; forced that every trace is (not-not) Rep [checked: P20]. These are the routine countermodels to a three-step propositional inference.
- **Item**, **premises_silent_on_space_and_subject**: three things: impression (Rep), body (Spatial), process (the only trace, PartOfSubject, not Spatial, not Rep). K, T, F hold. Since Spatial and PartOfSubject are fresh predicates occurring in no premise, this only records that the premises do not mention them.
- **Dynamics**: for each initial state a, a sequence of states, with state a 0 = a. Deterministic; the entire history is a function of the initial state.
- **Correct d F J k**: J of the state at time k iff F of the INITIAL state. J may be any predicate of the total state; no judging subject.
- **Responsive d F J k**: if J agrees on two histories at k then F agrees on them. Very permissive: an always-wrong J (J iff not F) is Responsive, and for a constant F every J is [checked: P5, P5b].
- **correct_is_responsive**: Correct implies Responsive.
- **LocalInTime**: next state is a function of the present state and the clock index.
- **Retains d F j**: equal states at j imply F agrees. Equivalent to "some predicate of the state at j is Correct" [checked: P4]. It is information in the total state; it says nothing of any THING persisting.
- **local_agreement**: under locality, histories that coincide at j coincide afterwards.
- **responsive_needs_retention**: locality + Responsive at k gives Retains at each j up to k. **lost_fact_admits_no_responsive_judgment**: its contrapositive.
- **erasing_system**: Bool state set to false from step 1. The initial bit is lost, so no J is Responsive from 1 on. The first two conjuncts already give the third by the previous theorem.
- **locality_cannot_be_dropped**: a state sequence a, false, a, a...: Correct at 2, not Retained at 1, and not local.
- **ResponsiveOn / RetainsOn / responsive_needs_retention_on**: the same restricted to histories in a class C. If C contains no two histories that differ in F, both sides are vacuous.
- **World**: a local Dynamics plus things, which exist in states, carry one Bool each, and jointly determine the state (`ext`: no information outside the things). **ExistsAt**; **Persists**: exists at two different times.
- **relayWorld**: state (i, v); at each time exactly one thing, number i, bearing v; next state (i+1, v). **relayFact**, **relayJudgment**: both are "the bit is true", i.e. the same predicate.
- **relay**: judgment Correct at every time; exactly one thing at each time; states always change; no thing exists at two times. Non-degenerate but tiny: the fact is one bit, not an order of events. The bit itself is constant forever, so information is retained at every time [checked: P6].
- **relay_content_is_constant**: the content of whichever thing exists at n equals that of the first thing. True by unfolding. So something (a value) does stay the same though no thing does.
- **relayReading / relay_reading**: put the relay into Reading, with Lawful always true and KnowsPastOrder := "the judgment is Correct at every time". For ANY Rep: K and F hold, T and Conclusion fail. F holds vacuously because nothing persists; hence it holds even if Rep is everything or nothing. "Past order" is here one bit about the initial state, and knowledge is mere correctness.

## ExternalWorld/Gap.lean

States are pairs in M x E. "M is representations, E everything else" is only a reading; E could be anything, including unconscious parts of a mind.

- **RepsRetain d F j**: equal first components at j imply F agrees.
- **gap_needs_outer**: local, some J Responsive at k; at j up to k two histories have the same first component but differ in F. Then their second components at j differ. A comparison between two possible histories; it asserts nothing about persistence, space, or causation by E. The judgment is used only to get retention: bare Retains gives the same conclusion [checked: P18]. J may read E directly.
- **only_representations_leaves_no_gap**: if E has at most one element then the first component alone retains F at all j up to k.
- **gap_is_needed**: E = Unit, M = (bit, counter): local, Responsive at all k, first component retains always, never the same state twice, E never varies. Says: responsiveness without a gap needs no E. The name could suggest a uniqueness/necessity theorem; it is one model. J = F = the bit.
- **locality_needed_for_gap**: E = Unit; at step 1 all is (false, ()), at step 2 the initial state returns: Responsive at 2, gap at 1, E does not vary. The statement does not itself say the dynamics is non-local, but that follows [checked: P7].
- **responsiveness_needed_for_gap**: E = Unit, everything erased at step 1; local, gap at 1, no E difference, no Responsive judgment at any k >= 1.
- **sleeperStep / sleeperRun / sleeper**: M = E = Option Bool. (some v, _) -> (none, some v) -> (some v, some v). There are F, J with J Responsive at 2, and two histories with blank equal first components at 1, differing in F, and differing in second component. So the hypotheses of gap_needs_outer are satisfiable. It is non-vacuous. The first component is blank again at step 3 [checked: P17]; "asleep" alternates.

## LanguageAndTruth/Acceptance.lean

- **hallucination_argument**: if some s is Acceptable and not True then True and Acceptable are not coextensive. One line; the premise is the negation of half the biconditional.
- **premise_one_exactly**: if True iff D pointwise, then (A implies True) iff (A implies D). Substitution of equivalents. "exactly" has no further content.
- **acceptable_falsehood_iff**: likewise: (some A not True) iff (some A not D).
- **Practice**: sentences; Accepts at a time; TrueAt a time; wasNotTrue t s, an arbitrary function giving a sentence. No meaning is imposed on it.
- **AcceptedIsTrue**: accepted at t implies TrueAt t. **Reduction**: TrueAt t iff accepted at t (same time index). **SelfCorrects**: something accepted at t, and later the sentence wasNotTrue t s accepted. It does NOT require s to have been dropped. **Revises**: the same with s no longer accepted. **VerdictsFactive**: if wasNotTrue t s is TrueAt a later time then s was not TrueAt t.
- **reduction_gives_accepted_is_true**, **revises_gives_self_correction**: projections.
- **self_correction_cost**: AcceptedIsTrue, SelfCorrects, VerdictsFactive are inconsistent. Uses only half of Reduction.
- **timeless_reduction_forbids_change**: if one timeless True is coextensive with acceptance at each time, acceptance never changes.
- **Sent, realTrue, revises**: base is false; "wasNot n s" is true iff s is not true, whatever n is (the index is idle). Accept only base at 0; only "wasNot 0 base" after.
- **revises_corrects_itself**: that practice revises.
- **realist_exit**: revises, factive, not AcceptedIsTrue. Factivity is definitional there and truth is time-independent.
- **relativist_exit**: truth := acceptance; Reduction, Revises, not VerdictsFactive.
- **unrevising_exit**: Reduction, factive, never SelfCorrects, though from time 1 it accepts "base was not true at 0" (never having accepted base). The factivity condition has a non-vacuous instance here. No sentence other than that one is ever accepted.
- **EventuallyAccepted**, **long_run_reduction_is_consistent**: a practice where TrueAt = permanently accepted from some time on, Revises, factive, not AcceptedIsTrue. Acceptance is DEFINED from the truth predicate after time 0, so coincidence is built in; every non-base truth is a verdict; the only error ever is base at time 0. A consistency result only.
- **FixedBy IsTrue disc**: worlds with the same disc agree on all truths. **SettledBySaid said disc**: disc is a function of said.
- **fixed_by_something_said_iff**: truth is fixed by some said-determined quantity iff it is fixed by what is said. Immediate (take disc = said; compose).
- **discourse_dilemma**: contrapositive: if truth is not fixed by what is said, nothing that fixes truth is a function of what is said. Such a disc always exists trivially (the world itself) [checked: P11].
- **two_worlds_refute_fixed_by_said**: unfolding of the negation of FixedBy.

## LanguageAndTruth/Illusion.lean

- **Frame**: sentences, ways, and unconstrained IsHowThingsAre, FallsShort, HeldTrue, Articulates.
- **Illusory s**: s falls short of SOME way things are. **TruthIsIllusion**: every held sentence is Illusory. **NoRealityApart**: every way things are is articulated by some sentence. **NoRealityApartFromHeld**: by some held sentence. **Fit**: whatever articulates a way does not fall short of it (all ways, also those that are not how things are). **OneWay**: at most one way things are. **SomethingHeld**. **IllusoryByEveryMeasure**: falls short of every way things are (vacuous if there are none). **TruthIsIllusionByEveryMeasure**: every held sentence is.
- **strong_clause_gives_weak**: projection.
- **illusion_conflict**: TruthIsIllusion, NoRealityApartFromHeld, Fit, OneWay, SomethingHeld are jointly inconsistent. Fit is stronger than needed: it suffices for held sentences and actual ways [checked: P8].
- **weak_clause_is_not_enough**: with NoRealityApart in place of the held version there is a model: one held sentence falls short; an unheld one articulates.
- **skeptical_exit**: TruthIsIllusion etc., NoRealityApart fails: the actual way is articulated by nothing. One sentence, which articulates only a non-actual way.
- **idealist_exit**: no illusion: the one held sentence articulates the one way. It denies "ALL held are illusory"; a model with some held sentence illusory also exists [checked: P23].
- **perspectivist_exit**: two ways, both how things are; two held sentences, each articulating one and falling short of the other.
- **falling_short_exit**: one sentence that both articulates and falls short of the one way. Extreme but consistent.
- **nothing_held_leaves_no_way_things_are**: with the strong clause and nothing held, there is no way things are.
- **nothing_held_exit**: nothing held, no way things are, everything vacuous. Emptiness of held and actual ways is forced (previous theorem); TruthIsIllusion and OneWay then hold automatically [checked: P22].
- **illusion_by_every_measure_conflict**: with the "every measure" reading, the strong clause, Fit, and at least one way things are: contradiction. OneWay and SomethingHeld are not used; the existence of a way things are is, and cannot be omitted: otherwise consistent even with something held [checked: P10].
- **TruthTalk**: sentences with Holds, T, HeldTrue, unconstrained.
- **nothing_is_true_does_not_hold**: if holding implies T, and theta's holding implies nothing is T, theta does not hold. Uses capture only at theta [checked: P9].
- **error_theory_does_not_hold_if_held**: same with "no held sentence is T", if theta is itself held.
- **unheld_error_theory_is_consistent**: two sentences; the error theory holds and is T, unheld; the other is held and does not hold. T coincides with Holds. Two-sentence model; the only truth is the error theory itself. No negation or other structure on sentences.

## LanguageAndTruth/Dependence.lean

- **Setting**: facts, vocabularies, RelativeTo, and useFact assigning each vocabulary at most one fact. **EveryFactRelative**: each fact is relative to some vocabulary. **UseIsFact**: each vocabulary that some fact is relative to has a use-fact. **DependsOn x y**: y is the use-fact of some vocabulary x is relative to. Dependence is DEFINED this way, so "relativity is dependence on use" is built in, not proved. **Grounded**: dependence is well-founded (no circles, no endless descent).
- **every_fact_depends**: composition of the first two.
- **dependence_conflict**: with at least one fact, the three conditions are inconsistent. The need for a fact is real: the empty setting satisfies all three [checked: P13].
- **endless_series_from_any_fact**: the first two conditions give an infinite dependence sequence from any fact; terms need not be distinct (it may be a loop).
- **exception_exit**: two facts; one relative to a vocabulary whose use-fact is the other, which is relative to none.
- **no_fact_of_use_exit**: two facts, each relative to its own vocabulary; one vocabulary has no use-fact.
- **circle_exit**: one fact depending on itself. The shortest circle.
- **regress_exit**: facts are numbers, n depends on n+1; the strict numbering rules out circles.

## Likely to mislead by name

1. `Knowledge`, `Correct`, `KnowsPastOrder`, `HeldTrue`: no epistemology; in relay "knowledge of past order" is a bit that is copied.
2. `lp_nihilism_*`: needs transparent T by value identity, not the T-schema.
3. `*_needed`, `*_cannot_be_dropped`: single countermodels.
4. `Rep`/`E`, "outer": E is just a second coordinate.
5. `Responsive` includes systematically wrong judgment.
6. `wasNotTrue`: an arbitrary function; its negative meaning enters only through VerdictsFactive.
