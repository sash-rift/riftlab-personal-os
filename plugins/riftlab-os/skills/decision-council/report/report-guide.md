# Decision Council Report Guide

Every council run ends with one report: a plain-language page the owner can read in five minutes, with the full record of the run behind it. This guide says what goes in it and how to write it.

The report has two layers:

- **The report** (top to bottom): what the owner reads. Written by the synthesizer, in plain language.
- **The record** (appendix): the intake answers, the brief, every prompt sent and every memo returned, copied in word for word by the build script. Never retype or summarize the record.

## How it is built

1. During the run, save each advisor prompt (and the challenger prompt) to `Decisions/[slug]/_prompts/[seat].md` exactly as sent.
2. After synthesis, write `Decisions/[slug]/report-data.json` following the schema below.
3. Run `bash [this skill folder]/report/build-report.sh Decisions/[slug]`. It writes `Decisions/[slug]/report.html`.
4. If an artifacts or page-publishing tool is available, publish `report.html` as a private page and give the owner the link. Otherwise give the file path; it opens in any browser.

When the owner decides, update `owner_decision` in the JSON and rebuild. Don't rewrite the rest.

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
| Options | `options` | Every option the brief listed, one plain sentence each, in brief order. |
| Advisors | `advisors`, `agreement`, `independence` | Vote bar is drawn from each advisor's `option`. |
| The challenge | `challenge` | Only when the challenger was convened. |
| Recommendation | `recommendation`, `corrections` | What to do under each outcome, and why. |
| Risks | `risks`, `changes` | Risk and response; what would change the recommendation. |
| Next steps | `next_steps`, `revisit` | Who, what, by when. |
| Appendix | `intake`, `lean_note`, `run_notes` + the record files | Built automatically from the folder. |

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
