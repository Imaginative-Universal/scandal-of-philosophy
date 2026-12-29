# The yearly series: what its text is and how the models were made

Written at 14:54 UTC on 2026-12-27, before any model of the yearly series was scored. The protocol promised that the paper's account of the text would be read and recorded before Group B is run.

Source: He, Lv, Manela and Wu, "Chronologically Consistent Large Language Models", arXiv 2502.21206, version 3, read through a stored copy of the arXiv page (retrieved 2026-09-30). The short quotations below were returned by the reading tool as exact; the page could not be fetched directly from here, so they are not checked a second time.

## What the paper says

- **The text before 2000.** The 1999 model is trained on "a corpus of 7 billion tokens comprising chronologically organized English text" (section 2.4.1), drawn from historical web content, archived news articles and scientific publications, all published before 2000.
- **The text from 2000 to 2024.** A further 65 billion tokens (section 2.4.1). The paper does not give the amount for each year.
- **A change in the kind of text.** "Starting in the year 2013, we introduce high-quality common crawl data" (section 3.1). Of the six models used here, 1999, 2004 and 2009 were made before that change and 2014, 2019 and 2024 after it.
- **How each year's model was made.** Each is a continuation of the year before: "we start from the model trained in the previous year" and training goes on with the text of the new year (section 3.2). The six models are therefore six points on one training run, and they are not six independent models.
- **Dates of documents.** The authors say that recorded publication dates may be wrong in places (section 3.3).
- **The authors' own check.** They test knowledge after each model's date by asking for the name of the president inaugurated in a given year (section 3.3, table 3).
- **Size.** 1,552 million parameters and a context of 1,792 tokens (section 3.2, table 1). Every item here is far shorter than that.

## What this means for reading Group B

The registered rule is unchanged: a rank correlation between the distance of two models and the number of years between them, with one-sided p at or below 0.0125 over the 720 reassignments of the years.

Two limits on what a result under that rule can show are stated here, before the data.

1. Since each model continues the one before, two models far apart in years are also far apart in the amount of training that separates them. A distance that grows with the gap in years would follow from continued training as such, whatever the dates of the text. A date effect found in Group B is therefore reported as agreeing with an effect of the date of the text and with an effect of continued training, and Group B cannot tell the two apart. Group A does not have this limit, since its two models were trained separately on different text.
2. The text changes in kind at 2013. If the distances fall into two blocks, 1999 to 2009 against 2014 to 2024, the change in sources explains it as well as the dates do. The report gives the mean distance within each block and between the blocks beside the correlation, as a description and with no rule attached.

A result of no correlation is not touched by either limit.
