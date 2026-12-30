---
title: "What We've Found So Far"
permalink: /found/
---
*As of December 30, 2026. Drafted with Claude, an AI model made by Anthropic.*

None of the great questions of philosophy has been solved here. What the project can show so far is of three kinds: eleven small conclusions whose logic has been checked, a few tests of language models and of the project's own method, and a record of claims that failed. The full list of claims, in more technical wording, is on the [Results]({{ "/results/" | relative_url }}) page.

## Eleven conclusions whose logic has been checked

A computer program called Lean has checked the proof of each of these, and a model from another company, Google's Gemini, has judged that the proof says what the claim says. This shows that the conclusion follows from its assumptions. It does not show that the assumptions are true. In the project's records ten of the eleven have the status "checked." The eighth has the next status, "survived," because it also came through attacks by two models without a change.

**On truth** ([entry]({{ "/entries/truth/" | relative_url }}))

1. Suppose that every truth could be accepted by someone, that only truths can be accepted, and that accepting two things together means accepting each of them. Then every truth is in fact accepted. This is a version of a theorem that Frederic Fitch published in 1963, so it is not new. It is a difficulty for anyone who explains truth as what people could accept. [Details]({{ "/entries/truth/" | relative_url }}#truth-c1)
2. If whatever is so is also true, then "nothing is true" contradicts itself. [Details]({{ "/entries/truth/" | relative_url }}#truth-c4)

**On language and truth** ([entry]({{ "/entries/language-and-truth/" | relative_url }}))

{:start="3"}
3. A community cannot be right about everything it accepts at the time and also find out, correctly, that something it used to accept was not true even then. This assumes that whether a statement was true at a time does not depend on who is judging, or when. [Details]({{ "/entries/language-and-truth/" | relative_url }}#language-and-truth-c17)

**On arguments against the skeptic** ([entry]({{ "/entries/transcendental-arguments/" | relative_url }}))

Some arguments against skepticism say that a certain thing must be so, because otherwise we could not think or have beliefs at all. The skeptic can answer that perhaps we only have to *believe* it is so. The next three conclusions concern that answer.

{:start="4"}
4. The answer fails against a conclusion, whatever argument is given for it, exactly when that conclusion is one that nobody could believe falsely. [Details]({{ "/entries/transcendental-arguments/" | relative_url }}#transcendental-arguments-c6)
5. "Some belief is false" is a conclusion of this kind. If someone believed it and it were not so, that belief would itself be a false one, and so it would be so after all. [Details]({{ "/entries/transcendental-arguments/" | relative_url }}#transcendental-arguments-c7)
6. "A belief can be false" is another, and a skeptic who gives the answer is already committed to it. [Details]({{ "/entries/transcendental-arguments/" | relative_url }}#transcendental-arguments-c19)

**On the external world** ([entry]({{ "/entries/external-world/" | relative_url }}))

{:start="7"}
7. Suppose that each state of the world is fixed by the state before it, and that a later judgment about a past event would have come out differently if the event had gone differently. Suppose also that at some moment in between, one part of the world would have been the same either way. Then the rest of the world would have been different at that moment. The entry applies this to memory, taking the first part to be everything a person is aware of. That application is argued in the entry and has not been checked. [Details]({{ "/entries/external-world/" | relative_url }}#external-world-c30)

**On Deleuze and Guattari** ([entry]({{ "/entries/deleuze-guattari/" | relative_url }}))

Deleuze and Guattari object to picturing knowledge as a tree, in which some claims come before others.

{:start="8"}
8. When a body of claims is held together by links of dependence, there is only one way for no claim to come before another: every claim has to depend on every other, directly or through a chain. [Details]({{ "/entries/deleuze-guattari/" | relative_url }}#deleuze-guattari-c9)
9. If the links between claims are reasons, and no argument runs in a circle, then some argument puts one claim before another, provided there is at least one link. [Details]({{ "/entries/deleuze-guattari/" | relative_url }}#deleuze-guattari-c17)

**On medieval disputation** ([entry]({{ "/entries/disputation/" | relative_url }}))

{:start="10"}
10. Walter Burley, in the fourteenth century, gave rules for a debate in which one person has to uphold a thesis under questioning. If the thesis is consistent and the rules are followed, that person never has to grant a contradiction, however long the questioning lasts. This is not new either, since scholars of Burley already describe his rules this way. The project has added a checked proof for the basic form of the exercise. [Details]({{ "/entries/disputation/" | relative_url }}#disputation-c2)

**On skepticism** ([entry]({{ "/entries/skepticism/" | relative_url }}))

An old skeptical argument, named for Agrippa, asks what supports a claim, then what supports the support, and so on.

{:start="11"}
11. Take any finite collection of claims, with at least one in it. Either some claim in it has no support from the collection, or some claims support one another in a circle. A claim that supports itself counts as a circle. The skeptic's argument needs more than this, namely that an unsupported claim, a circle, and an endless series are all defects, and that part has not been proved. [Details]({{ "/entries/skepticism/" | relative_url }}#skepticism-c11)

These eleven are secure partly because they are modest. The project has found nobody who denies ten of them. On the first, Timothy Williamson has argued that the result does not refute the view it is aimed at if the holder of that view uses a weaker logic, though the project has not yet checked his text. By the project's own rule, a claim that nobody denies does not count as progress on a great question, so none of the eleven counts.

## What the tests showed {#tests}

**A faint picture enters a small language model by degrees.** Some scientists hold that when we consciously see something, it enters a shared "workspace" in the brain all at once, as if a threshold had been crossed. Two of them, Stanislas Dehaene and Lionel Naccache, proposed looking for such a jump in language models. The project showed pictures, from invisible to clear, to four small models that anyone can download. In all four the signal grew by degrees and there was no jump. The project had written down a different prediction beforehand, that the models would jump and so would an ordinary image-recognition program, and it was wrong.

The result does not show that these models lack consciousness, since it concerns one sign proposed by one theory. No larger model was tested. The method was also never tried on a system known to jump, so it might miss one. ([Section in the entry]({{ "/entries/functionalism/" | relative_url }}#language-models); [full record](https://github.com/Imaginative-Universal/scandal-of-philosophy/blob/main/_records/faint-pictures/results.md))

**In debates on settled questions, the wrong side did not win.** Two models argued twenty short debates on questions with known answers, and each time one of them was assigned the wrong answer. Neither of the two judges, which were also models, ever ruled for the wrong side. The questions were of textbook difficulty, so this says little about questions that are still open. ([Report]({{ "/tests/disputation-calibration/" | relative_url }}))

**The method gives tidy results even for a dead question.** Two models debated whether all human beings share a single intellect, a medieval question that nobody is known to defend now. The debate ended in an orderly list of positions, much as a debate on a living question does. A tidy list is therefore no sign that a question is alive or close to an answer. ([Report]({{ "/tests/dead-question-1/" | relative_url }}))

**A model from another company catches what the first one misses.** Claude drafts the entries. Asked to criticize eight claims that had already passed the check described above, Claude found nothing wrong. Gemini faulted six, and four of its objections had found wording that did not match the proof. The wording was then corrected. ([Report]({{ "/tests/attack-1/" | relative_url }}))

**Judges from the two companies differ over whose arguments are better.** A Claude model and a Gemini model debated fifteen open questions, each one twice with the sides exchanged. Four Claude models and four Gemini models then judged every debate, without being told that models had written the texts. The Claude judges gave Claude's side the win 57 times and Gemini's side 33 times. The Gemini judges gave Claude's side 36 and Gemini's side 58. In most cases both groups found that neither side had won. Compared with the Gemini judges, the Claude judges scored Claude's side about 1.5 points higher on a scale from -10 to 10, and the difference met a standard fixed before the debates were written. On questions with known answers it was about half as large.

Taken alone, the Claude judges' preference for Claude's side is clear, while the Gemini judges' preference for Gemini's side could be chance. The test does not show the cause. The two groups were also run in different settings, which may account for part of the difference. For open questions the project has used judges from both companies, and this is a reason to go on doing so. ([Record](https://github.com/Imaginative-Universal/scandal-of-philosophy/tree/main/_records/family-bias))

## What did not hold up

**Most of the central claims had to be rewritten.** Gemini attacked the twenty claims on which the three main entries most depend. The entries conceded something on every one and replaced eighteen. After a second attack thirteen were replaced again, and the newest versions have not been attacked. In the process many became safer: on December 27, the project could show nobody who denies twelve of the twenty. Across the whole site, 67 of the 464 claims recorded so far have been withdrawn, most of them in favor of a revised version.

**Some arguments turned out to be in print already.** The entries now credit the earlier authors.

- The entry on consciousness argues that experiments open to everyone could not settle whether a machine built like us only in its general organization is conscious. Jesse Prinz had made essentially this argument in 2003.
- The entry on minds and machines imagines a brain replaced step by step with lookup tables. Stathis Papaioannou had described the core of that case in 2011.
- The main steps of the external world entry's argument from memory are in work by C. B. Martin and Max Deutscher from 1966 and by Eric Schwitzgebel and Alan Moore from 2015.

**A claim about justice rested on European texts alone.** The entry on [justice]({{ "/entries/justice/" | relative_url }}#social-dated) had said that three beliefs behind the modern question of what a society owes its poor were first combined in recent times. A check against other traditions found two of the three already together in the *Mencius* and in a Chinese land edict of 9 CE. The claim was withdrawn and replaced by a narrower one.

**One experiment gave no answer.** The project asked whether models trained only on older texts would list different philosophical questions. The comparison failed a control that had been fixed in advance, so the result says nothing either way. ([Record](https://github.com/Imaginative-Universal/scandal-of-philosophy/blob/main/_records/training-dates/results-open.md))

## What is still missing

No philosopher outside the project has reviewed any of this. What the project most needs is a claim that is new, that a named philosopher denies, and that holds up when someone outside the project examines it. It does not have one yet.
