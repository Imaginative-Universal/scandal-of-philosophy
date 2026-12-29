# Back-translation of Stripped.lean

The file compiles without errors under Lean 4.34.1. The four theorems it checks with `#print axioms` depend on no axioms. There is no `sorry`. Claims below marked "(probe)" are not in the file; I checked them in `/home/user/audit/Probe.lean`, which also compiles.

**How I used the labels.** The prompt's definitions overlap. Two cases need saying in advance:

- A theorem whose conclusion is `False` has, by definition, hypotheses that cannot all hold. Read literally, VACUOUS fits every such theorem. I label them by how the contradiction is reached and record the literal point beside the label.
- DEGENERATE WITNESS is applied as written: a model with a constantly true or constantly false predicate gets the label even when the constancy does no harm. I say in each case whether it matters.

| Theorem | Label |
|---|---|
| `at_most_one_substantial_form` | SUBSTANTIVE |
| `scotist_ordered` | DEGENERATE WITNESS (harmless) |
| `scotist_two_forms` | DEGENERATE WITNESS |
| `scotist_not_firstActOnly` | DEGENERATE WITNESS (mostly harmless) |
| `sharedHeart_firstActOnly` | DEGENERATE WITNESS (matters) |
| `sharedHeart_not_ordered` | DEGENERATE WITNESS (matters) |
| `sharedHeart_two_forms` | DEGENERATE WITNESS |
| `second_form_of_whole_body_costs` | SUBSTANTIVE (a refutation; hypotheses jointly impossible) |
| `componentCase_consistent` | DEGENERATE WITNESS (matters; one clause is also empty) |
| `form_was_there_before` | IMMEDIATE |
| `principle_costs_the_blastomere` | IMMEDIATE (a refutation; hypotheses jointly impossible) |
| `negativeReading_holds` | DEGENERATE WITNESS (matters) |
| `affirmativeReading_holds` | DEGENERATE WITNESS (matters) |

## Item by item

### `structure Setting (Form)`
A collection of forms with two properties and one relation: a form may be `present`; a form may be `substantial`; and one form may stand to another in the relation `actualThrough`. No axioms constrain any of them. "Substantial" and "actual through" mean nothing beyond what later hypotheses say. Nothing says what the forms are present *in*; there is no body, matter or subject in the structure. The name does not settle which argument of `actualThrough` is actual through which.

### `def Ordered`
Any two different present forms are related by `actualThrough` in at least one direction. It does not require only one direction, or transitivity, so cycles are allowed; "comparable" describes it better than "ordered". It holds trivially if fewer than two forms are present.

### `def FirstActOnly`
For present `f` and `g`: if `actualThrough g f`, then `f` is not substantial. So a form in the second place of the relation to any present form is not substantial. This includes `g = f`: a present form related to itself is not substantial.

### `theorem at_most_one_substantial_form`: SUBSTANTIVE
In any setting that is `Ordered` and `FirstActOnly`, two present substantial forms cannot be different.

- Each of `Ordered` and `FirstActOnly` is needed: `sharedHeart` and `scotist` are the file's own counterexamples to dropping one. Presence is also needed (probe).
- The hypotheses are jointly satisfiable, even with two present forms, one substantial and one not (probe). The file itself gives no such model.
- The proof is short: comparability gives a direction, and `FirstActOnly` then denies substantiality to one of the two. The two hypotheses together carry the whole result. `FirstActOnly` is close to saying "no second substantial form among related forms".
- The conclusion is written as "not different" rather than "equal". Classically these are the same.

### `def scotist`
Two forms, `false` and `true`. Both are present and both substantial. The only instance of the relation is `actualThrough false true`.

### `theorem scotist_ordered`: DEGENERATE WITNESS (harmless)
The `scotist` setting is `Ordered`. `present` is constantly true, but that makes `Ordered` harder to satisfy, and the relation doing the work is not constant. `substantial` is also constant, but `Ordered` does not mention it. This is a real check of a small model.

### `theorem scotist_two_forms`: DEGENERATE WITNESS
Both forms are present, both are substantial, and they are different. `present` and `substantial` are constantly true, so this restates the definition.

### `theorem scotist_not_firstActOnly`: DEGENERATE WITNESS (mostly harmless)
The `scotist` setting violates `FirstActOnly`: `true` is in the second place of the relation to `false`, and is substantial. `substantial` is constantly true by stipulation. The violation is therefore built in, but it is a real instance and not an empty one.

### `def sharedHeart`
Two forms, both present, both substantial, and `actualThrough` never holds.

### `theorem sharedHeart_firstActOnly`: DEGENERATE WITNESS (matters)
The setting satisfies `FirstActOnly`. It does so only because `actualThrough` is constantly false, so nothing falls under the condition.

### `theorem sharedHeart_not_ordered`: DEGENERATE WITNESS (matters)
The setting is not `Ordered`. Again this is only because `actualThrough` is constantly false while two different forms are present.

### `theorem sharedHeart_two_forms`: DEGENERATE WITNESS
Both forms are present, substantial and different. `present` and `substantial` are constantly true.

Taken together, the `scotist` and `sharedHeart` theorems do establish something: neither `Ordered` nor `FirstActOnly` alone is enough for `at_most_one_substantial_form`. The degeneracy does not undermine that use.

### `structure BodyCase (Thing)`
Two named things, `B` and `H`, and five properties of things: `thinks`, `actualOfAKind`, `subjectOfSoul`, `completeWithoutSoul`, `soulSubstantialTo`. Nothing is assumed about them. `B` and `H` are not assumed different, and no relation (parthood, constitution, coincidence) connects them. "Soul" is not an object; it occurs only inside the names of properties.

### `theorem second_form_of_whole_body_costs`: SUBSTANTIVE (a refutation)
These eight claims cannot all be true: `B` is actual of a kind; `B` is subject of the soul; `B` is complete without the soul; whatever is actual of a kind and subject of the soul thinks; `H` thinks; any two thinkers are identical; the soul is not substantial to anything complete without it; the soul is substantial to `H`.

- The argument: `B` thinks, so `B` is `H`, so `H` is complete without the soul, so the soul is not substantial to `H`, contradicting the last claim.
- Read literally the hypotheses cannot all hold, which is what the theorem says. It is not immediate from any one of them.
- The name speaks of a "second form", but no form appears in the statement, nor any count of forms. The nearest hypothesis is `hBodyActual`. That a second form is what makes the body actual of a kind is interpretation outside the formal text.
- `hOneThinker` says there is one thinker in the whole type `Thing`, not one per place or per human being. The type must therefore be read as covering a single case.

### `def componentCase`
Two things: `B` is `false`, `H` is `true`. Everything thinks and everything is actual of a kind. Only `B` is subject of the soul and complete without it. The soul is substantial only to `H`.

### `theorem componentCase_consistent`: DEGENERATE WITNESS (matters)
In this model seven of the eight hypotheses of the previous theorem hold. The other, `hOneThinker`, is replaced by: any two thinkers are equal, or one is `false` and the other `true`.

- **The replacement clause is empty.** Any two elements of a two-element type satisfy it, whatever `thinks` means (probe). It places no limit on thinkers.
- **`hOneThinker` is false in this model** (probe): `B` and `H` are two different thinkers. The theorem does not say so.
- `thinks` and `actualOfAKind` are constantly true, so `hCharacterized` and `hHumanThinks` hold trivially.
- What it really shows is that the other seven claims are consistent if two thinkers are allowed. The name "consistent" could mislead a reader into thinking the original eight, or a natural weakening of the one-thinker claim, had been shown consistent.

### `structure Cases (Case)`
Cases with three properties: `after`, `before` and `altered`. What is there after or before is not stated in the structure. No time or change is modelled.

### `def NoFormWithoutAlteration`
Every case that has it after and did not have it before was altered.

### `theorem form_was_there_before`: IMMEDIATE
Given the principle, a case with it after and not altered is not one that lacked it before. This is the principle with its last step contraposed. All three hypotheses are used and needed. The conclusion is the double negation "not not before", which is weaker than "before" without classical logic; the name states the stronger form.

### `theorem principle_costs_the_blastomere`: IMMEDIATE (a refutation)
The principle cannot hold together with a case that has it after, was not altered, and did not have it before. The case is an arbitrary element; only its variable name is "blastomere". This is the same theorem as `form_was_there_before` with the last negation moved into the hypotheses: each proves the other with no further step (probe). They should not be counted as two results.

### `structure Restricted`
A `Cases` structure over exactly two cases (`false`, `true`), plus a property `excused` of cases.

### `def RestrictedPrinciple`
Every case that has it after and did not have it before was altered or is excused. Nothing limits what may be excused. If nothing is excused this is the original principle; if everything is, it is always true (both probe).

### `def negativeReading`
Both cases have it after; neither is altered; only `false` had it before; only `true` is excused.

### `theorem negativeReading_holds`: DEGENERATE WITNESS (matters)
The restricted principle holds here, `false` had it before, and `true` did not. `after` is constantly true and `altered` constantly false. `excused` is true of exactly the case that lacked it before, and choosing `excused` that way satisfies the restricted principle for any `Cases Bool` (probe). So the principle's truth here is stipulated.

### `def affirmativeReading`
Both cases have it after; neither had it before; neither is altered; both are excused.

### `theorem affirmativeReading_holds`: DEGENERATE WITNESS (matters)
The restricted principle holds here, and neither case had it before. `excused` is constantly true, which alone makes the restricted principle true whatever else is the case (probe). `after` is constantly true; `before` and `altered` are constantly false.

The two `Reading` theorems together show that the restricted principle does not settle whether case `false` had it before. This follows from `excused` being unconstrained.

## Question 1: contradictory hypotheses

Yes, in two theorems, and in both the contradiction is the stated conclusion:

- `second_form_of_whole_body_costs`: its eight hypotheses are jointly impossible.
- `principle_costs_the_blastomere`: its four hypotheses are jointly impossible.

No other theorem has contradictory hypotheses. Those of `at_most_one_substantial_form` and `form_was_there_before` are jointly satisfiable (probe). The remaining theorems have no hypotheses.

## Question 2: theorems concluding `False`

In both theorems every hypothesis is used in the proof, and none can be dropped. For each I found a model in which all the others hold (probe; for `hOneThinker` the model is the file's own `componentCase`).

### `second_form_of_whole_body_costs`

| Hypothesis | Used? | Does `False` follow without it? | Model showing this |
|---|---|---|---|
| `hBodyActual` | yes | no | nothing is actual of a kind; only `H` thinks |
| `hBodySubject` | yes | no | nothing is subject of the soul; only `H` thinks |
| `hBodyComplete` | yes | no | `B` = `H`; nothing is complete without the soul |
| `hCharacterized` | yes | no | `B` ≠ `H`; `B` is actual and subject but does not think |
| `hHumanThinks` | yes | no | `B` ≠ `H`; only `B` thinks |
| `hOneThinker` | yes | no | `componentCase`: `B` and `H` both think |
| `hOutside` | yes | no | `B` = `H`, complete without the soul, yet the soul is substantial to it |
| `hSoul` | yes | no | `B` = `H`; the soul is substantial to nothing |

### `principle_costs_the_blastomere`

| Hypothesis | Used? | Does `False` follow without it? | Model showing this (one case) |
|---|---|---|---|
| `hPrinciple` | yes | no | after, not before, not altered |
| `hAfter` | yes | no | not after, not before, not altered |
| `hUnaltered` | yes | no | after, not before, altered |
| `hOneOrganism` | yes | no | after, before, not altered |

`hOneOrganism` says only that the case did not have it `before`. The oneness of an organism does not appear in it.

(`form_was_there_before` ends in a negation, not in `False` as written, so it is not tabulated. Its three hypotheses are the first three above.)

## Question 3: the models

### `scotist`
**Proved:** it is `Ordered`; both forms are present, substantial and different; it is not `FirstActOnly`.

**Not proved, though the name may suggest it:** that the model represents any position held by Scotus or his followers; which form is the soul and which some other form; that the two forms belong to one thing or make up one thing; that the relation is a proper ordering (irreflexive, one-directional). The last is true of the definition but not stated.

### `sharedHeart`
**Proved:** it is `FirstActOnly`; it is not `Ordered`; both forms are present, substantial and different.

**Not proved:** anything about a heart or about sharing. No organ, body or shared subject appears in the model or in `Setting`. It is two unrelated substantial forms, and nothing says they are present in the same thing.

### `componentCase`
**Proved:** `B` is actual of a kind, subject of the soul and complete without it; whatever is actual and subject thinks; `H` thinks; any two thinkers are equal or are the two different elements (empty, see above); the soul is not substantial to anything complete without it; the soul is substantial to `H`.

**Not proved:**
- that `B` is a component or part of `H`; there is no parthood relation;
- that `B` and `H` are different, or that `B` thinks; both are true of the definition;
- that `hOneThinker` fails, which is the point on which the model escapes the refutation;
- that `B` and `H` count as one thinker in any sense, although the replacement clause may look like such a claim;
- that `H` is subject of the soul; in the model it is not.

### `negativeReading`
**Proved:** the restricted principle holds; case `false` had it before; case `true` did not.

**Not proved:** what the reading is a reading of, or what is negative in it; what the two cases stand for; that the excuse has any ground; that the unrestricted principle `NoFormWithoutAlteration` fails here, which it does (probe); that both cases have it after, and that neither is altered, which are true by definition but unstated.

### `affirmativeReading`
**Proved:** the restricted principle holds; neither case had it before.

**Not proved:** what is affirmed, or of what; what the two cases stand for; that everything is excused, which is the sole reason the principle holds; that the unrestricted principle fails here, which it does (probe). The file also has no theorem comparing the two readings or stating that the restricted principle leaves the matter open; the reader has to draw that by putting the two theorems side by side.
