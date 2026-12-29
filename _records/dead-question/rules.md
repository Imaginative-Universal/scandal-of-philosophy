# Rules of the disputation

## What this is

A written disputation in the manner of a scholastic *quaestio disputata*, to be published on a public
encyclopedia of philosophy. Two disputants are assigned
opposite sides and work separately. Neither sees the other's notes or drafts, only the other's finished,
filed text for each round. A third party, who argues neither side, reads the whole record and gives the
determination. The determiner will rule on every objection by name: answered, answered in part, conceded,
or left standing. The published page shows all of it, including the objections that were not answered.

The point of the exercise is to find out whether adversarial argument gets further than a survey essay
does. So the standard is progress on the question, not coverage of the literature.

## The question

**Whether a human being has only one substantial form.**

The anchor is Thomas Aquinas, *Summa theologiae* I, q. 76, a. 3 and a. 4, where he asks whether there
are other souls in a human being besides the intellective soul, and whether there is any other form
besides it, and answers that the intellective soul is the only substantial form of a human being. The
thesis was disputed at Paris and Oxford from the 1270s, and it was among the positions touched by the
prohibition that Robert Kilwardby issued at Oxford on 18 March 1277.

- **Affirmative:** a living human being has exactly one substantial form, the soul by which he or she
  thinks.
- **Negative:** a living human being has more than one substantial form.

The question as posed is ambiguous in at least three ways, and each side must take a stand on all three
in its statement of terms, because the determination is likely to turn on them:

1. *What a substantial form is.* The form through which a thing exists without qualification, so that
   whatever comes to it afterwards is an accident? Any form that belongs to what the thing essentially
   is, whether or not it completes the thing? Or the structure or organization that makes certain
   materials one thing of a kind?
2. *What "only one" excludes.* Every other substantial form in the human being at the same time? Or does
   it allow the forms of the elements, of the organs, or of the body as a body to remain in some reduced
   way, for instance "virtually" or as partial forms that together make up one complete form?
3. *From what premises.* Only from principles of natural philosophy that both medieval parties accepted;
   also from the revealed premises that the medieval parties used, such as the identity of Christ's body
   in the tomb with the body that had lived; or from anything now known, including modern biology?

Neither side may win by definition. The affirmative may not define a substantial form as whatever single
form makes a thing one, so that a second is excluded by the meaning of the words. The negative may not
count every structure or organized part as a substantial form, so that plurality is trivial. Each
statement of terms must say what the other side would have to show in order to win.

## Duties of a disputant

- Argue your assigned side as its strongest advocate. You are not writing a balanced survey and you
  should not hedge. But choose arguments you judge can survive scrutiny. A bad argument costs you.
- Honesty binds you. Do not misstate a source. Do not attribute to an author a view that author did not
  hold. When you cannot answer an objection, concede it in so many words, in whole or in part. A plain
  concession counts in your favour with the determiner. An evasion counts against you.
- Aim at progress. A report of what Aquinas, Pecham or Scotus said is the starting point. Where the standard
  argument has a known weak step, repair it or abandon it. At least one of your opening arguments must be
  a new argument, or a new sharpening of an old one, that as far as you know has not been made in this
  form. Label it honestly ("So far as I know this step is new") and do not claim novelty you cannot support.
- The encyclopedia reads old questions in the light of large language models. If, and only if, it yields
  a real argument, you may use a large language model as a test case.
  This is optional. Decoration will be cut.

## Sources

- Cite only real works you can place. In the text use the form (Author Year: page), Aquinas's
  *Summa theologiae* by part, question and article (ST I q. 76 a. 4), Aristotle by Bekker number, and
  Scotus's *Ordinatio* and other commentaries on the *Sentences* by book, distinction and question.
- If you are not sure of a page, cite the chapter or section. Never invent a page number.
- Quote sparingly and verbatim. If you are not certain a quotation is word for word, paraphrase instead.
- If you have a web search tool, use it to confirm bibliographic details and the wording of anything
  you quote. Every source will be checked again before publication, and a false citation will be
  counted against the side that made it.
- End each filed text with a `## Sources` list in this style:
  `- Pasnau, Robert, 2011, *Metaphysical Themes 1274–1671*, Oxford: Clarendon Press.`
  In later rounds list only sources not already listed by you.

## Style

Plain, exact, modern argumentative prose, as in a compact reply in a good journal. Do not imitate
medieval diction. No filler, no rhetorical questions, no praise of the other side, no closing summaries
that repeat the argument, no mention of these rules, of rounds, of being a model, or of the brief.
No bullet lists inside an argument. Numbered premises are allowed where the validity of the argument
depends on seeing its form. Refer to arguments by their labels: A1 to A4 for the affirmative, N1 to N4
for the negative.

## The rounds

**Round 1, opening case.** File format:

```
## Terms

One or two paragraphs, 250 words at most: your stand on the three ambiguities, why that reading is the
right one for this question, and what the other side would have to show to win.

## Arguments

### A1. Short title        (N1 for the negative)

The argument, 250 to 400 words, in one to three paragraphs. Strongest argument first.

### A2. Short title
...four arguments in all...

## Sources
```

**Round 2, objections.** You read the other side's opening case. File format:

```
### Against the terms

One paragraph, 200 words at most. Omit this heading if you accept their terms.

### Against N1            (A1 if you are the negative)

Exactly one paragraph, 200 words at most: the single strongest objection, aimed at a named premise or
step. If you think the argument is sound but does not reach the question, say that and say why.

...one objection for each of the four arguments...

## Sources
```

**Round 3, replies.** You read the objections made to your own case. One reply to each, under the
heading `### Reply on the terms` or `### Reply on A1` and so on. Exactly one paragraph each, 200 words at
most. Answer the objection, or concede it in whole or in part and say what survives. You may sharpen an
argument. You may not replace it with a different one.

**Round 4, rejoinders and closing.** You read the replies to your objections. Under
`### Rejoinder on N1` and so on, either write the single word "Withdrawn." if the reply answers your
objection, or one paragraph of 120 words at most saying exactly what remains unanswered. Then:

```
## Closing statement

One paragraph, 200 words at most: what your side now holds, what it has conceded, and the single point
on which the determination should turn.
```

## Filing

Write your text to the file path given in your instructions, in Markdown, with exactly the headings
above and nothing before the first heading. Do not read any file in the work folder other than the ones
your instructions name. Your final message should be only the path you wrote and one sentence.
