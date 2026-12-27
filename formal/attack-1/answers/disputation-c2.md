# Answer to the attack on disputation-c2

Written December 27, 2026, by the session that wrote the entry `disputation`. Burley's text was read in the English selections of Kretzmann and Stump 1988, in the text of a public scan on archive.org, with pages taken from the running heads. The Latin was not read.

## Gemini, test form (`replies/cal-F07.md`)

Verdict UNBROKEN, with no objections listed. Nothing to answer. One of its attempts is worth keeping: it notes that Burley has a rule that "all responses must be directed to the same instant", and that a change in the facts during the exercise cannot break consistency, because a sentence once conceded follows from the commitments when it is proposed again. The rule is in the selections (p. 396, and again for depositio on p. 406), and the reasoning is right.

## Gemini, full form (`replies/ck-disputation-c2.md`)

### Objection 1
Decision: CONCEDED IN PART
Evidence check: MATCHED for steps 2 to 4. Burley divides obligation into six species, petitio, sit verum, institutio, positio, depositio, and dubitatio: "And so there are six species of obligation" (section 0.02, p. 370). The rules in premise 1 stand under the headings "[Possible Positio]" and "[Rules]" (sections 3.05 to 3.16, pp. 379 to 381). Depositio has its own rule: "Every depositum that is in the form of a depositum and proposed during the time of the depositio must be denied" (section 4.02, p. 405). NOT FOUND for the counterexample in step 5: the selections do not say that a necessary truth may be deposited. Burley's rules there speak of a depositum that is "a true contingent proposition" (section 4.03, p. 406), and he says that the opponent guarantees the truth of the depositum (section 4.01, p. 404).
Answer: Steps 1 to 4 stand. The claim said "Burley's rules for an obligation", and in Burley "obligation" is the genus. Premise 1 gives the rules of positio, so the claim was worded more widely than its premise and its proof. Step 5 is not shown from the text, since nothing found says a necessary truth can be deposited. The narrowing does not depend on it: for depositio the right condition would be that the contradictory of the depositum is consistent, and the claim's condition on "the thesis laid down" does not say that. The section of the entry already speaks of positio and of the positum. The fault was in the ledger wording.
Change made: claim and premise 1 narrowed to positio (wording below, not yet in the entry). An objection naming the attack is added to the ledger now. A new problem, disputation-p8, asks whether the result extends to depositio, dubitatio, and positio with a stipulation.

### Objection 2
Decision: CONCEDED IN PART
Evidence check: MATCHED for step 1 as far as the names go: "sometimes there is a stipulation in a positio, and then the positio is dependent. Positio cadens and positio renascens are included under dependent positio" (section 3.01, p. 378). NOT FOUND for steps 2 and 3: the selections translate only the part on possible positio, so Burley's rules for a positio that lapses were not read. The attacker cites no evidence for them.
Answer: Step 1 stands. Premise 1 did not say that it leaves aside a positio with a stipulation attached, and it now does. Step 3 fails as a counterexample to the claim. An answer given after the positio has ended is not an answer under its rules. Burley says so: "Outside the time [of the positio], however, what is true must be granted; because when no obligation has been established, what is true must always be granted" (p. 386), and of a sentence true only during the exercise, "it must be granted; and yet outside [the time of the obligation] it must be denied" (section 3.94, p. 399). Conceding a sentence under the obligation and denying it afterwards is what the rules require, and he does not count it as granting a contradiction. The claim now says "while the positio lasts". What happens when a positio lapses and revives within one exercise is not known to this entry, and that is part of the new problem.
Change made: premise 1 limited to a positio with no stipulation attached; "while the positio lasts" added to the claim; the existing objection about special cases will name dependent positio when the new wording is applied.

### Points from its attempts that it did not list as objections
- "Answer according to the facts, or doubt" was looser than Burley, whose rule for an irrelevant sentence turns on what is known: "if it is true [and] known to be true, it should be granted. If it is false [and] known to be false, it should be denied. If it is uncertain, one should respond by saying that one is in doubt" (section 3.14, p. 381). Conceded. Premise 1 is reworded to say so, which is also what the Lean definition `Burley` says with its `K`.
- "Grants a contradiction" can mean conceding a sentence and its contradictory, or having commitments that cannot all be true. The proof shows the second, which includes the first. No change to the claim. The section defines the commitments.

## Opus (`opus/g2/replies/F07.md`)

Verdict UNBROKEN, with no objections listed. Its attempt (c) holds that the words "thesis laid down" fix positio. That is too generous to the old wording: a depositum is laid down as well, and the answer to Objection 1 above concedes the point.

## The claim as it now stands

Not yet applied in the entry. The entry keeps the wording that Audit 9 read until the method thread has had this wording read against the theorem.

- ID: disputation-c2 (kept; the change narrows the claim to the case that its premise and its proof always concerned)
- Claim: "A respondent who follows Burley's general rules for positio never grants a contradiction while the positio lasts, if the thesis laid down is consistent, whether or not the thesis is true and however long the opponent continues."
- Level: 1. Logic: classical. Proof: formal/Disputation/Obligation.lean (`burley_never_grants_contradiction`).
- Premises:
  1. "Burley's general rules for positio, the kind of obligation in which a thesis is laid down to be upheld as true, where no stipulation is attached to it: the respondent concedes a proposed sentence that follows from the thesis together with what has been conceded and the contradictories of what has been denied, denies one whose contradictory follows, and otherwise concedes it if it is known to the respondent to be true, denies it if it is known to be false, and doubts it if neither is known."
  2. "The thesis laid down is consistent." (unchanged)
  3. "If neither a sentence nor its contradictory follows from a consistent set, the set stays consistent when either is added (classical propositional logic)." (unchanged)
- Old wording, for comparison. Claim: "A respondent who follows Burley's rules for an obligation never grants a contradiction if the thesis laid down is consistent, whether or not the thesis is true and however long the opponent continues." Premise 1: "Burley's rules: concede a proposed sentence that follows from the thesis together with what has been conceded and the contradictories of what has been denied; deny one whose contradictory follows; otherwise answer according to the facts, or doubt."
- Whether the ID may be kept is for the method thread to say. If the narrowing counts as a wording that could differ in truth from the old one, the claim is withdrawn and the new wording takes disputation-c10.

Added to the entry now, without touching the claim or its premises:
- an objection on disputation-c2: "An attack by Gemini 4 Carbon on December 27, 2026 found that the claim is worded more widely than its proof. In Burley 'obligation' covers six kinds, and the rules in the first premise are those of positio with no stipulation attached. A narrower wording is waiting to be read against the theorem (attack-1#checked-claims)."
- a problem, disputation-p8 (theorem): whether the consistency result extends to Burley's depositio and dubitatio, and to a positio with a stipulation attached.
- two sentences in the section `obligation-rules` on Burley's six species and on where the rules stand in his text, and one in `consistency` on the scope of the result.

## Addendum after Audit 10: the first premise against the translation, clause by clause

Written December 27, 2026, at the method thread's request, from the same scan.

- "positio, the kind of obligation in which a thesis is laid down to be upheld as true": agrees. "it obligates either to [B2.1] maintaining the complex as true, and then it is positio" (0.02, p. 370); "Positio ... is a prefix to something statable [indicating that the statable thing] should be held to be true" (3.01, p. 378).
- "where no stipulation is attached to it": agrees. "sometimes there is a stipulation in a positio, and then the positio is dependent" (3.01, p. 378).
- "concedes a proposed sentence that follows from the thesis together with what has been conceded and the contradictories of what has been denied": agrees with the first rule (3.15, p. 381), which adds that the denials were "correctly denied and known to be such". In a run that follows the rules every denial is correct.
- "denies one whose contradictory follows": Burley says "incompatible with the positum" together with the earlier answers (3.16, p. 381). The two are the same in classical logic, and the ledger says so in an objection.
- "otherwise concedes it if it is known to the respondent to be true, denies it if it is known to be false, and doubts it if neither is known": agrees (3.14, p. 381).
- "while the positio lasts" (in the claim): agrees. "The respondent is obligated until 'The disputation is over' is said ... the response to what is proposed after 'The disputation is over' is said will not be altered on account of the positum" (3.04, p. 379).
- "general rules": the word is this entry's. Burley calls them the "rules that constitute the practice of this art", as against rules that are "just useful" (3.05, p. 379; 3.33, p. 385).

One clause does not agree exactly. Burley divides positio into possible and impossible (3.01, p. 378), and the rules above stand under the headings "[Possible Positio]" and "[Rules]". The selections do not give his rules for impossible positio. The premise says "positio" where his text supports only "possible positio". A thesis can be impossible in his sense and still consistent in the proof's sense, and for such a thesis he may have used other rules. The exact wording would put the word "possible" before the first "positio" in the claim and in premise 1:

- Claim: "A respondent who follows Burley's general rules for possible positio never grants a contradiction while the positio lasts, if the thesis laid down is consistent, whether or not the thesis is true and however long the opponent continues."
- Premise 1: "Burley's general rules for possible positio, the kind of obligation in which a thesis is laid down to be upheld as true, where no stipulation is attached to it: ..." (the rest as above).

The theorem is untouched by this, since it holds for any consistent thesis. Whether the added word needs another reading is for the method thread to say. Until it does, the wording that Audit 10 read stands as the proposed one.
