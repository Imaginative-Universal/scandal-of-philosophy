# Phase 2: comparison

[checked] = confirmed by a probe that compiles without `sorry` (scratch/Probe.lean: P-numbers up to P13; Probe2.lean: P2c, P14 on; Probe3.lean: Q-numbers). I also re-ran all eight files; the axiom lists the reports cite are right [checked].

# Part A. Statements against claims

## truth

**truth-c1. `fitch` at E = everything; `unrestricted_collapse`. MATCHES, on one reading of the premises.**
- `unrestricted_collapse` is the E = everything instance of `fitch` [checked, P1]; it differs only in needing no excluded middle.
- Premises used and not listed: (1) factivity and distribution hold in EVERY possible situation, not just the actual one. Read as true only of the actual situation, the claim is false: there is an operator that distributes everywhere, is factive at the actual point, makes every truth accepted somewhere, and leaves an actual truth unaccepted [checked, Q8, Q8b]. (2) A proposition is any set of situations, with necessarily equivalent propositions identified. (3) "Could" is an arbitrary relation, "accepted" an arbitrary operator.
- "Already" (temporal) has no counterpart. All three listed premises have one.
- `restriction_blocks_fitch`, `FitchPremises`: not needed for the claim; they are independence results.

**truth-c4. `nihilism_inconsistent`, `nihilism_refutes_both`, `nihilism_entails_everything`. MATCHES.** Capture and "covers every statement" are the hypotheses. The restriction to "ordinary" statements has no formal counterpart; it is met because Lean propositions carry no self-reference. The entry's prose derivation (not q and not not q) is `nihilism_refutes_both`.

**truth-c10. `illusion_conflict`: DIFFERENT.**
- Used and not listed: a sentence does not fall short of what it articulates; at most one way things are; something is held true; every way is articulated by a HELD sentence.
- Listed with no counterpart: "meeting internal standards is being true"; "failing another language's standard is an illusion only if it is a mistake". "Language is the ultimate being" has none either.
- `perspectivist_exit` blocks the inference from two of the theorem's conditions; it does not contain languages or an "ultimate being" (see B1).

**truth-p1. NOTHING BEARS** (textual).

**truth-p2. `lp_nihilism_trivial`. WEAKER than the question.** Negation and T only; semantic, not a derivation; "no statement is true" is a schema. Sufficient condition used: v(T a) = v(a). It can be weakened (see B1, item 3). `lp_nihilism_all_both`, `lp_nihilism_has_model`, `lp_no_explosion` complete it. The ledger's test sentence says the file holds "a derivation"; it holds a result about valuations.

## external-world

**c4. `trace_argument`. WEAKER.** `Lawful` is one-place (no relation to my representations); `Persists` has no time; K is an unstructured proposition; T is a material conditional, and "whose present condition depends lawfully on what happened" has no counterpart; F's stated reasons have none.

**c5. NOTHING BEARS on its key premise** (a belief does not make a judgment responsive). `belief_in_trace_does_not_suffice` formalizes its second objection.

**c7 / p4. `premises_silent_on_space_and_subject`. MATCHES, trivially.** One model serves both cases though the p4 test asks for "one explicit model for each case". Spatial and PartOfSubject occur in no premise.

**c8, c10, p5. NOTHING BEARS.**

**c18. `responsive_needs_retention` / `lost_fact_...`, `relay`, `relay_reading`. MATCHES with extra assumptions.** Not listed: determinism, discrete time, one yes/no fact about moment 0, responsiveness over all starting states, "carried" = the total state determines the fact. "Kant describes one" has no counterpart. Persistence premise is as listed.

**c19. `gap_needs_outer`. WEAKER.** It concludes that two possible histories differ in the second component. Not listed: deterministic, discrete, total state splits exhaustively into two components; the judgment may read either component. K has no counterpart. Responsiveness over all starting states is assumed but not needed: agreement for the two histories in question is enough [checked, Q9].

**p1. `trace_argument` + `belief_in_trace_does_not_suffice`. MATCHES its test**; the replaced premise is not a weakening: neither implies the other [checked, Q11].

**p11. Half.** `relay`, `relay_reading` for the first definition; NOTHING for the second. "Order" of past states is absent.

**p12. `gap_needs_outer`, `gap_is_needed`, `locality_needed_for_gap`, `responsiveness_needed_for_gap`. MATCHES its test.** In all three models the second component is a one-element type.

## language-and-truth

**c2. `illusion_conflict`. MATCHES as the claim is now worded**, slightly weaker/different in two places. The ledger now lists the strong clause (a), "something is held true", one way, and fit. Differences: the claim says how things are is "FIXED BY" what is articulated, the theorem needs only "is articulated by"; the theorem's fit premise covers every articulated way, the ledger's covers "the very articulation that makes it true" (fit for held sentences and actual ways is enough [checked, P8]). Not listed: the illusion thesis covers EVERY sentence held true. "Clark 1990" premise: no counterpart.

**c12 / p2. `hallucination_argument`, `premise_one_exactly`, `acceptable_falsehood_iff`. WEAKER** (conditional core). Mata v. Avianca, "no defender means fluency": no counterpart. p2's definition of acceptability is not given; only a condition on it.

**c13. `discourse_dilemma` + `two_worlds_refute_fixed_by_said`. DIFFERENT / one reading.** "Effect" = supervenience; "language is the ground" = discourse is a function of what is said. Premises 3 and 4 (inquiry includes looking and measuring, which are not sayings): no counterpart. Premise 1 is assumed.

**c17. `self_correction_cost`. MATCHES in substance, slightly WEAKER.** `VerdictsFactive` is imposed for every sentence, including ones the practice never accepted. The claim and its ledger premise speak only of statements accepted earlier. The restricted condition suffices [checked, Q1] and is strictly weaker [checked, Q1b].

**c19. `dependence_conflict`. MATCHES** given one unlisted premise, that there is at least one fact (the empty setting satisfies all three [checked, P13]). Also built in: each vocabulary has at most one fact of use. The ledger's second premise (a series returns or never ends) is not formalized; `Grounded` covers both at once, and `endless_series_from_any_fact` gives the series.

**p3. NOT ANSWERED**, as reported. **p11. Test met literally**: joint inconsistency plus a model for each pair. The question ("the only ways out", including declining) is not answered.

# Part B. Reports against statements

## B1. findings-truth.md

1. "`perspectivist_exit` is a model in which both theses hold ... So as worded, `truth-c10` is contradicted by the model unless the entry's informal reply to the perspectivist is accepted." OVERSTATED. The model has two sentences, both held true under one `HeldTrue` predicate, and two ways that are both the case. It has no languages and nothing that says language is the ultimate being. The language-and-truth report itself says neither form of clause (a) "says that reality depends on language". True instead: the formal counterparts of the two theses are consistent if there are two ways things are; whether that contradicts c10 depends on that translation. The same overreading is in the ledger (truth-c10, first objection: "each articulated in some language ... A machine-checked model ... shows this") and in sections/truth.md ("there are many languages or perspectives ... A machine-checked model ... shows that the combination is consistent").
2. "In one situation the knower knows the strongest truth about that situation and nothing that follows from it. The audit confirmed that a feature of this kind is forced." MISLEADING. Forced: the strongest truth is known everywhere [checked, Q6], so where some truth is unknown, some consequence of it is unknown. NOT forced: "nothing that follows". A three-situation model with factivity, knowability, failure of distribution and an unknown truth has the necessary truth known everywhere [checked, P3].
3. "The result needs 'transparent' in the strong sense that 'it is true that a' has the very same value as a." OVERSTATED. It uses that. It is enough that whenever "not: it is true that a" is assertible, "not a" is [checked, Q10]. That contraposed capture rule is the premise a nihilist has to reject. The report's other sentence is right: both halves of the material T-biconditional do not suffice, even with capture and release as rules [checked, P2c].
4. "truth-c1 as worded matches." Accurate for the class; omits that factivity and distribution must hold in every possible situation (Part A) [checked, Q8].
5. "The same gap is in `language-and-truth-c2`." OUT OF DATE against the ledger supplied: c2 now lists the strong form explicitly, with "Something is held true".
6. "On the stronger reading ... the perspectivist way out is closed." Needs "provided there is some way things are"; without it all is consistent, with things held true [checked, P10]. The other report includes the proviso.

Accurate and checked: the axiom claims, the account of `restriction_blocks_fitch`, the withdrawal about the fourth premise, the excluded-middle paragraph, closure under entailment [checked, Q4], and the forced empty predicate in `capture_needed`. I could not check what file comments say, or `ledger-format.md`.

## B2. findings-external-world.md

No false sentence found about a theorem or model. The relay, erasing system, gap models and `sleeper` are described as they are, and the four limits are real. "Always-wrong judgment is responsive" and "any judgment if the fact never varies" are right [checked, P5, P5b]. The relay retains the fact at every moment, as limit 3 implies [checked, P6].

Small points:
1. "The theorem also assumes responsiveness over all starting states" (c19). True of the statement; the reader should know that it is dispensable [checked, Q9], so it is not a real cost of the argument.
2. "the second component never differs between histories" (three gap models). True, but in each the second component is a type with one element, so it could not differ. Given the clause as stated (all moments including 0) this is forced [checked, Q3]. Not said.
3. c4 "weaker ... for the reason given under Part 1": the table names only the one-place `Lawful`. T's temporal content and its "depends on what happened" are also missing (the paragraph above the table partly says so).

## B3. findings-language-and-truth.md

1. "The premise the entry has not named" (heading); "So `c2` needs one of two repairs"; "A second premise is also unlisted: something is held true." FALSE of the ledger supplied. c2 names the clause "in its strong form: every way things are is articulated by some statement that the community holds true", lists "Something is held true", and has an objection about the weak form. 
2. "The entry's prose has the same gap where it says the first way out 'keeps a reality that no language articulates'." FALSE of the section supplied: the quoted words do not occur in it [checked by search]. It now says the first way out "keeps a way things are that differs from everything the community holds true", and covers the unaccepted-sentence case.
3. "It is the position that there is no fact about which vocabulary is in use, which in the entry is the conclusion of Kripke's skeptic." (`no_fact_of_use_exit`) FALSE of the witness. In the model one vocabulary's being in use IS a fact, and a fact depends on it; only the second vocabulary lacks a fact of use. The report's own table says so. The model denies "every relevant vocabulary has a fact of use"; it does not assert that none has. The skeptic's position (no vocabulary has one) contains no dependence at all [checked, Q5], so the revision that gave the model a dependence took it away from the position it is said to be.
4. "The cost theorem is stated with the conditions of `c17` and nothing more"; "the theorem now matches the wording of `c17`"; "Both extras are gone". SLIGHTLY FALSE. Condition 3 still binds verdicts on sentences the practice never accepted; c17 speaks of "such later verdicts" on something it accepted. A strictly weaker condition is enough [checked, Q1, Q1b]. `unrevising_exit` satisfies condition 3 non-vacuously only through a verdict on a never-accepted sentence.
5. "there is no way things are, so the other four conditions hold vacuously. `nothing_held_leaves_no_way_things_are` shows that this is forced." OVERSTATED. Forced: no way things are, hence conditions 1, 2 and 4 are empty. Condition 3 ranges over all ways and need not be empty: a model with nothing held, real articulation and real falling short exists [checked, Q2].
6. "Such a series either returns to a fact it has passed, which is a circle, or never does, which is a regress." True, and not a result in the file; the paragraph reads as if it were part of the theorem.
7. "`p11` meets its literal test with that gap." Fair for the test. It should add that the question's "only ways out" is not shown.

Accurate: all descriptions of the witnesses in the five-row table except item 5's vacuity remark, the `weak_clause_is_not_enough` account, Part 2, Part 3 (long run), Part 4, and the statement that p3 is not answered.

## B4. formal-README.md

1. `Dependence.lean`: "Four models, one for each way out." MISLEADING. Two (`circle_exit`, `regress_exit`) deny the same condition, and the entry's fourth way out in p11, declining the question, has no model. The need for at least one fact is not mentioned.
2. `Nihilism.lean`: "In the three-valued logic LP with a fully transparent truth predicate, it holds only where every statement is both true and false." True of the file's language of atoms, negation and T. The limit is not stated here; LP proper has conjunction and disjunction.
3. "consistent without it": the model is the empty truth predicate; not said. (Forced.)
4. `Acceptance.lean`: "No practice can have all of these: ... its later verdicts on earlier times are correct." Accurate to the Lean; broader than c17, as in B3.4.

The remaining rows for the eight files are accurate. The `TranscendentalArguments.lean` row could not be audited: the file was not supplied. "Each file opens with a comment" and the build script claims could not be checked (comments removed).

## B5. formal-AUDIT.md

1. "`Acceptance.lean`: self-correction and the condition on verdicts now match the entry's claim". Self-correction does. The verdict condition is still broader (B3.4).
2. "`Dependence.lean`: ... models that contain a dependence, a renamed second way out": true; omits that the renamed model does not model the position the report assigns to it (B3.3).
3. "What has not been audited" is correct as a list, and all listed items hold up: `weak_clause_is_not_enough`, the new `skeptical_exit`, `endless_series_from_any_fact` and time-dependent `LocalInTime` state what is said of them.

Its history of the earlier audits could not be checked and I did not try.

## B6. essay-pilot-section.md

1. "the theorem applies as Fitch stated it." OVERSTATED. With propositions as sets of situations, distribution gives closure under entailment [checked, Q4], which the truth report says is "more than Fitch assumed". The essay does not mention it.
2. "Suppose ... that whatever is accepted is true". The theorem needs this in every possible situation. On the actual-only reading the stated theorem fails [checked, Q8].
3. "Anyone who holds that truth is whatever a community could come to accept has three options". The file shows the listed conditions conflict with an unaccepted truth; it does not show that these options exhaust the field. The entry itself lists others (Edgington's reading of the principle, a finer notion of proposition). "The result bears on" is fair; "has three options" is not from the file.

The rest of the Lean descriptions (cost theorem, stage model, two models, what is not shown about classical logic) are accurate.

## B7. Entry text out of step with the files (not reports, noted because supplied)

- truth.yml truth-c1, first objection, and sections/truth.md still say the formalization "treats a proposition as any set of possible situations", is "being rewritten", and has a degenerate model. The rewritten file still treats propositions that way; it is no longer awaiting a rewrite.
- The same section and objection 4 say that in intuitionistic logic the derivation "stops one step short", with no mention that in this encoding the unrestricted collapse needs no excluded middle.
- truth-p2's wording has not taken up the transparency limit that the report asks for.

## Important omissions across the reports

1. Factivity and distribution are required in all possible situations (truth-c1; report and essay).
2. The perspectivist model has one community's worth of holding-true, not several languages.
3. `no_fact_of_use_exit` contains a fact of use.
4. The contraposed capture rule, not value identity, is what makes nihilism trivial in LP.
5. In the gap models the "rest" is a single point, necessarily.
6. `discourse_dilemma`: something that fixes truth always exists, namely the complete situation itself [checked, P11], so the second horn is never empty and says nothing about practice or inquiry.
7. In `restriction_blocks_fitch` knowability is met by a late stage that knows every truth of the class; no partial knower is modeled.
8. `idealist_exit` has no held sentence illusory; giving up condition 1 is compatible with some being so [checked, P23].
9. `lp_nihilism_all_both` and `lp_nihilism_has_model` (the only nihilist valuation calls everything both) are absent from findings-truth.md, though the README states the first.
