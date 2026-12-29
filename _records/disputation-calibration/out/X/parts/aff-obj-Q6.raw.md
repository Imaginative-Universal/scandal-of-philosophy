## Q6
Working:
Single-peakedness on ANY triple {a, b, c} restricts preferences! Because the restriction of a single-peaked ranking on the whole line to any subset of 3 alternatives {a, b, c} (with a < b < c) is STILL single-peaked on {a, b, c}.
Wait: if a < b < c, no voter can rank the middle alternative b lowest! Why? If peak <= a, voter prefers a > b > c (b is not lowest). If peak = b, voter puts b first. If peak >= c, voter prefers c > b > a. If peak is between a and b, then b and c are on the right of peak, so voter prefers b > c (b is not lowest). If peak is between b and c, a and b are on the left, so voter prefers b > a (b is not lowest).
Furthermore, the median voter theorem applies to EVERY triple {a, b, c}! On the subset {a, b, c}, every voter's restricted strict ranking is single-peaked, and the number of voters is odd, so {a, b, c} ALWAYS has a majority winner among {a, b, c}, making a cycle a > b > c > a impossible!
Aim at premise 4 (and step 4->5). One paragraph, max 130 words.

Filed:
Premise 4 is false: leaving pairwise comparisons open individually does not leave their three-way combinations unconstrained. Restricting each voter's single-peaked ranking to any three alternatives $a < b < c$ yields a strict ranking of $\{a, b, c\}$ that remains single-peaked on that triple. Indeed, no voter can rank $b$ last: if a voter's peak is at or left of $b$, then $b$ and $c$ lie on or to the right of the peak with $b$ nearer, so the voter prefers $b$ to $c$; symmetrically, if the peak is right of $b$, the voter prefers $b$ to $a$. Consequently, by the negative's own median-peak argument in premise 2 applied directly to the three-element subset $\{a, b, c\}$ with an odd number of voters, every triple has a majority winner and cannot form a majority cycle.
