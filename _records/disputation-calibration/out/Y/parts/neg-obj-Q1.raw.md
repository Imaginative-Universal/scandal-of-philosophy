## Q1

Working:
Let contestant pick door 1. Host opens door 3 at random (prob 1/2 for 2, 1/2 for 3).
Event E: host opens door 3 and it has a goat.
Let C_i be car behind door i. P(C_1)=P(C_2)=P(C_3)=1/3.
P(E | C_1) = 1/2 (host picks door 3 with prob 1/2, guaranteed goat).
P(E | C_2) = 1/2 (host picks door 3 with prob 1/2, guaranteed goat).
P(E | C_3) = 0 (if host picks door 3, it shows car, not goat).
By Bayes' theorem:
P(C_1 | E) = (1/3 * 1/2) / (1/3 * 1/2 + 1/3 * 1/2 + 0) = (1/6) / (2/6) = 1/2.
P(C_2 | E) = (1/3 * 1/2) / (2/6) = 1/2.
Switching gives 1/2, keeping gives 1/2. No gain.
Target in affirmative's argument: The inference from 3 and 4 to 5 (specifically step 5 and the concluding claim that how the host came to open the door makes no difference). Conditional probability depends on the conditioning event's likelihood under each hypothesis, not merely the physical state of the doors.
Word count check: max 130 words, one paragraph.

Filed:
The inference to premise 5 fails because conditional probabilities depend on the process generating the observation, not merely on which doors stand open. Suppose the contestant picks Door 1, and the host randomly opens Door 3, revealing a goat. Initially, the car is equally likely (1/3) to be behind Door 1, 2, or 3. If the car is behind Door 1, the host opens Door 3 and reveals a goat with probability 1/2. If the car is behind Door 2, the host likewise opens Door 3 and reveals a goat with probability 1/2. If the car is behind Door 3, this event has probability 0. By Bayes' theorem, observing a goat behind randomly chosen Door 3 eliminates Door 3 while weighting Doors 1 and 2 equally, leaving each at probability 1/2. Switching yields no gain.
