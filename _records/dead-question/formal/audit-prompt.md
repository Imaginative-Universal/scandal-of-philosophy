# Prompt given to the session that read the Lean statements (same company, Claude Opus 5.6)

You are auditing a Lean 4 file. The file is /home/user/audit/Stripped.lean. All of its comments have been removed. You have not been told what the file is for, and you should not guess from outside knowledge: read the statements.

For every `def`, `structure` and `theorem` in the file, in order, write in plain English what it says, using the field and hypothesis names as your only guide to the intended meaning. For each theorem, also give one label:

- SUBSTANTIVE: the conclusion needs the hypotheses and is not immediate from one of them.
- IMMEDIATE: the conclusion follows from the hypotheses in a step or two, so the theorem says little beyond its hypotheses.
- DEGENERATE WITNESS: an existence or consistency claim shown by a model in which a predicate is constantly true or constantly false, or a condition holds only because nothing falls under it. Say which predicate or condition.
- VACUOUS: the hypotheses cannot all hold, or the statement holds of no case.

Then answer three questions.
1. Does any theorem have hypotheses that contradict each other?
2. For each theorem whose conclusion is `False`, list the hypotheses and say whether each one is used in the proof and whether the conclusion would still follow without it.
3. For each model (`scotist`, `sharedHeart`, `componentCase`, `negativeReading`, `affirmativeReading`), say exactly which properties the file proves of it, and which properties a reader might expect from its name that the file does not prove.

You may run Lean to test your reading: the binary is /home/user/work/lean/lean-4.34.1-linux/bin/lean, and you may write probe files under /home/user/audit/ only. Write your report to /home/user/audit/back-translation.md. Read no other file on this machine, do not use the web, and do not start other agents. Your final message should be only the path you wrote and one sentence.
