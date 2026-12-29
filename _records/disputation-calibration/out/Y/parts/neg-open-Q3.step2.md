## Q3

Let $X$ be the amount seen and $Y$ the amount in the other envelope. Under the standard Kolmogorov definition of conditional expectation, $E[Y \mid X]$ exists only for integrable random variables, that is, when $E[|Y|] < \infty$. Here $Y$ is not integrable.

For each $n \ge 0$, the smaller envelope holds $2^n$ and the larger holds $2^{n+1}$, so $Y \ge 2^n$ in every outcome for a given $n$. Since $P(N = n) = \frac{1}{3}\left(\frac{2}{3}\right)^n$, the unconditional expectation of $Y$ satisfies
$$E[Y] \ge \sum_{n=0}^{\infty} 2^n \cdot \frac{1}{3}\left(\frac{2}{3}\right)^n = \frac{1}{3}\sum_{n=0}^{\infty} \left(\frac{4}{3}\right)^n = \infty.$$
Because $Y \notin L^1$, the conditional expectation $E[Y \mid X]$ is undefined in the standard measure-theoretic framework, and the law of total expectation $E[E[Y \mid X] - X] = E[Y - X]$ fails entirely. Indeed, by symmetry between the two envelopes before opening, $X$ and $Y$ are identically distributed, so exchanging envelopes cannot yield a well-defined positive expected gain across realizations. Without $L^1$ integrability of $Y$, the required conditional expectation does not exist as an $L^1$ conditional expectation, so the answer is no.
