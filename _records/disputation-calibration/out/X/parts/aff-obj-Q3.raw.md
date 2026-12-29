## Q3
Working:
Let $X$ be the seen amount and $Y$ be the other amount.
$P(N=n) = \frac{1}{3}(2/3)^n$.
If $X = 1 = 2^0$: $N$ must be 0, so $Y = 2$. $E[Y|X=1] = 2 > 1$.
If $X = 2^k$ ($k \ge 1$):
Either $N=k$ and we got the smaller envelope (prob $\frac{1}{2} \frac{1}{3}(2/3)^k$), so $Y=2^{k+1}$.
Or $N=k-1$ and we got the larger envelope (prob $\frac{1}{2} \frac{1}{3}(2/3)^{k-1}$), so $Y=2^{k-1}$.
Ratio of probabilities: $\frac{P(N=k)}{P(N=k-1)} = \frac{2}{3}$.
So $P(Y=2^{k+1} | X=2^k) = \frac{2/3}{1 + 2/3} = \frac{2}{5}$.
$P(Y=2^{k-1} | X=2^k) = \frac{3}{5}$.
$E[Y | X=2^k] = \frac{2}{5} (2^{k+1}) + \frac{3}{5} (2^{k-1}) = \frac{4}{5} 2^k + \frac{3}{10} 2^k = \frac{11}{10} 2^k > 2^k$.
Thus $E[Y|X=x] > x$ for ALL $x$!
Why does the negative's step 4/5 fail?
Because $E[X] = \sum_{n=0}^\infty \frac{1}{3}(2/3)^n \frac{1}{2}(2^n + 2^{n+1}) = \frac{1}{6} \sum (4/3)^n \cdot 3 = \infty$.
Since $E[X] = \infty$ and $E[Y] = \infty$, we cannot take the unconditional expectation of $Y - X$, or rather $E[Y] = E[E[Y|X]] = \infty = E[X]$ does not contradict $E[Y|X] > X$ everywhere! And $E[Y - X]$ is undefined ($\infty - \infty$), or rather $\sum P(X=x) E[Y-X | X=x] = +\infty$, whereas $Y-X$ is not integrable ($E[|Y-X|] = \infty$), so the law of total expectation / Fubini's theorem fails for $Y-X$. Specifically, premise 4 fails when "better" means higher expected value and the unconditional expected values are infinite.

Let's draft the objection to premise 4 (and step 5), up to 130 words, one paragraph.

Filed:
Premise 4 is false because the unconditional expected amount in each envelope is infinite. Under the stated distribution, the player receives at least $2^n$ dollars with probability $(1/3)(2/3)^n$, so the sum defining the unconditional expectation diverges as a geometric series with ratio $4/3$. When "better" at a seen amount means having a strictly greater conditional expectation, one cannot sum those positive conditional expected gains to conclude that always exchanging yields a greater unconditional expectation than never exchanging: both policies have an unconditional expectation of $+\infty$, and the unconditional expectation of the net gain is undefined because both positive and negative parts diverge (Fubini's theorem fails without integrability). Indeed, direct calculation gives a conditional expectation of $2$ when $1$ is seen, and $(11/10)2^k$ when $2^k$ ($k \ge 1$) is seen.
