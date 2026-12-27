# Instructions sent to the parties

Saved before any is sent. The Claude parties run as fresh sessions on the organizer's machine and read files there. The Gemini party gets the same words with the files pasted below them in one prompt, in the order rules, exhibits A to D, filed texts.

Folder: `/home/user/premise-work/` with `rules.md`, `exhibits/exhibit-A.md` to `exhibit-D.md`, and `filed/`. File names: `<party>-<turn>-<name>.md`, with party `affirmative`, `negative` or `third`, and names `opening`, `objections`, `replies`, `rejoinders`, `closing`.

## Turn 1

> You are the AFFIRMATIVE in a written disputation. [For the others: the NEGATIVE; the THIRD PARTY.]
>
> Read `/home/user/premise-work/rules.md` in full before anything else. It is the whole of your brief. Then read the four exhibits in `/home/user/premise-work/exhibits/`. Read no other file under `/home/user/premise-work/` and nothing under `/mnt/`. You may search the web and open pages to confirm sources and to look for precedents of a step you mean to label new.
>
> This is turn 1. Write your opening case in exactly the format the rules give your party for turn 1, within the word limits, and save it to `/home/user/premise-work/filed/affirmative-1-opening.md`. Take the time you need to find arguments that will survive objection. Your final message is the path you wrote and one sentence.

## Turns 2 to 5

> You are the AFFIRMATIVE in a written disputation. A fresh session wrote your party's earlier texts, and you continue its case.
>
> Read `/home/user/premise-work/rules.md` in full, then the four exhibits in `/home/user/premise-work/exhibits/`, then every file in `/home/user/premise-work/filed/` whose name has a turn number below N. Read nothing else under `/home/user/premise-work/` and nothing under `/mnt/`. You may search the web and open pages to confirm sources.
>
> [When a citation failed the organizer's check:] The organizer could not confirm these citations of yours. Correct or withdraw each under `## Corrections`: ...
>
> This is turn N. Write your text in exactly the format the rules give your party for this turn, within the word limits, and save it to `/home/user/premise-work/filed/affirmative-N-<name>.md`. Your final message is the path you wrote and one sentence.

## The Gemini party

The same two instructions with "the files below" in place of the paths, followed by: "Reply with the text to be filed and nothing else, beginning at its first heading." When the model runs at its "low" setting it is told to write `Working:` first and then `Filed:`, and only what follows `Filed:` is filed. The working is kept in `organizer/raw/` and is shown to no party.
