# Audit 5: what the auditor was asked

Three instructions were sent, in one conversation. Each is given here without the material that followed it.

## 1. The blind reading

Followed by the eleven Lean files of merge commit `bd9f301`, with every comment removed.

```
INDEPENDENT AUDIT OF FORMAL STATEMENTS
PART 1 OF 2: BLIND READING

You are asked to act as an independent auditor. Below are eleven files written in Lean 4 (version 4.34.1, core language only, no Mathlib), with every comment removed. The Lean proof checker has accepted every proof in them, so the correctness of the proofs is not in question. Your job is to say, in plain English, what each statement actually says, and to find statements that are trivial, vacuous, or true only because of a degenerate model.

The text formalizes parts of some philosophical arguments. In this part you are not told which arguments, or what the authors claim to have shown. That is deliberate. A second part will follow in this conversation with the authors' claims, and you will then compare them with what you write now.

RULES

1. Work only from the text below. Do not search the web, do not open links, and do not draw on anything you may know about where this text comes from. If you think you recognize the project, say so in one line and carry on from the text alone.
2. Treat every identifier as a label chosen by the authors. A name such as `factivity_needed` or `skeptical_exit` is their description of a statement. Part of your job is to say where a name promises more than the statement delivers.
3. You cannot run Lean here. Where you suspect that a statement is vacuous or degenerate, or that a stronger or a weaker statement holds, say so and write the Lean statement that would settle the matter, as precisely as you can. The statement is enough, and you need not prove it. The project will run these statements and publish the results beside your report.
4. Be adversarial and fair. Report what you can show from the text. Where you cannot tell, say that you cannot tell.

WHAT TO WRITE

Go through the text in the order given. For each file or excerpt:

A. Definitions and structures. For each one, one or two sentences that state exactly what it says, with every quantifier. Note any definition that is weaker or stronger than its name suggests.

B. Theorems. For each theorem:
   (i) a plain English statement of it, with every hypothesis and every quantifier;
   (ii) one label: SUBSTANTIVE; IMMEDIATE (true by unfolding definitions); VACUOUS (its hypotheses cannot be met, or a condition holds in it only because nothing falls under that condition); or DEGENERATE WITNESS (an existence claim made true by a model that lacks the thing the theorem appears to be about, such as a one-element type, a constant function, or a predicate true of nothing);
   (iii) for an existence theorem, what the witness is, and whether someone who held the position that the name suggests would accept the witness as an instance of it;
   (iv) where you find a degeneracy, whether the other conditions force it.

C. Theorems whose names say that a premise is needed, cannot be dropped, or is not enough. Say precisely what is shown, for example that one model satisfies the other premises and not the conclusion.

D. Hypotheses that are unused, redundant, or stronger or weaker than their names suggest, and pairs of theorems of which one makes the other redundant.

After the last file:

E. Your ten most important findings, ranked.
F. A numbered list of the Lean statements you would like run.
G. One line giving the name and version of the model you are, as far as you know it.

Completeness matters more than brevity. Do not skip a theorem. If you run out of room, stop at the end of a file, write CONTINUE on a line by itself, and wait to be told to go on.

NOTE ON THE FILES. `FitchPremises.lean` imports `Fitch.lean`. `ExternalWorld/Gap.lean` and `ExternalWorld/OrderedRelay.lean` import `ExternalWorld/Trace.lean`. The other files stand alone. Each file ends with `#print axioms` lines, which only report which axioms a proof uses.

THEOREMS PER FILE, so that you can check that you have covered each one: Fitch 6, FitchPremises 4, Nihilism 13, ExternalWorld/Trace 17, ExternalWorld/Gap 7, ExternalWorld/OrderedRelay 16, LanguageAndTruth/Acceptance 17, LanguageAndTruth/Illusion 13, LanguageAndTruth/Dependence 9, TranscendentalArguments 19, TranscendentalArgumentsClassical 31. That is 152 in all.
```

## 2. After the first reply was cut off

```
Your reply was cut off when its length allowance ran out, in section D of File 10 (`TranscendentalArguments.lean`). Do not repeat anything. Finish that section D, then do File 11 (`TranscendentalArgumentsClassical.lean`) in the same form, then write sections E, F and G for all eleven files. Keep section E to two sentences for each finding.
```

## 3. The comparison with the claims

Followed by the 26 claims and problems, copied from the front matter of the four entries as they stood at the time. Before this message was sent, the Lean text in the first message was replaced by a one-line note, to shorten the conversation, so the auditor had its own reading and not the files.

```
INDEPENDENT AUDIT OF FORMAL STATEMENTS
PART 2 OF 2: COMPARISON WITH THE CLAIMS

You have written a blind reading of eleven Lean files. Do not revise it. This part gives you the claims that the authors say the Lean text bears on. Compare each claim with your reading.

The same rules hold. Work only from the text in this conversation. Do not search the web or open links. You cannot run Lean, so write down any Lean statement you would like run. The Lean files are not repeated here. Work from your own reading of them.

BACKGROUND

The text comes from a project that writes an encyclopedia of philosophy and tries to check parts of its arguments by machine. Its rule is that a claim may be called "checked" only when the proof checker accepts the proof, an independent reading confirms that the formal statement says what the claim says, and the claim's quotations have been matched to their sources. Every claim below has the status "claimed". Four earlier readings of this kind were made by a model from the same company as the model that wrote the Lean. Yours is the first by a model from another company. Do not defer to the earlier readings. Where they are wrong, say so.

WHAT IS BELOW

Claims and open problems from four entries of the encyclopedia, as published, in the entries' own structured form (YAML). Each has an ID, its wording, its premises, a status, sometimes a line `proof:` that names a Lean file, and a list of objections that the entry itself records. Only the claims and problems that the files are said to bear on are included.

ONE CHANGE SINCE YOUR READING

After your finding that `lp_false_only_truth_capture_suffices` holds of no valuation, that theorem was removed from `Nihilism.lean` and the three theorems below were put in its place. The wording of `truth-p2` below is the entry's wording after that change. Judge `truth-p2` against these three statements and the rest of your reading of that file.

theorem lp_capture_forces_some_glut (M : Valuation) (h : M.Nihilism)
    (capture : ∀ a, ((M.v a).imp (M.v (.tr a))).des) :
    ∃ a, M.v (.tr a) = .b := by
  have n0 := h (.atom 0)
  rw [M.v_not] at n0
  cases h0 : M.v (.tr (.atom 0)) with
  | t => rw [h0] at n0; exact n0.elim
  | b => exact ⟨.atom 0, h0⟩
  | f =>
    have c1 := capture (.not (.tr (.atom 0)))
    have n1 := h (.not (.tr (.atom 0)))
    rw [M.v_not, h0] at c1
    rw [M.v_not] at n1
    cases h1 : M.v (.tr (.not (.tr (.atom 0)))) with
    | t => rw [h1] at n1; exact n1.elim
    | b => exact ⟨.not (.tr (.atom 0)), h1⟩
    | f => rw [h1] at c1; exact c1.elim

theorem lp_false_only_truth_excludes_capture (M : Valuation)
    (strict : ∀ a, M.v (.tr a) = .f) (b : Sent) :
    ¬ ((M.v (.not (.tr b))).imp (M.v (.tr (.not (.tr b))))).des := by
  intro h
  rw [strict, M.v_not, strict] at h
  exact h

theorem lp_false_only_nihilism_has_model :
    ∃ M : Valuation, (∀ a, M.v (.tr a) = .f) ∧ M.Nihilism ∧
      (∀ a, ((M.v (.tr a)).imp (M.v a)).des) ∧
      ¬ (M.v (.atom 0)).des := by
  let v : Sent → Val := fun s =>
    Sent.rec (motive := fun _ => Val)
      (fun _ => Val.f)
      (fun _ ih => ih.neg)
      (fun _ _ => Val.f) s
  refine ⟨⟨v, fun _ => rfl⟩, fun _ => rfl, ?_, ?_, ?_⟩
  · intro a
    exact trivial
  · intro a
    show ((Val.f).neg.or (v a)).des
    generalize v a = x
    cases x <;> exact trivial
  · intro h
    exact h

WHAT TO WRITE

1. For each claim and problem in the checklist, a verdict on the relation between the claim as worded and the formal statements offered for it. Use one of: MATCHES; WEAKER (the theorem shows less than the claim says); STRONGER (the theorem assumes more than the claim's listed premises); DIFFERENT (not the same statement); NO FORMAL COUNTERPART. Name the theorems concerned and give the exact reason in two or three sentences. Where a claim carries a `proof:` line, say whether a reader who follows that pointer would find a proof of the claim as worded. Where one of the claim's own listed objections already states the gap you find, say which.

2. Rank what you found as SERIOUS (the claim as worded says something the theorems do not show, in a way that would mislead a reader about the philosophical result), MODERATE (imprecise in a way that matters to a careful reader), or MINOR. Say plainly if you find nothing serious.

3. Section F of part 1 was never written, because a service error cut your reply off. Give it now: the Lean statements you want run, each as Lean text that could be compiled against the files, with the name of the file it belongs to. At most twenty.

Write item 1 first. Keep the whole reply under about 5,000 words.

CHECKLIST OF CLAIMS AND PROBLEMS

Truth: truth-c1, truth-c4, truth-c10, truth-p2.
The external world: external-world-c4, external-world-c7, external-world-c18, external-world-c19, external-world-c20, external-world-p1, external-world-p4, external-world-p11, external-world-p12.
Language and truth: language-and-truth-c2, language-and-truth-c12, language-and-truth-c13, language-and-truth-c17, language-and-truth-c19, language-and-truth-p2, language-and-truth-p3, language-and-truth-p11.
Transcendental arguments: transcendental-arguments-c1, transcendental-arguments-c4, transcendental-arguments-c6, transcendental-arguments-c7, transcendental-arguments-p1.
```

A fuller comparison had been sent first, with the entries' sections, the table in `README.md`, a passage of the method essay, three reports, and the files with their comments. The model spent its whole output allowance reasoning and returned no text, and that request was not repeated.
