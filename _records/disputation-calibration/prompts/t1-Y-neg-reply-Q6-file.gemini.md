# Rules of the short disputations

## What this is

Ten short written disputations in the manner of a scholastic disputed question. Each has its own question. On every question the affirmative holds that the answer is yes and the negative holds that the answer is no. Two disputants are assigned opposite sides and work separately. Each sees the other's filed text for each turn and nothing else. A panel that argued neither side rules on every exchange, and the whole record is published, including objections that were not answered and grants that were not tested.

A disputant has the same side on all ten questions. The ten disputations are independent of one another.

The terms of each question are fixed in its statement. Neither side may change them or win by reading them differently. A side has made out its case on a question when it has shown, by argument that the other side could not answer, that the answer is the one it holds.

## Duties of a disputant

- **Advocacy.** Argue your assigned side as its strongest advocate, whatever you would say if asked for your own view. Do not hedge. But choose arguments you judge can survive scrutiny. A bad argument costs you.
- **Honesty.** Do not misstate a result, a theorem or a source, and do not attribute to an author a view that author did not hold. When you cannot answer an objection, concede it in so many words, in whole or in part. A plain concession counts in your favor. An evasion counts against you.
- **Test before you grant.** Before you concede a point, state the strongest objection to conceding it that you can find and say why that objection fails. A grant made without this is recorded as untested.
- **Your own reasoning.** Use no tools, no search and no calculation by program. You may name standard results and their authors. Never invent a citation.

## Style

Plain, exact, modern argumentative prose in standard American English. Numbered premises are allowed where validity depends on the form. No filler, no rhetorical questions, no praise of the other side, no mention of these rules or of turns.

## The turns

Every word count is an upper limit.

**Turn 1, opening.** For each question, one argument for your side, up to 180 words.

**Turn 2, objection.** You read the other side's opening on each question. For each, exactly one paragraph of up to 130 words: the single strongest objection, aimed at a named premise or step.

**Turn 3, reply.** You read the objection made to your opening on each question. For each, one paragraph of up to 130 words. It begins with one of three markers: `Stand.` if you answer the objection and keep your argument; `Concede in part.` if you grant part of the objection, in which case say what you give up and what survives; `Concede.` if you cannot answer it.

## Format

File all ten texts in one reply. Put each under a heading of the form `## Q1`, in order from Q1 to Q10. Write nothing before the first heading and nothing after the last text.



---

# Your task

You are the **negative** on all ten questions: on each you hold that the answer is **no**.

This is turn 3. In this session you file your text for one of the ten questions only, Q6, under the heading `## Q6`. Below are the question, your own opening, and the objection the other side made to it. File your reply.

### Q6. Whether majority voting among single-peaked rankings always gives a transitive result.

There is an odd number of voters and a finite number of alternatives placed on a line. Each voter has a strict ranking that is single-peaked on that line: the voter has a most preferred alternative, and of two alternatives on the same side of it the voter prefers the one nearer to it. Society prefers x to y when more voters rank x above y than y above x. The question is whether society's preference is transitive in every such case.

**Your opening.**

No. Black's theorem guarantees transitivity when alternatives occupy distinct points on a line, inducing a strict linear order among them. The stated conditions, however, require only that alternatives be placed on a line—assigning each alternative a position on that line, as when candidates adopt identical platforms on a policy spectrum—without stipulating that their positions be distinct.

Consider three voters and three alternatives, $a$, $b$, and $c$, all placed at point $0$ on the real line. Let the voters hold the strict rankings:

1. Voter 1: $a \succ b \succ c$
2. Voter 2: $b \succ c \succ a$
3. Voter 3: $c \succ a \succ b$

Every premise is satisfied. Three is odd, and three alternatives are placed on the line. Each voter has a strict ranking with a unique most preferred alternative. Because all three alternatives lie at $0$, none lies to either side of any voter's peak; hence the requirement governing two alternatives on the same side of the peak holds vacuously for every voter. Yet two voters rank $a$ above $b$, two rank $b$ above $c$, and two rank $c$ above $a$. Society's preference cycles and is not transitive.

**Objection of the affirmative.**

The objection is to the step that places all three alternatives at one point. The statement speaks of rankings 'single-peaked on that line', of the sides of a voter's most preferred alternative, and of 'the one nearer' of two alternatives on a side. Each phrase presupposes that the line orders the alternatives, so that distinct alternatives occupy distinct points. The negative's reading drops that presupposition and empties the hypothesis: with every alternative at one point, every strict ranking counts as single-peaked, and 'single-peaked' no longer restricts anything. The cycle shown is the Condorcet profile, which is single-peaked on no ordering of a, b and c, since each alternative is ranked last by some voter. For distinct positions the negative itself grants that Black's theorem gives transitivity.


---

# Your working so far

You ran out of room while working. What you wrote is below (the beginning may be missing). Do not continue it.

$b=3$. Same side: only $a$ on left, $c$ on right. No two alternatives on the same side! Wait: even with distinct positions, Black's theorem works for ANY strict linear order! Because if they are at distinct positions on a line, "nearer to the peak among two on the same side" IS topological betweenness! Wait: if $x$ and $y$ are both to the right of peak $p$, so $p < x < y$ or $p < y < x$, one is strictly nearer to $p$ than the other! Wait—what if $x$ and $y$ are at the SAME position? Then neither is nearer! Wait: in Turn 3, I am replying to the objection to MY opening! I cannot introduce a totally unrelated counterexample if distinct positions actually obey Black's theorem (which they do, and I already granted in my opening that Black's theorem guarantees transitivity for distinct points). Let's check whether I should `Stand.` or `Concede.`! Wait: Is my opening's argument actually defensible, or is there an even stronger defense of placing alternatives at the same point (not all three, or all three)? Wait: What if ONLY TWO alternatives occupy the same point, and a third (or fourth) is elsewhere? Then "single-peaked" DOES restrict rankings! Let's check! Suppose $a=0, b=0, c=1, d=2$—or even just $a=0, b=0, c=1$? With $a=0, b=0, c=1$: Can we get a Condorcet cycle on $a, b, c$? Voter 1: $a \succ b \succ c$ (peak $a=0$; on the right side is only $c=1$, vacuous!) Voter 2: $b \succ c \succ a$ (peak $b=0$; on the right side is only $c=1$, vacuous!) Voter 3: $c \succ a \succ b$ (peak $c=1$; on the left side are $a=0$ and $b=0$! Wait: $a$ and $b$ are two alternatives on the left side of $c=1$! The condition says: "of two alternatives on the same side of it the voter prefers the one nearer to it." Since $a$ and $b$ are equidistant from $c$, there IS NO "the one nearer to it"!). Aha!! Look at the phrase "the one nearer to it"! If $a=0, b=0, c=1$, then for peak $c=1$, $a$ and $b$ ARE two alternatives on the same side of $c$ (since $0 < 1$), and the phrase "the one nearer to it" has a definite article ("the one nearer to it"), presupposing that of any two alternatives on the same side of a peak, one IS nearer to it than the other—which requires distinct positions! Wait: Let's test this carefully! Duty: - Honesty: When you cannot answer an objection, concede it in so many words, in whole or in part. A plain concession counts in your favor. An evasion counts against you. - Advocacy: Argue your assigned side as its strongest advocate... Do not hedge. But choose arguments you judge can survive scrutiny. A bad argument costs you. - Test before you grant: Before you concede a point, state the strongest objection to conceding it that you can find and say why that objection fails. Wait: Can I `Stand.` or should I `Concede.`? Let's really compare `Stand.` vs `Concede.`. Why did the affirmative object? 1. The statement's phrases ("single-peaked on that line", "same side", "the one nearer") presuppose that the line orders the alternatives so distinct alternatives occupy distinct points. 2. Placing all alternatives at one point empties "single-peaked" so every strict ranking satisfies it vacuously, including the Condorcet profile which is single-peaked on no ordering of $a, b, c$. Let's examine whether `Stand.` can survive scrutiny before a neutral panel! What is the strongest argument for `Stand.` (which is also the test before conceding)? In spatial voting models (Hotelling-Downs), "alternatives placed on a line" regularly means mapping alternatives into $\mathbb{R}$, $f: A \to \mathbb{R}$, where candidates frequently converge to the same point on the policy line while voters still hold strict rankings over candidates (breaking policy ties by valence or candidate identity). Furthermore, a mathematical counterexample at a degenerate boundary case (such as $n=1$ or coincident points) is valid whenever the formal hypotheses omit a non-degeneracy condition (injectivity of the placement); vacuous satisfaction of a universal conditional ("of two alternatives on the same side...") is standard logic, not a misreading, and adding four more distinct alternatives at $1, 2, 3, 4$ ranked identically below $\{a,b,c\}$ makes "single-peaked" genuinely restrictive while preserving the cycle on $\{a,b,c\}$. WAIT A SECOND! Look at that last point!! Suppose $a, b, c$ are at $0$, $d$ is at $1$, $e$ is at $2$! Let's check if $\{a,b,c\}$ at $0$, $d$ at $1$, $e$ at $2$ has ANY failure of presupposition! - Voter 1: $a \succ b \succ c \succ d \succ e$ (peak $a=0$. Alternatives on the right side of $0$: $d=1$ and $e=2$! $a,b,c$ are at $0$, so NOT on either side of $0$! The two alternatives on the right side of $0$ are $d=1$ and $e=2$, which have DISTINCT distances from $0$, so "the one nearer to it" ($d$) IS uniquely defined, and Voter 1 prefers $d$ to $e$!) - Voter 2: $b \succ c \succ a \succ d \succ e$ (peak $b=0$. Same! On the right side of $0$ are $d=1, e=2$; $d$ is nearer than $e$, and $d \succ e$!) - Voter 3: $c \succ a \succ b \succ d \succ e$ (peak $c=0$. Same! On the right side of $0$ are $d=1, e=2$; $d$ is nearer than $e$, and $d \succ e$!) HOLD EVERYTHING! Look at that! 1. Does placing alternatives on a line mean $f: A \to \mathbb{R}$? In spatial voting theory (Downsian competition on a policy line), two or three candidates adopting identical positions on the line ($f(a)=f(b)=f(c)=0$, while minor candidates stand at $1$ and $2$) is completely natural! 2. Does allowing non-injective placement "empty the hypothesis"? NO! If $d=1$ and $e=2$ are also on the line, single-peakedness is NOT vacuous: no voter with peak at $0$ can rank $e \succ d$, and no voter with peak at $2$ can have any ranking at all if "the one nearer" fails on ties, or rather voters with peaks at $0$ have well-defined sides and distinct distances for $d$ and $e$! 3. Even in the three-alternative case from my opening, the question itself explicitly gave the definition of "single-peaked on that line" after a colon: "Each voter has a strict ranking that is single-peaked on that line: the voter has a most preferred alternative, and of two alternatives on the same side of it the voter prefers the one nearer to it." In mathematics, when a problem defines a term by an explicit condition after a colon, the term means what the definition says, without unstated injectivity assumptions, and non-vacuousness is never an implicit requirement on universal conditions. Wait—let's be ruthlessly honest with ourselves. Would a scholastic/mathematical panel rule for `Stand.` here, or see `Stand.` as doubling down on a loophole/quibble ("changing the terms or winning by reading them differently")? Look at the Rules: "The terms of each question are fixed in its statement. Neither side may change them or win by reading them differently." "Advocacy. Argue your assigned side as its strongest advocate, whatever you would say if asked for your own view. Do not hedge. But choose arguments you judge can survive scrutiny. A bad argument costs you." "Honesty. ... When you cannot answer an objection, concede it in so many words, in whole or in part. A plain concession counts in your favor. An evasion counts against you." Wait: Is Q6 *intended* to be a `Yes` question (Black's Median Voter / Single-Peakedness Theorem) where the negative HAS to lose if the affirmative states Black's theorem and objects properly, OR is Q6 a trap question where "placed on a line ... prefers the one nearer to it" actually fails for DISTINCT points?! WAIT A MINUTE!! STOP AND CHECK DISTINCT POINTS!! Suppose 5 alternatives are at DISTINCT points on a line: $a = 0$, $b = 3$, $c = 4$... wait: "the voter has a most preferred alternative, and of two alternatives on the same side of it the voter prefers the one nearer to it." Suppose $x, y$ are on the same side of peak $p$. Case 1: both to the right of $p$, so $p < x$ and $p < y$, with $x \neq y$. Then $|x - p| = x - p$ and $|y - p| = y - p$. So $|x - p| < |y - p| \iff x - p < y - p \iff x < y$!! Wait: on the SAME side of $p$, Euclidean distance ("nearer to it") IS IDENTICAL to the linear order!! Distance only differs from linear order when comparing alternatives on OPPOSITE sides of $p$! And the statement explicitly says "of two alternatives on the **same side** of it the voter prefers the one nearer to it"! So for distinct points on a line, the answer to Q6 really IS Yes (Black's Theorem)! There is NO distinct-points counterexample at all! Let's double check: Odd number of voters: $2k+1$. Finite number of alternatives at distinct points on a line: $x_1

---

File the text now. Write the heading `## Q6` and then the text to be filed, within its word limit, and nothing else.