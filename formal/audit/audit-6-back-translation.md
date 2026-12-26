# Audit 6: blind readings

Two fresh sessions of Claude Opus 5.6 each read one new file with every comment removed, and wrote the texts below. The first read `FitchSentential.lean` as it stood before the audit, with 17 theorems. The second read `ExternalWorld/FreshStart.lean` as it stood before the audit, with 9 theorems, and was given `ExternalWorld/Trace.lean` and `ExternalWorld/OrderedRelay.lean`, also without comments, for their definitions. Both files were revised after these readings, so several theorems criticized here have been replaced and several statements proposed here are now in the files. `AUDIT.md` says what changed.

Paths that begin `/tmp/audit6/` are the auditors' working folders. The Lean they wrote is in `audit-6-probes.md`.

---

# Part A. `FitchSentential.lean`

# Blind statement audit: FitchSentential.lean

Worked from the comment-free Lean only. Probe files are in `/tmp/audit6/fitch/probes/`: `Axioms.lean`, `Universal.lean`, `Vacuity.lean`, `Better.lean`. All four compile without errors. "Accepted" below means the sentence `acc a` is true. "Situation" means an element of `W`.

## A. Definitions

- **`Sent`** (inductive). Sentences built from numbered atoms by negation, conjunction, and a one-place operator `acc`. There is no "possible"/"knowable" operator, no quantifier, and no index for who accepts or when.
- **`Model W`** (structure). A truth relation `holds` between sentences and situations. *Built in:* `not` is classical truth-functional negation and `and` is conjunction, at each situation. *Left open:* the truth of atoms, and the truth of `acc a`, which is entirely unconstrained. It need not depend on what `a` says, only on `a` as a string of symbols. No accessibility relation is in the model.
- **`Factive M`**. At every situation, every accepted sentence is true there.
- **`Distributes M`**. At every situation, if a conjunction is accepted, so is each conjunct. This is one direction only.
- **`Knowable R M`**. For every sentence `a` (including ones containing `acc`) true at a situation `w`, some `v` with `R w v` makes `acc a` true. `R` is any relation at all. The sentence is re-evaluated at `v`: what is accepted at `v` is `a` as it stands at `v`, not "that `a` was true at `w`".
- **`holdsOmniscient`**. A one-situation truth definition: all atoms true, `acc a` true exactly when `a` is.
- **`holdsTwo`**. Two situations. Atom 0 is true at both, the other atoms only at `true`, and `acc a` is true exactly when `a` is.
- **`holdsIgnorant`**. One situation, all atoms true, nothing accepted.
- **`conjOfZero`**. The sentence is atom 0, or built from atom 0 by conjunction alone.
- **`holdsSome`**. One situation, all atoms true, `acc a` true exactly when `conjOfZero a`.
- **`evalD`**. Two situations, Boolean-valued, all atoms true at both. At `true`, accepted = true there. At `false`, accepted = true at `false` and false at `true`.
- **`evalF`**. Two situations, all atoms true. At `true` every sentence is accepted; at `false` none is.
- **`holdsNarrow`**. One situation, all atoms true. The only accepted sentence is atom 0 itself.

## B. Theorems (17)

"Choice" means `propext, Classical.choice, Quot.sound`. "None" means no axioms.

1. **`fitch_conjunction_never_accepted`**. For every `W`, every model on it that is factive and distributes, every sentence `a` and every situation `v`: "`a` and `a` is not accepted" is not accepted at `v`. No relation and no knowability premise. **SUBSTANTIVE.** Axioms: none.
2. **`fitch_weak`**. For every `W`, relation `R`, and model that is factive, distributes and is knowable along `R`, for every sentence and every situation: it is not the case that the sentence is true and unaccepted there. **SUBSTANTIVE.** Axioms: none.
3. **`fitch`**. Same hypotheses and same quantifiers: if `a` is true at `w`, `a` is accepted at `w`. **SUBSTANTIVE.** Axioms: choice. The proof uses classical logic to remove a double negation; that is its only step beyond `fitch_weak`.
4. **`fitch_weak_at`**. For every `R`, model and fixed situation `w`: suppose every situation reachable from `w` is factive and distributes, and every truth at `w` is accepted at some situation reachable from `w`. Then no sentence is true and unaccepted at `w`. Nothing is assumed about unreachable situations, or about acceptance at `w` itself unless `R w w`. **SUBSTANTIVE**, and it implies `fitch_weak` (`weak_from_at`, `Universal.lean`). Axioms: none.
5. **`fitch_at`**. Same hypotheses as 4: every truth at `w` is accepted at `w`. **SUBSTANTIVE.** Axioms: choice.
6. **`premises_have_a_model`**. There are a one-situation model and a relation with Factive, Distributes and Knowable, where atom 0 holds and its negation does not. **DEGENERATE WITNESS.** The witness is `holdsOmniscient` with the total relation on one point. It does prove joint consistency. But on one situation "accepted at some reachable situation" just means "accepted here", so Knowable entails the omniscience conclusion directly for every `R` (`knowable_unit`).
   - Factive: real instances (atom 0 is accepted). Distributes: real instances. Knowable: real instances, but only in the collapsed sense above.
   - Atom 0 true: real. Negation not true: redundant, since it follows from the previous conjunct in every model (`redundant`).
   - Axioms: none.
7. **`premises_have_a_model_with_two_situations`**. There are a model on `Bool` and a relation satisfying the three premises, with atom 1 true and accepted at `true`, and untrue and unaccepted at `false`. **DEGENERATE WITNESS**, in the relation only. The witness is `holdsTwo` with `R` the *identity*.
   - Factive and Distributes: real instances, and acceptance varies between situations.
   - Knowable: has instances, but under identity it is logically equivalent to the conclusion of `fitch` (`knowable_eq`). The second situation does no work in it.
   - The four statements about atom 1: real.
   - Axioms: none.
8. **`knowability_needed`**. Some one-situation model is factive and distributes, and has atom 0 true but unaccepted. The statement mentions neither `Knowable` nor any `R`. **DEGENERATE WITNESS.** The witness `holdsIgnorant` accepts nothing.
   - Factive and Distributes: hold only for want of instances.
   - Last two conjuncts: real.
   - Axioms: none. Item 10 repairs this.
9. **`conjOfZero_holds`**. Every sentence built from atom 0 by conjunction is true under `holdsSome`. **IMMEDIATE** (a short induction; helper). Axioms: none.
10. **`knowability_needed_with_acceptance`**. Some one-situation model is factive and distributes, accepts "p0 and p0" and p0, and has p1 true but unaccepted. **SUBSTANTIVE.** The witness is `holdsSome`.
    - Factive: real. Distributes: real, although every accepted conjunction is a repetition of p0.
    - "p0 accepted": real, but redundant given Distributes and the conjunct before it. Last two conjuncts: real.
    - Axioms: none.
11. **`not_true_iff`**. For each Boolean `b`, `!b` is true iff `b` is not. **IMMEDIATE.** Axioms: none.
12. **`and_true_iff`**. For Booleans, `b && c` is true iff both are. **IMMEDIATE.** Axioms: none.
13. **`evalD_factive`**. In the `evalD` valuation, any sentence accepted at either situation is true there. **IMMEDIATE.** It is about this one valuation. Axioms: none.
14. **`evalD_knowable`**. In the `evalD` valuation, any sentence true at either situation is accepted at one of the two. **SUBSTANTIVE** (a small case analysis; helper). It is about this one valuation. Axioms: none.
15. **`distribution_needed`**. Some model on `Bool` and some relation are factive and knowable; at `false`, "p0 and p0 is not accepted" is accepted, p0 is true, and p0 is not accepted. **SUBSTANTIVE.** The witness is `evalD` with the total relation.
    - Factive: real instances at both situations. Knowable: real, and it uses the second situation (p0, true at `false`, is accepted only at `true`).
    - The three statements at `false`: real. The first and third together show that Distributes fails, though that is not stated.
    - Acceptance here depends only on where a sentence is true, not on its spelling (checked in `Vacuity.lean`).
    - Axioms: none.
16. **`factivity_needed`**. Some model on `Bool` and some relation distribute and are knowable; p0 is true and unaccepted at `false`; "not p0" is accepted but untrue at `true`. **DEGENERATE WITNESS.** The witness is `evalF` with the total relation: at `true` the subject accepts every sentence, contradictions included, and at `false` nothing.
    - Distributes: real instances at `true`, none at `false`. Knowable: real, but trivial, because `true` accepts everything.
    - The four particular statements: real. The last two show that Factive fails.
    - Axioms: none.
17. **`distribution_without_closure`**. Some one-situation model is factive and distributes and accepts p0; p0 and not-not-p0 agree at every situation of that model; not-not-p0 is not accepted. **DEGENERATE WITNESS.** The witness is `holdsNarrow`.
    - Factive: one real instance (p0).
    - **Distributes: holds only for want of instances.** No conjunction whatever is accepted (`narrow_no_conj`).
    - The "for all situations" equivalence ranges over one situation, so it is only sameness of truth value. In this model p0 and p7 are "equivalent" in that sense too. The equivalence does hold in all models (`dn`), but the theorem does not say so.
    - Accepted / not accepted: real.
    - Axioms: none.

**Count:** SUBSTANTIVE 8 (1, 2, 3, 4, 5, 10, 14, 15). IMMEDIATE 4 (9, 11, 12, 13). DEGENERATE WITNESS 5 (6, 7, 8, 16, 17). VACUOUS 0.

## C. Hypotheses of the universal theorems

- **Theorem 1.** Its hypotheses hold together with a limited subject, for example one who accepts what is true in both of two situations (`knowability_needed_two`).
- **Theorems 2 and 3: consistent, but only for omniscient subjects.** Under the three premises, `acc a` and `a` have the same truth value for every sentence and situation (`collapse`). So the subject accepts some sentences and not others, but accepts exactly one of `a` and `not a` every time (`decides`). That is the content of the theorem, not a defect. It means no consistency witness could show an ordinary, limited subject.
- **More than one situation:** yes. The premises also hold with an `R` that never relates a situation to itself and with every two situations differing on some atom (`premises_have_a_model_irreflexive`). So knowability need not be trivially self-supplied.
- **Theorems 4 and 5.** They do not assume factivity at `w`, which suggests a subject who accepts falsehoods at `w`. That cannot happen: factivity at `w` follows from the other hypotheses, without using distribution (`factive_at_derived`). So acceptance and truth coincide at `w` (`collapse_at`).
- **Stronger than the proof needs:** yes. For a given `a` the argument uses each premise at one form only: knowability and distribution for "`a` and `a` is not accepted", and factivity for "`a` is not accepted" (`fitch_instance`). The global forms are the natural ones to state.
- **Possibly unexpected assumptions:**
  - `R` has no conditions, not even reflexivity. `Knowable` itself forces every situation to reach something (`knowable_serial`).
  - `Knowable` covers sentences about acceptance. Restricted to sentences free of `acc`, together with Factive and Distributes, it does *not* yield the conclusion (`restricted_knowability_insufficient`).
  - The sentence is re-evaluated at `v`, as noted in A.
  - Classical negation is built into `Model`. Only `fitch` and `fitch_at` use classical reasoning in the proof.
- **Helpers 9 and 11–14** have satisfiable hypotheses or none.

## D. What the names could suggest wrongly

- **`..._needed`** (four theorems). Each shows that the premise cannot simply be dropped: the other two do not entail the conclusion. None shows that the conclusion *requires* the premise. The conclusion can hold while Factive fails (`conclusion_without_factivity`) or while Distributes fails (`conclusion_without_distribution`). For a reflexive `R`, though, the conclusion does imply Knowable (`converse`).
- **`knowability_needed`** and its companion never mention knowability. That it fails in those models, for every `R`, is a true but unstated consequence (`not_knowable`).
- **`factivity_needed`** could suggest that an ordinary fallible believer escapes the argument. The witness is a subject who accepts everything in one situation and nothing in the other. The stronger reading is true but not shown (see F).
- **`..._with_two_situations`** could suggest that knowability is being tested across situations. With `R` the identity it is not.
- **`distribution_without_closure`** could suggest a subject who distributes over accepted conjunctions yet lacks closure. The witness accepts no conjunction.
- **`fitch`, `fitch_weak`, the `_at` versions, `fitch_conjunction_never_accepted`, `distribution_needed`** (with "needed" read as above) say what their names suggest.

## E. Findings

**SERIOUS**

1. **`distribution_without_closure`: Distributes is satisfied only because no conjunction is accepted.** The theorem exists to show distribution present and closure absent, so the premise with no instances is the one that matters. Demonstration: `narrow_no_conj : ¬ holdsNarrow (.acc (.and a b))` and `narrow_anything` (accepted conjunctions "imply" any proposition), `Vacuity.lean`, accepted by Lean. The claim itself is true and easily repaired: the file's own `holdsSome` model works (`distribution_without_closure'`, `Better.lean`, accepted).

**MODERATE**

2. **`premises_have_a_model_with_two_situations`: `R` is the identity**, which makes Knowable equivalent to `fitch`'s conclusion. Demonstration: `knowable_eq`, `Universal.lean`, accepted. Repairs: the same model with the total relation (`two_total`, `Vacuity.lean`, accepted), or, better, an irreflexive `R` (`premises_have_a_model_irreflexive`, `Better.lean`, accepted).
3. **`factivity_needed`: the witness accepts everything or nothing.** Knowability is met by a situation that accepts contradictions. Demonstration: three `rfl` examples in `Vacuity.lean`, accepted. Repair: `factivity_needed_consistent`, `Better.lean`, accepted.
4. **`knowability_needed`: both premises hold only for want of instances.** Demonstration: the first example in `Vacuity.lean`, accepted. The file already contains the repair, `knowability_needed_with_acceptance`; that one should be cited, not this.

**MINOR**

5. **`knowability_needed` and `knowability_needed_with_acceptance`** do not state that Knowable fails (`not_knowable`, accepted). Both also use one situation, where "accepted somewhere reachable" has no independent meaning.
6. **`distribution_without_closure`**: the "for all situations" equivalence ranges over one situation, so it does not express logical equivalence. An example in `Vacuity.lean` shows p0 and p7 pass the same test (accepted).
7. **`premises_have_a_model`**: one situation, and a redundant last conjunct (`redundant`, accepted). It is sound as a bare consistency proof.
8. **The `_needed` names**: see D. This is a matter of wording in any prose that cites them.
9. **Axiom printout**: the file prints axioms for 12 of its 17 theorems. The five helpers are omitted; I checked them and they use none.

No theorem is vacuous, and none has contradictory hypotheses. The core argument (theorems 1–5) is sound and correctly named.

## F. Statements the file could add (all proved in probes)

- `collapse`, `collapse_at`: under the premises, accepted iff true. `Universal.lean`
- `factive_at_derived`: factivity at `w` is free in the `_at` versions. `Universal.lean`
- `fitch_instance`: the single-instance form of the premises suffices. `Universal.lean`
- `not_knowable`: an unaccepted truth refutes Knowable for every `R`, given the other two premises. `Universal.lean`
- `distribution_without_closure'`: real accepted conjunctions, with the equivalence stated over all models. `Better.lean`
- `factivity_needed_consistent`: a subject who never accepts both `a` and `not a`, and accepts exactly what is true at the other situation. `Better.lean`
- `knowability_needed_two`: two situations, a conjunction of two different sentences accepted, and Knowable stated to fail for every `R`. `Better.lean`
- `premises_have_a_model_irreflexive`: described in C. `Better.lean`
- `restricted_knowability_insufficient`: described in C. `Better.lean`
- `conclusion_without_factivity`, `conclusion_without_distribution`: described in D. `Vacuity.lean`

I have no statement to list as believed true but unproved.

---

# Part B. `ExternalWorld/FreshStart.lean`

# Blind audit of ExternalWorld/FreshStart.lean

Nine theorems: 2 SUBSTANTIVE, 7 IMMEDIATE, 0 DEGENERATE WITNESS, 0 VACUOUS. No SERIOUS finding. All probe statements quoted below were accepted by Lean without `sorry`. Files are in `/tmp/audit6/ew/probes/`.

## A. Definitions

### What the context supplies
- **State.** `OState = Nat × List Bool × List Bool`: a counter, a *script* (experiences still to come, next one first), and a *log* (experiences already had, newest first).
- **`odyn.state a m`** is `orun a m`: start from state `a` and take `m` steps. One step adds 1 to the counter, drops the head of the script, and puts that head on the front of the log. If the script is empty, `false` is logged. After m steps the log is the m experiences since the start, newest first, followed by whatever log `a` already had (`log_is_past`).
- **`fdyn.state a m`** is `frun a m`: the same, except that after the new entry is added, every entry of the log, including the new one, is negated.
- **`experienceAt a n`**: the head of the script after n `odyn` steps, or `false` if the script has run out.
- **`OrderFact a`**: the experience at moment 0 is `true` and the experience at moment 1 is `false`. It is a fact about the first two places of the script in the starting state `a`. It concerns only moments 0 and 1, and it ignores the counter and any log `a` starts with.
- **`entry L i`**: the i-th item of L counted from the front (0 = newest), or `none` if there is no such item.
- **`LocalInTime d`**: there is a step function, possibly different at each moment, such that each state is that function of the state just before. Both rules here use one constant step.
- **`Correct d F J k`**: for *all* starts a, J holds of the state at moment k iff F holds of a.
- **`ResponsiveOn d C F J k`**: for all starts a, b in class C, if J gives the same verdict on their states at moment k, then F has the same truth value for a and b. It fixes one moment k for both histories. It does not say that J's verdict is the right one, and a judgment that is always wrong passes.
- **`OExistsIn s x`**: x equals the counter of s. The counter value is the *only* thing that counts as existing in a state.
- **`OPersists a x`**: the number x is the counter value at two different moments of the `odyn` history from a. The counter rises by 1 each step, so this never happens.

### Target definitions
- **`Fresh a`**: the log component of a is the empty list. It places no condition on the counter or the script. `(17, [true,false], [])` is fresh. "Fresh" means "nothing logged yet", not "counter at 0".
- **`OldestJudgment s`**: with L the log of s, the item at position `length L - 1` is `true` and the item at position `length L - 2` is `false`. When L has two or more items: the oldest item is `true` and the second oldest is `false`. Subtraction is truncated at 0, so for a log of length 1 both clauses read the same item and cannot both hold, and for an empty log both read `none`. The judgment is therefore false whenever the log has fewer than two items. It reads the log and its length only, never the counter or the script.
- **`FlippedOldestJudgment s`**: with L the log and ℓ its length, the oldest item equals `true` negated ℓ times, and the second oldest equals `false` negated ℓ-1 times (`fj k b` is b negated k times). It undoes the negations `fdyn` has applied, using ℓ as the count of them.

## B. Theorems, in order

**1. `past_length`** — For every state a and every m, `past a m` (the list of the first m experiences from a, newest first) has length m. No hypotheses. **IMMEDIATE** (induction along the definition). Axioms: none.

**2. `fresh_log_length`** — For every a with empty log and every m (0 and 1 included), the log after m `odyn` steps has length exactly m. **IMMEDIATE** (from `log_is_past` and 1). Axioms: `propext`.

**3. `oldest_judgment_correct`** — For every a with empty log and every n: `OldestJudgment` holds of the `odyn` state at moment n+2 iff `OrderFact a`. One fixed predicate serves every moment from 2 on. Hypothesis: `Fresh a`. **SUBSTANTIVE**. The proof is short (rewrite the log length to n+2, then use `order_judgment_correct`), but the gain is real: the context file proves that over *all* starts no single predicate is correct at both moment 2 and moment 3. Axioms: `propext`.

**4. `oldest_judgment_responsive`** — For every n, and all a, b with empty logs: if `OldestJudgment` gives the same verdict on the two `odyn` states at the same moment n+2, then `OrderFact a ↔ OrderFact b`. **IMMEDIATE** (from 3). Axioms: `propext`.

**5. `fresh_ordered_relay`** — Four conjuncts. **IMMEDIATE** (a bundle of `ordered_relay` and 3, plus two explicit starts). Axioms: `propext`.
  - (i) `odyn` is local in time. Real: its step is `ostep`.
  - (ii) Theorem 3, for all fresh a and all n. Real instances with both truth values, by (iii).
  - (iii) Some fresh a has the fact, witness `(0,[true,false],[])`. Some fresh b lacks it and has experience `false` at 0 and `true` at 1, witness `(0,[false,true],[])`. Concrete and not degenerate: b has the same two experiences in the opposite order.
  - (iv) For *every* a, fresh or not, and every number x, x is not the counter value at two different moments. This is a negative claim, but it does not hold for want of existents: `ordered_relay` proves exactly one thing exists at each moment. `fresh_ordered_relay` itself does not repeat that conjunct.

**6. `flog_length`** — For every a and m, the log after m `fdyn` steps has length (starting log length) + m. No hypotheses. **IMMEDIATE** (induction). Axioms: `propext`.

**7. `flipped_oldest_judgment_correct`** — For every a with empty log and every n: `FlippedOldestJudgment` holds of the `fdyn` state at moment n+2 iff `OrderFact a`. `OrderFact` is defined through `orun`, but it depends only on a's script, and the script evolves identically under both rules (`fscript`), so this is the right fact. Hypothesis: `Fresh a`. **SUBSTANTIVE**. Axioms: `propext`.

**8. `trace_need_not_be_spatial`** — There are a reading r and two predicates `Spatial`, `PartOfSubject` on its things such that K, T and F hold, something is spatial, there is a trace, and every trace is non-spatial, not part of the subject, and not a representation. **IMMEDIATE**: the two predicates occur in no premise, so they may be stipulated at will (E4).
  - Witness: three things. `impression` is the only representation and the only part of the subject; `process` is the only persisting and the only lawful thing; `body` is the only spatial thing. `KnowsPastOrder` is `True` by stipulation.
  - K: true by stipulation. T: real, `process` is a trace. F: real, `impression` is a representation and is not a trace. `∃ Spatial`: `body`. `∃` trace: `process`. Final clause: real instance, `process`.
  - The clause `¬ r.Rep x` is redundant, since it follows from F. Axioms: none.

**9. `trace_may_be_part_of_subject`** — There are r, `Spatial`, `PartOfSubject` with K, T, F, a trace, and every trace is spatial, part of the subject, and not a representation. **IMMEDIATE**, for the same reason.
  - Witness: `impression` is the only representation; `body` is the only persisting, only lawful and only spatial thing; `body` and `impression` are the parts of the subject; `process` is neither spatial nor part of the subject.
  - All premises have real instances as in 8 (trace `body`, representation `impression`). `¬ r.Rep x` is again redundant. Axioms: none.

## C. Hypotheses and scope

- **Is `Fresh` non-empty, and does the fact vary in it?** Yes to both, by conjunct (iii) of theorem 5.
- **What is read from a state?** The two oldest log items, found by the log's length. Both are in the momentary state. The judgment consults no other moment and not the elapsed time n. In this respect it is better than `OrderJudgment n`, which has the moment built in.
- **What the state does not contain.** Whether the history began fresh. `(1,[true,false],[false])` at moment 2 and `(0,[false,true,false],[])` at moment 3 are the *same* state, with opposite order facts. In both starts the counter equals the log length. Only the second is fresh. The judgment is right for the second and wrong for the first (`freshness_not_in_state` and the example before it, `Scope.lean`). `Fresh` is thus a real assumption about the history.
- **Moments 0 and 1.** The theorems say nothing about them. In fact `OldestJudgment` is false of every fresh start there and is not responsive (`not_responsive_early`). This is not because nothing could be judged: at moments 0 and 1 the state still holds the needed part of the script, and predicates that read it are correct for all starts (`script_reader_0`, `script_reader_1`). The restriction to n+2 is sensible, since it makes both experiences past.
- **Does "responsive on the class" exceed "correct on the class"?** No, it is weaker. When the fact varies within the class, responsive on it at k is equivalent to being correct throughout the class or wrong throughout it (`responsive_on_iff`, `Responsive.lean`). The negation of `OldestJudgment` is equally responsive (`negated_is_responsive`).
- **Is correctness tied to the transition rule?** Yes. On the fresh start `(0,[true,true],[])` at moment 2, `OldestJudgment` is wrong under `fdyn` and `FlippedOldestJudgment` is wrong under `odyn`. More strongly, *no* predicate is correct on fresh starts at moment 2 under both rules (`no_judgment_serves_both_rules`, `Rule.lean`).
- **The two `Trace` theorems.** They show that K, T and F are jointly consistent with a non-spatial trace outside the subject, and with a spatial trace inside it. So the trace conclusion (some non-representation persists and is lawful) yields neither spatiality nor being outside the subject. Their models meet the premises with real instances. The labels carry no content beyond their extension, because no premise mentions them.

## D. What the names could wrongly suggest

- **`oldest_judgment_correct`**: that it is correct for any start, at every moment, or about any order in the past. It needs an empty starting log, holds from moment 2, and concerns only the first two experiences. It is also correct only under `odyn`.
- **`oldest_judgment_responsive`**: that responsiveness is a further merit, such as counterfactual sensitivity beyond being right. It is a consequence of theorem 3 and weaker than it.
- **`fresh_ordered_relay`**: (a) that nothing whatever persists; it shows only that no counter value recurs. (b) That the relay itself starts at a first moment; only the log is empty.
- **`flipped_oldest_judgment_correct`**: that the *same* judgment survives the flipping rule. It is a different judgment, built for that rule. The name does not say the theorem is about `fdyn`.
- **`trace_need_not_be_spatial`**: the name understates it, since the traces are also not part of the subject. It could wrongly suggest an analysis of space; `Spatial` is a bare label.
- **`trace_may_be_part_of_subject`**: that such a trace is shown possible in some rich sense. It shows logical consistency with the three premises only.

## E. Findings

### SERIOUS
None. No theorem has contradictory hypotheses, and no premise is met only for want of instances.

### MODERATE

**E1. `fresh_ordered_relay`, conjunct (iv): "nothing persists" is about the counter only.** The judgment never reads the counter (`judgment_ignores_counter`), and the thing that carries the order, the log, is not among the things `OPersists` ranges over. Two accepted demonstrations in `Persist.lean`:
  - `something_persists`, `log_item_persists`: if log items (place from the oldest end, value) are counted as things, then on every fresh start the item for experience j is there at every moment after j. The same (place, value) pair that the judgment relies on recurs.
  - `frozen_counter`: freeze the counter and change nothing else, and the judgment is exactly as correct while the counter value now persists.

  So correctness and non-persistence are independent facts about different components. The conjunct supports "no momentary holder recurs", not "nothing that recurs carries the order". Whether a recurring content is a persisting thing is a philosophical question the theorem does not settle. The definition is inherited, but it limits this theorem. `fdyn` blunts the point somewhat, since there the raw stored values alternate, but the file states no non-persistence bundle for `fdyn` on fresh starts.

**E2. `oldest_judgment_correct`, `flipped_oldest_judgment_correct`: `Fresh` carries the result and cannot be read off the state.** Lean: `freshness_not_in_state` (`Scope.lean`). Requiring the counter to match the log length does not replace it. An accepted example shows the judgment true with the fact false for the non-fresh start `(2,[false,false],[false,true])`. A gloss such as "the state alone settles the order" would overstate the theorem. The accurate form is "the state settles it, given that the log began empty and the rule is this one". This is a limit of scope; the hypothesis is stated openly.

**E3. Rule dependence is nowhere stated.** Placing the two correctness theorems side by side may suggest robustness across rules. `no_judgment_serves_both_rules` (`Rule.lean`) shows that no judgment can serve both, even on fresh starts at moment 2.

### MINOR

**E4. The two `Trace` theorems: free labels.** `free_labels` (`TraceModels.lean`): for *any* reading with K, T and F, all four combinations of spatial / part-of-subject can be stipulated of its traces. The results are true and suited to showing the premises are silent, but they show no more than that.

**E5. The same theorems state less than their witnesses show.** The statements do not say that there is a representation, or (for 8) that anything is part of the subject, or (for 9) that anything is non-spatial or outside the subject. Models with no representations at all also satisfy them (two accepted examples in `TraceModels.lean`). Strengthened versions `need_not_strong` and `may_strong` were accepted, using the file's own witnesses.

**E6. `oldest_judgment_responsive` adds nothing to theorem 3**, and compares histories only at the same moment. The cross-moment version, which is what having a *single* judgment buys, is true: `oldest_cross_moment` (`Responsive.lean`).

**E7. `OrderFact` counts a missing experience as `false`.** `(0,[true],[])` is fresh and has the fact though its script has no second item. Also, a false verdict is not a verdict of the reverse order: it covers true-true, false-false and an empty script (examples in `Scope.lean`). The reverse-order case b in conjunct (iii) is real.

**E8. Only the first two experiences are covered.** The general form is true and proved: `fresh_entry` (F1).

**E9. `fresh_ordered_relay` omits "exactly one thing exists at each moment".** Read alone, conjunct (iv) would be compatible with nothing existing. `ordered_relay` supplies the missing part.

## F. Statements the file could add

All proved in probes:
1. `fresh_entry`: for fresh a and all j, k, at moment m = j+k+1 the log item at position `length - 1 - j` is the experience at moment j. This gives every past place, not only the first two. (`Persist.lean`)
2. `freshness_not_in_state`: one state, two histories, opposite facts. (`Scope.lean`)
3. `not_responsive_early`: failure at moments 0 and 1. (`Scope.lean`)
4. `oldest_cross_moment` and `responsive_on_iff`. (`Responsive.lean`)
5. `no_judgment_serves_both_rules`. (`Rule.lean`)
6. `flipped_bundle`: for `fdyn`, locality, correctness and responsiveness on fresh starts, and no recurring counter value, together. (`Persist.lean`)
7. `fresh_reading`: with knowledge read as correctness of the *single* judgment on fresh starts, K and F hold and T and the conclusion fail. F holds there because there are no traces at all, as in the context file's own readings. It inherits E1. (`Persist.lean`)
8. `log_item_persists`, as an honest companion to conjunct (iv). (`Persist.lean`)
9. `need_not_strong`, `may_strong`, `free_labels`. (`TraceModels.lean`)

Nothing is listed that I believe true but could not prove.
