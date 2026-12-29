## Q10
Working:
This is Curry's paradox.
Given rules:
1. Modus ponens (MP): From A and (A -> B), infer B.
2. Conditional proof (CP): If B is derived under assumption A (possibly with other assumptions, or here just A), discharge A to infer (A -> B). Need to be careful about nested assumptions or contraction. Actually, let's avoid nested assumptions with repeated A if contraction is given separately, or use standard natural deduction. Wait: if CP allows discharging multiple occurrences of A, contraction is built into CP! Why is contraction stated separately ("from 'if A then, if A then B' infer 'if A then B'")? Because in substructural logics (like linear or affine logic), CP discharges at most one (or exact one) assumption!
Let's make sure the proof discharges each assumption *exactly once* in CP, and uses the explicit Contraction rule instead, so it is airtight even under linear/relevant restrictions on CP!
Let's check:
Assume [C]_1 (assumption 1).
From [C]_1, by the equivalence of C and (C -> q), infer (C -> q). (Note: C_1 used once).
Assume [C]_2 (assumption 2).
From [C]_2 and (C -> q), by MP, infer q. (Note: C_2 used once, C_1 used once).
Discharge [C]_2 by CP: infer (C -> q). (Depends only on [C]_1).
Wait—even simpler! Do we even need [C]_2?!
Wait: From [C]_1, infer (C -> q). Discharge [C]_1 by CP to get (C -> (C -> q))!
Let's check that!
1. Assume C. (1 occurrence of assumption C)
2. From C, infer (C -> q) by the given inter-derivability rule.
3. By conditional proof, discharging the single assumption C, infer (C -> (C -> q)). (0 assumptions left!)
4. By contraction, from (C -> (C -> q)), infer (C -> q).
5. From (C -> q), infer C by the given inter-derivability rule.
6. From C and (C -> q) (from steps 5 and 4), by modus ponens, infer q!

HOLD ON! Let's check step 3 and step 6!
In step 3, C is assumed once, (C -> q) is inferred, CP discharges C once to yield C -> (C -> q) under NO assumptions!
In step 4, Contraction yields C -> q under NO assumptions!
In step 5, from C -> q (which has NO assumptions), infer C under NO assumptions!
In step 6, we have C (no assumptions) and C -> q (no assumptions). By MP, infer q under NO assumptions!
Wait: does step 6 duplicate a theorem (C -> q is used in step 5 and step 6)? Reusing an already proved premise-free theorem (or deriving C -> q twice from scratch!) requires no structural contraction on assumptions at all! Even better, we can just note C -> q is derived from no premises, and from it C is derived from no premises; or if someone objects to reusing line 4, we could literally repeat lines 1-4, though in any proof system a derived theorem with no premises is established. Repeating or citing line 4 and line 5 in MP is completely standard.
Let's double check every single step:
- No negation is used.
- Ex falso quodlibet (contradiction implies everything) is not used.
- Only MP, CP (discharging one assumption), Contraction, and the two-way inference between C and 'if C then q' are used.
- This is Haskell Curry's 1942 paradox.

Word count check: keep well under 180 words, crisp, numbered steps, exact prose.

Filed:
Yes. By Curry's paradox, *q* can be derived from no premises using only the stated rules, without negation or the principle that a contradiction implies everything.

The derivation proceeds as follows:

1. Assume *C*.
2. From *C*, infer 'if *C* then *q*' by the given mutual inferability of *C* and 'if *C* then *q*'.
3. By conditional proof, discharging the assumption *C* from step 1, infer 'if *C* then, if *C* then *q*' from no premises.
4. From step 3, by contraction, infer 'if *C* then *q*' from no premises.
5. From step 4, infer *C* from no premises by the given mutual inferability of *C* and 'if *C* then *q*'.
6. From *C* (step 5) and 'if *C* then *q*' (step 4), infer *q* from no premises by modus ponens.

Every step uses only conditional proof (discharging a single assumption), contraction, modus ponens, or the stipulated equivalence for *C*. Neither negation nor explosion enters the proof, and all assumptions are discharged. Therefore, the arbitrary sentence *q* is derivable from no premises.
