# Decision Council Report Guide

Every council run ends with one report: a plain-language page the owner can read in five minutes, with the full record of the run behind it. This guide says what goes in it and how to write it.

The report has two layers:

- **The report** (top to bottom): what the owner reads. Written by the synthesizer, in plain language.
- **The record** (appendix): the intake answers, the brief, every prompt sent and every memo returned, copied in word for word by the build script. Never retype or summarize the record.

## How it is built

Nothing to install. You build the report with your own file tools (read and write), so it works on any computer that runs Claude Code. The page needs no internet to read; fonts load when online and fall back to system fonts when not.

1. During the run, save each advisor prompt (and the challenger prompt) to `Decisions/[slug]/_prompts/[seat].md` exactly as sent.
2. After synthesis, write `Decisions/[slug]/report-data.json` following the schema below.
3. Read `report-template.html` in this folder. Write `Decisions/[slug]/report.html` with the template's exact content, replacing the single line `<!--RECORD-->` with these blocks, in this order:

   ```html
   <script type="application/json" id="report-data">
   ...the contents of report-data.json...
   </script>
   <script type="text/markdown" id="md-brief">
   ...the contents of _brief.md...
   </script>
   <script type="text/plain" id="prompt-cmo">
   ...the contents of _prompts/cmo.md...
   </script>
   <script type="text/markdown" id="md-cmo">
   ...the contents of _positions/cmo.md...
   </script>
   ```

   Add one `prompt-[seat]` and one `md-[seat]` block per file in `_prompts/` and `_positions/`, including `challenger` when it ran. Copy each file's text exactly, character for character: this is the record. If any text contains `</script`, write it as `<\/script` so the block doesn't close early. Change nothing else in the template.
4. Check the result: the file must still contain the template's closing `</body></html>`, and one `md-` block per file in `_positions/`.
5. If a tool for publishing pages or artifacts is available, publish `report.html` as a private page and give the owner the link. Otherwise give the file path; it opens in any browser by double-clicking.

When the owner decides, update `owner_decision` in both `report-data.json` and the `report-data` block of `report.html`. Don't rewrite the rest.

## Writing rules

- **Recommend, don't decide.** The council recommends; the owner decides. The headline is the recommendation. The owner's decision starts as `pending`.
- **Plain language.** Write for someone who wasn't in the room. Name advisors by function: "Finance advisor (CFO)". Explain any term the first time it appears ("outside counsel guidelines, the rules a law firm's own clients set about how their data is handled"). No framework names (premortem, Cynefin, RAPID) in the report body.
- **Lead with the answer.** The summary gives the recommendation, what to do next with dates, and how confident the council is, before any background.
- **One fact once.** Don't repeat a number across sections. Carry caveats next to the number they qualify.
- **Facts are facts.** Every number comes from the brief, an internal file, or a memo. Label estimates as estimates. If an advisor's maths is wrong, correct it in `corrections`; never quietly change it.
- **Summaries stay true to the memos.** Each advisor card summarizes that advisor's memo. Don't add reasons it didn't give. If you disagree with it, say so in `corrections` or `independence`, not in its card.
- **Names and confidentiality.** The report holds real business details. It starts private. Don't name clients or people beyond what the owner already uses in the brief.

## Section order

Fixed order. Sections without data are left out automatically.

| Section | Field | Notes |
|---|---|---|
| Title band | `question`, `headline`, `owner_decision`, `flow` | The question in the owner's words. `headline` is one sentence: the recommendation. |
| Summary | `summary` | 1 to 2 paragraphs, up to 3 action boxes, confidence. |
| Background | `background` | Why the question came up, what is known, what success looks like. |
| What we asked you | `intake`, `lean_note` | The intake questions that framed the decision: each question, the choices offered, the owner's answer. Questions about running the council (folders, retries) go in `run_notes` instead. |
| Options | `options` | Every option the brief listed, one plain sentence each, in brief order. |
| Advisors | `advisors`, `agreement`, `independence` | Vote bar is drawn from each advisor's `option`. |
| The challenge | `challenge` | Only when the challenger was convened. |
| Recommendation | `recommendation`, `corrections` | What to do under each outcome, and why. |
| Risks | `risks`, `changes` | Risk and response; what would change the recommendation. |
| Next steps | `next_steps`, `revisit` | Who, what, by when. |
| Appendix | `run_notes` + the record files | The brief, every prompt and every memo, word for word. |

### How independent was the agreement?

Always fill `independence` when the board agreed. Say plainly:

- whether the brief leaned toward an answer (a loaded word, an option framed as the safe one);
- whether advisors reached the answer for different reasons or the same one;
- whether the agreement survived the challenger.

A 4 to 0 vote from a tilted brief is weaker than a 3 to 1 vote from a neutral one. The owner needs to know which they have.

## No-council version

When the gate fails, still write a short report. Set `"mode": "no-council"` and fill only `question`, `headline`, `date`, `owner`, `summary` (the direct recommendation), `gate.why` (why the decision didn't need a council, in plain words), `next_steps`, and `intake` if questions were asked. The page drops every council section.

## Theme

`theme.preset` is `"neutral"` by default. Override any colour or font with `theme.tokens` (for example `{"accent": "#0a5cff", "font-display": "Georgia, serif"}`) and load a web font with `theme.font_url`. A brand preset can be added to `PRESETS` in the template.

## Schema

```json
{
  "mode": "council",
  "theme": { "preset": "neutral", "tokens": {}, "font_url": "" },
  "title": "Short page title (optional, defaults to the question)",
  "question": "The decision, in the owner's words",
  "headline": "One-sentence recommendation",
  "date": "YYYY-MM-DD",
  "prepared_by": "Prepared by ...",
  "owner": "Name",
  "owner_decision": { "status": "pending | accepted | changed", "date": "", "choice": "", "note": "" },
  "flow": { "intake": "", "brief": "", "board": "", "challenge": "", "recommendation": "" },
  "summary": {
    "paragraphs": ["..."],
    "actions": [{ "title": "", "detail": "", "when": "" }],
    "after": ["..."],
    "confidence": { "level": "High | Medium | Low", "reason": "" }
  },
  "background": [{ "heading": "", "paragraphs": [], "bullets": [] }],
  "options": [{ "id": "A", "name": "", "detail": "" }],
  "advisors_lead": "",
  "advisors": [{
    "seat": "cmo", "name": "Marketing advisor (CMO)", "looks_at": "",
    "option": "B", "recommendation": "", "reasons": [],
    "conditions": { "title": "", "items": [] }, "change_mind": ""
  }],
  "agreement": "",
  "independence": "",
  "challenge": { "found": [{ "title": "", "detail": "" }], "blind_spot": "", "result": "" },
  "recommendation": { "intro": [], "paths": [{ "if": "", "then": "" }], "why": [{ "title": "", "detail": "" }] },
  "corrections": [{ "what": "", "detail": "" }],
  "risks": [{ "risk": "", "response": "" }],
  "changes": [{ "toward": "", "if": "" }],
  "next_steps": [{ "who": "", "what": "", "when": "" }],
  "revisit": "",
  "intake": [{ "question": "", "options": [], "answer": "" }],
  "lean_note": "",
  "run_notes": [],
  "gate": { "why": [] }
}
```

`seat` must match the file names in `_positions/` and `_prompts/` (`cmo`, `cfo`, `coo`, `gc`, and `challenger` for the challenge), so the appendix can pair each card with its record. Leave `challenge` out, or set it to `null`, when no challenger ran. All text is shown as plain text; don't put HTML or Markdown in the JSON.
