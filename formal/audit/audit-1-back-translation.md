# Back-translation of six Lean files

Written from the comment-stripped copies only. Names are treated as labels. "World" means an element of whatever type `W` is, with nothing assumed about it. Claims marked **[checked]** were confirmed by a Lean proof added to a scratch copy (`/tmp/audit/scratch/F.lean`, `T.lean`, `A.lean`, `I.lean`, `X.lean`).

Two remarks apply throughout.

- **Existence theorems.** "There is a structure such that A, B, and not C" shows only that A and B do not logically entail C, as those conditions are defined here. It does not show that the model resembles any real case. A premise shown "needed" this way is one that cannot simply be deleted. A weaker premise might still do.
- **Propositions as sets of worlds.** `Proposition W` is `W → Prop`, so a proposition is a set of worlds. Two propositions true at the same worlds are the same proposition, whatever sentences express them. Every set of worlds counts as a proposition, including the set containing exactly one world.

---

## 1. Fitch.lean

**`Proposition W`** (abbrev). A predicate on worlds, that is, an arbitrary set of worlds.

**`Knowledge W`** (structure). An operator `K` from propositions to propositions, with two laws at every world. Factivity: if `K p` holds, `p` holds. Distribution: if `K` holds of the conjunction of `p` and `q`, it holds of `p` and of `q`.
*Flags.* No knower, time, evidence, or possibility of coming to know is represented. The identity operator qualifies as "knowledge." Because propositions are sets, distribution makes `K` closed under all entailment between propositions: if `p` entails `q`, then `p` is the same set as "p and q," so `K p` gives `K q`. The two modest-looking laws therefore amount to factivity plus one form of logical omniscience.

**`Knowable R k`** (def). For every proposition `p` and world `w`: if `p` is true at `w`, there is a world `v` related to `w` by `R` at which `K p` holds. `R` is an arbitrary relation, not assumed reflexive or anything else.
*Flags.* By factivity `p` must also be true at `v`. Since `p` ranges over all sets of worlds, it includes "being exactly world `w`." That proposition is true only at `w`, so it can be known only at `w`. `Knowable` with factivity therefore already forces `R w w` and forces the maximally specific truth about `w` to be known at `w` itself **[checked for `R w w`]**. This is far stronger than "every truth we can state could be known."

**`AllKnown k`** (def). Every proposition true at a world satisfies `K` at that same world. No "someday" or "by someone" appears.

**`no_known_unknown_truth`**. For any `K` with the two laws, any `p`, and any world `v`: `K` does not hold at `v` of "p, and not K p." No knowability assumption is involved.

**`fitch_constructive`**. Hypothesis: `Knowable R k`. Conclusion: for every `p` and `w`, if `p` is true at `w`, then it is not the case that `K p` fails at `w` (a double negation).
*Flag.* The name, and its separation from the next theorem, suggest that without classical logic one gets only the double negation. In this encoding that is false; see `fitch`.

**`fitch`**. Hypothesis: `Knowable R k`. Conclusion: `AllKnown k`. The given proof uses proof by contradiction.
*Flag, serious.* Excluded middle is not needed. I proved the identical statement with no use of `Classical.choice`, only Lean's propositional and function extensionality **[checked]**. Apply knowability to "being exactly `w`"; factivity puts the knowing world at `w`; distribution then yields `K q` at `w` for every `q` true there. This never uses the proposition "p and p is unknown." So the formal result does not depend on the Fitch conjunction, and it does not support the idea that an intuitionist can stop at the double negation. Both points are effects of treating every set of worlds as a proposition.

**`collapse`**. Under the same hypothesis, `p` holds at `w` if and only if `K p` holds at `w`, for each `p` and `w`.
*Flag.* Left to right is `fitch`. Right to left is just the factivity law and does not use knowability. `K` turns out to be the identity operator. What collapses is truth and `K`; nothing is said about possibility.

**What a reader could wrongly conclude.** That the file isolates the Fitch paradox and shows exactly what is lost without classical logic. It does show that the listed assumptions entail omniscience. But the encoding contains a second, non-Fitch route to the same result, and that route works constructively. The file also does not show that any restricted knowability principle, such as one limited to propositions expressible in a language, collapses.

---

## 2. FitchPremises.lean

**`Proposition W`**. As above, declared again.

**`Factive K`**, **`Distrib K`**. The two laws from file 1, now stated separately about an arbitrary operator.

**`Knowable R K`**, **`AllKnown K`**. The same conditions as in file 1, but about a bare operator with no laws built in.
*Flag.* The two files are not linked by any import or theorem. The match is by inspection. Also, without factivity, `Knowable` does not require `p` to be true at the world where it is "known."

**`factivity_needed`**. There is an operator on propositions over a two-world type that satisfies distribution and knowability (with every world related to every world) but not `AllKnown`.
*Witness.* Worlds are `true` and `false`. `K p w` is defined as "w is `true`," ignoring `p`. At `true` every proposition is "known," including the contradictory one and those false there. At `false` nothing is known.
*What it shows.* Distribution and knowability alone do not entail that all truths are known.
*What it does not show.* That full factivity is required. The Fitch proof uses only the consequence that "p and p is unknown" is never known, and this theorem does not address principles weaker than factivity.
*Flag, serious.* The model is degenerate. `K` pays no attention to its proposition, and knowability is met only because one world "knows" everything, contradictions included. A truth at `false` may be "known" at `true` where it is untrue.

**`distribution_needed`**. There is an operator over two worlds that satisfies factivity and knowability (with every world related to every world) but not `AllKnown`.
*Witness.* `K p w` holds when `p` is true at `w` and either `w` is `true` or `p` is exactly the proposition "being the world `false`." At `true` all truths are known. At `false` exactly one proposition is known: the most specific truth there.
*What it shows.* Factivity and knowability alone do not entail omniscience.
*Flags.* Not vacuous, but contrived. The knower at `false` knows the strongest truth about its world and yet does not know the tautology. The failure of distribution is the failure to know anything weaker than what is known. The theorem states neither that distribution fails nor how it fails; that follows from file 1. As before, "needed" means only "cannot be deleted outright."

**What a reader could wrongly conclude.** That factivity and distribution are each the minimal or indispensable assumption, or that a plausible notion of knowledge escapes the paradox by lacking one of them. The file shows neither. It also contains no result showing that knowability is needed, and no result about `R`, which is total in both models.

---

## 3. ExternalWorld/Trace.lean

### First half: readings

**`Reading`** (structure). A type `Thing`; six arbitrary predicates on it (`Rep`, `Persists`, `Lawful`, `BeliefInTrace`, `Spatial`, `PartOfSubject`); and one arbitrary proposition `KnowsPastOrder`. No assumption is made about any of them, and none is related to another.
*Flag.* `KnowsPastOrder` has no internal structure: no subject, no past, no order, and no factivity. `Persists` has no connection with time. `BeliefInTrace` has no connection with `IsTrace`.

**`IsTrace x`**. `x` is `Persists` and `Lawful`. Nothing about being caused by, or a record of, anything.

**`K`**. Another name for `KnowsPastOrder`; the same proposition.

**`T`**. If `KnowsPastOrder`, then some thing is a trace. A bare material conditional, not "necessarily," "because," or "is a condition of."

**`F`**. Nothing that is `Rep` is a trace.

**`TWeak`**. If `KnowsPastOrder`, then some thing is both `Rep` and `BeliefInTrace`.
*Flag, serious.* `TWeak` is not a weakening of `T`. `K`, `T`, and `F` can all hold while `TWeak` fails **[checked]**, so `T` does not imply it. The two are logically unrelated conditionals about unrelated predicates.

**`Conclusion`**. Some thing is not `Rep`, is `Persists`, and is `Lawful`: a non-`Rep` trace.
*Flag.* It does not mention being external, spatial, or distinct from the subject. Given `F`, it is equivalent to "some trace exists" **[checked]**.

**`trace_argument`**. For any reading, `K`, `T`, and `F` together entail `Conclusion`. All hypotheses are used.
*Flag.* One modus ponens (a trace exists) and one use of `F` (it is not `Rep`). The whole content is in the premises, chiefly `T`, which asserts the existence of the trace outright.

**`weakened_T_does_not_suffice`**. There is a reading with `K`, `TWeak`, and `F` but not `Conclusion`.
*Witness.* One thing. `Rep` and `BeliefInTrace` are true of it. `Persists`, `Lawful`, `Spatial`, and `PartOfSubject` are false. `KnowsPastOrder` is true.
*What it shows.* A premise that never mentions traces does not produce one.
*Flags.* Degenerate: `F` holds only because there are no traces. The result is close to automatic, since `BeliefInTrace` is unconstrained. Since `TWeak` is not weaker than `T`, the word "weakened" is wrong as logic.

**`K_is_needed`**. There is a reading with `T` and `F` but not `Conclusion`.
*Witness.* One thing, `Rep`, with nothing persisting or lawful. `KnowsPastOrder` is false.
*Flag.* Degenerate twice: `T` holds because its antecedent is false, and `F` because there are no traces.

**`T_is_needed`**. There is a reading with `K` and `F` but not `Conclusion`.
*Witness.* The same, with `KnowsPastOrder` true.
*Flag.* `F` again holds only because there are no traces.

**`F_is_needed`**. There is a reading with `K` and `T` but not `Conclusion`.
*Witness.* One thing that is `Rep`, `Persists`, and `Lawful`; `KnowsPastOrder` is true. The trace is itself a representation. Here the premises hold substantively.

**`trace_need_not_be_spatial`**. There is a reading with `K`, `T`, and `F` in which no trace is `Spatial`.
*Witness.* Two things. `false` is `Rep`; `true` is `Persists` and `Lawful`. `KnowsPastOrder` is true. `Spatial` is false of everything.
*What it shows.* The premises do not entail that a trace is `Spatial`.
*Flag, serious.* This is guaranteed as soon as one sees that no premise mentions `Spatial`. The model has no spatial things at all, so no contrast between spatial and non-spatial traces is modeled. A trace does exist, so the final clause is not vacuous.

**`trace_may_be_part_of_subject`**. There is a reading with `K`, `T`, and `F` in which every trace is `PartOfSubject` and not `Rep`.
*Witness.* As above, but `PartOfSubject` is true of exactly the thing `true`.
*Flags, serious.* The same point applies: `PartOfSubject` is an unconstrained label painted onto the trace. The clause "not `Rep`" is redundant, since it already follows from `F`.

### Second half: dynamics

**`Dynamics State`** (structure). A function giving, for each starting state and each natural-number time, a state, with the state at time 0 being the starting state. So it is deterministic. No other law is assumed.

**`Responsive d F J k`**. For all starting states `a` and `b`: if `J` gives the same verdict on their states at time `k`, then `F` has the same truth value for `a` and for `b`. In short, the verdict at `k` determines whether `F` held at the start.
*Flags.* It does not say the verdict is correct. A `J` that is always wrong about `F` is responsive **[checked]**. If `F` is constant, everything is responsive to it **[checked]**. `F` can only concern the starting state, and `J` sees the whole state at `k`.

**`IsLocal d`**. There is a single function `step` such that each next state is `step` of the current state, for every starting state and time.
*Flag, serious.* Nothing spatial is involved, and no notion of parts or neighbors. It says the present total state determines the next one, by a rule that does not change over time. "Memoryless" or "Markov, with a fixed law" would be accurate. The fixed-law part is more than the proofs need.

**`Carries d F j`**. If two starting states lead to the same total state at time `j`, they agree on `F`. That is, the total state at `j` determines whether `F` held at the start.
*Flag, serious.* No carrier appears. No thing, part, trace, or persisting item is mentioned, only that information has not been erased from the whole state.

**`local_agreement`**. If the dynamics is `IsLocal` and two runs are in the same state at time `j`, they are in the same state at every later time.

**`responsive_needs_carrier`**. If the dynamics is `IsLocal` and the verdict `J` at time `k` determines `F` at the start, then at every time `j` up to and including `k` the total state determines `F` at the start.
*Flags.* A result about information not being recoverable once lost. For `j = k` locality is not used **[checked]**, and for `j = 0` the claim is trivial. "Carrier" overstates it: nothing persists and nothing in particular carries.

**`no_carrier_free_check`**. Same hypotheses, with `J` renamed `V`. Conclusion: the state at `k` determines `F`, and so does the state at every `j` up to `k`.
*Flag, serious.* This is `responsive_needs_carrier` again. The first conjunct is the case `j = k` of the second. Nothing marks `V` as a check or verification, as opposed to any other predicate.

**`belief_without_carrier_is_unresponsive`**. There is a dynamics on a two-state type such that, for every predicate `J`, `J` at time 1 does not determine whether the starting state was `true`.
*Witness.* The state is the starting state at time 0 and `false` at every later time.
*Flags, serious.* This is one example, not the generalization its name states. The statement contains no belief and does not say that a carrier is absent. The example works because everything is erased after one step. The general claim is the contrapositive of `responsive_needs_carrier` and is not stated here.

**`locality_is_needed`**. There are a dynamics on two states and predicates `F` and `J` such that `J` at time 2 determines `F` at the start, but the state at time 1 does not.
*Witness.* The state is the starting state at every time except time 1, when it is `false`. `F` and `J` are both "is `true`."
*What it shows.* Dropping `IsLocal` makes `responsive_needs_carrier` false. The information vanishes and reappears.
*Flag.* The statement does not itself say that the dynamics is not `IsLocal`; that follows from the earlier theorem.

**`World`** (structure). A state type with an `IsLocal` dynamics; separately, a type of things, an arbitrary relation "thing exists at time," and a function `bearer` choosing for each time a thing that exists then.
*Flag, serious.* The things and the states are not connected. No field says that the bearer bears, realizes, or carries the state; `bearer` only guarantees that something exists at each time.

**`World.Persists w x`**. `x` exists at two different times.
*Flag.* Not the `Persists` of `Reading`, which is an arbitrary predicate. The shared name hides the difference. The two times need not be adjacent.

**`relay`**. There are a world and predicates `F` and `J` such that `J` at every time determines `F` at the start, while no thing exists at two different times.
*Witness.* The state type is `Bool`, and the state never changes. Things are the natural numbers, and thing `x` exists only at time `x`. The bearer at time `n` is `n`. `F` and `J` are both "is `true`."
*What it shows.* The definitions of `Responsive` and `World` do not entail that some thing persists.
*Flags, serious.* It does not model a relay, since nothing is handed from one thing to the next. The two halves are independent stipulations placed side by side. The same momentary things can be attached to any responsive `IsLocal` dynamics whatever **[checked]**. And the state is itself unchanging throughout, so something constant does run through the model, though it is not counted as a "thing."

**What a reader could wrongly conclude.** That the file proves that knowledge of the past requires an enduring, lawful, non-mental thing, with the second half supporting premise `T` of the first. No theorem connects the halves. The first half assumes the existence of a trace. The second half shows only that information lost by a memoryless system cannot return, and its last theorem denies that this requires a persisting thing. Nor is it established in any substantive sense that traces could be non-spatial or parts of the subject: those labels were simply left free.

---

## 4. LanguageAndTruth/Acceptance.lean

**`hallucination_argument`**. For any two predicates on sentences, `IsTrue` and `Acceptable`: if some sentence is acceptable and not true, then it is not the case that, for all sentences, true and acceptable coincide.
*Flags.* The hypothesis is directly a counterexample to one half of the denied biconditional, so the step is immediate. Only coincidence in extension is refuted. Nothing about hallucination or meaning is represented.

**`premise_one_exactly`**. If `IsTrue` and `D` coincide on every sentence, then "every `A` sentence is true" is equivalent to "every `A` sentence is `D`."
*Flag.* Replacement of one predicate by a coextensive one; trivial. The statement does not reveal what "premise one" is.

**`other_notion_does_not_refute`**. There are three predicates on a two-element type such that `IsTrue` and `D` coincide, and some element is `A` but not `IsTrue`.
*Witness.* `IsTrue` and `D` are both "equals `true`"; `A` is true of everything.
*Flags, serious.* `D` is literally the same predicate as `IsTrue`, so the coincidence is reflexivity. The remaining content is that some predicate goes beyond another. No property distinguishes `D` as a notion of acceptability.

**`Practice`** (structure). A type of times, a type of sentences, two arbitrary time-indexed predicates `Accepts` and `TrueAt`, and an arbitrary function `wasNotTrue` from a time and a sentence to a sentence.
*Flag.* Times have no order. `wasNotTrue` has no assigned meaning; it could return its input.

**`Reduction`**. At every time, for every sentence, it is true at that time if and only if accepted at that time.

**`SelfCorrects`**. There are times `t` and `t'` and a sentence `s` such that `s` is accepted at `t` and `wasNotTrue t s` is accepted at `t'`.
*Flag, serious.* Nothing requires `t'` to be later than `t`, or even different. Nothing requires that `s` stop being accepted. A practice that accepts everything at a single time satisfies it **[checked]**.

**`Stable`**. For all `t`, `t'`, `s`: if `wasNotTrue t s` is true at `t'`, then `s` is not true at `t`.
*Flag, serious.* This is not stability of truth over time. It is a one-directional correctness condition on `wasNotTrue`. Truth values may change arbitrarily between times.

**`self_correction_cost`**. `Reduction`, `SelfCorrects`, and `Stable` cannot all hold.
*Flags.* Only the direction "accepted implies true" of `Reduction` is used; the same contradiction follows from that alone **[checked]**. So the clash is with infallible acceptance, not with reduction in particular.

**`timeless_reduction_forbids_revision`**. If a time-independent truth predicate coincides with acceptance at every time, then acceptance is the same at all times.
*Flags.* Immediate. It rules out every change in acceptance, including merely learning something new, not only revision.

**`Sent Time`** (inductive). Sentences built from a single `base` sentence by repeatedly applying `wasNot t`.

**`realTrue`**. `base` is false; `wasNot t s` is true exactly when `s` is not.
*Flag.* The time label is ignored. `wasNot` is plain negation.

**`revises t s`**. At time `false`, exactly `base` is accepted. At time `true`, exactly `wasNot false base` is accepted.

**`realist_exit`**. There is a practice with `SelfCorrects` and `Stable` but not `Reduction`.
*Witness.* Two times, sentences `Sent Bool`, acceptance `revises`, truth `realTrue` at every time, `wasNotTrue` is `wasNot`.
*What it shows.* The other two conditions are jointly consistent without `Reduction`.
*Flags.* `Stable` holds by unfolding, since `wasNot` is negation by stipulation. "Realist" amounts to a truth predicate stipulated independently of time and acceptance. The model is thin, but not vacuous.

**`relativist_exit`**. There is a practice with `Reduction` and `SelfCorrects` but not `Stable`.
*Witness.* The same, with truth defined as acceptance (`revises`).
*Flags.* `Reduction` holds by stipulation. The failure of `Stable` consists in `base` being true at one time and "`base` was not true then" being true at the other. That failure is already forced by `self_correction_cost`.

**`unrevising_exit`**. There is a practice with `Reduction` and `Stable` but not `SelfCorrects`.
*Witness.* `Accepts` and `TrueAt` both hold of `base` only, at all times.
*Flag, serious.* Degenerate. No `wasNot` sentence is ever true or accepted, so `Stable` holds vacuously and `SelfCorrects` fails for want of any candidate. Neither `wasNot t (wasNot t base)` nor `wasNot t base` is true, so `wasNot` does not behave as a denial. A better model exists: let both predicates be `realTrue` **[checked]**.

**`EventuallyAccepted Accepts s`**. There is a time `n` such that `s` is accepted at `n` and at every later time.

**`long_run_reduction_survives`**. There are an acceptance relation over natural-number times and a truth predicate such that: truth coincides with being eventually always accepted; some sentence is accepted at 0, is not true, and has its `wasNot 0` accepted at 1; and whenever `wasNot t s` is true, `s` is not.
*Witness.* Truth is `realTrue`. At time 0 only `base` is accepted. At every time from 1 on, exactly the `realTrue` sentences are accepted.
*What it shows.* The three conditions are jointly consistent.
*Flags, serious.* From time 1 the acceptors are perfectly accurate by stipulation, because acceptance is defined as truth. The match between truth and the long run is built in from the truth side, so the model gives no support to truth's being constituted by long-run acceptance. "Survives" means only "is not contradictory."

**`FixedBy IsTrue disc`**. For all worlds `w`, `w'` and every sentence: if `disc` has the same value at both, the sentence has the same truth value at both. Truth supervenes on `disc`.

**`SettledBySaid said disc`**. `disc` is a function of `said`: some `f` gives `disc w = f (said w)` for every world.

**`discourse_dilemma`**. Suppose two worlds have the same `said` value but differ on the truth of some sentence. Then any `disc` on which truth supervenes is not a function of `said`.
*Flags.* Not stated as a dilemma; it is one conditional. In substance: if truth does not supervene on `said`, it does not supervene on anything determined by `said`. The hypothesis states the failure of supervenience outright. `disc` and `said` are arbitrary functions; nothing represents discourse or saying.

**`two_world_premise_is_needed`**. There are functions on a two-element type of worlds such that truth supervenes on `said`, and `said` is a function of itself.
*Witness.* Worlds and records are `Bool`, `said` is the identity, there is one sentence, and it is true exactly at world `true`.
*Flags, serious.* The second conjunct, `SettledBySaid said said`, is true of every function whatever **[checked]**. The statement mentions neither the two-world premise nor its failure. It is a counterexample to the previous theorem without `hPair`, but only because the record already identifies the world completely and `disc` is chosen to be `said`.

**What a reader could wrongly conclude.** That identifying truth with acceptance has been refuted, or that the three "exits" are shown to be viable and exhaustive philosophical positions. What is shown is that a pointwise biconditional fails once a counterexample is assumed; that three stipulated conditions clash; and that dropping any one restores consistency in toy models with one basic sentence. The word "reduction" throughout means only sameness of extension.

---

## 5. LanguageAndTruth/Illusion.lean

**`Frame`** (structure). A type of sentences and a type of ways, with four arbitrary predicates or relations: `IsHowThingsAre` on ways, `FallsShort` and `Articulates` between sentences and ways, and `HeldTrue` on sentences. None is constrained.

**`Illusory s`**. Some way that is how things are is one that `s` falls short of.

**`TruthIsIllusion`**. Every held-true sentence is `Illusory`.
*Flag, serious.* Truth does not appear. The claim concerns sentences *held* true, and it is vacuous if none are held.

**`NoRealityApart`**. For every way that is how things are, some held-true sentence articulates it.
*Flag.* Weaker than the name. It says every actual way is articulated by something held, not that ways depend on sentences or are identical with them. It is vacuous if no way is actual.

**`Fit`**. If a sentence articulates a way, it does not fall short of that way.

**`OneWay`**. Any two ways that are how things are are identical: at most one, possibly none.

**`SomethingHeld`**. Some sentence is held true.

**`illusion_needs_contrast`**. `TruthIsIllusion`, `NoRealityApart`, `Fit`, `OneWay`, and `SomethingHeld` cannot all hold. All five hypotheses are used.
*Flags.* The name singles out one culprit, but the theorem says only that the five conflict. Any of the five may be dropped, and the file supplies models for three. Models dropping `Fit` or `SomethingHeld` exist but are not in the file **[checked]**. Given `NoRealityApart`, dropping `SomethingHeld` forces there to be no way things are at all **[checked]**.

**`skeptical_exit`**. There is a frame with everything but `NoRealityApart`.
*Witness.* One sentence, one way. The way is actual, the sentence is held true and falls short, and `Articulates` is always false.
*Flag, serious.* `Fit` holds vacuously because nothing articulates anything. This is avoidable: a frame with an unheld sentence that does articulate the way also works **[checked]**.

**`idealist_exit`**. There is a frame with everything but `TruthIsIllusion`.
*Witness.* One sentence, one way. The way is actual, the sentence is held and articulates it, and `FallsShort` is always false.
*Flags.* Falling short never occurs, so `Fit` is trivially satisfied. The sole sentence and the sole way match by stipulation. No dependence of reality on discourse is modeled, although the name says "idealist."

**`perspectivist_exit`**. There is a frame with everything but `OneWay`.
*Witness.* Two sentences and two ways, both `Bool`. All ways are actual, all sentences are held, a sentence articulates the way equal to it and falls short of the other.
*Flag.* The conditions hold substantively, and this is the best of the three models. It depends on `Illusory` meaning "falls short of *some* actual way." If it meant "falls short of *every* actual way," each sentence here would escape, since each articulates one.

**`TruthTalk`** (structure). A type of sentences with four arbitrary predicates: `Holds`, `T`, `Corresponds`, and `HeldTrue`. No sentence has any content or structure.

**`Deflationism`**. For every sentence, `T` if and only if `Holds`.
*Flag, serious.* Two predicates coincide. This is something a correspondence theorist could equally accept, and it is compatible with every sentence being `Corresponds` **[checked]**. Nothing says that `T` has no further nature.

**`NoCorrespondence`**. No sentence is `Corresponds`. `Corresponds` is an unconstrained label.

**`nothing_is_true_refutes_itself`**. Assume `Deflationism`, and a sentence `θ` that holds if and only if no sentence is `T`. Then `θ` does not hold.
*Flags.* The conclusion is that `θ` fails, not that a contradiction arises. That `θ` "says" nothing is true is represented only as a match of truth values, and only one direction is used. Likewise only `Holds` implies `T` is used from `Deflationism`. Neither excess weakens the result.

**`error_theory_refutes_itself`**. Assume `Deflationism`, and a held-true `θ` that holds if and only if no held-true sentence is `T`. Then `θ` does not hold.
*Flags.* "Refutes itself" requires that `θ` be held. If it is not, it may hold **[checked]**. The previous theorem is the special case in which everything is held; the proofs are the same.

**`self_exempting_error_theory`**. There are a `TruthTalk` and a held-true `θ` such that `Deflationism` holds, `θ` holds if and only if every *other* held-true sentence is not `T`, and `θ` holds and is `T`.
*Witness.* Two sentences, both held. `θ` is `true`, which holds and is `T`; `false` neither holds nor is `T`. `Corresponds` is always false and irrelevant.
*Flags, serious.* The condition meant to give `θ` its content is only a biconditional between two facts true in this one model. Any true sentence would satisfy it here. So the model contains a true sentence beside a false one, not a sentence that expresses an error theory and exempts itself. "`θ` is `T`" is redundant, given that `θ` holds and `Deflationism`. That exactly one other sentence exists, and is false, is stipulated.

**`deflationist_option`**. There is a `TruthTalk` with `Deflationism` and `NoCorrespondence` in which something is held true and every held-true sentence is `T`.
*Witness.* One sentence, for which `Holds`, `T`, and `HeldTrue` are true. `Corresponds` is always false.
*Flags, serious.* Nearly empty. `Corresponds` appears in no other condition, so setting it false can never cause a conflict. `T` and `Holds` are the same constant predicate. The result does not show that truth without correspondence is coherent, only that an unconstrained label can be switched off.

**What a reader could wrongly conclude.** That "truth is an illusion" has been shown incoherent without an independent reality. The theorem is about held-true sentences and one inconsistent set of five conditions, with other ways out. Nor does the file show that deflationism is viable: the central terms are unconstrained, and the self-reference results rest on assumed truth-value matches rather than on any account of what a sentence says.

---

## 6. TranscendentalArguments.lean

**`Proposition W`**. A set of worlds, as in file 1.

**`Valid P Q`**. At every world where `P` holds, `Q` holds.
*Flag.* Truth-preservation over all of `W` between two sets of worlds. It is a relation between one premise and one conclusion, not a property of arguments with steps, and has nothing distinctively transcendental.

**`Weakening Bel P Q`**. There is a world where `P` holds, `Bel Q` holds, and `Q` does not. `Bel` is an arbitrary operator on propositions, with no believer and no laws.
*Flag, serious.* This does not define a weakened conclusion, for example "P supports only that we believe Q." It says that a world with a false belief in `Q` exists among the `P` worlds. "Counterexample with false belief" would describe it.

**`ceiling`**. Given a family of worlds `src i`: if `P` holds at each and `P` entails `Q`, then `Q` holds at each.
*Flags, serious.* This is the definition of `Valid` applied to chosen worlds. The name suggests an upper limit on what can be established. No limit is stated. The theorem guarantees `Q`; it does not say nothing more can be had. It is vacuous if the index type is empty.

**`no_valid_argument_separates`**. If `P` holds at worlds `a` and `b`, `F` holds at `a`, and `F` fails at `b`, then `P` entails neither `F` nor the negation of `F`.
*Flags.* Immediate: `b` is a counterexample to the first and `a` to the second. It concerns entailment from `P` alone; stronger premises are untouched. That such worlds exist is assumed.

**`valid_excludes_weakening`**. If `P` entails `Q`, there is no `Weakening`.
*Flag.* A valid entailment has no counterexample. The belief clause plays no role.

**`valid_iff_no_weakening`**. Suppose `P` entails `Bel Q`. Then `P` entails `Q` if and only if there is no `Weakening`.
*Flag, serious.* Under the hypothesis the belief clause is automatic at every `P` world, so `Weakening` reduces to "`P` holds and `Q` fails somewhere." The theorem is then the definition of validity restated: valid if and only if no counterexample. Proved classically.

**`weakening_possible_for_some`**. There are `Bel`, `P`, and `Q` over a one-world type such that `P` entails `Bel Q`, and `Weakening` holds.
*Witness.* One world. `Bel` is true of every proposition. `P` is always true, `Q` always false.
*Flag, serious.* Degenerate. `Q` is the impossible proposition, and the believer believes everything, contradictions included. A better model exists with two worlds, contingent `Q`, and a `Bel` that never holds of the contradiction **[checked]**.

**`CannotBeFalselyBelieved Bel Q`**. At every world, if `Bel Q` holds then `Q` holds.
*Flag.* Vacuously satisfied if `Q` is never believed.

**`ConditionOfBelief Bel Q`**. At every world, if any proposition at all satisfies `Bel`, then `Q` holds.
*Flag.* Vacuously satisfied by every `Q`, even the impossible one, if `Bel` never holds **[checked]**. "Condition" means only that belief entails `Q`; nothing explanatory is included.

**`conditionOfBelief_cannot_be_falsely_believed`**. If the existence of any belief entails `Q`, then belief in `Q` entails `Q`. Immediate instantiation.

**`no_weakening_of_cannot_be_falsely_believed`**. If belief in `Q` entails `Q`, there is no `Weakening` for `Q`, for any `P`. Immediate from the definitions.

**`weakening_fails_iff`**. There is no `Weakening` from any `P` to `Q` if and only if belief in `Q` entails `Q`.
*Flag.* Nearly definitional: take `P` to be always true, and `Weakening` just means "`Q` is somewhere falsely believed." Proved classically. "Fails" here means "for every premise," which the name does not say.

**`no_weakening_for_condition_of_belief`**. If any belief entails `Q`, there is no `Weakening` to `Q` from the given `P`. The two preceding implications composed.

**`Diverge Bel`**. The proposition true at a world when some proposition is either true and not believed there, or believed and not true there.
*Flag, serious.* Very easy to satisfy: a single unbelieved truth is enough **[checked]**, and every set of worlds counts as a truth candidate. It fails only where belief is both infallible and omniscient over all sets of worlds. It covers ignorance as much as error. It also quantifies over all propositions including itself, which Lean allows but some logics do not.

**`weakening_commits_to_divergence`**. If `Bel Q` holds at `w` and `Q` does not, then `Diverge` holds at `w`.
*Flags.* `Weakening` does not appear in the statement, and neither does `P`. "Commits" is misleading: `Diverge` is *true* there; nobody is said to accept, or be bound to accept, it. Existential introduction.

**`diverge_not_falsely_believed`**. If `Diverge` is believed at `w`, it is not the case that `Diverge` fails at `w` (a double negation).
*Reason.* If it failed, believing it would itself be a false belief, hence a divergence.

**`diverge_cannot_be_falsely_believed`**. For every `Bel`, belief in `Diverge` entails `Diverge`. The classical form of the previous theorem, with the double negation removed.

**`no_weakening_for_divergence`**. For every `Bel` and `P`, there is no `Weakening` to `Diverge`.
*Flag.* A corollary. It does not say that `P` entails `Diverge`, or that `Diverge` is true or believed anywhere.

**`TruthIsBelief Bel`**. The proposition true at a world when, for every proposition, it is true there if and only if believed there.
*Flags, serious.* Classically this is exactly the negation of `Diverge` **[checked]**: two names for one proposition and its denial. It is a pointwise coincidence at a single world, not a claim about what truth is. It requires omniscience as well as infallibility.

**`truthIsBelief_excludes_believed_divergence`**. If truth and belief coincide at `w`, then `Diverge` is not believed at `w`.

**`believed_divergence_refutes_truthIsBelief`**. If `Diverge` is believed at `w`, truth and belief do not coincide at `w`.
*Flag, serious.* The contrapositive of the preceding theorem, with the same content. Since `TruthIsBelief` is the negation of `Diverge`, both are classically also the same result as `diverge_cannot_be_falsely_believed`. That is one fact under several names.

**`Measure Bel`**. For a family of belief operators indexed by agents, the proposition true at a world when every agent's every belief is true there.
*Flags.* One direction only: beliefs are true, not that truths are believed. Truth is absolute, not "true for" an agent, so this is universal infallibility and not relativism. With no agents it is trivially true. `Bel` here takes an agent, unlike elsewhere in the file.

**`peritrope`**. If some agent at `w` believes that `Measure` fails, then `Measure` fails at `w`.
*Flags, serious.* A two-step instantiation: if all beliefs are true, so is this one. It assumes that a dissenter exists. It does not show `Measure` inconsistent, and `Measure` can hold if nobody disbelieves it **[checked]**. A relativist who says beliefs are true *for* their holder is not addressed.

**What a reader could wrongly conclude.** That the file sets a limit on transcendental arguments and identifies which conclusions resist retreat to "we must believe it." Most of the theorems unfold the definitions of entailment and counterexample, and nothing characterizes a transcendental argument. The one self-applying result says that anyone who believes that their beliefs and the truth do not match perfectly is right. That is true largely because any single error or gap in knowledge makes it so, and it gives no support to an external world. Relativism in its usual form is not refuted.
