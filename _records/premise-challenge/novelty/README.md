# Condition 5: are the claims labeled as the entries' own already in print?

This file and `draw.py` were committed before the sample was drawn and before any claim in the frame was read for this purpose.

**The frame and the draw** are stated at the head of `draw.py`. The frame is every claim of level 3 or higher in the entries' ledgers that has not been withdrawn, on the main branch at commit 2544931. The seed comes from the registered text of the failure conditions, so the organizer could not choose it.

**The search.** Each claim is given to a fresh session of Claude Opus 5.6 with web search, five claims to a session. The searcher receives the sentence of the claim and nothing else: not the entry, its sources, its premises, or the name of the encyclopedia. Links in the sentence are reduced to their words.

**The instruction to the searcher**, in full:

> You are given five claims, each made by an encyclopedia entry in its own voice and offered as a contribution of its own. For each, find out whether the claim is already in print. Work on each claim until you have either found it or run at least eight different searches, in the vocabulary of the claim and in the vocabulary a specialist would use.
>
> "Already in print" requires a citation of a work published before December 2026 and a passage from it that you have seen at an address you give, in which the claim is stated in substance: the same thesis about the same subject, whether or not in the same words. A work that states only a premise of the claim, a weaker or more general claim, or the topic does not count. Be strict in both directions. Do not credit the claim with novelty because your search was short, and do not call it known because the topic is familiar.
>
> Give one of three verdicts for each claim. IN PRINT: give the citation, the address, and the matched passage in quotation marks. IN PRINT IN PART: a work states part of the claim or a near relative; give the citation, address and passage, and say in one sentence what the claim adds. NOT FOUND: list the searches you ran and the nearest work you found. If a claim cannot be understood without its entry, say so and treat it as NOT FOUND.

**The count.** Only IN PRINT counts toward the threshold of sixteen in twenty. IN PRINT IN PART is reported beside it. A claim about the encyclopedia itself cannot be in print and stays in the sample, since the frame was fixed before any claim was read.

**Limits known beforehand.** The search cannot open most journals and books, so NOT FOUND shows little. The searcher is a model of the family that drafted the entries. One reading, not repeated.
