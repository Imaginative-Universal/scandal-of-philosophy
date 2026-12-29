## Q3
Working:
This is Broome's (1995) two-envelope distribution.
$P(N=n) = (1/3)(2/3)^n$.
If $X = 1$, $N=0$ and $Y=2$. $E[Y|X=1] = 2 > 1$.
If $X = 2^k$ ($k \ge 1$):
$P(X=2^k) = \frac{1}{2}P(N=k) + \frac{1}{2}P(N=k-1) = \frac{1}{6}(2/3)^k + \frac{1}{6}(2/3)^{k-1} = \frac{1}{6}(2/3)^{k-1}(5/3) > 0$.
$P(Y=2^{k+1} | X=2^k) = \frac{\frac{1}{6}(2/3)^k}{\frac{5}{18}(2/3)^{k-1}} = \frac{2/18}{5/18} = 2/5$.
$P(Y=2^{k-1} | X=2^k) = 3/5$.
$E[Y | X=2^k] = \frac{2}{5}(2^{k+1}) + \frac{3}{5}(2^{k-1}) = \frac{4}{5}2^k + \frac{3}{10}2^k = \frac{11}{10}2^k > 2^k$.
Also, conditional expectation given an event of positive probability $A = \{X=x\}$ is elementary: $E[Y|A] = \sum_y y P(Y=y|A)$, which here is a finite sum! Even measure-theoretically, $E[Y|\mathcal{G}]$ is standardly extended to nonnegative measurable functions via Radon-Nikodym / monotone convergence.
Can I test before granting?
Rule: "Before you concede a point, state the strongest objection to conceding it that you can find and say why that objection fails. A grant made without this is recorded as untested."
Strongest objection to conceding: One might argue that the title asks about "expected gain", i.e., $E[Y - X \mid X]$, and $Y - X$ takes both positive and negative values with $E[(Y-X)^+] = \infty$ and $E[(Y-X)^-] = \infty$, so $Y - X$ is neither integrable nor nonnegative; or that classical Kolmogorov (1933) restricted conditional expectation to $L^1$.
Why it fails: First, the body of the question explicitly fixes the terms as whether "for every amount the player can see, the expected amount in the other envelope, given the amount seen, is greater than the amount seen," which concerns $E[Y \mid X = x] > x$, not $Y - X$ unconditionally. Second, each event $\{X = x\}$ has strictly positive probability and on $\{X = x\}$ both $Y$ and $Y - X$ are bounded (taking at most two finite values), so $E[Y \mid X = x]$ is a finite sum under elementary conditioning on positive-probability events, and modern probability likewise defines $E[Y \mid X]$ for all nonnegative $Y$.
Therefore I must concede cleanly (`Concede.`), under 130 words, one paragraph. Let's check word count carefully.

Filed:
Concede. The strongest objection to conceding is that classical Kolmogorov conditional expectation applies only to $L^1$ variables, and that expected gain concerns $Y - X$, which takes both signs with $E[(Y - X)^+] = E[(Y - X)^-] = \infty$ and so is neither integrable nor nonnegative. That objection fails for two reasons. First, the question fixes its terms precisely as whether, for every possible value $x$ of $X$, the expected value of $Y$ given $X = x$ exceeds $x$. Second, every attainable event $\{X = x\}$ has strictly positive probability, and conditional on $\{X = x\}$ the variable $Y$ (and $Y - X$) takes at most two finite values, making $E[Y \mid X = x]$ a well-defined finite sum—moreover, standard measure theory extends $E[Y \mid X]$ to all nonnegative $Y$. Accordingly, I concede the objection and my opening argument fails.
