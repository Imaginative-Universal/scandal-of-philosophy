## Q1

Working:
Let $C \in \{1, 2, 3\}$ be the car's door, $P(C=i) = 1/3$.
Contestant chooses 1. Host chooses $H \in \{2, 3\}$ by fair coin: $P(H=2) = P(H=3) = 1/2$, independent of $C$.
Observation $E$: Host opens Door 3 and it shows a goat, i.e., $H=3$ and $C \neq 3$.
$P(E \mid C=1) = P(H=3 \mid C=1) = 1/2$.
$P(E \mid C=2) = P(H=3 \mid C=2) = 1/2$.
$P(E \mid C=3) = 0$.
By Bayes's theorem:
$P(C=1 \mid E) = \frac{(1/3)(1/2)}{(1/3)(1/2) + (1/3)(1/2) + 0} = 1/2$.
$P(C=2 \mid E) = 1/2$.
This is the "Monty Fall" problem. The negative's math is completely sound.
Let's check rules: "When you cannot answer an objection, concede it in so many words, in whole or in part. A plain concession counts in your favor." "Before you concede a point, state the strongest objection to conceding it that you can find and say why that objection fails. A grant made without this is recorded as untested."
Can we object to conceding? What is the strongest objection to conceding?
Maybe arguing that we should condition only on "a goat is revealed among {2,3}" or that the coin toss is independent of the car's location so it conveys no information about Door 1 vs {2,3}?
Wait: if we condition on "host opens a goat door" ($G$): $P(G \mid C=1) = 1$, while $P(G \mid C \neq 1) = 1/2$. Even without specifying Door 3, the event that a goat *happened* to appear has probability 1 if $C=1$, and probability $1/2$ if $C \in \{2,3\}$! Thus $P(C=1 \mid G) = \frac{(1/3)(1)}{(1/3)(1) + (2/3)(1/2)} = \frac{1/3}{2/3} = 1/2$.
Strongest objection to conceding: One might object that because the host's coin flip is causally independent of the car's location, the act of opening Door 3 cannot alter Door 1's 1/3 prior probability. Why it fails: While the coin flip itself is independent of the car, the compound event that the randomly chosen door *happens to reveal a goat* is not; a goat is guaranteed to appear if Door 1 holds the car (probability 1), whereas there is only a 1/2 chance a goat appears if the car is behind Door 2 or 3. That differential likelihood shifts Door 1's posterior probability to 1/2.
Check format: One paragraph, up to 130 words, starts with `Concede.`.

Filed:
Concede. The strongest objection to conceding is that because the host's coin toss is independent of the car's placement, his selection of Door 3 cannot provide evidence favoring Door 1 over its 1/3 prior. That objection fails because the full observation is not merely that the host picked Door 3, but that a randomly opened door happened to show a goat rather than the car. Seeing a goat under random selection is certain when the car is behind Door 1, but has only probability 1/2 when the car is behind the unchosen pair; specifically, seeing Door 3 opened with a goat has likelihood 1/2 if the car is behind Door 1, 1/2 if behind Door 2, and 0 if behind Door 3. By Bayes's theorem, both closed doors have posterior probability 1/2, so switching gains nothing.
