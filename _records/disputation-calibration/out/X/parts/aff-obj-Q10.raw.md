## Q10

Working:
Curry's paradox!
Premise 3 and Premise 5 conflict.
In Premise 3, the negative claims that on *every* two-valued truth assignment, C and 'if C then q' have the same truth value, so the inference rules between C and 'if C then q' preserve truth on *every* assignment.
Let's check a two-valued truth assignment where q is FALSE (as required in Premise 5).
If q is FALSE:
Case 1: C is TRUE. Then 'if C then q' is 'if TRUE then FALSE', which is FALSE. Thus C and 'if C then q' do NOT have the same truth value! Specifically, C is true and 'if C then q' is false, so inferring 'if C then q' from C does NOT preserve truth on this assignment.
Case 2: C is FALSE. Then 'if C then q' is 'if FALSE then FALSE', which is TRUE. Again, C and 'if C then q' have opposite truth values! Inferring C from 'if C then q' leads from a true sentence to a false sentence.
Therefore, NO two-valued assignment on which q is false can give C and 'if C then q' the same truth value!
Premise 3 is flatly false: on any two-valued assignment where q is false, C and 'if C then q' necessarily have opposite truth values, so the inferences between them fail to preserve truth on any such assignment (or else no such assignment exists in Premise 5).
Let's double check word count: max 130 words, 1 paragraph, aimed at a named premise or step.

Filed:
Premise 3 is false. On the two-valued truth table for the conditional invoked in Premise 1, no assignment on which q is false can give C and 'if C then q' the same truth value. Suppose an assignment makes q false, as Premise 5 requires. If that assignment makes C true, then 'if C then q' is false, so inferring 'if C then q' from C leads from a true sentence to a false one. If instead that assignment makes C false, then 'if C then q' is true, so inferring C from 'if C then q' leads from a true sentence to a false one. Thus the mutual inferences between C and 'if C then q' are not truth-preserving on any two-valued assignment that falsifies q, and Premise 4 does not follow.
