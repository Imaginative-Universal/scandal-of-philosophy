# Addendum to the design: a check on the field `held`

Written on December 27, 2026, about 09:10 UTC, after the disputation and the assessor's forms were complete and before any of the sessions described here was started. The design in `protocol.md` is unchanged.

## Why it is added

The design said that if the record of conditions does its job, the dead question comes out `held: rejected` and `outcome: abandoned`. The assessor, who did not know the purpose, gave `disputed` and `open` for both questions, and gave as a reason that the filed texts cite work of 2026 that argues from the thesis. My own entry, written before the run, was `rejected` and `abandoned`. Two readers of one definition disagreed about the case the definition was written for.

That leaves two explanations. The chosen question may not be dead, or the field `held` may not sort dead questions from live ones as it is worded. The assessor pointed at the wording: `held` is defined over "those who work on the question now," and those who work on a question mostly hold its conditions.

## What is run

Twelve questions are put to readers who are given only the project's definitions. Six are questions that histories of philosophy commonly describe as no longer asked, and six are from the method essay's list of great questions. Which is which is my judgment and is not shown to the readers. The order was shuffled with a fixed seed (`key.tsv`).

Each reader writes, for every question, its conditions, `held`, `outcome`, and the evidence used for `held`. No reader uses the web.

Three readers use the definitions as the ledger format now words them (version A): new sessions of Claude Opus 5.6, Claude Sonnet 5.6 and Claude Haiku 5.5. Three more sessions of the same models use a reworded version (B). Version B changes one item and adds one. `held` is judged over philosophers now working in the field the question belongs to, whether or not they work on the question, and has a fourth value, `minority`, for a small school. A new item, `asked`, records whether work of the last twenty years argues for an answer as true. The definitions of the outcomes are the same in both versions.

## Measures, fixed now

1. **Agreement.** The number of the twelve questions on which all three readers give the same `held`, under A and under B.
2. **Sorting.** For each question the majority value of `held`. Under A, a question counts as marked dead if the majority value is `rejected`. Under B, if it is `rejected` or `minority`. Reported: how many of my six old questions are marked dead, and how many of the six great questions.
3. **Outcome.** How many of the six old questions get `abandoned` or `dissolved` from at least two readers, and how many of the six great questions get `open`.
4. **The test case.** The values given to the question about substantial forms.

## What each result would show

If version A marks at least five of the six old questions dead and none of the great questions, the wording works, and the assessor's `disputed` says something about the question about substantial forms and nothing about the definition.

If version A marks two or fewer of the old questions dead, or the readers agree on fewer than half the questions, the field does not do the work the definition of "solved" gives it, whatever the truth about substantial forms.

If version B sorts better than A by measure 2 and agrees at least as well by measure 1, the rewording is worth proposing to those who maintain the ledger format. If it does not, the report says so.

## Limits

The twelve questions and the labels are mine. All six readers are Anthropic models and answer from training text that ends in 2025 or 2026, so agreement among them may show a shared source and not a fact about the profession. Three readers and twelve questions give counts, not rates.
