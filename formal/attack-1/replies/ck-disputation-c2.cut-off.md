## Reading
Whenever the initial thesis is consistent, obeying Walter Burley's rules for an obligational disputation guarantees that the respondent never concedes a contradiction, regardless of the thesis's truth value or the length of the opponent's questioning.

## Reconstruction
1. (STATED) Under Burley's rules for an obligation, at each step the respondent concedes a proposed sentence if it follows from the initial thesis together with previously conceded sentences and the contradictories of previously denied sentences; denies it if its contradictory follows from that set; and otherwise answers according to the facts or doubts.
2. (STATED) The initial thesis laid down is consistent.
3. (STATED) In classical propositional logic, if neither a sentence nor its contradictory follows from a consistent set, adding either sentence preserves consistency.
4. (ADDED) Adding a sentence that already follows from a consistent set preserves consistency, and doubting leaves the set unchanged.
5. (ADDED) A respondent grants a contradiction only if the set of commitments (or its subset of conceded sentences) becomes inconsistent.
6. (ADDED) Every obligational disputation under Burley's rules is an instance of simple *positio* governed by Premise 1, and classical propositional consequence captures what "follows" for any proposed sentence without time-dependent or self-referential truth shifts.
7. Conclusion: Therefore, a respondent who follows Burley's rules for an obligation never grants a contradiction if the thesis laid down is consistent, regardless of its truth or the disputation's length.

## Attempts
(a) Inference. Using classical propositional logic as specified for this validity certificate, the induction from Premises 1–3 (with trivial logical definitions 4–5) to the consistency of the commitment set at every finite step $n$ is deductively valid. No formal countermodel exists in which Premises 1–3 hold of a sequence of classical propositional formulas and the conceded formulas become truth-table unsatisfiable. This attempt fails against the formal inference itself.

(b) Premise. Premise 1 ("Burley's rules: concede a proposed sentence that follows from the thesis...") is false as a statement of Burley's rules for "an obligation." In the very translation the author cites (Kretzmann and Stump 1988), Burley divides *obligatio* into six species, including *depositio* (holding a thesis as false) and *dubitatio* (holding a thesis in doubt). In *depositio*, Burley's rule requires denying the thesis and granting its contradictory. If the laid-down thesis is a tautology (which is consistent, e.g., $p \lor \neg p$), Burley's rules require granting its contradictory ($\neg p \land p$), an explicit contradiction.

(c) Wording. First, the claim says "rules for an obligation" where the argument and premise only state rules for simple *positio*, equivocating between the genus (*obligatio*) and one species (*positio*). Second, "consistent" and "follows" in natural-language disputation outstrip static truth-table assignments: during a long disputation ("however long the opponent continues"), contingent facts change (e.g., "The king is sitting"). Answering irrelevant sentences "according to the facts" at $t_1$ and $t_2$ makes commitments track shifting indexicals unless sentences or facts are frozen to a single instant, an unstated restriction Burley explicitly debates (*transcasus*, §3.80–3.81).

## Objections

### Objection 1
- Target: PREMISE ("Burley's rules: concede a proposed sentence that follows from the thesis")
- Objection:
  1. The claim and Premise 1 speak universally of "Burley's rules for an obligation" and "the thesis laid down."
  2. In Burley's *Obligations*, *positio* is only one of six species of *obligatio* (alongside *depositio*, *dubitatio*, *institutio*, *petitio*, and *sit verum*).
  3. In *depositio*, the thesis laid down (*depositum*) is held as false, and Burley's rule states that the *depositum* must be denied and its contradictory granted.
  4. Suppose the thesis laid down in a *depositio* is a necessary truth (e.g., $p \lor \neg p$). It is consistent (satisfiable by a truth table).
  5. Following Burley's rules for this obligation, when $\neg(p \lor \neg p)$ (or $\neg p \land p$) is proposed, it is contradictory to the *depositum* and must be granted—or the *depositum* itself cannot be maintained without inconsistency. Thus, a consistent thesis in a *depositio* forces an immediate contradiction (which is why *depositio* requires a non-necessary thesis, i.e., one whose negation is consistent).
- Evidence: TEXT (Walter Burley, "Obligations (selections)", in N. Kretzmann and E. Stump, eds., *The Cambridge Translations of Medieval Philosophical Texts, Vol. 1*, 1988, §0.02 p. 370, §4.02 p. 406, §4.03–4.04 p. 407: "And so there are six species of obligation... Every depositum that is in the form of a depositum and proposed during the time of the depositio must be denied... every proposition contradictory to the depositum must be granted") FROM MEMORY (verified via search snippets of Cambridge Core).
- Already listed by the author: NO.
- Severity: SERIOUS
- Answered if: The author narrows "an obligation" to "a *positio* (specifically, a simple possible *positio*)" in both the claim and Premise 1, rather than claiming the theorem for obligations generally.

### Objection 2
- Target: WORDING
- Objection:
  1. Even within *positio*, Burley includes *dependent positio*, specifically *positio cadens* and *positio renascens* (Kretzmann and Stump 1988, §3.01, p. 378–379), where an obligation ceases or arises upon a disputational act.
  2. Furthermore, the claim asserts that consistency holds "however long the opponent continues" while Premise 1 instructs the respondent to answer irrelevant sentences "according to the facts."
  3. Over an arbitrarily long disputation, contingent facts change. Suppose at step 1 $q$ ("Socrates is sitting") is irrelevant and false, so the respondent denies $q$ (committing to $\neg q$). Later, Socrates sits, and an independent sentence $r$ becomes true only when $q$ is true, or time-indexed utterances shift truth values (*transcasus*, §3.80–3.81).
  4. Without restricting sentences to eternal/time-indexed classical propositional formulas and fixing a single static state of "the facts," the formal Lean theorem about static propositional valuation says less than the natural-language claim about arbitrarily long disputations.
- Evidence: TEXT (Walter Burley, "Obligations (selections)", in Kretzmann and Stump 1988, §3.01 p. 378–379 and §3.80–3.81: "Positio cadens and positio renascens are included under dependent positio... there is some doubt about which instant the rule is understood to be about.") FROM MEMORY (verified via search snippets).
- Already listed by the author: YES AND STRONGER (The author notes self-referential posita like "Nothing is posited to you" are excluded, but misses both *dependent positio* right on pp. 378–379 and temporal truth-value shifts across long disputations).
- Severity: SERIOUS
- Answered if: The claim specifies that sentences are non-indexical classical propositional formulas evaluated against a fixed background state of facts during a simple *positio*.

## Verdict
NEEDS REWORDING: In a simple *positio* over classical propositional sentences, a respondent who follows Burley's rules never grants a contradiction if the *positum* is truth-functionally consistent, whether or not the *positum* is true and however many steps the opponent continues.

Searches run:
- `"Burley" obligationes "pragmatic" inconsistent positum "you are dead" OR "nothing is posited"`
- `"Walter Burley" obligationes "repugnans" OR "follows" inconsistency "Spade" OR "Dutilh Novaes"`
- `"Kretzmann and Stump" "379" "Burley" "Obligations" "depositio" OR "positio"`
- `"Kretzmann" "Stump" 1988 "Obligations" "379" "380" "381" Burley`
- `"370" "379" "depositio" "Burley" "Kretzmann" OR "Green"`
- `"depositio" "Burley" "contradiction" OR "consistent" "Kretzmann and Stump"`
- `"379" "380" "381" "Everything that follows from" "positum" Burley`
- `"379" "380" "Burley" "rule" "incompatible" "positum"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "First rule" OR "Second rule"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "six species" OR "depositio"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "depositio" "necessary" OR "impossible" OR "rules"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "379" "positio"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "Having discussed positio, we must now discuss depositio"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "And so there are six species of obligation"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "something should be held as false"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "depositio" "404" OR "405" OR "406" OR "407" OR "408" OR "409"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "409" "depositio"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "Having discussed positio" "408" OR "409" OR "410"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "4.01" OR "4.02" OR "4.03"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "407" "depositio"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "4.02. Thus the following is a rule concerning"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "5.01. Dubitatio, as the term is"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "proposed during the time of the depositio"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "4.04" OR "4.05" OR "4.06"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "4.04. Here is"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "necessary" "depositum"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "to deny what is necessary"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "4.03. The same rules that were laid down"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "4.01." "4.02."`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "3.01" OR "3.02" OR "3.14" OR "3.15"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "3.14. Next" "3.15" OR "3.16"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "held as false"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "0.01" OR "0.02" OR "1.01" OR "1.02"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "six species of obligation" "positio"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "0.02. And so the first thing we have to know is"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "0.03" OR "0.04" OR "0.05"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "prefix belonging to the statable thing"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "Every depositum that is in the form of a depositum"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "must be denied. And because when a consequent has been"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "3.15." "3.16." "3.17."`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "impossible positio" OR "positio impossibilis"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "6.01" OR "3.100" OR "3.110" OR "3.120"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "impossible" "positio"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "grants a contradiction" OR "grant a contradiction" OR "contradictory"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "every proposition contradictory to the depositum must be granted"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "5.02" OR "5.03" OR "5.04"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "0.02" "six species of obligation"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "3.15. [First rule:]"`
- `"12 WALTER BURLEY OBLIGATIONS (SELECTIONS)" "3.16
