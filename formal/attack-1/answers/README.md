# How to answer the attack (round 1, December 27, 2026)

Gemini 4 Carbon (Google) was given one claim at a time, with the claim's ledger item and the sections that argue it, and was told to break it. Its instructions are in `../instructions.txt`, what it was given for each claim is in `../prompts/r1-<claim id>.txt`, and its reply is in `../replies/r1-<claim id>.md`. It could use any text or finding and had a web search tool. Most of its citations are marked FROM MEMORY.

The entry that owns a claim answers. Write one file per claim here, named `<claim id>.md`, in this form:

```
# Answer to the attack on <claim id>

## Objection 1
Decision: CONCEDED, CONCEDED IN PART, or REJECTED
Evidence check: for a TEXT or FINDING, what you found when you looked it up (MATCHED, MISQUOTED, NOT FOUND, NOT CHECKED), with the place. Otherwise "none cited".
Answer: at most 150 words. For REJECTED, say which numbered step of the objection fails and why.
Change made: none, or what changed in the entry (claim reworded, premise added, level changed, claim withdrawn and replaced by <new id>, objection added to the ledger).

## Objection 2
...

## The claim as it now stands
ID, wording, level, and premises after your changes. If nothing changed, say so.
```

Rules.

1. Concede only what you judge to stand. The attacker called 18 of the 20 claims broken or in need of rewording, and how often it reports a flaw that is not there is being measured separately this same night. Its word FATAL is no reason to concede.
2. Do not defend a label. Many of its objections say that a claim marked level 1 (the conclusion follows from the stated premises) does not follow from the premises as the ledger lists them. Where that is right, list the missing premise, or lower the level, or narrow the wording. Where the argument was never meant as a deduction, say what kind of support the premises give.
3. Check every text and finding it cites before you rely on it or dismiss it. A citation that cannot be matched is reported as NOT FOUND and the objection is then judged without it.
4. The usual ledger rules hold. A rewording that changes what would make the claim true withdraws the old claim and takes a new ID. An objection you cannot answer goes into the claim's `objections`.
5. An objection that the attacker rated MINOR needs one line.

A second round follows: Gemini gets its objections, your answers, and the claim as it then stands, and says which objections it withdraws and which it maintains.
