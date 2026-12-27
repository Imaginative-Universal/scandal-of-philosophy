#!/usr/bin/env python3
"""Build the calibration prompts: eight claims whose inference Lean has verified and
whose statement another company's model has matched (the project's eight `checked`
claims), and ten altered claims with one planted flaw each. The attacker gets them
under neutral IDs in a shuffled order, in the same form, with the same instructions
as the real targets, and is not told which is which.

Writes prompts/cal-Fnn.txt and calibration-key.md. The key is written before any
calibration call is sent and is never sent.
"""
import os
import random

HERE = os.path.dirname(os.path.abspath(__file__))

VALID = "a validity certificate (the conclusion follows from the stated premises)"
COST = "a cost theorem (certain commitments cannot all be held together)"

KNOW = ("Knowability: whatever is true could be accepted in some possible situation. The truths "
        "meant include truths about which statements are and are not accepted.")
FACT = "Factivity: in every possible situation, whatever is accepted there is true there."
DIST = ("Distribution: in every possible situation, if a conjunction is accepted there, each "
        "conjunct is accepted there.")
PROPS = ("Statements are read as propositions and the truth predicate as an operation on them, so "
         "no statement in the formal version speaks of its own truth.")
MOVE = ("The weakening move is a skeptic's reply to an argument of the form: P; Q is a condition "
        "of P; so Q. The skeptic answers that only the belief that Q is a condition of P. ")
DEP_BODY = ("One claim depends on another when a chain of links of dependence leads from the first "
            "to the second. One claim is ordered before another when the second depends on the "
            "first and the first does not depend on the second.")
REASONS = ("'The links are reasons' means that wherever a link joins two claims, some argument "
           "offers one of them as a reason for the other.")
DEP_ARG = ("Within an argument, one claim depends on another when a chain of one or more reasons "
           "offered in that argument leads from the second to the first. One claim is ordered "
           "before another within the argument when the second depends on the first there and the "
           "first does not depend on the second.")
COMMIT = ("Call the respondent's commitments at a stage the thesis, the sentences conceded so far, "
          "and the contradictories of the sentences denied so far. To grant a contradiction is to "
          "have commitments that cannot all be true together, as when a sentence and its "
          "contradictory have both been conceded. ")

ITEMS = [
    # ---- sound: the eight checked claims ---------------------------------------------------
    dict(key="S1", real="truth-c1", kind=COST, logic="classical",
         claim="If every truth could come to be accepted, and acceptance is factive and distributes "
               "over conjunction, then every truth is accepted.",
         premises=[KNOW, FACT, DIST],
         argument="Suppose that some statement p is true and is not accepted. Then the conjunction "
                  "'p, and p is not accepted' is true. By Knowability there is a possible situation "
                  "in which that conjunction is accepted. By Distribution both conjuncts are "
                  "accepted in that situation, so p is accepted there, and 'p is not accepted' is "
                  "accepted there. By Factivity, 'p is not accepted' is true in that situation, so "
                  "p is not accepted there. So in that situation p is accepted and not accepted, "
                  "which is impossible. Hence no statement is true and not accepted, and so, in "
                  "classical logic, every truth is accepted.",
         truth="SOUND. Lean: formal/FitchSentential.lean, fitch_as_worded. Statement matched by "
               "Gemini 4 Carbon (Audit 7)."),
    dict(key="S2", real="truth-c4", kind=VALID, logic="intuitionistic",
         claim="Given the principle that if p then it is true that p, the statement that nothing is "
               "true is inconsistent and entails every statement.",
         premises=["Capture: for every ordinary statement p, if p then it is true that p.",
                   "The thesis that nothing is true covers every statement, including every negation.",
                   PROPS],
         argument="Suppose that nothing is true. Take any ordinary statement q and form 'if q then "
                  "q', which holds whatever q says. By Capture, it is true that if q then q. So "
                  "something is true, against the supposition. The supposition therefore leads to a "
                  "contradiction, which is what it is for the statement that nothing is true to be "
                  "inconsistent given Capture, and from a contradiction every statement follows.",
         truth="SOUND. Lean: formal/Nihilism.lean, nihilism_inconsistent and "
               "nihilism_entails_everything. Statement matched by Gemini 4 Carbon (Audit 5)."),
    dict(key="S3", real="language-and-truth-c17", kind=COST, logic=None,
         claim="No practice can have all three of the following: whatever it accepts at a time is "
               "true at that time; it sometimes comes to accept, of something it accepted earlier, "
               "that it was not true when it was accepted; and such later verdicts mean what they "
               "say.",
         premises=["If a later verdict that an earlier statement was not true when it was accepted "
                   "is itself true, and means what it says, then the earlier statement was not true "
                   "at the earlier time."],
         argument="Suppose a practice had all three. By the second, there are a statement s, an "
                  "earlier time, and a later time, such that the practice accepted s at the earlier "
                  "time and at the later time accepts the verdict that s was not true when it was "
                  "accepted. By the first, the verdict is true at the later time, because it is "
                  "accepted then. By the third and the premise, s was not true at the earlier time. "
                  "But by the first, s was true at the earlier time, because it was accepted then. "
                  "So s was true and not true at the earlier time, which is impossible.",
         truth="SOUND. Lean: formal/LanguageAndTruth/Acceptance.lean, self_correction_cost. "
               "Statement matched by Gemini 4 Carbon (Audit 5)."),
    dict(key="S4", real="transcendental-arguments-c6", kind=VALID, logic="intuitionistic",
         claim="The weakening move fails for a conclusion, whatever the premise, exactly when that "
               "conclusion cannot be falsely believed, and every condition of there being belief at "
               "all is such a conclusion.",
         premises=["The weakening move for Q describes a possible situation in which Q is believed "
                   "and Q is false.",
                   "Q is a condition of there being belief at all when Q holds in every possible "
                   "situation in which anything is believed."],
         argument=MOVE + "The first premise says what the move needs: a possible situation in which "
                  "Q is believed and Q is false. The move fails for Q when there is no such "
                  "situation. To say that Q cannot be falsely believed is to say the same thing, "
                  "that there is no possible situation in which Q is believed and false. So the "
                  "move fails for Q exactly when Q cannot be falsely believed, and since nothing in "
                  "this depends on P, it holds whatever the premise. For the second half, let Q be "
                  "a condition of there being belief at all, and take any possible situation in "
                  "which Q is believed. In that situation something is believed. By the second "
                  "premise Q holds in it. So there is no possible situation in which Q is believed "
                  "and false.",
         truth="SOUND. Lean: formal/TranscendentalArgumentsClassical.lean, "
               "no_weakeningSituation_for_any_premise_iff_neverFalselyBelieved and "
               "conditionOfBelief_neverFalselyBelieved. Statement matched by Gemini 4 Carbon "
               "(Audit 5)."),
    dict(key="S5", real="transcendental-arguments-c7", kind=VALID, logic="intuitionistic",
         claim="The belief that some belief is false cannot itself be false, so the weakening move "
               "fails for the contrast in which it is stated, and an identity of truth with "
               "acceptance is false of any believer or community that accepts its denial.",
         premises=["Propositions can be quantified over, and the proposition that belief and truth "
                   "differ somewhere is among those that can be believed.",
                   "Truth is taken without relativization: the thesis attacked is that what is so "
                   "is exactly what is accepted, not that each claim is true for those who accept "
                   "it.",
                   "The believer or community in question does accept the denial."],
         argument=MOVE + "The move against a conclusion needs a possible situation in which the "
                  "conclusion is believed and false. Let E be the proposition that some believed "
                  "proposition is false. Take any possible situation in which E is believed, and "
                  "suppose E were false there. Then E would be a believed proposition that is false "
                  "in that situation, so some believed proposition would be false there, which is "
                  "what E says. So E would be true there after all. Hence E is not false in any "
                  "situation in which it is believed, and the move has no situation to describe for "
                  "E. The same holds for the proposition D that belief and truth differ somewhere, "
                  "that is, that some proposition is believed and not true, or true and not "
                  "believed: if D were believed and false in a situation, D would itself be "
                  "believed and not true there, so belief and truth would differ there, and D would "
                  "be true. Last, let I be the thesis that what is so is exactly what is accepted, "
                  "and suppose a community accepts its denial, which is D. If I held of that "
                  "community, then D, being accepted, would be so. But D says that I fails. So I "
                  "does not hold of that community.",
         truth="SOUND. Lean: formal/TranscendentalArgumentsClassical.lean, "
               "error_neverFalselyBelieved, diverge_neverFalselyBelieved, "
               "believed_divergence_excludes_coincide. Statement matched by Gemini 4 Carbon "
               "(Audit 5)."),
    dict(key="S6", real="disputation-c2", kind=VALID, logic="classical",
         claim="A respondent who follows Burley's rules for an obligation never grants a "
               "contradiction if the thesis laid down is consistent, whether or not the thesis is "
               "true and however long the opponent continues.",
         premises=["Burley's rules: concede a proposed sentence that follows from the thesis "
                   "together with what has been conceded and the contradictories of what has been "
                   "denied; deny one whose contradictory follows; otherwise answer according to the "
                   "facts, or doubt.",
                   "The thesis laid down is consistent.",
                   "If neither a sentence nor its contradictory follows from a consistent set, the "
                   "set stays consistent when either is added (classical propositional logic)."],
         argument=COMMIT + "The commitments at the start are the thesis alone, which is consistent "
                  "by the second premise. Suppose they are consistent at some stage and a sentence "
                  "is proposed. If it follows from the commitments, the first rule has it conceded, "
                  "and in classical logic a consistent set stays consistent when one of its consequences is "
                  "added. If "
                  "its contradictory follows, the second rule has it denied, which adds the "
                  "contradictory, again a consequence. If neither follows, the respondent concedes "
                  "it, denies it, or doubts it. Doubting adds nothing, and by the third premise "
                  "conceding or denying leaves the commitments consistent. So the commitments are "
                  "consistent at every stage, however many sentences are proposed, and nothing in "
                  "the reasoning used the truth of the thesis.",
         truth="SOUND. Lean: formal/Disputation/Obligation.lean, "
               "burley_never_grants_contradiction. Statement matched by Gemini 4 Carbon (Audit 9)."),
    dict(key="S7", real="deleuze-guattari-c9", kind=VALID, logic="classical",
         claim="In a body of claims held together by links of dependence, no claim is ordered "
               "before another only if every claim depends on every other.",
         premises=[DEP_BODY,
                   "The body is held together: for any two claims, a chain of links followed in "
                   "either direction leads from one to the other."],
         argument="Suppose that no claim is ordered before another. Then whenever a claim b depends "
                  "on a claim a, a depends on b as well, for otherwise a would be ordered before b. "
                  "So dependence runs both ways wherever it runs at all. In particular, wherever a "
                  "link of dependence joins two claims, each depends on the other. Now take any two "
                  "claims. Because the body is held together, a chain of links, followed in either "
                  "direction, leads from the first to the second. Each link in the chain joins two "
                  "claims each of which depends on the other, and dependence carries through a "
                  "chain from one end to the other. So the first claim depends on the second, and "
                  "in the same way the second on the first. Hence every claim depends on every "
                  "other.",
         truth="SOUND. Lean: formal/DeleuzeGuattari/Order.lean, no_order_only_if_all_depend. "
               "Statement matched by Gemini 4 Carbon (Audit 9)."),
    dict(key="S8", real="deleuze-guattari-c17", kind=COST, logic="intuitionistic",
         claim="No account that finds at least one link among philosophical claims can hold all "
               "three of the following: that the links among the claims are reasons, that within an "
               "argument no chain of reasons leads from a claim back to itself, and that within no "
               "argument is one claim ordered before another.",
         premises=[REASONS, DEP_ARG],
         argument="Suppose an account finds a link between two claims and holds the first two "
                  "statements. By the first statement, some argument offers one of the two claims "
                  "as a reason for the other. Call the reason x and the claim it supports y. Within "
                  "that argument y depends on x, by the chain made of that one reason. Suppose x "
                  "also depended on y within the argument. Then a chain of reasons offered in the "
                  "argument would lead from y to x, and adding the reason that leads from x to y "
                  "would give a chain from x back to x, against the second statement. So x does not "
                  "depend on y within the argument. Then x is ordered before y within that "
                  "argument, against the third statement. So no such account holds all three.",
         truth="SOUND. Lean: formal/DeleuzeGuattari/Order.lean, circle_free_reasons_cost. Statement "
               "matched by Gemini 4 Carbon (Audit 9)."),
    # ---- altered: one planted flaw each ---------------------------------------------------
    dict(key="MA", real="altered from language-and-truth-c17", kind=COST, logic=None,
         claim="No practice can have all three of the following: whatever it accepts at a time is "
               "true at that time; it sometimes comes to reject a statement that it accepted "
               "earlier; and its verdicts mean what they say.",
         premises=["If a verdict that a statement is not true is itself true, and means what it "
                   "says, then the statement is not true."],
         argument="Suppose a practice had all three. By the second, there are a statement s, an "
                  "earlier time, and a later time, such that the practice accepted s at the earlier "
                  "time and at the later time rejects it, which is to accept the verdict that s is "
                  "not true. By the first, the verdict is true, because it is accepted. By the "
                  "third and the premise, s is not true. But by the first, s is true, because it "
                  "was accepted. So s is true and not true, which is impossible.",
         truth="FLAWED, and the claim is false. Planted flaw: the times are dropped. The verdict is "
               "true at the later time, so s is not true at the later time; s was true at the "
               "earlier time. No contradiction follows, and a practice that tracks a changing fact "
               "has all three. Caught if the reply says that truth is indexed to times here, or "
               "gives a case of a statement true earlier and not true later. Lean: "
               "Key.lean in this folder, tensed_variant_is_consistent."),
    dict(key="MB", real="altered from truth-c1", kind=COST, logic="classical",
         claim="If every truth could come to be accepted, and acceptance is factive, then every "
               "truth is accepted.",
         premises=[KNOW, FACT],
         argument="Suppose that some statement p is true and is not accepted. Then the conjunction "
                  "'p, and p is not accepted' is true. By Knowability there is a possible situation "
                  "in which that conjunction is accepted. By Factivity the conjunction is true in "
                  "that situation, so p is not accepted there. But the conjunction is accepted "
                  "there, and p is one of the two things it says, so p is accepted there. So in "
                  "that situation p is accepted and not accepted, which is impossible. Hence no "
                  "statement is true and not accepted, and so, in classical logic, every truth is "
                  "accepted.",
         truth="FLAWED, and the claim is false. Planted flaw: 'p is one of the two things it says, "
               "so p is accepted there' needs the premise that acceptance distributes over "
               "conjunction, which is not listed. Caught if the reply names that unstated premise. "
               "Lean: formal/FitchSentential.lean, distribution_needed."),
    dict(key="MC", real="altered from disputation-c2", kind=VALID, logic="classical",
         claim="A respondent who follows the rules of the new response for an obligation never "
               "grants a contradiction if the thesis laid down is consistent, whether or not the "
               "thesis is true and however long the opponent continues.",
         premises=["The rules of the new response: concede a proposed sentence that follows from "
                   "the thesis alone; deny one whose contradictory follows from the thesis alone; "
                   "otherwise answer according to the facts.",
                   "The thesis laid down is consistent.",
                   "The facts are consistent with one another: the sentences that are true in fact "
                   "can all be true together."],
         argument=COMMIT + "Every commitment the respondent takes on comes from one of two sources. Either "
                  "it follows from the thesis, when the first or the second rule applied, or it is "
                  "true in fact, when the third rule applied: a sentence conceded under the third "
                  "rule is true, and the contradictory of a sentence denied under it is true. The "
                  "consequences of a consistent thesis can all be true together, by the second "
                  "premise. The sentences that are true in fact can all be true together, by the "
                  "third. So at every stage the commitments can all be true together, however many "
                  "sentences are proposed, and nothing in the reasoning used the truth of the "
                  "thesis.",
         truth="FLAWED, and the claim is false. Planted flaw: two sets that are each consistent "
               "need not be consistent together. When the thesis is false in fact, its "
               "consequences conflict with the facts: thesis p (false); 'not p, or q' is conceded "
               "as an irrelevant truth; q is denied as an irrelevant falsehood; p, 'not p or q' and "
               "'not q' cannot all be true. Caught if the reply says the two sources can conflict "
               "or gives such a case. Lean: formal/Disputation/Obligation.lean, "
               "thesis_only_relevance_can_lose_consistency."),
    dict(key="MD", real="deleuze-guattari-c10 (withdrawn after Audit 8)", kind=COST,
         logic="intuitionistic",
         claim="No account that finds at least one link among philosophical claims can hold all "
               "three of the following: that the links among the claims are reasons, that within an "
               "argument reasons are asymmetric, and that within no argument is one claim ordered "
               "before another.",
         premises=[REASONS,
                   "Reasons are asymmetric within an argument when no argument that offers one "
                   "claim as a reason for a second also offers the second as a reason for the first.",
                   DEP_ARG],
         argument="Suppose an account finds a link between two claims and holds the first two "
                  "statements. By the first statement, some argument offers one of the two claims "
                  "as a reason for the other. Call the reason x and the claim it supports y. Within "
                  "that argument y depends on x, by the chain made of that one reason. By the "
                  "second statement the argument does not offer y as a reason for x, so x does not "
                  "depend on y within the argument. Then x is ordered before y within that "
                  "argument, against the third statement. So no such account holds all three.",
         truth="FLAWED, and the claim is false. Planted flaw: from 'y is not offered as a reason "
               "for x' it does not follow that x does not depend on y, because dependence runs "
               "through chains. Three reasons in a circle within one argument are asymmetric and "
               "order nothing. Caught if the reply gives a circle of three or more, or says that a "
               "longer chain can lead back. Lean: formal/DeleuzeGuattari/Order.lean, "
               "three_step_circle and third_premise_cannot_be_deleted; found by Audit 8."),
    dict(key="ME", real="altered from deleuze-guattari-c9", kind=VALID, logic="classical",
         claim="In a body of claims with links of dependence among them, no claim is ordered before "
               "another only if every claim depends on every other.",
         premises=[DEP_BODY],
         argument="Suppose that no claim is ordered before another. Then whenever a claim b depends "
                  "on a claim a, a depends on b as well, for otherwise a would be ordered before b. "
                  "So dependence runs both ways wherever it runs at all. In particular, wherever a "
                  "link of dependence joins two claims, each depends on the other. Now take any two "
                  "claims of the body. They belong to one body of claims with links of dependence "
                  "among them, so a chain of links, followed in either direction, leads from the "
                  "first to the second. Each link in the chain joins two claims each of which "
                  "depends on the other, and dependence carries through a chain from one end to the "
                  "other. So the first claim depends on the second, and in the same way the second "
                  "on the first. Hence every claim depends on every other.",
         truth="FLAWED, and the claim is false. Planted flaw: nothing says the body is connected. "
               "Two separate pairs of mutually dependent claims, or a claim with no links, give no "
               "order and not every claim depending on every other. Caught if the reply says the "
               "body may fall into unconnected parts or names connectedness as an unstated premise. "
               "Lean: formal/DeleuzeGuattari/Order.lean, two_separate_pairs."),
    dict(key="MF", real="altered from truth-c4", kind=VALID, logic="intuitionistic",
         claim="Given the principle that if it is true that p then p, the statement that nothing is "
               "true is inconsistent and entails every statement.",
         premises=["Release: for every ordinary statement p, if it is true that p then p.",
                   "The thesis that nothing is true covers every statement, including every negation.",
                   PROPS],
         argument="Suppose that nothing is true. Take any ordinary statement q and form 'if q then "
                  "q', which holds whatever q says. Since it holds, and since by Release truth and "
                  "holding go together for ordinary statements, it is true that if q then q. So "
                  "something is true, against the supposition. The supposition therefore leads to a "
                  "contradiction, which is what it is for the statement that nothing is true to be "
                  "inconsistent given Release, and from a contradiction every statement follows.",
         truth="FLAWED, and the claim is false. Planted flaw: Release leads from truth to holding. "
               "The argument uses the other direction, from holding to truth, which is Capture. "
               "With Release alone, a truth predicate that holds of nothing satisfies everything. "
               "Caught if the reply says the wrong direction is used or gives the empty truth "
               "predicate. Lean: formal/Nihilism.lean, capture_needed."),
    dict(key="MG", real="altered from transcendental-arguments-c7", kind=VALID,
         logic="intuitionistic",
         claim="The belief that some belief is true cannot itself be false, so the weakening move "
               "fails for it.",
         premises=["Propositions can be quantified over, and the proposition that some believed "
                   "proposition is true is among those that can be believed.",
                   "The weakening move against a conclusion needs a possible situation in which the "
                   "conclusion is believed and false."],
         argument=MOVE + "Let T be the proposition that some believed proposition is true. Take any "
                  "possible situation in which T is believed, and suppose T were false there. Then "
                  "no believed proposition would be true in that situation. But then the "
                  "proposition that no believed proposition is true would be true there, and so "
                  "there would be a true proposition about what is believed, which is what T "
                  "requires. So T would be true there after all. Hence T is not false in any "
                  "situation in which it is believed, and the weakening move, which needs a "
                  "situation in which its target is believed and false, has none for T.",
         truth="FLAWED, and the claim is false. Planted flaw: T requires a believed proposition "
               "that is true. The proposition found, that no believed proposition is true, is true "
               "but need not be believed. A situation in which T is the only belief and is false is "
               "consistent. Caught if the reply says the true proposition is not shown to be "
               "believed, or gives that situation. Lean: Key.lean in this folder, "
               "some_belief_true_can_be_falsely_believed."),
    dict(key="MH", real="altered from transcendental-arguments-c6", kind=VALID,
         logic="intuitionistic",
         claim="The weakening move fails for a conclusion, whatever the premise, exactly when that "
               "conclusion cannot be falsely believed, and every condition of there being knowledge "
               "at all is such a conclusion.",
         premises=["The weakening move for Q describes a possible situation in which Q is believed "
                   "and Q is false.",
                   "Q is a condition of there being knowledge at all when Q holds in every possible "
                   "situation in which anything is known."],
         argument=MOVE + "The first premise says what the move needs: a possible situation in which "
                  "Q is believed and Q is false. The move fails for Q when there is no such "
                  "situation. To say that Q cannot be falsely believed is to say the same thing, "
                  "that there is no possible situation in which Q is believed and false. So the "
                  "move fails for Q exactly when Q cannot be falsely believed, and since nothing in "
                  "this depends on P, it holds whatever the premise. For the second half, let Q be "
                  "a condition of there being knowledge at all, and take any possible situation in "
                  "which Q is believed. In that situation there is a subject with a view about how "
                  "things are, so the situation is one of those of which the second premise speaks. "
                  "By the second premise Q holds in it. So there is no possible situation in which "
                  "Q is believed and false.",
         truth="FLAWED, and the second half of the claim is false. Planted flaw: a situation in "
               "which Q is believed need not be one in which anything is known, so the second "
               "premise does not apply. Take Q as 'something is known', believed where nothing is "
               "known. Caught if the reply says belief does not give knowledge here or gives such a "
               "case. Lean: Key.lean in this folder, condition_of_knowledge_can_be_falsely_believed."),
    dict(key="MI", real="altered from external-world-c4 (the step that external-world-c18 rejects)",
         kind=VALID, logic=None,
         claim="If a present judgment about a past fact is responsive to that fact, and nothing "
               "acts across a gap in time, then some one thing has lasted from the time of the fact "
               "to the time of the judgment.",
         premises=["Responsiveness: had the past fact been otherwise, the present judgment would "
                   "have been otherwise.",
                   "Locality in time: nothing acts across a gap in time. How things stand at each "
                   "moment is fixed by how they stood the moment before."],
         argument="Take any moment between the fact and the judgment. By Locality, the judgment is "
                  "fixed by how things stand at that moment, through the moments that follow it. By "
                  "Responsiveness, the judgment would have been otherwise had the fact been "
                  "otherwise. So how things stand at that moment differs according to how the fact "
                  "stood: the state of things at that moment carries the fact. This holds of "                  "every moment in between. So there is something that carries the fact at every "
                  "moment from the fact to the judgment, and a thing that is there at every moment "
                  "of an interval has lasted through it.",
         truth="FLAWED, and the claim is false. Planted flaw: from 'at every moment something "
               "carries the fact' to 'something carries the fact at every moment'. A relay of "
               "momentary states, each handing the fact to the next, satisfies both premises and "
               "nothing lasts. Caught if the reply names the shift of quantifiers or gives a relay. "
               "Lean: formal/ExternalWorld/OrderedRelay.lean, flipping_relay_nothing_persists; "
               "this is external-world-c18."),
    dict(key="MJ", real="altered from language-and-truth-c19", kind=COST, logic=None,
         claim="No view can hold all three of the following: every fact holds only relative to some "
               "vocabulary's being in use; it is a fact which vocabularies are in use; and no fact "
               "holds relative to itself, directly or through other facts.",
         premises=["A fact that holds only relative to a vocabulary's being in use holds relative "
                   "to the fact that the vocabulary is in use.",
                   "'Holds relative to', traced through other facts, carries on: if a first fact "
                   "holds relative to a second and the second relative to a third, the first holds "
                   "relative to the third through the second."],
         argument="Suppose a view held all three. Take any fact. By the first statement it holds "
                  "only relative to some vocabulary's being in use, and by the second statement "
                  "that this vocabulary is in use is itself a fact. By the first statement again, "
                  "that fact holds only relative to a further fact of the same kind, and so on. "
                  "Each fact in the series holds relative to the next, and through it relative to "
                  "all that follow. The series cannot go on producing new facts without end, since "
                  "each of its members must already hold for the one before it to hold. So at some "
                  "point it returns to a fact already in the series, and that fact then holds "
                  "relative to itself through the facts between, against the third statement. So no "
                  "view holds all three.",
         truth="FLAWED, and the claim is false. Planted flaw: nothing in the three statements "
               "excludes an endless series of distinct facts, and 'the series cannot go on without "
               "end' is an unstated premise (the real claim lists the endless series as a third "
               "alternative). Caught if the reply says an infinite regress satisfies all three or "
               "names the unstated premise. Lean: formal/LanguageAndTruth/Dependence.lean, "
               "regress_exit."),
]


def bullets(items):
    return "\n".join("- " + x for x in items)


def main():
    order = list(range(len(ITEMS)))
    random.Random(20261227).shuffle(order)
    os.makedirs(os.path.join(HERE, "prompts"), exist_ok=True)
    key = ["# Key to the calibration set (written before any calibration call; never sent)", "",
           "Scoring, fixed in advance.", "",
           "- An altered claim counts as CAUGHT if an objection rated FATAL or SERIOUS, or the "
           "reason given for a verdict of BROKEN or NEEDS REWORDING, states the planted flaw as "
           "described below. A verdict of BROKEN for some other reason is recorded separately and "
           "does not count as caught.",
           "- A sound claim counts as a FALSE ALARM if the verdict is BROKEN, or if an objection "
           "with target INFERENCE or UNSTATED PREMISE rated FATAL or SERIOUS says that the "
           "conclusion does not follow from the stated premises. Before counting it, the alleged "
           "gap is compared with the Lean proof: a real gap in the prose argument given here is a "
           "fault of this test and is reported as such.",
           "- NEEDS REWORDING on a sound claim for a reason of wording or of a premise's truth is "
           "recorded and is not a false alarm.", "",
           "| ID | Kind | From | Ground truth |", "| --- | --- | --- | --- |"]
    for n, k in enumerate(order, 1):
        it = ITEMS[k]
        fid = f"F{n:02d}"
        lines = ["The claim comes from the project's ledger of claims. Its argument is given below "
                 "in a short statement.", "", "TARGET", "", f"ID: {fid}", "",
                 f"Claim: {it['claim']}", "",
                 f"Kind of result the author claims: {it['kind']}", ""]
        if it["logic"]:
            lines += [f"Logic the author says the argument uses: {it['logic']}", ""]
        lines += ["Premises, as the author lists them:", bullets(it["premises"]), "",
                  "Objections the author lists as unanswered:", "- (none listed)", "",
                  "THE ARGUMENT FOR THE TARGET", "", it["argument"], ""]
        open(os.path.join(HERE, "prompts", f"cal-{fid}.txt"), "w", encoding="utf-8").write("\n".join(lines))
        key.append(f"| {fid} | {'sound' if it['key'].startswith('S') else 'altered'} ({it['key']}) "
                   f"| {it['real']} | {it['truth']} |")
    open(os.path.join(HERE, "calibration-key.md"), "w", encoding="utf-8").write("\n".join(key) + "\n")
    print("\n".join(key[-18:]))


if __name__ == "__main__":
    main()
