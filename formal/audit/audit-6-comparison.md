# Audit 6: comparisons

Two further fresh sessions of Claude Opus 5.6 compared the revised files with the claims they are offered for. Each was given the revised file without comments first, then the first auditor's reading of the earlier version, then the file with its comments, and last the ledger items. Each was told which statements were new or changed since the blind reading, and wrote its own statement of those before opening the comments. The files were corrected again after these texts were written. `AUDIT.md` says what changed.

Paths that begin `/tmp/audit6/` are the auditors' working folders. The Lean they wrote is in `audit-6-probes.md`.

---

# Part A. `FitchSentential.lean` and `truth-c1`

# Second-stage statement audit: FitchSentential.lean

## Step 1. Blind statements of the new or changed theorems
(written from the stripped file, before the commented file or claims.md was opened)

"Accepted at w" means `acc a` is true at w. All the theorems are in core Lean.

- **`collapse`**. For every type of situations W, every relation R on W and every model that is Factive, Distributes and Knowable along R, for every sentence `a` and situation `w`: `a` is accepted at `w` iff `a` is true at `w`. **IMMEDIATE** from `fitch` (right to left) and Factive (left to right).
- **`factivity_at_follows`**. For every R, model and fixed `w`: if every sentence accepted at a situation reachable from `w` is true there, and every sentence true at `w` is accepted at some situation reachable from `w`, then for every `a`, if `a` is accepted at `w`, `a` is true at `w`. Distribution is not assumed. **SUBSTANTIVE.**
- **`fitch_instance`**. For every R, model, one sentence `a`, one situation `w`. Write F for "`a` and `a` is not accepted". Suppose (i) wherever reachable from `w` "`a` is not accepted" is accepted, it is true; (ii) wherever reachable from `w` F is accepted, both its conjuncts are; (iii) if F is true at `w`, F is accepted somewhere reachable from `w`. Then it is not the case that `a` is true and unaccepted at `w`. **SUBSTANTIVE.** Weak (negated conjunction) conclusion only.
- **`premises_have_a_model_with_two_situations`**. There are a model on two situations and a relation that relates every situation to every situation, with the three premises, p1 true and accepted at `true`, untrue and unaccepted at `false`. **SUBSTANTIVE.** Witness `holdsTwo`: accepted = true, at each situation. All conjuncts have real instances. Knowable is met by each situation serving itself. That acceptance coincides with truth is forced (`collapse`).
- **`premises_have_a_model_irreflexive`**. There are a type W, a model on it, and a relation under which no situation is related to itself, satisfying the three premises, any two different situations differing on the truth of some sentence. **SUBSTANTIVE.** Witness: situations are all assignments of truth values to the atoms, R is "different from", accepted = true. Knowable is met by switching an atom that does not occur in the sentence.
- **`knowability_needed`**. There is a model on two situations, Factive and Distributing, where at `true` the conjunction "p0 and p1 is not accepted" is accepted, p1 is true, p1 is not accepted, and for every relation R the model is not Knowable along R. **SUBSTANTIVE.** Witness `holdsBoth`: accepted = true at both situations. Real instances throughout, including distribution over two different conjuncts. The last conjunct follows from the others by `fitch_weak`.
- **`factivity_needed`**. There are a model on two situations and a relation, Distributing and Knowable, with no sentence accepted together with its negation anywhere; at `false` "p0 and p1" is accepted; at `true` p1 is true and unaccepted; at `false` "p1 and p1 is not accepted" is accepted and is not true. **SUBSTANTIVE.** Witness `holdsSwap`: accepted here = true at the other situation; R total. Real instances throughout. The failure of Factive is shown by the last two conjuncts, not stated by name.
- **`restricted_knowability_insufficient`**. There are a model on two situations and a relation, Factive and Distributing, such that every sentence *without `acc` in it* that is true at a situation is accepted at a related one; "p0 and p1" is accepted at `true`; p0 is true and unaccepted at `false`. **SUBSTANTIVE.** Witness `holdsLater`: at `true` accepted = true, at `false` nothing is accepted; all atoms true at both; R total. Factive and Distributes have real instances at `true` only.
- **`double_negation_holds_alike`**. In every model, for every sentence and situation, `a` is true iff not-not-`a` is. **IMMEDIATE** from the negation clause, with classical logic for one direction. Nothing about acceptance.
- **`distribution_without_closure`**. There is a one-situation model, Factive and Distributing, that accepts "p0 and p0" and p0, and does not accept not-not-p0. **SUBSTANTIVE.** Witness `holdsSome`: accepted = built from p0 by conjunction alone. Distributes has real instances, though every accepted conjunction is a repetition of p0. p0's acceptance is redundant. The theorem does not itself say that p0 and not-not-p0 are equivalent; that is the theorem before it.
- New helpers: **`agree`** (two assignments agreeing on every atom below `bound a` agree on `a`) and **`later_agree`** (in `holdsLater` an `acc`-free sentence has the same truth value at both situations). Both **IMMEDIATE** (short inductions).

No new theorem is VACUOUS and none is a DEGENERATE WITNESS.
Unchanged and re-checked against part 1: `fitch_conjunction_never_accepted`, `fitch_weak`, `fitch`, `fitch_weak_at`, `fitch_at`, `premises_have_a_model`, `distribution_needed`, `conjOfZero_holds`, `not_true_iff`, `and_true_iff`, `evalD_factive`, `evalD_knowable`. Statements are the same as part 1 describes.

(The stripped file and the commented file were compared by script after step 2: with comments removed, the code is identical.)

## Step 2. The comments

57 comments judged: 34 docstrings, 18 points of the opening comment, 5 part headings.
**ACCURATE 47, SAYS MORE 4, SAYS LESS 4, UNCLEAR 2.**

### Opening comment (18)

| Point | Label | Remark |
|---|---|---|
| Heading paragraph (entry, claim, history) | ACCURATE | Agrees with claims.md. What the first outside audit found, and `Fitch.lean` itself, I cannot check directly. |
| "Why a second file" | **SAYS LESS** | See (a). |
| Reading: `Sent` | ACCURATE | Could add what the language lacks; see Finding 7. |
| Reading: `W`, `R` | ACCURATE | |
| Reading: `M.holds` | ACCURATE | |
| Reading: Factivity | ACCURATE | |
| Reading: Distribution | ACCURATE | Correctly one-directional ("if"). |
| Reading: Knowability | ACCURATE | Better than the docstring of `Knowable`. |
| Contains 1 | ACCURATE | |
| Contains 2 | ACCURATE | |
| Contains 3 | ACCURATE | |
| Contains 4 | ACCURATE | |
| Contains 5 | **SAYS LESS** | See (a). |
| Limits 1 | **SAYS LESS** | See (b). |
| Limits 2 | ACCURATE | |
| Limits 3 | **UNCLEAR** | See (c). |
| Limits 4 | ACCURATE | |
| Ladder level | ACCURATE | Part 3 (consistency models) is given no level. "Ladder" is not explained in the file. |

(a) **Closure under entailment.** At fault: "Here acceptance applies to sentences, so neither consequence is built in", and "A model in which distribution holds and acceptance is not closed under entailment." Both are literally true. What they hide is that under all *three* premises acceptance is closed under entailment here too, since by `collapse` it coincides with truth (`closure_from_premises`, `probes/Part2.lean`). The part 5 model escapes only because knowability fails in it, for every `R` (`part5_not_knowable`). The real difference from sets of situations is that there closure follows from distribution *alone* (`set_closure`). Corrected wording:
   - "Why a second file": "... In a model of sets, closure under entailment follows from distribution alone. Here it does not (part 5). It does follow once all three premises are assumed, by `collapse`, but as a result of the argument and not as something assumed in it."
   - Contains 5: "A model in which factivity and distribution hold, knowability fails, and acceptance is not closed under entailment."

   Also, the file shows no model for the second consequence, that not every set of situations need be knowable. "Neither is built in" is true of the definitions, but only the first has a theorem behind it.

(b) At fault: "the models of part 3 show that the premises are consistent **and nothing more**." The docstring of `premises_have_a_model_irreflexive` rightly says more: the premises are consistent even if no situation is possible relative to itself, and with situations that differ. Corrected: "show that the premises are consistent, also with several differing situations and also when no situation is possible relative to itself. They do not show a subject of limited knowledge, and none could." The first sentence of the point should also read "accepts, *in each situation*, of each sentence, ...".

(c) At fault: "Negation in the language is classical: `not a` holds exactly where `a` does not." The clause after the colon does not by itself make negation classical, and `fitch_weak` uses the clause with no axioms. Classical negation comes from the clause *plus* excluded middle in the reasoning about models, which is how `fitch` and `double_negation_holds_alike` get it. Corrected: "Negation is evaluated situation by situation: `not a` holds exactly where `a` does not. With excluded middle this makes it classical; `fitch_weak` uses the clause without excluded middle. The file does not treat Kripke-style intuitionistic negation, and has no theorem that the step from `fitch_weak` to `fitch` is unavailable intuitionistically."

### Part headings (5)

Parts 1, 2, 3, 4, 5: all ACCURATE.

### Docstrings (34)

| Declaration | Label | Remark |
|---|---|---|
| `Sent` | ACCURATE | |
| `Model` | ACCURATE | |
| `Factive` | ACCURATE | |
| `Distributes` | ACCURATE | |
| `Knowable` | **UNCLEAR** | See (d). |
| `fitch_conjunction_never_accepted` | ACCURATE | The hypotheses are stated for every situation. "Uses ... in that situation" is true of the proof. |
| `fitch_weak` | **SAYS MORE** | See (e). |
| `fitch` | **SAYS MORE** | See (e). |
| `collapse` | ACCURATE | |
| `fitch_weak_at` | ACCURATE | |
| `fitch_at` | **SAYS MORE** | See (e). |
| `factivity_at_follows` | ACCURATE | |
| `fitch_instance` | ACCURATE | Every hypothesis is described correctly. Should state the conclusion: "it is not the case that `a` holds in `w` and is not accepted there." |
| `holdsOmniscient` | ACCURATE | |
| `premises_have_a_model` | ACCURATE | |
| `holdsTwo` | ACCURATE | |
| `premises_have_a_model_with_two_situations` | ACCURATE | |
| `holdsVal` | ACCURATE | |
| `bound` | ACCURATE | |
| `agree` | **SAYS MORE** | See (f). |
| `premises_have_a_model_irreflexive` | ACCURATE | "Accepted in a different one" is right. By `collapse` it is also accepted in the same one, which does not count because that situation is not possible relative to itself. |
| `holdsBoth` | ACCURATE | |
| `knowability_needed` | ACCURATE | |
| `evalD` | ACCURATE | |
| `distribution_needed` | ACCURATE | "Every situation possible relative to every situation" is true of the witness in the proof, not part of the statement. See Finding 8. |
| `holdsSwap` | ACCURATE | |
| `factivity_needed` | ACCURATE | Same remark about `R`. |
| `accFree` | ACCURATE | |
| `holdsLater` | ACCURATE | |
| `restricted_knowability_insufficient` | ACCURATE | "In `false` the subject accepts nothing" is likewise read off the witness. |
| `conjOfZero` | ACCURATE | |
| `holdsSome` | ACCURATE | |
| `double_negation_holds_alike` | ACCURATE | |
| `distribution_without_closure` | **SAYS LESS** | See (g). |

(d) `Knowable`: "**what a sentence truly says in a situation** is accepted in some situation possible relative to it." This invites the reading that what is accepted at `v` is that things stood so at `w`. That is Edgington's principle, which the entry lists as a *rival* to this premise. In Lean the same sentence is evaluated again at `v`. Corrected: "Knowability: if a sentence holds in a situation, then that same sentence is accepted in some situation possible relative to it. The accepted sentence speaks about the situation in which it is accepted, not about the original one."

(e) `fitch_weak`, `fitch`, `fitch_at`: "there is no situation and no sentence such that ...", "every sentence that holds in a situation is accepted in that situation. This is `truth-c1`", "every sentence that holds in `w` is accepted in `w`". Each states the consequent without its conditions, and `truth-c1` is the conditional. `collapse` has it right. Corrected: begin the first two with "Under factivity, distribution and knowability, ...", and `fitch_at` with "Under the same hypotheses as `fitch_weak_at`, ...". For `fitch`, end: "This is `truth-c1` with each premise taken of every situation; `fitch_at` gives it for a single situation from less."

(f) `agree`: "Two assignments that agree on **the atoms of a sentence** agree on the sentence." The Lean hypothesis is stronger: agreement on every atom numbered below `bound a`, whether or not it occurs. Corrected: "Two assignments that agree on every atom numbered below the bound of a sentence agree on the sentence."

(g) `distribution_without_closure`: does not say that knowability fails in the model (see (a)), and "a conjunction and each of its conjuncts" does not say that the conjunction is "p0 and p0". Corrected: "... the subject accepts the conjunction of the atom numbered 0 with itself, and that atom, without accepting ... . Knowability fails in this model, as it must by `collapse`." "In `Fitch.lean` no such model exists" cannot be checked here. It is what sets of situations imply, where a proposition and its double negation are classically identical.

Declarations with no docstring: `not_true_iff`, `and_true_iff`, `evalD_factive`, `evalD_knowable`, `later_agree`, `conjOfZero_holds`. All are helpers, and nothing is hidden.

## Step 3. The claim `truth-c1`

**Verdict: MATCHES.** The theorem that proves it on any reading of the premises is **`fitch_at`**. **`fitch`** proves it when "whatever is true" is taken of every situation.

| Wording | Lean | Gap |
|---|---|---|
| "whatever is true": which situations | `Knowable` in `fitch`: truths of *every* situation. `hk` in `fitch_at`: truths of `w` only. | Factivity and Distribution are listed with "in every possible situation"; Knowability is not. Read of the actual situation only, the listed premise is weaker than `Knowable`, and `fitch` alone would be STRONGER PREMISES. `fitch_at` closes the gap exactly. The difference is real (`at_weaker`), and `fitch` is `fitch_at` applied to each situation (`fitch_from_at`). |
| "whatever is true": which sentences | Every `Sent`, those containing `acc` included. | Faithful to "whatever". It is essential: `restricted_knowability_insufficient`. The listed premise does not say that sentences *about acceptance* are among the truths meant. |
| "could be accepted in some possible situation" | `∃ v, R w v ∧ acc a` at `v`, `R` arbitrary | Faithful and general. Nothing about `R` is assumed, so no unlisted premise. The wording leaves open whether it is the same sentence, evaluated at `v`, or the fact about `w`, that is accepted. Lean takes the first, which is Fitch's. |
| "in every possible situation, whatever is accepted there is true there" | `Factive`: all of `W`. `fitch_at`: only `v` with `R w v`. | None. `fitch_at` needs no more than the situations possible relative to `w`. |
| "to accept a conjunction is to accept each conjunct" | One direction, from conjunction to conjuncts | "Is" reads as "if and only if". Lean assumes only the half it needs, so the theorem is, if anything, stronger. |
| "logic: classical" | `Classical.byContradiction`, once, in `fitch` / `fitch_at` | None. |
| Conclusion "every truth is accepted" | `holds a w → holds (acc a) w` | None. Accepted in the same situation. |

Assumed about the language and not listed: truth-functional clauses for negation and conjunction (covered by "logic: classical"), and that "it is not accepted that p" is itself a sentence, to which `acc` applies in turn and with the same meaning of "accepted" inside and outside. The second should be mentioned. The replies of Tennant and Dummett that the entry reports turn on it.

`Sent` has no quantifiers, "possibly", or time. That costs nothing: the same result for any language with these three operations, whatever else it contains, follows from `fitch` (`fitch_any_language`).

**Would a reader who follows a pointer from `truth-c1` to this file find a proof of the claim as worded? Yes.** The pointer should name `fitch_at` as well as `fitch`. At present the file labels only `fitch` as `truth-c1`.

### Sentences in the ledger and prose that describe what Lean shows

- Objection 1. "No proof file is linked": true now, false once the pointer is made. The sentences on `Fitch.lean`: **cannot check** against that file. That these consequences follow on the set approach is right (`set_closure`), given distribution and knowability; only sets that obtain in some situation have to be knowable. "A second version, which applies acceptance to sentences and uses only the three premises ... is accepted by Lean": **true**. "It has not been audited": **out of date**.
- Objection 3 ("the possibility claim that the proof uses"): **true** of this file.
- Objection 4, first sentence. The file supports "yields that no truth is unaccepted" (`fitch_weak`, no axioms). It does **not** show the "only", which rests on Williamson. The sentence credits the published proof, so it is not wrong. Set-of-situations route: **not in this file**, and whether `Fitch.lean` has it I cannot check. The statement is right: `set_route` proves it without Fitch's conjunction and without choice. It does use factivity and distribution, which the sentence does not say.
- Prose, paragraph 2 (the informal argument): **matches** `fitch_weak`. Its two properties of knowledge are supplied in the next paragraph.
- Prose, paragraph 3. "It needs them to hold there and not only in the actual situation": **true**. By `fitch_at` they are needed only in the situations possible relative to the actual one. "The proof holds for any attitude that has those two properties": **true**. "If every truth is one that could be ideally accepted, every truth is ideally accepted in fact": **true** (`fitch`). "Given these premises **the distance disappears**", namely between "what is true and what any community has accepted": **goes further** than any theorem here. `collapse` identifies truth with the *same* acceptance that the premises are about, ideal acceptance, not with what an actual community has accepted. "The second applies knowledge to sentences and uses only the premises given above": **true**. "It has not yet been audited" and the clause resting the result on the published proof: **out of date**. Sentences on the first version: **cannot check**.
- Prose, paragraph 4. "A classical rule": **true** of the step from `fitch_weak` to `fitch`. The set limit "turned up by the audits": **not in this file**; correct mathematically, with the same silence about factivity and distribution. The entry does not mention `restricted_knowability_insufficient`, which gives formal support to the reply that restricts the principle, for a restriction to sentences that do not mention acceptance. That is not exactly Tennant's restriction.
- Paragraphs 1 and 5 and objection 2 do not describe Lean results.

## Step 4. Findings

**SERIOUS:** none.

**MODERATE**

1. **Docstring of `Knowable`.** "What a sentence truly says in a situation is accepted" suggests Edgington's principle, which the entry treats as a rival. Fix: wording in (d).
2. **Pointer and docstring of `fitch`.** Listed Knowability has no "in every situation"; `fitch` assumes it of every situation. Fix: cite `fitch_at` together with `fitch`, in the ledger and in the docstring; or reword the premise to "in every possible situation, whatever is true there could be accepted in some possible situation".
3. **Closure under entailment** ("Why a second file", Contains 5, `distribution_without_closure`). Not said: under all three premises closure does follow here, and knowability fails in the part 5 model. A critic could take this for a concealed point. Fix: wordings in (a) and (g).
4. **Entry prose, paragraph 3, "the distance disappears."** The theorem removes the distance between truth and *ideal* acceptance, not between truth and what an actual community has accepted. Fix: "... and given these premises there is no distance between what is true and what is ideally accepted in fact."

**MINOR**

5. **`fitch_weak`, `fitch`, `fitch_at`**: docstrings give the conclusion without the premises. Fix: (e).
6. **`agree`**: (f). **Limits 1**, "nothing more": (b). **Limits 3**, "classical": (c).
7. **Unlisted language assumption**: that sentences about acceptance are among the truths covered. Fix: add to the Knowability premise "sentences about acceptance included". Optionally add to Limits that the language has no quantifiers or modal words and that this loses no generality (`fitch_any_language`).
8. **`distribution_needed`, `factivity_needed`**: the docstrings say that every situation is possible relative to every situation, which only the proof shows. Fix: add `(∀ w v, R w v)` to the statements, as in `premises_have_a_model_with_two_situations`, or say "in the model used in the proof".
9. **Distribution premise**: "is to accept" reads as a biconditional. Fix: "whoever accepts a conjunction accepts each conjunct".
10. **"The subject"** in the docstrings and Limits 1. The entry's argument reads the operator as "somebody at some time knows". On that reading `collapse` says that each truth is accepted by someone, not that one thinker accepts them all. Fix: one line under the reading of `acc`.
11. **Out-of-date sentences** in objection 1 and prose paragraph 3 ("not audited", "no proof file is linked") when the pointer is made.

Probe: `/tmp/audit6/fitch2/probes/Part2.lean` (accepted by Lean, no errors, no `sorry`): `closure_from_premises`, `part5_not_knowable`, `fitch_from_at`, `at_weaker`, `fitch_any_language`, `set_route`, `set_closure`.

---

# Part B. `ExternalWorld/FreshStart.lean` and `external-world-c18`, `p4`, `p11`

# Second-stage audit of ExternalWorld/FreshStart.lean

## Step 1. New or changed statements, read from the stripped file only

(Written before the commented file or claims.md was opened.)

The nine theorems covered by part 1 were compared with the stripped target. Seven match part 1 in statement (`past_length`, `fresh_log_length`, `oldest_judgment_correct`, `oldest_judgment_responsive`, `fresh_ordered_relay`, `flog_length`, `flipped_oldest_judgment_correct`), as far as part 1's English descriptions allow a comparison; the two `trace_*` theorems are strengthened as noted.

**freshness_not_in_state** — IMMEDIATE (explicit pair, checked by computation). There are starts a, b with: a's log not empty, b's log empty, in each start the counter equal to the log's length, the `odyn` state 2 steps after a identical to the state 3 steps after b, the order fact true of a and false of b.
Witness: a = (1,[true,false],[false]), b = (0,[false,true,false],[]); common state (3,[],[false,true,false]). Every conjunct is real. The two moments differ (2 and 3). The theorem says nothing of two histories that share a state at the *same* moment; there the log lengths force both starts to be fresh or neither.

**no_judgment_serves_both_rules** — SUBSTANTIVE (short: one collision). No predicate J on states is such that, for every start with an empty log, J at moment 2 under `odyn` holds iff the order fact does, and likewise under `fdyn`. Only moment 2, and only these two rules. Collision: (0,[true,false],[]) under `odyn` and (0,[true,true],[]) under `fdyn` reach the same state (2,[],[false,true]) with opposite order facts. Each conjunct alone is satisfiable, so the negation is not trivial.

**judgment_ignores_counter** — IMMEDIATE (`Iff.rfl`). For all numbers i, j and any script-and-log c, `OldestJudgment (i,c)` iff `OldestJudgment (j,c)`. It concerns the counter only; it does not say the script is ignored (true, but not stated).

**fresh_entry** — SUBSTANTIVE, modest (length lemma plus `entry_of_past`). For every start a with empty log and all j, k: at moment j+k+1 the log item at index length-1-j, that is place j from the oldest end, is the experience at moment j. Where the script has run out, that "experience" is the default `false`. Only `odyn`.

**LogItem s (p, v)** — definition. p is less than the log's length, and the item p places from the oldest end is v. A "thing" here is a pair (place from the oldest end, value).

**log_item_persists** — IMMEDIATE from `fresh_entry`. For every fresh a and every j, the pair (j, experience at j) is a log item at every moment m > j. Universal, with instances for every fresh a. Only `odyn`.

**something_persists** — IMMEDIATE. For every fresh a there are a pair x and two different moments at both of which x is a log item. Witness: (0, experience at 0) at moments 1 and 2. Real. "Persists" is `OPersists`'s form (present at two different moments) with log items in place of counter values. It does not itself mention the judgment, and concerns one item, the oldest.

**trace_need_not_be_spatial** — IMMEDIATE. There are a reading and two predicates on its things with K, T, F; a representation; a part of the subject; a spatial thing; a trace; and every trace non-spatial, not part of the subject, not a representation. Witness, three things: `impression` (only representation, only part of the subject), `body` (only spatial thing), `process` (only trace). K is `True` by stipulation. All existence conjuncts real; F has a real instance.

**trace_may_be_part_of_subject** — IMMEDIATE. The same with a thing that is neither spatial nor part of the subject, and every trace spatial, part of the subject, and not a representation. Witness: `impression` (representation, part), `body` (trace, spatial, part), `process` (neither). The existence of a spatial thing and of a part follows from the trace. K again `True` by stipulation.

**labels_are_free** — IMMEDIATE. For any reading with K, T, F and any two propositions P, Q there are two predicates on its things such that a trace exists and, for every trace, the first holds iff P, the second iff Q, and it is not a representation. Witness: the constant predicates, so the label is given to all things alike. With P, Q each true or false it gives all four combinations.

No statement is VACUOUS and none rests on a degenerate witness.

## Step 2. The comments

32 comments judged: 12 pieces of the opening comment and 20 docstrings. ACCURATE 16, SAYS MORE 10, SAYS LESS 4, UNCLEAR 2. Section headings were not counted. All Lean checks cited are in `probes/Second.lean`, accepted without errors.

### Opening comment

| Piece | Label | Words at fault, and correction |
|---|---|---|
| Title | SAYS MORE | "one judgment for every moment". The judgment is false at moments 0 and 1 of the fresh start (0,[true,false],[]), where the fact holds (probe). Write "one judgment for every moment from 2 on". |
| Header and provenance | UNCLEAR | "Claim `external-world-c18`." does not say how the file stands to the claim. Write "Bears on claim `external-world-c18`, in answer to its last objection. It does not prove the claim." The account of who audited what cannot be checked from the files here, except that part 1 did propose the Part 3 theorems and the stronger Part 2 statements. |
| "That audit found..." | SAYS MORE (slightly) | (a) "has to be told how many steps have passed". The theorem shows that the state alone is not enough. Being told that the log began empty also suffices, which is this file's point. Write "has to be told something its state does not show, such as how many steps have passed". (b) "Such an entry records nothing, since nothing precedes moment 0." This is a remark on the model, not a result. The same state (1,[true,false],[false]) is also what a fresh history reaches at moment 1. Write "In that history the entry records no experience, since the model gives it nothing before moment 0." |
| "Part 1 restricts..." | SAYS MORE | "On that class one judgment is correct at every moment from 2 on, in the ordered relay and in the flipping relay." This reads as one judgment for both relays, which limit 4 and `no_judgment_serves_both_rules` deny. "The judgment reads the two oldest entries" also leaves out that the second judgment undoes inversions. Write "On that class one judgment is correct at every moment from 2 on in the ordered relay, and another in the flipping relay. Each reads the two oldest entries of the log, and the second also undoes the inversions, counting them by the length of the log." The next sentence is treated below the table. |
| Limit 1 | SAYS LESS | See below the table. |
| Limit 2 | ACCURATE | |
| Limit 3 | UNCLEAR | "only numbered things counted as things" is no longer true of the whole file, since Part 3 counts log entries. Write "in `fresh_ordered_relay` only numbered things are counted as things (see limit 5)". The head of `OrderedRelay.lean` was stripped, so the cross-reference was not checked. |
| Limit 4 | ACCURATE | The theorem is at moment 2. That is enough to refute a judgment correct at every moment from 2 on. Two things could be added: the moment, and that being told the moment would not help, since the theorem already fixes it. |
| Limit 5 | SAYS LESS | "then something does exist at two moments". What is proved is stronger and bears more directly on the claim: the very entries the judgment reads are there at every later moment (`log_item_persists`; probe `read_items_persist`). Also "a place and a value" omits that the place is counted from the oldest end, on which the result turns, and "entry" is used both for the log and for the encyclopedia article. Write "If an item of the log, taken as its place from the oldest end and its value, is counted as a thing, then from a fresh start of the ordered relay each item, including the two the judgment reads, exists at every moment after it is made (`log_item_persists`, `something_persists`). Whether such an item is a persisting thing is a question for the article, not for this file." |
| Limit 6 | SAYS MORE | "The theorems say nothing about moments 0 and 1". `fresh_entry`, `log_item_persists` and `something_persists` speak of moment 1. Write "The correctness theorems say nothing...". |
| Part 2 paragraph | SAYS LESS | See below the table. |
| "Part 3 proves limits 1, 4, and 5" | ACCURATE | It proves their formal content. Part 3 is placed before Part 2 in the file, so one of them should be renumbered. |

**"It finds them from the length of the log, which is part of the state, and it is given no moment."** True as it stands: `OldestJudgment` is a predicate on states with no moment argument. But on fresh starts the length of the log *is* the moment (`fresh_log_length`). The judgment is not told the moment because, on this class, the state shows it. Add: "On fresh starts that length equals the moment, so the state itself shows how many steps have passed."

**Limit 1, "What the restriction removes is the need to be told the moment."** True, but it leaves out what replaces it. For any start a and any moment m, a is fresh iff the log at m has length m (probe `fresh_iff_length_is_moment`). So the assumption of freshness, with the state, supplies the moment, and the moment, with the state, settles freshness. The gain is that one standing assumption takes the place of an input that changes at every step. No information is saved. Also "not something the state shows" needs "alone": equal states at the same moment have equally fresh starts (probe `same_moment_same_freshness`). Corrected: "Whether the record began empty is not shown by the state alone. The restriction replaces being told the moment with a standing assumption about the history, from which, with the length of the log, the moment follows."

**Part 2, "so the models show only that the premises do not mention either".** That the premises do not mention space or the subject is seen from the definition of `Reading`, not from a model. What the models show is that K, T and F can all hold together with either labeling, so the premises settle neither question. The paragraph also omits that in both models K is stipulated (`KnowsPastOrder := True`) and that "persists" and "lawful" are bare labels too: there are no moments in these models. Corrected: "Space, the subject, persistence, and lawfulness are bare labels here, and K is stipulated. The models show only that K, T, and F as formalized are consistent with either answer (`labels_are_free` gives the general reason). They do not show that the answers remain open once space or the subject is given content."
The last sentence matters. With the added premise that every part of the subject is a representation, F excludes the second case (probe `bridge_blocks_part`).

### Docstrings

| Item | Label | Words at fault, and correction |
|---|---|---|
| `Fresh` | ACCURATE | |
| `OldestJudgment` | SAYS MORE | "One judgment for all moments". Write "for all moments from 2 on, in the ordered relay". |
| `past_length` | ACCURATE | |
| `fresh_log_length` | ACCURATE | |
| `oldest_judgment_correct` | ACCURATE | "about the order" means one ordered fact, first kind at 0 and second kind at 1. A false verdict is not a verdict of the reverse order. |
| `oldest_judgment_responsive` | ACCURATE | |
| `fresh_ordered_relay` | ACCURATE | It rightly says "numbered thing". A pointer to limit 5 would help. |
| `flog_length` | ACCURATE | |
| `FlippedOldestJudgment` | SAYS MORE | "One judgment for all moments of the flipping relay". Write "for all moments from 2 on". |
| `flipped_oldest_judgment_correct` | SAYS MORE | "a record whose every value is inverted at every step can be read by one rule". Only the two oldest values are covered (`fresh_entry` is for the ordered relay alone), and the rule is built for this relay. Write "the two oldest values of a record that is inverted at every step can be recovered by one rule made for that relay, without being told the moment". |
| `freshness_not_in_state` | SAYS MORE | "cannot be read from a state". Write "cannot in general be read from a state alone, when the moment is not given". The rest is accurate, including the sentence on the number. |
| `no_judgment_serves_both_rules` | ACCURATE | |
| `judgment_ignores_counter` | ACCURATE | |
| `fresh_entry` | SAYS MORE | "The theorems of part 1 are the cases j = 0 and j = 1." Part 1 also has the flipping relay, and its correctness theorem follows from the two cases together (probe). Write "The correctness theorem for the ordered relay follows from the cases j = 0 and j = 1 together." |
| `LogItem` | ACCURATE | |
| `log_item_persists` | ACCURATE | For the ordered relay. |
| `something_persists` | ACCURATE | For the ordered relay. In the flipping relay too an item recurs, at moments 1 and 3 (probe `flip_oldest_item`). |
| `trace_need_not_be_spatial` | SAYS LESS | It does not say that K is stipulated and that persistence is a label. Add "K is true by stipulation, and all the predicates are bare labels on three things." |
| `trace_may_be_part_of_subject` | SAYS MORE | "as a brain would be". Nothing in the model is like a brain. Delete the phrase and add the same sentence as above. |
| `labels_are_free` | ACCURATE | |

## Step 3. The ledger items

### (a) external-world-c18

**Verdict: NO PROOF OF THE CLAIM.** The file bears on it without proving it.

- The claim's first part, that the reason given for T does not support a requirement of one persisting thing, is about an argument. No theorem in the target has T or that reason in it.
- The second part has two halves. "Responsiveness and locality require that the past be carried at each moment" is not stated in the target. It is `responsive_needs_retention_on` in `Trace.lean`; applied to fresh starts it gives a corollary the file omits (probe `fresh_retention`).
- "A relay of momentary states satisfies that requirement" has an instance here, `fresh_ordered_relay` with `oldest_judgment_responsive`: a local system, one judgment responsive on fresh starts from moment 2 on, and no counter value at two moments. That covers one relay, one class of histories, and "momentary" only in the sense that the counter value never recurs. On the claim's fourth premise (one and the same thing at different moments), the file's own `log_item_persists` gives the opposite answer when log items are the things.

**Would a reader who followed a pointer from c18 to this file find a proof of the claim as worded? No.** They would find an answer to part of the last objection. A pointer should be on that objection, or be worded "bears on".

**What the file adds to the last objection.** The sentence "A proof that one judgment suffices where the record begins empty has been proposed and not audited" can be replaced. The file proves sufficiency from moment 2 on (`oldest_judgment_correct`), that the state alone does not show the record began empty (`freshness_not_in_state`), and that the judgment fits one rule only (`no_judgment_serves_both_rules`). It removes the objection for histories assumed fresh; it does not remove it in general. Accurate wording:

> "If every history is assumed to begin with an empty record, one judgment is correct at every moment from 2 on (formal/ExternalWorld/FreshStart.lean, `oldest_judgment_correct`). The objection is then moved and not removed: the subject's state alone does not show that its record began empty, that assumption together with the length of the record fixes how many steps have passed, and the judgment is correct for one way of handing on the record and not for another."

On the audit status, it can be said that two statement audits by models of the company that drafted the file have been made, and, if the file's header is right, that no other company's model has audited it.

**Does `something_persists` bear on the third objection? Yes, directly.** It proves, for every fresh start of the ordered relay, that objection's last clause, "if the entries of a record are counted, something does", with an entry read as (place from the oldest end, value). `log_item_persists` is the stronger citation. Neither settles whether entries should be counted. Neither treats "the information it holds under whatever encoding", since the file has no theorem on persistence in the flipping relay.

### (b) external-world-p4

- **Test.** Met as worded. There is one explicit model for each case, and each is checked against `r.K`, `r.T`, `r.F`, the formal premises of `Trace.lean`. The first has a trace that is not spatial (and not part of the subject). The second has a trace that is part of the subject (and spatial). The existence conjuncts are all real.
- **Content.** None. `Spatial` and `PartOfSubject` are free labels, as `labels_are_free` itself shows: any reading with K, T and F accepts any combination. K is `True` by stipulation, and `Persists` is a label with no moments behind it. The strengthened existence conjuncts make the models less bare but add no content.
- The context file's `premises_silent_on_space_and_subject` already has one model with a trace both non-spatial and part of the subject. The gain here is that the two properties are separated.
- **Honest status: MET IN LETTER ONLY.** The question as worded is answered yes for consistency with the formal premises. It could be closed with that restriction stated: "Yes, for K, T and F as formalized, which do not constrain either notion. Whether they stay consistent with an account of space or of the subject is not tested." It should not be recorded as showing that a trace could be part of the subject.

### (c) external-world-p11

**Neither half is met in full. Status: still open.**

- **First definition (one and the same thing at different moments).** The test wants a proof that persistence follows, or a model in which the premises hold and nothing persists. `fresh_ordered_relay` uses `OPersists`: a *number* that is the state's counter at two different moments. Locality holds, correctness stands in for K, responsiveness is the separate `oldest_judgment_responsive`, and no number persists. So the half is met only relative to the choice that counter values are the things. `ordered_relay` already gave as much for a judgment told the moment. `log_item_persists` and `something_persists` use the same form of definition (present at two different moments) with `LogItem` for existence, and there something does persist, in the same relay. "Nothing persists" is therefore not established independently of what counts as a thing, and the "stated account of identity" that the problem asks for is what is still to be supplied.
- **Second definition (a series of momentary stages, each fixed by the one before).** No definition in the file expresses it and no theorem mentions it. The conjunct `LocalInTime odyn` says that each state is fixed by the one before, from which persistence in this sense would follow almost at once, but the file neither states the definition nor draws the conclusion.
- `Persists` in the two Part 2 models is a bare label and has no bearing on p11.

## Step 4. Findings

### SERIOUS
None. No theorem is misstated, and the limits already in the file prevent the worst misreadings.

### MODERATE
1. **Opening comment, Part 1 paragraph.** "one judgment is correct ... in the ordered relay and in the flipping relay" reads as one judgment for both, which `no_judgment_serves_both_rules` refutes. Fix: say "and another in the flipping relay".
2. **Header, "Claim `external-world-c18`."** It reads as the file for the claim, and the file does not prove it. Fix: "Bears on ... in answer to its last objection. It does not prove the claim." Do not restore an unqualified link from c18.
3. **Limit 1, the "given no moment" sentence, and `freshness_not_in_state`.** They do not say that on fresh starts the log's length is the moment, so that freshness and the moment can be got from each other given the state. A reader may think that less information is needed. Fix: the wordings in Step 2.
4. **Limit 5.** It understates the result against the file's own headline: the entries the judgment reads exist at every later moment. Fix: cite `log_item_persists` and say so, with "place counted from the oldest end".
5. **Part 2 paragraph and the two model docstrings.** They do not say that K is stipulated and that persistence is a label, and "do not mention" is not what a model shows. Fix: the wording in Step 2. Record p4 as met for the formal premises only.

### MINOR
6. "for every moment" and "for all moments" in the title and the two judgment definitions. Fix: "from 2 on".
7. `flipped_oldest_judgment_correct`: "a record ... can be read by one rule" covers two entries only. Fix as above.
8. `fresh_entry`: "are the cases" is not exact, and leaves out the flipping relay. Fix as above.
9. `trace_may_be_part_of_subject`: delete "as a brain would be".
10. Limit 6: write "The correctness theorems".
11. Limit 3: "only numbered things" now conflicts with Part 3. Fix: restrict it to `fresh_ordered_relay`.
12. Audit paragraph: "has to be told how many steps" and "records nothing". Fix as above.
13. Order and wording: Part 3 comes before Part 2 in the file, and "entry" has two senses in limit 5.
14. Optional: add `fresh_retention`, a one-line corollary that ties the file to the "must be carried" half of c18.
