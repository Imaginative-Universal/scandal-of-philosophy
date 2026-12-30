---
title: About
permalink: /about/
---
{% include show_ledger.html %}

This is an encyclopedia of open philosophical questions. Each entry states a question, sets out the main answers with their sources, and argues for a conclusion.

It began with two questions. The first is what Kant called the scandal of philosophy, that no one had given a satisfactory proof of a world outside the mind. The second is the claim, drawn from post-structuralist writing about language, that language is what lies beneath both external reality and consciousness, and that truth is an illusion. A third has been added, how consciousness is related to the physical world and whether a machine could have it. The main entries on the three are [The External World]({{ "/entries/external-world/" | relative_url }}), [Language, Reality, and Truth]({{ "/entries/language-and-truth/" | relative_url }}), and [Consciousness]({{ "/entries/consciousness/" | relative_url }}).

All three questions bear on large language models. These systems are trained on text, and their use of language raises again the questions of what words answer to, whether anything beyond language is needed to mean something or to know it, and whether a system that speaks as we do has any experience.

A page in plain language sets out [what the project has found so far]({{ "/found/" | relative_url }}).

## What the project is for

The aim is to make progress on these questions, beyond surveying what has been said about them. An entry therefore takes a side. It breaks its conclusion into separate claims, gives the premises of each, and lists the objections it has not answered. It also states the smaller questions that a proof, an experiment, or a close reading could settle, with what would count as an answer.
{% assign method = site.pages | where: "slug", "method" | first %}{% if method %}
The reasons for working this way, and the checks planned, are set out in the essay [{{ method.title }}]({{ method.url | relative_url }}). It opens with a three-minute film on what progress can look like here.
{% endif %}
The [Films]({{ "/films/" | relative_url }}) page gathers the short films that go with the entries. The project's films on language models and AI also have a YouTube channel, [What Are You Talking To?]({{ site.youtube }})

## Who writes the entries

The entries are drafted with Claude, an AI model made by Anthropic. No person is named as their author, and each entry says how it was made. An AI model can misquote a text or misstate an argument, so check a quotation or citation against its source before relying on it.

Some of the evidence about language models comes from research by Anthropic, which also made the model that drafts the entries. The entries that rely on that research cite it by name.

## What has been checked

Each claim carries one of five statuses, and it moves up one step at a time.

{% include statuses.html %}

{% assign total = 0 %}{% assign claimed = 0 %}{% for e in site.entries %}{% for c in e.claims %}{% assign total = total | plus: 1 %}{% if c.status == "claimed" %}{% assign claimed = claimed | plus: 1 %}{% endif %}{% endfor %}{% endfor %}{% if total == claimed %}So far every claim on the site has the first status, "claimed."{% else %}Of the {{ total }} claims on the site, {{ claimed }} still have the first status, "claimed."{% endif %}

Some claims have been restated in the formal language of Lean, a program that checks proofs, and a few link to the file. The files, and a record of the audits that compared them with the entries, are in the [formal folder of the site's repository](https://github.com/{{ site.repository }}/tree/main/formal). A link that reads "Lean file" does not mean that the claim has been checked. The link reads "Formal proof" once an audit by another company's model has found that the file says what the claim says and the claim has the status "checked." Lean confirms that a conclusion follows from the premises as they are written in the file, and it cannot tell whether those premises are true or whether the file says what the entry says.

Many quotations and references have been matched against their sources, and some have not. The page [Sources not yet checked]({{ "/sources/" | relative_url }}) lists the ones that have not, entry by entry.

Some claims have been attacked from positions that the entries did not start from. The reports, with a verdict on each claim, are on the [Tests]({{ "/tests/" | relative_url }}) page.

## How an entry is laid out

An entry opens with a short preamble, followed by its table of contents and numbered sections. It closes with {% if show_ledger %}its results and open problems, {% endif %}a table of positions, a bibliography, notes, a citation, and links to related entries. The layout follows the conventions of the [Stanford Encyclopedia of Philosophy](https://plato.stanford.edu/), with which this project has no connection.

The table of positions puts what each work holds into one short claim, so that works can be compared, and the [Books]({{ "/books/" | relative_url }}) page gathers these claims across entries. The idea comes from [Open Syntopicon](https://github.com/Imaginative-Universal/open-syntopicon), an index of ideas across the great books after Mortimer Adler.

{% if show_ledger %}The results are the claims an entry makes in its own voice, each with its premises and a status that says how far it has been checked. The [Results]({{ "/results/" | relative_url }}) and [Open problems]({{ "/problems/" | relative_url }}) pages gather them across entries.{% endif %}

An entry marked "Draft" is still being revised and should not be cited as finished.

## What AI brings, and where it falls short {#ai}

The models used here contribute reading, objections, and formal work in quantities that no person could supply. That a model has argued for a conclusion is no evidence for the conclusion. A reader has only the argument and its sources to go on, and has to work through them, as with any other philosophical text.

### What the models add

A model can bring together literatures whose readers seldom meet. The [reports that test the entries from continental positions]({{ "/tests/" | relative_url }}), for instance, put claims argued mostly from analytic sources to Husserl, Heidegger, Merleau-Ponty, Deleuze, and Gadamer, and several claims were narrowed or withdrawn as a result.

A model will also argue whichever side it is given, for as many rounds as it is asked to. The project can therefore have a claim attacked on the day it is written, exchange the sides, and publish the whole record. And models have made it cheap to translate an argument into a formal language in which a computer can check it.

Language models are also part of the subject. Whether words need anything beyond other words in order to mean something, and whether a system that speaks must have experience, used to be argued mainly from imagined cases. There is now a real case to argue about.

### Limits and biases of the models

**They repeat what they have read.** Models learn from the existing literature and may return its majority view as though they had reasoned their way to it. The sources of the first entries were mostly analytic, and most sources were read in English. One [study](https://www.hks.harvard.edu/centers/cid/publications/which-humans) found that language models' answers to psychological tests most resemble those of people in Western, educated, industrialized, rich, and democratic societies.

**They tend to agree with the person asking.** A [2023 study](https://arxiv.org/abs/2310.13548) found this in all five of the AI assistants it examined. One person edits this site and puts the questions to the models, and the project has not measured how far its conclusions follow what that person hopes to hear.

**They share blind spots with their own kind.** Claude, made by Anthropic, drafts the entries. When claims that had already passed an audit were [attacked]({{ "/tests/attack-1/" | relative_url }}) by a model from Google, it faulted six of eight. Four of those objections had found wording that said something other than the proof behind it. Three fresh sessions of a Claude model had faulted none of the eight. There is also [evidence](https://arxiv.org/abs/2404.13076) that some models rate their own writing above that of others, and a [test run for this project]({{ "/found/" | relative_url }}#tests) found that Claude models, judging debates on open questions, favored the side a Claude model had written more than Gemini models did.

**They misreport sources, including their own use of them.** In the [disputed question on machine consciousness]({{ "/entries/quaestio-language-model-consciousness/" | relative_url }}), one model stated that it had confirmed its citations by searching the web. The record shows that it ran no search. The project matches quotations against the works themselves where it can open them, and it lists [those not yet checked]({{ "/sources/" | relative_url }}).

**They cannot testify about experience.** When a model describes seeing red or being anxious, it draws on what people have written. The entries take such descriptions only from human authors and from the subjects of experiments.

### What Lean does here

Lean is a computer language for writing proofs, together with a program that checks every step. If Lean accepts a proof, the conclusion follows from the premises as they are written in the file. The project uses it to find premises that an argument needs and does not state, and to build models showing that a given premise cannot simply be deleted.

An example is Fitch's argument, in the entry on [truth]({{ "/entries/truth/" | relative_url }}). It concerns the view that every truth could come to be accepted. With two assumptions about acceptance, that whatever is accepted is true and that accepting "p and q" means accepting each, it follows that every truth is already accepted. Someone who holds the view and rejects that consequence has to restrict the view or give up something else that the argument uses.

Lean cannot tell whether a premise is true. It also cannot tell whether a formula says what the English sentence says, and that has been the more frequent source of trouble. Lean accepted the project's first version of Fitch's argument, and an audit then found that the formal version reached its conclusion by a route that was not Fitch's. Every audit since has found something to correct.

Lean's part in the results is small so far. As of December 30, 2026, eleven of the site's 464 claims rest on a proof whose wording has been audited by another company's model. For ten of the eleven the project can name nobody who denies the claim, and for the other it has not yet confirmed the source, so by its own rule it counts none of them as progress. The arguments that have been made fully formal are, so far, not the ones that philosophers dispute.

### Objections to the project as a whole

**Philosophical questions are not the kind that get solved.** Philosophers have not converged on their main questions, and better proofs may not help, because an opponent can usually reject a premise. The project largely grants this. It calls a question solved only if an answer follows from the question's stated conditions and from premises that every party accepts, or if one of those conditions is shown to be false or the dispute to be about a word. No question here has been solved in that sense, and the [method essay]({{ "/method/" | relative_url }}#odds) predicts that most will not be.

**The questions belong to their time.** Heidegger and Gadamer would say that treating a question as a fixed problem already mistakes what it is. The entry on [historicism]({{ "/entries/historicism/" | relative_url }}) concedes part of this, and the entries have begun to state the conditions under which a question arises. The objection keeps some force. When the method was [tried on a medieval question that nobody now defends]({{ "/tests/dead-question-1/" | relative_url }}), it produced an orderly list of positions there too, so an orderly list does not show that a question is alive or that the method has understood it.

**Claims that survive criticism may only have become safer.** After the first attack by an outside model, the entries replaced eighteen of their twenty central claims, and an easy way to survive an objection is to say less. A reworded claim now has to record what it gave up and who still denies it, and one that nobody denies is not counted as progress.

**It is too much text for anyone to check.** The first 27 entries, about half a million words, were written within three days. No philosopher outside the project has yet reviewed any of them. The project has no good answer to this objection until some have. The ledger of claims at the end of each entry is meant to let a reviewer test one claim without reading everything.

**Philosophy is something one does, and it cannot be delegated.** On this view a finished answer from a machine would miss the point even if it were correct, because the understanding comes from the work of thinking it through. The project accepts that nobody understands a question better because a model has written about it.

### What this has to do with philosophy

The last objection is close to something Kant says near the end of the *Critique of Pure Reason*. Philosophy, he writes, is not a finished body of knowledge that could be learned. "We can only learn to philosophise, that is, to exercise the talent of reason, in accordance with its universal principles, on certain actually existing attempts at philosophy, always, however, reserving the right of reason to investigate, to confirm, or to reject these principles in their very sources" (A838/B866, translated by Norman Kemp Smith).

The entries are offered as attempts in that sense. Philosophers have usually needed someone to raise the objection they had not thought of, and a model can do that at any hour and on nearly any subject. What it says in a debate is not evidence of what anyone believes: in one test, a model assigned a thesis that nobody now defends declared that it held every assumption the thesis depends on. Deciding which questions are worth asking, which premises to believe, and whether an answer is any good remains the work of the people who read and edit the site.
