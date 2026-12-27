---
title: About
permalink: /about/
---
{% include show_ledger.html %}

This is an encyclopedia of open philosophical questions. Each entry states a question, sets out the main answers with their sources, and argues for a conclusion.

It began with two questions. The first is what Kant called the scandal of philosophy, that no one had given a satisfactory proof of a world outside the mind. The second is the claim, drawn from post-structuralist writing about language, that language is what lies beneath both external reality and consciousness, and that truth is an illusion. A third has been added, how consciousness is related to the physical world and whether a machine could have it. The main entries on the three are [The External World]({{ "/entries/external-world/" | relative_url }}), [Language, Reality, and Truth]({{ "/entries/language-and-truth/" | relative_url }}), and [Consciousness]({{ "/entries/consciousness/" | relative_url }}).

All three questions bear on large language models. These systems are trained on text, and their use of language raises again the questions of what words answer to, whether anything beyond language is needed to mean something or to know it, and whether a system that speaks as we do has any experience.

## What the project is for

The aim is to make progress on these questions, beyond surveying what has been said about them. An entry therefore takes a side. It breaks its conclusion into separate claims, gives the premises of each, and lists the objections it has not answered. It also states the smaller questions that a proof, an experiment, or a close reading could settle, with what would count as an answer.
{% assign method = site.pages | where: "slug", "method" | first %}{% if method %}
The reasons for working this way, and the checks planned, are set out in the essay [{{ method.title }}]({{ method.url | relative_url }}). It opens with a three-minute film on what progress can look like here.
{% endif %}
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
