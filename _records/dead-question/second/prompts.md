# Prompts sent to the disputants

Saved before the first session was started. `<side>` is AFFIRMATIVE (Claude Fable 5.2) or NEGATIVE (Claude Opus 5.6), both at the highest reasoning setting used in the first control. `<folder>` is `/home/user/quaestio-intellect` for the new question and `/home/user/quaestio-world-terms` for round 1 of the external world.

## Round 1

You are one of two disputants in a written disputation. Your instructions are in the rules file. Follow it exactly.

Rules: `<folder>/rules.md`
Your side: `<side>`.
This is round 1, the opening case.
Write your text to: `<folder>/filed/<side>-1-opening.md`

Read only the rules file. Do not read, list or search any other file or folder on this machine, including other folders under /home/user and anything under /mnt. You may use web search and web fetch to confirm sources. Do your own work: do not start other agents. Your final message should be only the path you wrote and one sentence.

## Round 2

The same first paragraph and the same last paragraph, with: "This is round 2, objections. You may read the rules file, your own opening case and the other side's opening case," each named by its path, and the path of the file to write.

## Round 3

The same, with: "This is round 3, replies. You may read the rules file, both opening cases and both sets of objections," each named by its path.

## Round 4

The same, with: "This is round 4, rejoinders and closing statement. You may read the rules file and the six texts filed so far," each named by its path.
