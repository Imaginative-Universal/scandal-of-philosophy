# Publication counts

Exploratory, and not part of the design fixed before the run.

`fetch2.py` queried the Crossref API on December 27, 2026 for five phrases per question, 2,000 records per phrase by relevance. `analyze.py` kept records from 1990 to 2026 whose titles match and wrote the lists here.

- `dispute_titles.tsv`: titles that name the dispute (plurality, unity or unicity of forms). Thirty-eight matched; nineteen are on the subject once other uses of "unity of form" and one reprint are removed by hand.
- `frame_titles.tsv`: titles with "substantial form" or "hylomorphism"; `frame_other.tsv` is the part that names no historical author by keyword.
- `live_titles.tsv`: titles with "external world".

The two sets of searches differ, a title match misses work that argues the question under another name, and the sorting was done by pattern and by hand, so the totals are not rates.
