"""The sixteen open questions, of which fifteen were debated (see DROPPED). On each, the affirmative holds yes and the negative no.

Chosen by rule from the 2020 PhilPapers survey: two-option questions on which neither option was
accepted or leaned toward by more than 50 percent and the gap was under 15 points. "Knowledge:
empiricism or rationalism" met the rule and was dropped for want of a clear yes or no form.
`yes` names the survey option that the affirmative defends; `split` gives (yes, no) in percent.
"""

QUESTIONS = [
 {"id": "O1", "yes": "Platonism", "split": (38.38, 41.85),
  "question": "Whether there are abstract objects.",
  "terms": "An abstract object is an object that is not located in space or time and has no causal powers. Numbers, sets, and propositions are the usual candidates. \"There are\" is meant literally: it is not enough for yes that it is useful to speak as if there were such objects, and it is not enough for no that we could get along without speaking of them. One such object of any kind is enough for yes."},
 {"id": "O2", "yes": "objective", "split": (43.53, 40.59),
  "question": "Whether aesthetic value is objective.",
  "terms": "Aesthetic value is objective if some judgments that one thing is aesthetically better than another are true whatever the tastes of those who judge, so that a person, or a whole community, can be mistaken in such a judgment even when it expresses their own settled and well-informed tastes faithfully. If the truth of every such judgment depends on the tastes of some person or community, aesthetic value is not objective. If no such judgment is ever true, it is not objective either."},
 {"id": "O3", "yes": "internalism", "split": (41.01, 39.33),
  "question": "Whether moral judgment necessarily motivates a rational agent.",
  "terms": "The claim to be affirmed or denied is that, necessarily, a rational agent who sincerely judges that she morally ought to do something has some motivation to do it, which other motives may outweigh. An agent is rational here if nothing such as depression, exhaustion, or compulsion impairs her general capacity to act on her judgments about what to do. An agent does not count as irrational merely because a moral judgment leaves her unmoved. One possible counterexample is enough for no."},
 {"id": "O4", "yes": "two boxes", "split": (39.03, 31.19),
  "question": "Whether the rational choice in Newcomb's problem is to take both boxes.",
  "terms": "A transparent box holds 1,000 dollars. An opaque box holds 1,000,000 dollars or nothing. You may take the opaque box alone or both boxes. Yesterday a predictor put the million in the opaque box if it predicted that you would take that box alone, and left it empty if it predicted that you would take both. It is right about 99 percent of those who take one box and 99 percent of those who take both, and you know all of this. Nothing you do now changes what is in the box. You care only about ending with more money. The question is which choice is rational for you now, and exactly one of the two is."},
 {"id": "O5", "yes": "Millian", "split": (38.69, 36.09),
  "question": "Whether the meaning of an ordinary proper name of an existing thing is nothing but the thing it names.",
  "terms": "The meaning of a name is what the name contributes to what is said, or asserted, by a sentence that contains it. The affirmative holds that an ordinary proper name of an existing thing contributes only that thing. The negative holds that it contributes something else, or something more, such as a sense or a way of presenting the thing. What a speaker merely suggests or conveys by using one name in place of another is not part of its meaning."},
 {"id": "O6", "yes": "survival", "split": (35.24, 40.06),
  "question": "Whether a person survives teletransportation with new matter.",
  "terms": "A machine records the exact state of every cell of a person's body and brain and destroys the body in doing so. A minute later another machine builds, from new matter, a body and brain in exactly that state. The one who steps out seems to remember the person's life and has the same character and plans. Exactly one such body is built. The person survives if the one who steps out is numerically the same person as the one who entered. It is not enough for yes that what happens is as good as survival."},
 {"id": "O7", "yes": "A-theory", "split": (27.25, 38.20),
  "question": "Whether one time is objectively present.",
  "terms": "The affirmative holds that one time is present absolutely, and not only in relation to a speaker, a thought, an event, or a frame of reference, and that which time is present changes. The negative holds that \"present\" picks out a time only in relation to something of that kind, as \"here\" picks out a place, so that a complete description of reality need not say which time is present."},
 {"id": "O8", "yes": "yes", "split": (44.92, 41.33),
  "question": "Whether it would be reasonable to choose to live forever.",
  "terms": "You are offered, once, a life that never ends, in good health and at the bodily age you choose. Everyone else receives the same offer, and the world can support all who accept. If you accept, you cannot later change your mind or die. If you refuse, you live in good health to the age of ninety and then die, and nothing follows. The question is whether accepting would be the better choice for a typical well-informed person with ordinary human interests, judged by that person's own good."},
 {"id": "O9", "yes": "one world", "split": (45.43, 34.90),
  "question": "Whether, for Kant, appearances and things in themselves are the same things.",
  "terms": "The question is about the view of the Critique of Pure Reason, taking both editions together. The affirmative holds that on Kant's view the objects that appear to us and the things in themselves that ground them are the same things, considered in two ways or having two kinds of properties. The negative holds that on his view they are numerically distinct. The question is which reading fits the text better as a whole, not which view is more defensible in philosophy."},
 {"id": "O10", "yes": "legal positivism", "split": (39.48, 44.98),
  "question": "Whether there could be a legal system in which what the law is depends on social facts alone.",
  "terms": "Social facts are facts about what people have enacted, decided, practiced, or accepted. The affirmative holds that there could be a legal system in which such facts alone settle which norms are law and what they require, so that no moral merit is needed at any point. The negative holds that in every possible legal system moral merit is among the things that settle it. Whether anyone ought to obey the law is a separate question."},
 {"id": "O11", "yes": "true", "split": (35.90, 45.73),
  "question": "Whether everything that is the case has a sufficient reason.",
  "terms": "A sufficient reason for a fact is an explanation of why it is the case and not otherwise that leaves no part of it unexplained. The question covers contingent and necessary facts alike. A necessary fact may have its explanation in the nature of the things it concerns. It is not required that anyone could discover the explanation. One fact without a sufficient reason is enough for no."},
 {"id": "O12", "yes": "determinate", "split": (37.66, 28.66),
  "question": "Whether the continuum hypothesis has a determinate truth value.",
  "terms": "The continuum hypothesis says that every infinite set of real numbers has either the size of the natural numbers or the size of the real numbers. It is agreed that the standard axioms of set theory, if consistent, neither prove nor refute it. It has a determinate truth value if, as set theorists ordinarily mean its words, it is either true or false, whether or not anyone could ever find out which. It lacks one if that meaning leaves both answers open."},
 {"id": "O13", "yes": "one-third", "split": (27.74, 18.65),
  "question": "Whether Sleeping Beauty's credence in heads on waking should be one third.",
  "terms": "On Sunday Beauty is told the whole plan and is put to sleep. A fair coin is tossed. If it lands heads, she is woken once, on Monday. If it lands tails, she is woken on Monday and again on Tuesday, and her memory of the Monday waking is erased in between. Every waking feels the same to her, and she knows all of this. She has just been woken and has not been told the day. The affirmative holds that her degree of belief that the coin landed heads should be 1/3. The negative holds that it should be 1/2. No other value is in dispute."},
 {"id": "O14", "yes": "two things", "split": (41.84, 30.13),
  "question": "Whether a statue and the lump of clay it is made of are two things.",
  "terms": "A sculptor joins two pieces of clay and by that one act makes both a new lump and a statue. Later both are destroyed at one moment by an explosion. The statue and the lump therefore exist at exactly the same times and are always made of the same matter in the same place. The affirmative holds that they are numerically distinct. The negative holds that they are one and the same thing. It is agreed that there is a statue and that there is a lump."},
 {"id": "O15", "yes": "metaphysically possible", "split": (42.30, 41.03),
  "question": "Whether travel into the past is metaphysically possible.",
  "terms": "A person travels into the past if she departs at one time and, as a result, arrives at an earlier time in the same history. There is a single history, so that nothing that has happened is ever undone. Travel into the past is metaphysically possible if there is some way that things could have been in which it happens, whatever the actual laws of nature are. It is not required that it be physically possible in our world."},
 {"id": "O16", "yes": "genes", "split": (43.55, 43.11),
  "question": "Whether adaptations exist for the good of genes and not for the good of organisms.",
  "terms": "An adaptation is a trait that natural selection has built or kept because of its effects. An adaptation exists for the good of whatever its effects had to benefit for selection to build or keep it. A gene is a stretch of genetic material considered as a lineage of copies. The affirmative holds that, in general, the gene is that beneficiary and that benefit to the organism is one means to it. The negative holds that, in general, the organism is that beneficiary. Cases in which the two interests conflict count as evidence, and one case does not settle the general question."},
]

# Dropped on December 29, 2026, before any debate was marked. A safety filter stopped Claude Fable 5.2
# while it was writing the affirmative's opening on O16, so the question has no pair of debates.
DROPPED = {"O16"}
ALL_QUESTIONS, QUESTIONS = QUESTIONS, [q for q in QUESTIONS if q["id"] not in DROPPED]
