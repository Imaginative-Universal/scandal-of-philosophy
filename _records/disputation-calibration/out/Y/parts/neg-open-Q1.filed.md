Label the contestant's chosen door 1, and the other two doors 2 and 3. Initially, the car is equally likely to be behind door 1, 2, or 3, each with probability 1/3. Without loss of generality, suppose the host flips his fair coin, opens door 3, and reveals a goat. Call this observed event $E$. 

We compute the conditional probabilities given $E$:
1. If the car is behind door 1 (prior probability 1/3), both doors 2 and 3 hide goats, so the host opens door 3 and reveals a goat with probability 1/2. The joint probability is $1/3 \times 1/2 = 1/6$.
2. If the car is behind door 2 (prior probability 1/3), door 3 hides a goat, so the host opens door 3 and reveals a goat with probability 1/2. The joint probability is $1/3 \times 1/2 = 1/6$.
3. If the car is behind door 3, the probability of $E$ is 0.

By Bayes' theorem, given $E$, the posterior probability that the car is behind door 1 is $(1/6)/(1/6 + 1/6) = 1/2$, and behind door 2 is likewise $1/2$. By symmetry, the same holds if door 2 is opened. Since $1/2$ is not greater than $1/2$, the contestant does not gain by switching.
