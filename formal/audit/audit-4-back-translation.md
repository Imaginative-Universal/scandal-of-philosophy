# Phase 1: blind back-translation (written before anything in phase2 was opened)

Probes cited as `P.x` are in /tmp/audit4/scratch/Probe4.lean, which compiles. "Axioms" is the output of `#print axioms`.
Verdict words: TRIVIAL (unfolding or one-step logic), VACUOUS, DEGENERATE (with witness), SUBSTANTIVE.

## Fitch.lean (imported; definitions only)
Propositions are arbitrary predicates on worlds `W` (coarse-grained). `Knowledge` packs an operator K with factivity at every world and distribution over conjunction at every world (one direction). No closure, no positive knowledge, no knower. `Knowable R k E`: every E-proposition true at w is known at some R-related v. `unrestricted_collapse` gets full collapse with no classical axiom beyond propext by using the world-proposition {w}.

## FitchPremises.lean
- `Factive K`: for all p, w: K p w → p w. `Distrib K`: for all p, q, w: K(p∧q) w → K p w ∧ K q w. `Knowable R K`: for all p, w with p w there is v with R w v and K p v. `AllKnown K`: every truth at every world is known at that world. All for unrestricted p.
- `agrees_with_fitch`: for any R and any `Knowledge` k, its operator is Factive, Distrib, and the two unbundled notions agree with Fitch.lean's with E := everything. TRIVIAL bookkeeping. No axioms.
- `factivity_needed`: there is K on the two-world type with Distrib, everything true somewhere known somewhere (R total), not Factive, not AllKnown, and never K p and K ¬p together at a world. Witness: K p w := p(other world); the knower at each world "knows" exactly the truths of the other one. Non-degenerate, but a philosopher would call the operator belief, not knowledge (necessarily so: factivity is what is dropped). ONE MODEL shows the other two premises do not suffice. No axioms.
- `distribution_needed`: K on two worlds, Factive, Knowable (R total), not Distrib, not AllKnown. Witness: at `true` all truths are known; at `false` the only thing known is the single proposition {false}. So at `false` the subject knows the maximally specific truth and none of its consequences, not even the tautology. Non-vacuous. ¬Distrib is forced by the rest, since the three premises collapse. One model. Axioms propext, choice, Quot.sound (uses excluded middle on p true).
- `factivity_everywhere_needed`: K on two worlds, Distrib, Knowable (R total), factive AT WORLD `false` (K p false → p false for all p), and not every truth at `false` is known at `false`. Witness: at `false` only propositions true at both worlds are known; at `true` a proposition is "known" iff it is true somewhere.
  * What is shown: factivity at the world of evaluation alone does not give omniscience at that world. NOT shown: that factivity is needed at *every* world. The name overstates: factivity at the worlds reachable from w suffices for collapse at w (`P.local_collapse`), so what is needed is factivity where the knowing happens.
  * DEGENERACY: the operator at `true` holds both {false} and its negation (`P.authors_inconsistent`). Unlike `factivity_needed`, the statement has no consistency clause and could not have one with this witness. Is it forced? On Bool yes: adding consistency makes the subject omniscient at `false` (`P.bool_forces`). In general no: on Nat an operator with every listed property and consistent everywhere exists (`P.consistent_variant`: at n+1 one "knows" exactly the truths at n; at 0 only what holds everywhere). So the inconsistency is an artefact of the two-world carrier.
  * No axioms.

## Nihilism.lean
Part 1 (T : Prop → Prop, over Lean's own propositions).
- `nihilism_inconsistent`: p→Tp for all p, and ¬Tp for all p, give False. TRIVIAL one-step, no truth-functional assumption; intuitionistic.
- `nihilism_refutes_both`: same premises give ¬q and ¬¬q. `nihilism_entails_everything`: same premises give q ∧ Tq. Both redundant given the first (ex falso), though `refutes_both` proves its conclusion without ex falso.
- `capture_needed`: there is T with nothing true and Tp→p for all p. Witness: T constantly False. One model; the witness is nihilism itself. Failure of capture is not stated but follows. Release holds only because its antecedent is never met.
No axioms for these.

Part 2 (LP valuations). `Val` t/b/f, `neg` the usual, `des` true for t and b. `Sent`: atoms, negation, truth ascription. No conjunction, conditional, quantifier or self-reference in the language, so nihilism is a schema, not a sentence.
- `Model`: valuation with negation compositional and v(Ta)=v(a) (full transparency). `Nihilism M`: ¬Ta designated for every a.
- `lp_nihilism_trivial`: in a Model with Nihilism every sentence is designated. `lp_nihilism_all_both`: every sentence is exactly b. The second makes the first redundant.
- `lp_nihilism_has_model`: a nihilist Model exists. Witness: everything b. DEGENERATE but forced, by the previous theorem.
- `lp_no_explosion`: some Model has atom 0 and ¬atom 0 designated and atom 1 not. Fair: standard LP.
- `Valuation`: only negation constrained. Ta may take any value whatever. `Valuation.Nihilism`: as before. `Valuation.DenialRule`: for each a, IF ¬Ta is designated in this valuation THEN ¬a is. This is a condition on a single valuation (local designation preservation). It is the contraposed capture rule, not capture (a ⊢ Ta).
- `lp_one_rule_suffices`: DenialRule and Nihilism make every sentence b. SUBSTANTIVE but short. Under nihilism the rule's antecedent is always met, so the rule just says "every negation is designated" (`P.rule_under_nihilism`); all the work is ¬c and ¬¬c. "Suffices" is about this rule. It is NOT true of the positive rule: a nihilist valuation exists that satisfies a ⊣⊢ Ta both ways and ¬a ⊢ ¬Ta, with atom 0 not designated (`P.positive_rules_not_enough`).
- `transparency_gives_rule`: every Model satisfies DenialRule. TRIVIAL. With it `lp_nihilism_all_both` is a corollary of `lp_one_rule_suffices`.
- `Val.or` is max, `Val.imp x y` = ¬x ∨ y; operations on values, not connectives of the language.
- `lp_material_conditionals_not_enough`: some Valuation has Nihilism, both material conditionals Ta⊃a and a⊃Ta designated for all a, and atom 0 not designated. Witness: atoms f, negation compositional, EVERY truth ascription b. So in the witness Ta is itself designated for every a: the nihilist there holds of every sentence that it is true and that it is not. Partly forced: with the conditional and nihilism, whenever a is t, Ta is b (`P.glut_forced`), and for each c one of c, Tc, T¬c is b (`P.glut_forced'`). Blanket gluttiness of all ascriptions is not forced. Release is automatic under nihilism (`P.release_auto`). One model; result is about non-triviality, not consistency.
Axioms: propext for the LP items, none for Val.neg_neg.

## TranscendentalArgumentsClassical.lean
Definitions duplicate TranscendentalArguments.lean: `Valid` P⊆Q; `WeakeningSituation`: some world with P, belief in Q, and Q false; `CannotBeFalselyBelieved`: Bel Q w → Q w everywhere (positive form); `Error`: some false proposition is believed; `Diverge`: some proposition is true and not believed or false and believed; `Coincide`: true iff believed for every p. `Bel` is an arbitrary operator: no closure, consistency or rationality.
Constructive section (all no axioms, all W):
- `no_weakeningSituation_iff_not_false`: given P ⊆ Bel Q, no weakening situation iff Q is not false (¬¬Q) at every P-world. TRIVIAL currying.
- `..._for_any_premise_iff_not_false`: no weakening situation for any P iff belief in Q implies ¬¬Q. TRIVIAL.
- `error_not_false_where_believed`, `diverge_not_false_where_believed`: believed error/divergence is not false. The Moore-style self-instance.
- `no_weakeningSituation_for_error/_diverge`: hence no weakening situation, constructively.
- `believed_divergence_excludes_coincide`: believing divergence refutes coincidence, constructively.
Reversals:
- `em_of_not_false_implies_true`: DNE for all p gives EM for all p. Standard.
- `em_of_valid_of_no_weakeningSituation`: if on ONE world, for all Bel, P, Q, modest validity plus no weakening situation gives validity, then EM. Witness: Bel believes everything, P trivially true, Q constant p. Bel is DEGENERATE (believes everything), but this only makes a reversal from a weaker hypothesis easier; it is legitimate.
- `em_of_cannot_be_falsely_believed_of_no_weakeningSituation`: same for the "for any premise" half. Same witness.
- `believer p`: one-world operator that believes q iff (p and q false) or (q ↔ p) or (q ↔ p∨¬p). An artificial operator whose belief state depends on an undecided p; no believer would be recognised in it.
- `error_believer_iff`, `diverge_believer_iff`: Error / Diverge of that believer is equivalent to p∨¬p. `believer_believes_error`: it believes Error.
- `em_of_error_cannot_be_falsely_believed`, `em_of_diverge_...`, `em_of_believed_error_has_another_witness`: if the principle holds for EVERY operator on one world, EM. The last uses only the "another witness" conclusion's first two conjuncts; the inequality is unused.
  All reversals are about the universally quantified principle. For a given Bel for which Error is decidable no classical step is needed (`P.local_dec`). The negative form "there is no world where Error is believed and false" is constructive (`P.negative_form`); only the positive form costs EM.
- Forward `*_of_em` (five): EM gives each principle for every W and Bel.
- `em_iff_error_cannot_be_falsely_believed`: EM iff the Error principle on ONE world. The only packaged biconditional; for the other four the two directions are separate theorems (forward for all W, reverse on Unit). There is no file theorem for the bound/other principles beyond the five.
No theorem here uses any axiom, so the reversals are real over Lean's axiom-free core.

## ExternalWorld/Trace.lean (imported definitions)
`Reading`: types and free predicates; K is an arbitrary Prop. `Dynamics`: a run for every starting state. `Correct d F J k`: for all starts, J at step k iff F of the start. `Responsive`: same J-verdict at k implies same F. `LocalInTime`: next state is a function of time and present state. `Retains`: same state at j implies same F. `World.existsIn` is a free relation, so "persists" depends on a chosen inventory.

## ExternalWorld/Gap.lean (states are pairs M × E; the names "representations" and "outer" are only the first and second coordinate)
- `RepsRetain d F j`: starts whose first coordinates agree at j agree on F.
- `gap_needs_outer`: local dynamics, J responsive to F at k over all starts, j ≤ k, a and b with the same first coordinate at j, F a, not F b: then second coordinates at j differ. SUBSTANTIVE but one step from responsive_needs_retention. Says nothing of persistence, space, or that E is outside the mind: E is just "the rest of the state".
- `only_representations_leaves_no_gap`: if E has at most one element, first coordinates retain F at all j ≤ k. Contraposed special case of the above; also covers empty E vacuously.
- `gap_is_needed`: a local model with E = Unit, J correct (trivially identical to F) at all k, RepsRetain at all j, state never repeats in a run, E never differing. Witness: a Boolean kept plus a counter. Shows without the gap the conclusion fails: one model.
- `locality_needed_for_gap`: E = Unit, responsive at 2, a gap at 1, E never differs. Witness: state is wiped at 1 and restored at 2. ¬LocalInTime is not stated but follows. One model. E = Unit makes the failure automatic; forced for "never differ" up to an E on which nothing depends.
- `responsiveness_needed_for_gap`: E = Unit, local, gap at 1, E never differs, no J responsive at any k+1. Witness: total erasure at step 1. One model.
- `sleeper`: a local model on Option Bool × Option Bool, responsive at 2, with a gap at 1 and differing E. Witness: value moves from first to second coordinate then back. NON-vacuity witness for `gap_needs_outer`; its last conjunct is what the theorem forces. Good.
- `gap_needs_outer_on`: as `gap_needs_outer` with responsiveness only among starts satisfying C, and a, b in C. Strictly more general; `gap_needs_outer` is the instance C = True (`P.outer_from_on`), so redundant given this. C may be as small as {a,b}: all that is used is that a and b get different J at k (`P.pair_form`). Non-vacuous: C a and C b are hypotheses.
Axioms: propext for gap_needs_outer, only_representations, gap_is_needed, gap_needs_outer_on; none for the others.

## ExternalWorld/OrderedRelay.lean
- `OState`: counter × script of coming Booleans × log. `ostep`: counter+1, drop the script's head, put the head (or false if exhausted) on the log. `experienceAt a n`: n-th script entry, false if none. So the "experience" is one Boolean and the whole course of future experience is already in the start state.
- `OrderFact a`: experience is true at 0 and false at 1. `present [] = false`, so "true then nothing" counts as the same fact as "true then false".
- `entry L n`: n-th log entry. `OrderJudgment n s`: log entry n+1 is true and entry n false. INDEXED by n: a different predicate at each time. No single judgment is correct at every n+2, even one that reads the whole state (`P.no_fixed_judgment`); the relay's judgment in Trace.lean was one fixed predicate.
- `past`, `log_is_past` (log at m = past experiences, latest first, on top of the initial log), `entry_of_past`, `counter_at`: bookkeeping lemmas.
- `order_judgment_correct n`: for all starts, OrderJudgment n at n+2 iff OrderFact. SUBSTANTIVE.
- `OExistsIn s x`: x equals the counter. So by definition exactly one thing exists at each time and it is the number of the time. `OPersists a x`: x exists at two different times of the run. `ostate_ext`: same thing and same rest-of-state (script and log) gives same state.
- `ordered_relay`: local; judgment correct at n+2 for all n; some start has the fact and another has the reverse order; exactly one thing at each time; nothing persists; log at n+1 = experience at n on top of log at n.
  * DEGENERACY: "nothing persists" is by stipulation. Any dynamics whatever has it once a clock is added and "things" are clock readings (`P.clock_trick`). The log itself does keep each entry unchanged; if entries are counted as things (position from the bottom, value), they persist in the same dynamics (`P.entry_step`, `P.entries_persist`).
- `orderedReading a Rep`: Thing := Nat, Persists := OPersists a, Lawful := always, KnowsPastOrder := order judgments correct for all n (does not mention a, so it holds of runs in which no order occurred), BeliefInTrace := never.
- `ordered_relay_reading`: for all a, Rep: K and F hold, T and Conclusion fail. F holds because there is no trace at all. Hence the premise T fails. With the log-entries inventory T, F, K and the Conclusion all hold for the same dynamics (`P.other_reading`). So the dynamics does not decide T; the inventory does.
Axioms: order_judgment_correct none; ordered_relay and _reading propext; lemmas none.

## LanguageAndTruth/Acceptance.lean
- `hallucination_argument`: if some acceptable sentence is untrue, truth and acceptability are not coextensive. TRIVIAL.
- `premise_one_exactly`: if truth coincides with D, "A implies truth" iff "A implies D". TRIVIAL substitution. `acceptable_falsehood_iff`: likewise for counterexamples. TRIVIAL.
- `Practice`: sentences, acceptance at times, truth at times, and a function wasNotTrue t s giving a sentence. Nothing ties that function to its name.
- `AcceptedIsTrue`: accepted at t implies true at t. `Reduction`: iff. `SelfCorrects`: s accepted at t, and at some later t' "s was not true at t" accepted. `Revises`: that, and s no longer accepted at t'.
- `VerdictsFactive`: for t<t' and s ACCEPTED at t, if "s was not true at t" is true at t', s was not true at t. Only about sentences once accepted.
- `reduction_gives_accepted_is_true`, `revises_gives_self_correction`: TRIVIAL.
- `self_correction_cost`: AcceptedIsTrue, SelfCorrects, VerdictsFactive are jointly inconsistent. Short, all hypotheses used. Because of the narrowing, given AcceptedIsTrue the third condition says exactly "no accepted sentence is ever later truly called untrue" (`P.vf_iff_under_ait`), and given Reduction it is EQUIVALENT to ¬SelfCorrects (`P.vf_iff_not_sc`). So for a reductionist the three-way choice is two-way: "verdicts are factive" and "never self-corrects" are one condition.
- `timeless_reduction_forbids_change`: truth without time index equal to acceptance at all times makes acceptance constant. TRIVIAL.
- `Sent`, `realTrue` (base false, wasNot = negation, ignoring the time), `revises` (accept base at 0, "base wasn't true at 0" ever after), `revises_corrects_itself`: helper. Axiom propext.
- `realist_exit`: a practice that Revises, VerdictsFactive, not AcceptedIsTrue. Witness: truth timeless and independent; an accepted falsehood corrected. Acceptable instance of fallible realism (tiny).
- `relativist_exit`: Reduction, Revises, not VerdictsFactive. Witness truth := acceptance. ¬VerdictsFactive is forced by the others.
- `unrevising_exit`: Reduction, VerdictsFactive, never SelfCorrects, and some s with "s was not true at 0" not accepted at 0 but accepted at 1. Witness: nothing accepted at 0; afterwards only the sentence "base was not true at 0". VerdictsFactive is VACUOUS here: its antecedent never holds. This is FORCED for every such model by `P.vf_iff_not_sc`; the last clause is an extra about a sentence never accepted. The community changes its mind only by adding, never retracting a view.
- `EventuallyAccepted`, `long_run_reduction_is_consistent`: truth := accepted from some point on; Revises, VerdictsFactive, not AcceptedIsTrue. Witness community accepts exactly the truths from step 1 on, truth being fixed beforehand. Consistency only.
- `FixedBy`, `SettledBySaid` (disc factors through said), `fixed_by_something_said_iff`: truth fixed by something that is a function of what is said iff fixed by what is said. Nearly TRIVIAL. `discourse_dilemma`: contrapositive. `two_worlds_refute_fixed_by_said`: TRIVIAL.
Axioms: propext for realist_exit, relativist_exit, long_run; none otherwise.

## LanguageAndTruth/Dependence.lean
- `Setting`: facts, vocabularies, a relation "relative to", and a partial function from a vocabulary to the ONE fact of its use (none allowed). `EveryFactRelative`: each fact relative to some vocabulary. `UseIsFact`: every vocabulary to which some fact is relative has a use-fact. `DependsOn x y`: x relative to some v whose use-fact is y. `Grounded`: well-founded.
- `every_fact_depends`, `dependence_conflict` (the three with one fact are contradictory), `endless_series_from_any_fact` (first two give an infinite chain, perhaps repeating; axiom choice).
- `exception_exit`: UseIsFact, Grounded, not EveryFactRelative, some dependence. Witness: false depends on non-relative fact true.
- `partialUse`, `some_use_not_a_fact_exit`: EveryFactRelative, Grounded, not UseIsFact, some dependence. Witness: fact false relative to vocabulary false whose use is fact true; fact true relative to vocabulary true whose use is NO fact. Both facts are relative to their vocabularies. So the use of some vocabularies is a fact and of others not.
- `no_use_facts_no_dependence`: if no vocabulary has a use-fact, nothing depends on anything. TRIVIAL.
- `no_use_facts_exit`: one fact, one vocabulary, no use-fact; EveryFactRelative, Grounded, not UseIsFact. Grounded VACUOUS, and forced: with no use-facts any setting is grounded (`P.none_forces`). ¬UseIsFact follows from the rest. The model has relativity without dependence.
- In general, a grounded setting where every fact is relative and there is a fact has a fact relative to a vocabulary with no use-fact (`P.bottom`); not in the file.
- `circle_exit`: one fact depending on itself. `regress_exit`: naturals, n depends on n+1. Not grounded is forced.
Axioms: only choice, for endless_series.
