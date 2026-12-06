# Eval file templates

Two files live in `<HOME>/evals/[name]/`, plus the saved test outputs:

```
evals/client-recap/
├── test-cases.md       ← criteria and cases, written once, reused every round
├── scorecard.md        ← one section per round, newest at the bottom
└── runs/
    ├── round-1/[case].md
    └── round-2/[case].md
```

Fill every bracket. Never leave a placeholder in a saved file.

---

## Test-run brief

Give each worker exactly this, filled in, and nothing else:

```
Your working folder is [HOME]. Read [path to SKILL.md] and follow it to handle the input in [path to the case's input file].
[If the case has stored answers to the skill's "ask me" questions: "If the skill asks the user something, use these answers: [answers]."]
[User name] isn't available. Where the skill says to ask them anything else, carry on using only the input.
Where the skill says to save a file, save it to [HOME]/evals/[name]/runs/round-[N]/case-[#].md instead, and write nowhere else. Save only what the user would receive. Don't open anything in evals/.
When you're done, reply with: "Files read:" listing every file you opened, then "Would have asked:" listing any question you'd have put to the user, or "nothing".
```

For a workflow plan with no skill, replace the first line with: "Read [path to the plan] and follow it to handle the input in [path]."

---

## test-cases.md

```markdown
# Test cases: [skill or Project name]

**What's under test:** [Skill / Claude Project / Agent], [where it lives]
**Criteria:** [Criterion 1] | [Criterion 2] | [Criterion 3]
**What each means here:**
- [Criterion 1]: [one line, in the user's words where possible]
- [Criterion 2]: [one line]
- [Criterion 3]: [one line]

| # | Scenario | Input | What good looks like |
|---|----------|-------|----------------------|
| 1 | [Name for the kind of task] | [Pointer to the input below, or its file] | [One sentence] |
| 2 | ... | ... | ... |
| 3 | ... | ... | ... |

## Inputs

### Case 1: [Scenario]
[The real input, in full, or the path to its file]
```

Add edge cases as new rows (`4 | Edge: [name]`) in a later round. Changing the criteria starts a new first round: note it in the scorecard.

---

## scorecard.md

This follows the scorecard in the course lesson. Add one section per round.

```markdown
# Scorecard: [skill or Project name]

**Criteria:** [C1] | [C2] | [C3]
**Scale:** Pass or Fail
**Time by hand:** [from the workflow plan, or "not recorded"]

## Round 1: [YYYY-MM-DD]

| Case | [C1] | [C2] | [C3] | Notes on each Fail |
|------|------|------|------|--------------------|
| 1. [Scenario] | Pass | Fail | Pass | [What was wrong] |
| 2. ... | | | | |

Verdicts are the user's. Where they changed the coach's suggestion: [list, or "none"].

**Risky lines noticed:** [Instructions that conflict with their "Redo it if" lines, even if no run triggered them, or "none"]
**Pattern:** [Criterion] failed on [N] of [total]. [What the Fail notes have in common, one or two sentences.]
**Where the fix lives:** [Instructions / Description / Reference files / Inputs; for a Project: Project instructions / knowledge files]
**The change:** [One edit aimed at one cause, in which file] ([proposed / approved and made on date])
**Next:** [one of: "Change proposed, not approved: [the change]" / "Change made, not re-tested" / "In good shape. Use it and re-check when the work changes."]

## Round 2: [YYYY-MM-DD]

[Same grid, on the same cases. New edge cases go in extra rows and aren't part of the comparison.]

Verdicts are the user's. Where they changed the coach's suggestion: [list, or "none"].

**Compared with round 1** (shared cases only):
1. Did the Fails turn to Passes? [Answer]
2. Did anything that was passing break? [Answer, and whether a re-run confirmed it]
3. Moving in the right direction? [Answer]

**Pattern:** [as above]
**Where the fix lives:** [as above]
**The change:** [as above]
**Next:** [as above]
```
