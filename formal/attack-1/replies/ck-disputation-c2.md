## Reading
Under classical logic, if an obligational thesis is consistent, any respondent adhering to Burley's rules keeps their granted commitments free of contradiction over any number of rounds, regardless of whether the thesis is true.

## Reconstruction
1. (STATED) At each step, the respondent's commitments consist of the initial thesis (*positum*), all conceded sentences, and the contradictories of all denied sentences.
2. (STATED) The initial thesis is consistent.
3. (STATED) Under Burley's rules, when a sentence is proposed, the respondent concedes it if it follows from current commitments, denies it if its contradictory follows, and otherwise concedes, denies, or doubts according to the facts.
4. (STATED) In classical propositional logic, if neither a sentence nor its contradictory follows from a consistent set, adding either sentence preserves consistency.
5. (ADDED) Adding a sentence that already follows from a consistent set preserves consistency, and doubting adds nothing to the set.
6. (ADDED) Every obligation governed by Burley's rules is a *positio* governed by Premise 3, and "never grants a contradiction" means keeping the commitment set consistent.
7. Conclusion: By induction on the steps of the disputation, a respondent following Burley's rules maintains a consistent commitment set—and thus never grants a contradiction—for any finite number of steps, regardless of the thesis's truth.

## Attempts
(a) Inference. Because the author claims a classical validity certificate, let us test whether Premises 1–4 entail the conclusion. Suppose $\{p\}$ is consistent. At every step $n$, the current commitment set $C_n$ is consistent: if $C_n \vdash \phi$, $C_{n+1} = C_n \cup \{\phi\}$ is consistent; if $C_n \vdash \neg\phi$, $C_{n+1} = C_n \cup \{\neg\phi\}$ is consistent; if neither, $C_n \cup \{\phi\}$, $C_n \cup \{\neg\phi\}$, and $C_n$ are all consistent by Premise 4. No countermodel exists to the mathematical induction itself; the pure inference from the idealized rules to commitment-set consistency holds, so a direct inference attack on the induction fails.

(b) Premise. Premise 1 ("Burley's rules: concede a proposed sentence that follows from the thesis...") is false as a characterization of "an obligation" in Burley. In *Obligations* (trans. Kretzmann & Stump 1988), Burley divides obligations into six species—*positio*, *depositio*, *dubitatio*, *institutio*, *petitio*, and *sit verum*—and subdivides *positio* itself into *positio possibilis*, *positio impossibilis*, and *positio dependens* (including *cadens*, where the obligation ceases mid-disputation). In *depositio*, the thesis (*depositum*) laid down must be *denied*, not conceded. If a necessary truth (e.g., $p \lor \neg p$, which is consistent) is laid down in *depositio*, denying it immediately yields an inconsistent commitment set.

(c) Wording. First, the claim says "for an obligation," saying far more than the argument shows, since the premises and proof cover only simple *positio*. Second, "answer according to the facts, or doubt" misstates Burley's epistemic rule for irrelevant sentences (concede if *known* to be true, deny if *known* to be false, doubt if uncertain), though as the author notes, the third rule does no work in the consistency proof. Third, "grants a contradiction" is ambiguous between explicitly conceding $\phi \land \neg\phi$ (or both $\phi$ and $\neg\phi$) and having an unsatisfiable commitment set (which includes ungranted negations of denials).

## Objections

### Objection 1
- Target: WORDING
- Objection:
  1. The claim quantifies over "an obligation" ("follows Burley's rules for an obligation") and "the thesis laid down."
  2. In Walter Burley's *De obligationibus* (including the Kretzmann and Stump 1988 translation the author cites), "obligation" (*obligatio*) is the genus comprising six distinct species: *institutio*, *petitio*, *positio*, *depositio*, *dubitatio*, and *sit verum*.
  3. The rules stated in Premise 1 apply only to simple *positio*.
  4. Under Burley's rules for *depositio* (counterpositing), the respondent is obligated to *deny* the thesis laid down (*depositum*) and anything that implies it.
  5. Consider the thesis $p \lor \neg p$. It is consistent (satisfiable by a truth table). Yet if laid down in a *depositio*, Burley's rules require denying $p \lor \neg p$ (and conceding its contradictory $\neg(p \lor \neg p)$ if proposed), yielding an inconsistent commitment set and forcing a contradiction. Thus the claim is false for obligations generally.
- Evidence: COUNTEREXAMPLE (Species of obligation: Burley's *depositio*. Thesis laid down: the classical tautology $p \lor \neg p$, which is consistent. Step 1: Opponent proposes $p \lor \neg p$; following Burley's rule for *depositio*, Respondent denies it. Step 2: Opponent proposes $\neg(p \lor \neg p)$, which follows from the contradictory of what was denied; Respondent must concede it, granting an explicit contradiction.)
- Already listed by the author: NO
- Severity: SERIOUS
- Answered if: Narrow the claim from "Burley's rules for an obligation" to "Burley's basic rules for simple *positio*" (or "false/possible *positio*").

### Objection 2
- Target: PREMISE ("Burley's rules: concede a proposed sentence that follows from the thesis...")
- Objection:
  1. Even restricting "obligation" to *positio*, Premise 1 omits Burley's rules for *positio dependens* (specifically *positio cadens* and *renascens*), which are part of Burley's treatise.
  2. In *positio cadens* (terminating *positio*), a consistent thesis is laid down under a condition stipulating that when a specified disputational act occurs, the *positio* ceases.
  3. Once the condition is triggered, the respondent is no longer obligated to uphold the thesis; if a false thesis was conceded before termination and is proposed again after termination, Burley's rules require denying it according to the facts, so the respondent concedes and denies the same sentence across the disputation.
  4. The author lists self-referential theses like "Nothing is posited to you" as an unanswered objection, but *positio cadens* can fail the claim's time-invariant conclusion ("however long the opponent continues") even when the *positum* itself is non-self-referential (e.g., "You are in Rome" posited until the first *dubito*).
- Evidence: NONE
- Already listed by the author: YES AND STRONGER (The author notes only self-referential theses like 'Nothing is posited to you,' whereas Burley's *positio cadens* causes rule-governed commitment reversal over time even for ordinary, non-self-referential contingent theses.)
- Severity: SERIOUS
- Answered if: Explicitly restrict the claim and Premise 1 to non-dependent, simple *positio* (or frame the claim explicitly as a theorem about the three stated schematic rules rather than "Burley's rules").

## Verdict
NEEDS REWORDING: A respondent who follows Burley's three basic rules for simple, non-dependent *positio* never has inconsistent commitments (and so never grants a contradiction) in classical propositional logic if the *positum* is consistent, whether or not the *positum* is true and however long the opponent continues.

Searches run:
- `"Burley" "obligations" "contradiction" "doubt" OR "pragmatic"`
- `"Dutilh Novaes" 2005 "Medieval Obligations" Burley consistency`
- `"Nothing is posited to you" Burley obligations consistent`
- `"Burley" "Kretzmann" "Stump" 1988 379 380 381 "obligations"`
- `"Burley" "depositio" "contradictory" rules obligations`
- `"answers according to the facts" OR "known to be true" Burley obligations doubt`
- `"depositio" "Burley" rules "deny" "positum" OR "depositum"`
- `"Burley" "six species" OR "six kinds" obligation "positio" "depositio" Kretzmann Stump 370 371 379`
- `"depositio" "Burley" "tautology" OR "necessary" OR "necessarily true"`
- `"depositio" "necessary" "contradiction" obligations Burley`
- `"379" "380" "381" "Burley" "Kretzmann" "Stump"`
- `"granting a contradiction" OR "grants a contradiction" Burley obligations`
- `"Kretzmann and Stump" "379" "positum" Burley`
- `"dependent positio" OR "positio dependens" Burley contradiction`
- `"impossible positio" OR "positio impossibilis" Burley Kretzmann Stump`
- `"depositio" "Kretzmann" "Stump" Burley page 408 OR 409 OR 410 OR 411`

Model: Gemini 3.1 Pro (Google)
