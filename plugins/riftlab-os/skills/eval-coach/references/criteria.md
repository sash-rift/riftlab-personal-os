# Eval Criteria Reference

The four criteria from the course lesson, plus a variant for research and other agent flows.

**Reading this for a skill.** The lesson's running example is a Claude Project, so it talks about knowledge files and system instructions. For a skill, read "knowledge files" as the skill's reference files and the inputs it's given, and "instructions" as the body of its SKILL.md. A skill has one more place a fix can live: its description, which decides whether it runs when it should.

Four standard criteria plus the research variant. For each: what it measures, what controls it, and the check order when it fails. The check order matters: it goes from the most common cause to the last resort, so work it top to bottom.

---

## Accuracy: Is the content right?

Did it get the facts right? Did it hallucinate or invent details? Names, dates, figures, commitments, claims.

**What controls it:**

- **Knowledge files.** The single biggest factor. If the system doesn't have the right facts, it fills gaps from general training data. That's where hallucination starts.
- **Model choice.** Models differ in how aggressively they hallucinate: one hedges where another confidently invents. If fabrication persists despite good knowledge files, run the same prompt on a second model and compare.
- **Prompt specificity.** Vague asks invite invention. "Tell me about the project" gives room to improvise; "Summarize the milestones from the project brief" grounds it.
- **Context overload.** Too many files can hurt accuracy. A stuffed context window makes the right information harder to locate, and facts blend across sources.

**When Accuracy fails, check in order:** an instruction that tells it to fill gaps ("propose a date", "suggest an offer") → knowledge files → prompt specificity → model.

**Evidence to gather before the verdict:** list each checkable claim in the output and check it against the input and the knowledge files. Anything without a source gets flagged.

---

## Context Use: Is it using the user's data?

Did it draw from the knowledge files, or answer from general knowledge? Different from Accuracy: an output can be factually correct and still fail Context Use, because it gave a generic answer instead of one grounded in the user's specific documents.

**What controls it:**

- **File structure.** The primary lever. Clear headings, one topic per section, no walls of text. When retrieval is active, headings are the search index. Bad structure equals bad retrieval.
- **File format.** PDFs with multi-column layouts and complex tables lose structure during text extraction. Convert to plain text or markdown.
- **File size and focus.** A 40-page document when 2 pages matter means searching through noise. Trim to what's relevant.
- **Prompt phrasing.** Sometimes the file is there but the prompt doesn't trigger a look. Explicit references help: "Using the client brief I uploaded, draft..."

**When Context Use fails, check in order:** file format → file structure → file size → prompt phrasing.

**Evidence to gather:** identify what the output should have pulled from the files. Quote the file content it missed next to the generic text it produced instead.

---

## Tone: Does it sound right?

Does it match the voice, audience, and register? Would the user send it as-is without rewriting how it sounds?

**What controls it:**

- **Custom instructions.** Where tone problems almost always originate. "Write professionally" is too vague. "Professional and measured, for C-suite executives at enterprise banks. Use 'discussed,' 'agreed,' 'confirmed.' No casual language or contractions" is specific enough to follow.
- **Example output.** The single most effective addition. One real piece of the user's writing anchors tone better than any description; the model pattern-matches examples more reliably than it interprets adjectives.
- **Anti-patterns.** What not to do. "Don't over-apologize. Don't open with 'I hope this email finds you well.'" Constraints are clearer than aspirations.
- **Model tendency.** Models have default registers. If the instructions are fighting the model's natural tone, strengthen the language or switch models.

**When Tone fails, check in order:** instructions (replace adjectives with behaviors) → add an example output file → add anti-patterns.

**Evidence to gather:** compare against the voice file, style guide, or examples inside the system under test. Quote the specific sentences that break register.

---

## Usability: Is it ready to use?

Can the output ship as a deliverable, or does it need rework before it's useful? The last-mile question. Accuracy, Context Use, and Tone can all pass and the output still fails here: wrong length, wrong format, missing sections.

**What it measures:** format (an email when an email was asked for, subject line, greeting, sign-off), length (100 words when 100 were needed), structure (right section order, scannable), and completeness as a deliverable (call to action, next steps, attachment references).

**What controls it:**

- **Output format instructions.** "Format: email with subject line, 3 paragraphs max, close with a specific next step and date." No format instruction means a different shape every run.
- **Constraints.** Word counts, required sections, ordering rules. They reduce degrees of freedom.
- **Templates.** An example of the exact structure wanted, as a reference file. The model follows the shape of what it sees.

**When Usability fails, check in order:** output format instructions → constraints → template file.

**Evidence to gather:** check the output against the stated format spec, item by item: format, length, structure, required sections.

---

## The Research Variant (multi-agent flows)

For research and other multi-agent orchestrations, the four criteria adapt. Evidence for all four comes from the intermediate outputs (the plan, the raw findings, the analysis), not just the final document. Every Fail traces to a specific sub-agent or handoff.

- **Coverage.** Did the research address every planned angle, and are the gaps documented rather than papered over? Trace fails to the plan (angles missing or badly scoped) or the searcher (angle assigned but thinly executed).
- **Accuracy.** Is every claim in the synthesis traceable to a source in the raw findings, with confidence stated honestly? Trace fails to the evaluation step (bad filtering, inflated confidence) or the searcher (weak sources collected).
- **Synthesis.** Does the final document integrate findings across angles, surface tensions instead of flattening them, and ground recommendations in the user's stated context? Trace fails to the analysis step (patterns not extracted) or the writer (analysis present but not carried through).
- **Usefulness.** Does the output answer the decision the research was for? Trace fails to the context-gathering step: if the decision was never sharp, no downstream agent could aim at it.

---

## The Fix Map

Every failure traces to something the user can change. The grid's failing column points to the row; the level (Project, skill, agent) points to which file gets edited.

| Criterion | Primary fix | Secondary fix | Last resort |
|-----------|-------------|---------------|-------------|
| **Accuracy** | Remove instructions that tell it to fill gaps; update knowledge files | Sharpen prompt | Switch model |
| **Context Use** | Fix file format/structure | Trim file size | Reference files explicitly in prompt |
| **Tone** | Rewrite instructions with specifics | Add example output file | Add anti-patterns |
| **Usability** | Add output format instructions | Add constraints (length, sections) | Add template file |

**Where the edit lands, by level:**

| Level | The files to change |
|-------|---------------------|
| Project | Project instructions, knowledge files |
| Skill | SKILL.md body, reference docs; the description if the skill isn't triggering |
| Agent | Agent definition (role, rules, output format), tool grants, the handoff contract between agents |

---

## Choosing Three: Pairings by Work Type

Offered as starting points when the user picks criteria. Choosing three forces a definition of what "good" means for this work.

- **Client-facing writing:** Tone, Accuracy, Usability. It has to sound right, be right, and be sendable.
- **Research or analysis:** Accuracy, Context Use, Usability. Facts first, grounded in the user's files, in a usable shape.
- **Internal documentation:** Usability, Context Use, Accuracy. Usable as-is, pulled from the real specs, factually right.
- **Meeting prep or briefing:** Context Use, Accuracy, Usability. Uses the files, gets facts right, printable for the meeting.
- **Multi-agent research runs:** the research variant, pick three of Coverage, Accuracy, Synthesis, Usefulness.
