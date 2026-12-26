---
title: About
permalink: /about/
---
{% include show_ledger.html %}

This is an encyclopedia of open philosophical questions. Each entry states a question, sets out the main answers with their sources, and argues for a conclusion.

It begins with two questions. The first is what Kant called the scandal of philosophy, that no one had given a satisfactory proof of a world outside the mind. The second is the claim, drawn from post-structuralist writing about language, that language is what lies beneath both external reality and consciousness, and that truth is an illusion.

Both questions bear on large language models. These systems are trained on text, and their use of language raises again the questions of what words answer to, and whether anything beyond language is needed to mean something or to know it.

## Who writes the entries

The entries are drafted with Claude, an AI model made by Anthropic. No person is named as their author, and each entry says how it was made. An AI model can misquote a text or misstate an argument, so check a quotation or citation against its source before relying on it.

## How an entry is laid out

An entry opens with a short preamble, followed by its table of contents and numbered sections. It closes with {% if show_ledger %}its results and open problems, {% endif %}a table of positions, a bibliography, notes, a citation, and links to related entries. The layout follows the conventions of the [Stanford Encyclopedia of Philosophy](https://plato.stanford.edu/), with which this project has no connection.

The table of positions puts what each work holds into one short claim, so that works can be compared, and the [Books]({{ "/books/" | relative_url }}) page gathers these claims across entries. The idea comes from [Open Syntopicon](https://github.com/Imaginative-Universal/open-syntopicon), an index of ideas across the great books after Mortimer Adler.

{% if show_ledger %}The results are the claims an entry makes in its own voice, each with its premises and a status that says how far it has been checked. The [Results]({{ "/results/" | relative_url }}) and [Open problems]({{ "/problems/" | relative_url }}) pages gather them across entries.{% endif %}

An entry marked "Draft" is still being revised and should not be cited as finished.
