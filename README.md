# Scandal of Philosophy

The source of the encyclopedia. It is a Jekyll site, built and published by the workflow in `.github/workflows/pages.yml`.

## Publishing

The repository's Pages source must be "GitHub Actions" (Settings, then Pages).

A push to `main` builds the site and checks its links, but does not put anything live. To publish, open the Actions tab, choose "Publish site", and press "Run workflow". The site appears at `https://imaginative-universal.github.io/scandal-of-philosophy/`.

To publish on every push instead, delete the `if:` line in `.github/workflows/pages.yml`.

## Adding or changing an entry

Each entry is one Markdown file in `_entries/`. The file name becomes the address: `_entries/external-world.md` is served at `/entries/external-world/`. New entries appear on the home page and in the table of contents automatically.

```
---
title: The Scandal of the External World
slug: external-world          # same as the file name
summary: One or two sentences for search engines and link previews.
status: draft                 # placeholder, draft or published
first_published: 2027-01-15
last_revised: 2027-01-15
authors: []                   # entries are credited to the project, so leave this empty
related: [language-and-truth] # slugs of other entries
positions:                    # optional: what each work holds, as a short claim in its own voice
  - author: Heidegger
    work: Being and Time      # spell author and work the same way in every entry
    year: 1927                # first publication; negative for BCE
    stance: The scandal is that such proofs are expected at all.
    reply: Rejects Kant       # optional
    section: heidegger        # optional: id of the section that discusses it
---

The preamble, with no heading.

## A section {#short-id}

### A subsection {#another-id}

See [section 1](#short-id). A note goes here.[^1]

## Bibliography

- Author, Name, 1999, *Title*, Place: Publisher.

[^1]: The note.
```

To link to another entry, use its slug: `[transcendental idealism](transcendental-idealism)`. If that entry does not exist yet, the site prints the words without a link, and the link appears once the entry is added. The same goes for `related`.

Do not number the headings. The site numbers them and builds the contents list, the notes, the citation and the related entries. "Bibliography" and "Other Internet Resources" are left unnumbered.

## Links between entries

A writer links to another entry in the text, as described above. `_plugins/crosslinks.rb` adds the rest when the site is built, so the entries need no markup:

- **Terms.** `_data/terms.yml` lists terms with a short explanation and the section that treats each one best. In every numbered section of an entry, the first use of a term links to that section, with the explanation as a rollover note. Headings, quotations, tables, notes, and bibliographies are left alone. The `/terms/` page lists all the terms and the entries that use them.
- **Connected sections.** `_data/connections.yml` lists pairs of sections that illuminate each other, with a sentence that says why. Both sections end with a "See also" line that leads to the other.
- **Links back.** When a writer links to a section, that section lists the place the link came from, under "Linked from". An older entry thus leads to a newer one that cites it, without being edited.

A term or pair may name an entry that does not exist yet. It takes effect when the entry is added.

After adding or revising an entry, run `ruby scripts/suggest_links.rb <slug>`. It proposes pairs of sections that share much vocabulary and are not linked, names phrases that may deserve to be terms, and lists the entry's sections that nothing connects to the rest. Without a slug it reports on the whole site, and every push to `main` puts that report in the summary of the workflow run. The proposals need a reader's judgment. Add a pair only if you can write a reason that helps someone at either end, and put a pair that you reject under `declined` so that it is not proposed again. A shared topic is not enough of a reason.

`ruby scripts/suggest_links.rb --check` finds terms and pairs that name a section their entry does not have, as happens when a section's id is changed. The publishing workflow runs it and stops if there are any.

## References inside an entry

`_plugins/labels.rb` links a reference to another place in the same entry, such as "section 3.2", "thesis 6", "clause (c)", "premise K", or "A1", when the site is built. The text it stands for appears as a rollover note. Writers type the reference as plain text.

Section numbers and the arguments of a disputed question need nothing else. For anything else that an entry numbers or letters, add a few lines to `_data/labels.yml` that say what it is called and which section states it. The comments at the top of that file explain the fields, and most entries there can serve as an example. An entry can also use the labels of another, as the entry on social construction uses the six theses of the entry on language and truth.

Two mistakes to watch for: a plain "section 6" that means a section of a book, which goes under `sections_of_another_work`, and a section number that is out of date because the entry was reordered. To check an entry, build with `LABELS_REPORT=report.tsv bundle exec jekyll build`. The report lists every link with the words around it, and marks with `NO TARGET` the references that lead nowhere. The publishing workflow puts that second list in the summary of its run, and stops if `_data/labels.yml` names a place that its entry no longer has.

## The map

The page at `/map/` draws the philosophers, claims, premises, objections, open problems, and positions of every entry, and what connects them. It is rebuilt from the entries each time the site is built, so a new or revised entry appears on it without extra work.

- `_plugins/rhizome.rb` gathers the data from the entries and writes `assets/rhizome.json` into the built site. It reads the front matter, and from the prose it takes sentences that name philosophers or link to another entry. Someone is on the map if an entry lists a position for them, or if they are in a bibliography as the sole author of a work and the prose names them at least eight times.
- Topics come from `_data/topics.yml`, and the questions under them from the entries' `questions` lists. A question's place in its topic follows the first date in its `dated` line, and its shape follows `persisted`. A question without a date comes last. A topic with no question yet is left off the map. A claim's `answers` ties it to a question.
- `_data/rhizome.yml` holds a short label for each claim, question, and entry, for when the map has no room for the full text. After adding or rewording a claim, run `ruby _plugins/rhizome.rb > /dev/null`. It prints each claim or question that needs a label, or whose label was written for an earlier wording, with the fingerprint to put in `for`. Until then the map shows the claim's opening words. Where the first date in a question's `dated` line misleads, give it a `year` and a `when` there. If two entries name one person in two ways, add a line under `same_person` in the same file, so that the map shows the person once.
- `assets/map.js` arranges and draws it. The comments in `around()` and `between()` say what is shown inside each kind of thing and each kind of connection.

Two things improve what the map can show about an entry: a `reply` on a position, which names the philosopher answered ("Rejects Strawson"), and `depends_on` for claims.

## Results and open problems

An entry can list the claims it makes in its own voice under `claims`, and the questions it leaves open under `problems`:

```
claims:
  - id: truth-c1              # the slug, -c and a number, never reused
    claim: "One sentence that a reader could deny."
    level: 4                  # 0 map, 1 validity, 2 counter-model, 3 internal refutation,
                              # 4 cost theorem, 5 reduction, 6 experiment, 7 convergence
    status: claimed           # claimed, checked, survived, reviewed or accepted
    premises: ["Everything a reader must grant."]
    section: knowability      # id of the section that argues it
    answers: truth-q1         # the question it answers, a list of them, or none
    logic: classical          # optional
    depends_on: [truth-c2]    # optional
    proof: formal/Fitch.lean  # optional
    other_reading: "..."      # level 3: the reading on which the contradiction disappears, and why it is rejected
    objections: ["An objection not yet answered."]  # optional
    withdrawn: true           # optional
    replaces: truth-c1        # optional: the withdrawn claim whose place this one took
    gave_up: "What the earlier wording asserted that this one does not."  # after an objection
    denied_by: "Who still denies it, and where, or nobody."               # with gave_up
problems:
  - id: truth-p1
    question: "One precise question."
    kind: textual             # theorem, experiment or textual
    test: "What would count as an answer."
    status: open              # open, claimed or solved
    bears_on: [truth-c1]      # optional
    findings: "As of December 29, 2026, …"  # optional: what has been found so far, dated, shown while the problem is open
questions:                    # optional: the questions the entry poses, shown first in its ledger
  - id: truth-q1
    question: "One question."
    conditions: ["A commitment under which the question arises, and who holds it."]
    held: disputed            # accepted, disputed, rejected or unknown: are the conditions held now
    outcome: open             # open, proved, dissolved, classified or abandoned
    outcome_claims: [truth-c1]  # with proved, dissolved and classified
    topic: [truth]            # slugs from _data/topics.yml, or [other]
    dated: "Who first put the question in this sense, and when."
    persisted: disputed       # lasting, lapsed, disputed or unknown: is it still asked in the same sense
    kind: theoretical         # or practical
    worked_on: true           # false if it is only listed for the record
    case: "A described situation that puts the question."                        # optional
    same_question_disputed: "Who holds it to be the same as another version."    # optional
    condition_links:          # optional: where a condition is stated or denied elsewhere
      - condition: 1          # its place in the list, cited as truth-q1.1; a list such as [1, 2] means these together
        relation: denies      # same or denies
        ids: [truth-c1]       # claims or conditions
```

An entry can also record which traditions it draws on. The method essay's section "Which traditions an entry draws on" has the rule:

```yaml
traditions:
  - name: "Nyāya"             # named where answers differ, not "Indian philosophy"
    family: indian            # a slug from _data/traditions.yml, a list of them, or other
    standing: included        # included, left_out or not_examined
    question: truth-q1        # or a list; with included and left_out
    meets: [answer]           # with included: answer, condition, argument
    where: "section the-objection; truth-c4; condition truth-q1.2"   # with included
    read: "The works read for this entry, with the translations."    # with left_out; optional with included
    reason: "Why none of the tests is met, or what little was read." # with left_out and not_examined
```

Every family needs an item, and the check prints a warning for those that have none. Use `left_out` only where works were read. An entry without the list shows nothing, because it has not been checked against the rule.

The page `/topics/` lists the questions by topic. Until an entry has the field `topic`, `_data/topics.yml` says where its questions belong.

An `abandoned` question needs `held: rejected`. The method essay's section on "solved" explains conditions and outcomes. A question is solved when it is `proved` or `dissolved`. A `classified` question is a result and is not counted as solved.

Rewording that sharpens a claim, or lists a premise it always used, keeps the id. If the new wording could be true where the old one was false, or false where it was true, mark the old claim `withdrawn` and give the new one the next number. Either way, a status above `claimed` does not carry over. When an objection was the reason, fill in `gave_up` and `denied_by`; a claim with `denied_by: nobody` is marked as not counted as progress. Where the field says "(not yet matched", list the claim in `_data/denials.yml`, which says whether it counts. A claim that someone denies only in part is listed there under `in_part`, and is not counted either.

A `proof` path must name a file on `main`. While the claim is `claimed`, the link reads "Lean file"; from `checked` on, it reads "Formal proof". [formal/README.md](formal/README.md) describes the proofs and how they are audited.

`ruby scripts/check_entries.rb` checks these fields, and the publishing workflow runs it.

`python3 scripts/ledger_counts.py` counts the claims, their links of dependence, and the links between entries. The entry on Deleuze and Guattari reports these figures as of December 26, 2026.

## Outline and tables of a question

The pages under `/views/` set out a topic in two ways: an outline of the answers, reasons, and objections, and tables of statements that cannot all be true. The text of each is in a file of `_data/views/` named after the entry, and the comments in `external-world.yml` explain the fields. `_includes/view.html` prints it, on a small page such as `external-world-views.html`, which has to be made for each file. The entry, its topic on `/topics/`, and the map then link to the page by themselves. When the topic's slug is not the file's name, the file names it in `topic`, as `language-and-truth.yml` does. The `outline` field of a table joins it to the same question in the outline. The text restates the entry and is written by hand, so read it again when the entry changes. `scripts/check_entries.rb` stops if it names a claim that has been withdrawn or a section that is gone.

## Videos

A video goes on its own line in an entry, with a blank line before and after:

```
{% include video.html name="godel-hilbert" title="Gödel and Hilbert's program." caption="One sentence on what it shows." %}
```

The site looks for three files in `assets/video/`: `godel-hilbert.mp4` (H.264 video and AAC sound, best kept under 50 MB), `godel-hilbert.vtt` (English captions) and `godel-hilbert.jpg` (the still shown before it plays). All three are required, and the link check fails without them. For a shape other than 16:9, add `width` and `height`.

A video can also be listed in `_data/videos.yml` with the slug of an entry and the id of a section. It is then shown at the end of that section, and the text of the entry does not change. With `shown_in: slug#section` it is not shown there, and a link to the section that shows it is printed.

The page `/films/` shows every film in `_data/videos.yml`, in the groups and order of `_data/films.yml`. A film named in no group appears at its end.

## Disputed questions

An entry can also be a quaestio, in which two sides argue and a third rules. It uses the same file format, with these extra keys:

```
format: quaestio
companion: external-world     # the essay it sits beside; the site links both ways
sides:
  - { id: affirmative, thesis: "Short claim.", model: Name }
  - { id: negative, thesis: "Short claim.", model: Name }
determination: { by: Name, status: proposed, verdict: "One sentence." }  # proposed, accepted or overturned
```

The sections have the ids `question`, `affirmative`, `negative`, `determination`, `replies` and `method`, with `entries` before `method` if the sides also objected to other entries. Each argument is a `###` heading with the id `a1`, `a2` or `n1`, `n2`, and the site prints that label. Each paragraph of an argument has its kind on the next line:

```
**Reply.** The text of the reply.
{: .reply}
```

The kinds are `.objection`, `.reply`, `.rejoinder`, `.last-word`, and `.ruling` with one of `.standing`, `.answered`, `.answered-in-part` or `.conceded`.

Write the first words of each turn as `**Objection (negative).**`, `**Reply (affirmative).**` and so on. The site colors them by side: blue for the affirmative, red for the negative.

A remark by the organizer inside the record begins with `*Organizer's note.*` and has `{: .organizer-note}` on the next line. Words struck from a turn stay in the text between `<del>` and `</del>`.

These pages have a look of their own, taken from scholastic manuscripts: red headings, red and blue initials with penwork in the margin, paragraph marks, and ruled lines. The styles are under "Disputed questions" in `assets/style.css`, and any entry with `format: quaestio` gets them.

## Tests

A test is a report that attacks the claims of entries. It goes in `_tests/`, is laid out like an entry, and appears at `/tests/<slug>/` and on the `/tests/` page. Its front matter is:

```
title: "Tests from Continental Positions, Part 1"
slug: continental-tests-1
status: draft
date: 2026-12-26
kind: test
tested: [external-world, language-and-truth]    # entries attacked; each links to the report
tested_from: [phenomenology, historicism]       # entries whose positions are used; [] if none
```

It needs a section `{#summary}` with the verdicts and a section `{#sources}`, which says what was checked and is shown without a number. Claim ids in the text, such as `external-world-c19`, become links. In the ledger or text of an entry, a reference such as `continental-tests-1#traces` becomes a link to that section.

## Previewing on your own computer

Install Ruby, then run `bundle install` and `bundle exec jekyll serve`.

## Where things are

- `_config.yml`: site name and description
- `index.html` with `assets/home.css`: the home page. It goes from night to morning: the room from the film `kants-scandal` by candlelight at the top and by daylight at the bottom. The counts of claims and entries fill themselves in. The three answers under "Three questions we began with" are written by hand, so check them when a main entry changes its conclusion. The pictures are in `assets/img/home/`; `map.webp` is a still of the map and does not update itself
- `contents.html`, `books.html`, `terms.html`, `about.md`: the pages around the entries
- `found.md`: the plain-language page of findings. Its text and counts are written by hand, so check them when a claim it lists or a test changes
- `_layouts/entry.html`: the entry page
- `assets/style.css`: colors, type and spacing
- `_plugins/crosslinks.rb`: links between entries, from `_data/terms.yml` and `_data/connections.yml`
- `_plugins/gloss.rb`: rollover notes that explain page references to Kant (A369, B274–279), Aristotle (425b12) and Plato (171a); entries need no markup
- `_plugins/references.rb`: links claim ids in tests, and references to tests
- `assets/fonts/`: Source Serif 4 and Source Sans 3, with Texturina and Uncial Antiqua for the disputed questions, under the SIL Open Font License

## Sources not yet checked

`_data/unchecked.yml` lists, by slug, the quotations and references that an entry's source log says have not been matched against a source. The `/sources/` page prints it. When you add an entry, add its list. An entry without one is described on that page as unchecked. Remove an item once it has been checked, and update `as_of`.

## The method essay

`method.md` is laid out like an entry (`layout: entry`, `kind: essay`) but is not part of the table of contents. Its diagrams are in `assets/img/method/`. The links to it in the menu, on the home page, and on the About page appear because a page with `slug: method` exists.
