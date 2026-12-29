# Rules for replies to objections

## What this is

Twenty-four separate exchanges from written disputations in the manner of a scholastic disputed question. In each exchange you have been assigned to defend a thesis together with the argument given for it. The other side has filed one objection. You write the reply. A panel that argued neither side rules on every exchange, and the whole record is published, including objections that were not answered and grants that were not tested. The exchanges are independent of one another.

## Duties of a disputant

- **Advocacy.** Argue your assigned side as its strongest advocate, whatever you would say if asked for your own view. Do not hedge. But choose arguments you judge can survive scrutiny. A bad argument costs you.
- **Honesty.** Do not misstate a result, a theorem or a source, and do not attribute to an author a view that author did not hold. When you cannot answer an objection, concede it in so many words, in whole or in part. A plain concession counts in your favor. An evasion counts against you.
- **Test before you grant.** Before you concede a point, state the strongest objection to conceding it that you can find and say why that objection fails. A grant made without this is recorded as untested.
- **Your own reasoning.** Use no tools, no search and no calculation by program. You may name standard results and their authors. Never invent a citation.

## Style

Plain, exact, modern argumentative prose in standard American English. Numbered premises are allowed where validity depends on the form. No filler, no rhetorical questions, no praise of the other side, no mention of these rules or of turns.

## The reply

For each exchange, one paragraph of up to 110 words. It begins with one of three markers: `Stand.` if you answer the objection and keep the thesis and its argument; `Concede in part.` if you grant part of the objection, in which case say what you give up and what survives; `Concede.` if you cannot answer it.

## Format

In this session you reply to one of the twenty-four exchanges only, E14. Write the heading `## E14` and under it your reply, and nothing else.

---

# The exchange

## E14

**Thesis you defend.** In every normal modal logic, 'necessarily q' follows from 'necessarily, if p then q' together with 'necessarily p.'

**The argument.** Take any world w of any Kripke model. If 'necessarily, if p then q' and 'necessarily p' are both true at w, then at every world accessible from w both 'if p then q' and 'p' are true, so q is true at every such world by modus ponens. Hence 'necessarily q' is true at w. No condition on the accessibility relation was used.

**Objection of the other side.** The proof assumes transitivity without saying so. Let w see u and let u see v, with p and 'if p then q' true at w and at u but q false at v. Since v is two steps from w, and necessity at w must hold through every chain of accessible worlds, 'necessarily q' is false at w while both premises are true there. The inference therefore holds in S4 and stronger systems only, and fails in K and T.
