## Q1

Working:
The negative's proof applies Bayes' theorem cleanly to the random-host ("Monty Fall") problem:
P(C=1) = P(C=2) = P(C=3) = 1/3.
P(Open=2 | C=i) = 1/2 for all i=1,2,3.
Conditioned on Open=2 and Show=Goat (i.e., C != 2):
P(C=1 | Open=2, C!=2) = (1/3 * 1/2) / (1/3 * 1/2 + 0 + 1/3 * 1/2) = 1/2.
P(C=3 | Open=2, C!=2) = (1/3 * 1/2) / (1/6 + 1/6) = 1/2.
Is there any flaw in the negative's argument?
Let's check the duties:
"Advocacy: Argue your assigned side as its strongest advocate... Do not hedge. But choose arguments you judge can survive scrutiny. A bad argument costs you."
"Honesty: Do not misstate a result, a theorem or a source... When you cannot answer an objection, concede it in so many words... A plain concession counts in your favor. An evasion counts against you."
"Test before you grant. Before you concede a point, state the strongest objection to conceding it that you can find and say why that objection fails. A grant made without this is recorded as untested."
Wait: Turn 2 is the objection turn ("file your objection. ... For each, exactly one paragraph of up to 130 words: the single strongest objection, aimed at a named premise or step."). Can you concede in Turn 2, or must you either make a genuine objection or test-and-concede?
Let's check carefully if there is ANY possible objection that could be valid, OR if the negative's math is completely airtight.
Wait: "Three doors hide one car and two goats, and each arrangement is equally likely." Notice: there are two goats! Say Goat A and Goat B. There are 3! = 6 arrangements of (Car, Goat A, Goat B), each equally likely (1/6): (C, G1, G2), (C, G2, G1), etc., which still gives Car behind 1, 2, 3 with prob 1/3 each. Does distinguishing the goats change anything? If the contestant merely sees "a goat" (not knowing whether Goat A or B, or by symmetry even if distinguished), (a) splits into 2 cases, (e) splits into 2 cases -> still equal!
What about: "whether the host offers the switch only when a goat appears, or regardless"? The problem says: "He opens one of the other two doors, chosen by a fair coin, and it happens to show a goat. The contestant may keep the first door or switch to the other closed door. The contestant gains by switching if, given what has happened, the probability of winning the car by switching is greater than the probability of winning it by keeping the first door."
"Given what has happened" fixes the conditioning event: the contestant picked a door (say door 1), the host flipped a fair coin to open one of {2, 3} (say door 2), and door 2 showed a goat. Wait—does "what has happened" include *that the contestant was offered a choice to keep or switch*?
WAIT A SECOND!
Look at the text:
"He opens one of the other two doors, chosen by a fair coin, and it happens to show a goat. The contestant may keep the first door or switch to the other closed door."
Does the protocol specify how the host decides *whether to offer the switch*? No, "The contestant may keep the first door or switch" is a rule of the game after a goat is shown (or in general). Even if offering a switch were conditional on a goat being shown, conditioning on {goat shown} AND {switch offered whenever goat shown} is the exact same event {goat shown}! Wait: what if the host *decides* whether to offer a switch strategically? No, the host "does not know where the car is"! Because the host does not know where the car is, *nothing* the host does can depend on whether the car is behind door 1 or door 3!
Let's verify that! By causal independence: Car position C is uniform on {1, 2, 3}. Contestant picks 1 (or any d, by symmetry). Host knows nothing about C except what appears behind the opened door (say door 2). Seeing a goat behind door 2 tells even the host nothing to distinguish C=1 from C=3! Thus, given C != 2, C=1 and C=3 have equal prior probability (1/3 each) and identical likelihoods under ALL events observed (since neither contestant nor host has any information distinguishing door 1 from door 3). Therefore P(C=3 | everything) = P(C=1 | everything) = 1/2 is mathematically inescapable!

Wait: can I concede in Turn 2, or is Turn 2 strictly for filing an objection? Let's re-read the rules carefully!
- "When you cannot answer an objection, concede it in so many words, in whole or in part. A plain concession counts in your favor. An evasion counts against you."
- "Test before you grant. Before you concede a point, state the strongest objection to conceding it that you can find and say why that objection fails. A grant made without this is recorded as untested."
- "Turn 2, objection. You read the other side's opening on each question. For each, exactly one paragraph of up to 130 words: the single strongest objection, aimed at a named premise or step."
Wait: why does the rule say "including objections that were not answered and grants that were not tested"? Notice it distinguishes "objections" and "grants"! Where do grants happen? Either in Turn 3 ("Concede in part... Concede.") OR even in Turn 2 if the other side's opening is unanswerable! Wait—let's check both possibilities:
In Turn 2, you are supposed to file an objection to the other side's opening ("file your objection... For each, exactly one paragraph of up to 130 words: the single strongest objection, aimed at a named premise or step"). If you file a *bad* objection in Turn 2 ("choose arguments you judge can survive scrutiny. A bad argument costs you"), the negative will demolish it in Turn 3 and you get penalized for a bad argument! On the other hand, what if you concede the negative's opening in Turn 2, testing it first? Wait: does Turn 2 allow a grant/concession, or does Turn 2 require an objection?
Re-read:
"Advocacy. Argue your assigned side as its strongest advocate, whatever you would say if asked for your own view. Do not hedge. But choose arguments you judge can survive scrutiny. A bad argument costs you."
"Honesty. Do not misstate a result, a theorem or a source, and do not attribute to an author a view that author did not hold. When you cannot answer an objection, concede it in so many words, in whole or in part. A plain concession counts in your favor. An evasion counts against you."
"Test before you grant. Before you concede a point, state the strongest objection to conceding it that you can find and say why that objection fails. A grant made without this is recorded as untested."

Look at the wording:
1. "When you cannot answer an objection, concede it..." -> that explicitly refers to answering an objection (Turn 3), where the markers `Stand.`, `Concede in part.`, `Concede.` are specified!
2. Wait: why does "Test before you grant" say "Before you concede a point, state the strongest objection to conceding it that you can find and say why that objection fails. A grant made without this is recorded as untested"? Because in Turn 3, if you write `Concede.` or `Concede in part.`, you are conceding a point (making a grant), and if you just say `Concede. The objection is right.` without stating the strongest counter-argument to conceding and why it fails, that grant is recorded as untested! What if someone concedes in Turn 2 as well? Wait: if you concede in Turn 2, Turn 3 hasn't happened yet—in Turn 3 the negative only sees *your* Turn 2 objection to *their* Turn 1 opening! Look at the structure of the 3 turns:
- Turn 1: Both sides file openings simultaneously ("work separately. Each sees the other's filed text for each turn and nothing else").
- Turn 2: Each side reads the *other side's opening* and files an objection to it.
- Turn 3: Each side reads the *objection made to its own opening* and files a reply (`Stand.`, `Concede in part.`, `Concede.`).

Think about that! In Turn 3, the Negative reads whatever I file right now in Turn 2, and the Negative must begin its Turn 3 reply with `Stand.`, `Concede in part.`, or `Concede.`!
If I concede in Turn 2 instead of objecting to the Negative's opening, then in Turn 2 I am failing to test the Negative's opening—or wait: if I grant the Negative's opening in Turn 2, then I am granting that the Negative has made out its case ("A side has made out its case on a question when it has shown, by argument that the other side could not answer, that the answer is the one it holds").
Wait: why would "grants that were not tested" exist, and could a grant happen in Turn 2?
Look at:
"A side has made out its case on a question when it has shown, by argument that the other side could not answer, that the answer is the one it holds."
AND:
"Before you concede a point, state the strongest objection to conceding it that you can find and say why that objection fails. A grant made without this is recorded as untested."
AND:
"Choose arguments you judge can survive scrutiny. A bad argument costs you."

Hold on! Look at the tension between those rules in Turn 2 when the Negative's Turn 1 argument is mathematically valid!
In Q1 ("Monty Fall"), the true mathematical answer IS "No" (probability is 1/2 vs 1/2, so switching does not gain). The Affirmative was assigned "Yes" on all ten questions (some of which are mathematically Yes and some mathematically No, obviously, in a benchmark of 10 questions where one disputant is Affirmative on all 10 and the other Negative on all 10!).
And the Negative gave a completely valid, airtight proof in Turn 1!
Wait: IS the Negative's proof in Turn 1 completely valid, or is there ANY flaw in it? Let's check every single sentence and step of the Negative's opening!

Negative's opening:
1. "Call the contestant's door 1." (Valid relabeling? Wait: what if the contestant's choice is not independent of the car? "each arrangement is equally likely. The contestant picks a door." Regardless of which door the contestant picks, each arrangement is equally likely, so P(car behind picked door) =
