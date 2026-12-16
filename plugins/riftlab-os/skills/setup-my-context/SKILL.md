---
name: setup-my-context
description: One-time setup for the RiftLab AI OS. Interviews the user about who they are and how they work, then builds two things. First, the text for their account instructions in the Claude app (Settings > Your Claude), which Claude reads in every conversation. Second, a home folder of Markdown files (CLAUDE.md, about-me, projects, references) that Claude reads when the folder is connected in the desktop app or opened in Claude Code. Explains what goes where as it goes, and keeps anything the user already set up. Use right after installing the plugin, or when the user says "help me set up my context", "set up my personal OS", "onboard me", "run the RiftLab OS setup", or "personalize my AI".
---

# Set up the RiftLab AI OS

This is the one-time personalization for the RiftLab AI OS. The plugin already installed the skills and agents. This runs a short interview, then builds the user's context in two places and teaches them what each place is for.

## The model you are teaching

The user leaves with three layers. Explain them in plain words when Step 1 asks you to, and refer back to them at every step, so the user always knows where a piece of their context is going and why.

- **Account instructions.** A box in the Claude app's Settings. Claude reads it in every conversation on their account: chats, longer tasks, any device. It holds what is true everywhere: who they are, what they use Claude for, their AI's name and role, their most important voice rules, how they like answers, and their working rules. Short, and rarely changed.
- **The home folder.** One folder on their computer with Markdown files. Claude reads it only when the folder is connected (in the Claude desktop app) or opened (in Claude Code). It holds what only matters when Claude is working with their files: the full voice guide, current focus, projects, reference material, and where finished work goes. Its `CLAUDE.md` is the entry point.
- **Memory.** Claude builds it on its own from their conversations. They don't write it; they review it now and then in Settings and correct anything wrong.

One fact shapes the design: **Claude Code can't see account instructions.** It reads only the files in the folder. So the folder keeps a saved copy of the account instructions text (`settings/instructions-for-claude.md`), and `CLAUDE.md` loads it. That copy is the single source: when they change their instructions, they edit that file and paste it into Settings again.

Three rules hold the whole thing together.

- **Never lose their data.** If a file already has real content the user wrote, back it up and merge into it. Never overwrite it, and never move or delete their originals.
- **Each fact has one home.** What is true everywhere goes in the account instructions. What only matters with files goes in the folder. Current focus never goes in the account instructions: it changes weekly and would go stale in Settings.
- **Say where things go.** Every time you write something or hand them text, say which layer it belongs to and why, in one sentence. The user should finish able to explain the three layers themselves.

Work through the steps in order, conversationally, one question at a time. Keep the tone warm, brief, and free of filler.

## Before you start

You need to write files into a folder on their computer. That works in the Claude desktop app with a folder connected to this conversation, and in Claude Code (the desktop app's Code tab, or the terminal). It does not work on the web or the phone, or in a desktop conversation with no folder connected.

If you can't write files, say so in one line and tell them what to do: open the Claude desktop app, start a new conversation, connect the folder they made for their AI OS (or create an empty one, for example `AI OS` in Documents), and run `/setup-my-context` again. Then stop.

## Step 1: Confirm the home folder and set expectations

Find the folder you can write to: the folder connected to this conversation, or the folder Claude Code was opened in. Confirm it: "I'll set up your AI OS here: [folder]. Is that the folder you made for this?" Wait for them to confirm. If they point you at a different folder you can reach, use that. Don't create a new nested folder or invent a path. Call the confirmed folder `<OS_PATH>`.

Then tell them what they'll leave with, in a few short lines, using the three layers above:

- Text for your account instructions, which you'll paste into the Claude app's Settings. Claude reads it in every conversation.
- This folder, filled with a few files about you and your work. Claude reads it when you connect the folder in the desktop app or open it in Claude Code.
- Memory, which Claude builds on its own as you work. You'll just check it now and then.

Tell them it takes about ten minutes: a quick look at what they already have, a few questions, then you write it all.

## Step 2: Gather what they already have

Most people already have some context. Build on it instead of starting from zero. Ask one thing at a time.

- **Their account instructions.** "Have you written anything into your instructions in the Claude app? It's in Settings > Your Claude, in the box called Instructions (or Settings > Account, Instructions for Claude, in the older layout). If there's text there, paste it here and I'll keep what's still true."
- **Their memory.** "If you have memory turned on, open Settings > Your Claude and click Manage next to Your memory. Is there anything there that's out of date or wrong, or anything about your work I should know? Just tell me in a sentence or two." If they don't use memory or can't find it, move on.
- **Files in this folder.** Check `<OS_PATH>` for existing `CLAUDE.md`, `CLAUDE.local.md`, `about-me/`, `settings/`, and similar files from an older setup. Read them.
- **Older Claude Code context, only if you can reach it.** If you are in Claude Code, also check `~/.claude/CLAUDE.md` and `~/.claude/projects/*/memory/MEMORY.md` with the files beside it. In the desktop app you can reach only connected folders, so skip this.
- **Anything they name.** "Do you have a bio, a resume, or a note on how you work that I should read?" Read it if they share it.

Only read in this step; write nothing yet.

## Step 3: Confirm what's still true

Summarize what you found, grouped by source, in plain language. Flag anything that reads stale, like an old employer or a finished project. Ask them to confirm what's still true and what to carry forward. Surface conflicts directly and let them decide: "Your notes say Director at Acme. Is that current, past experience to keep as background, or should I drop it?" Nothing gets carried forward silently. If you found nothing, say so and move on.

## Step 4: Interview to fill the gaps

The interview is part of the learning: putting their own work into words is what makes the rest useful. Ask every question that discovery didn't clearly answer. Where you found a solid answer, read it back and ask them to confirm or change it rather than skipping it. One question at a time; if an answer is thin, ask one follow-up, then move on.

1. **Name.** "What's your full name?"
2. **Role.** "What's your role, and where do you work?"
3. **Day to day.** "What do you actually do day to day? Two or three sentences is plenty."
4. **What you'll use Claude for.** "What do you most want Claude's help with? A few examples from your real work."
5. **Voice.** "How do you write when it sounds like you: direct, reflective, formal, casual? And what can't you stand: em dashes, corporate-speak, fake enthusiasm, anything?"
6. **Your AI.** "Want to name your AI? People use names like Atlas, Sage, or Echo, or skip it and it stays Claude. And how should it act with you: a co-creator that pushes back, a peer that collaborates, an executor that ships fast, a coach that challenges? Use your own words."
7. **Current focus.** "What are the two or three things on your plate right now?"
8. **Tools.** "What tools do you live in day to day? Calendar, email, Notion, Slack, whatever. Just list them."

## Step 5: Build the account instructions

Say why this comes first: "First, the part Claude will read in every conversation, even when this folder isn't connected."

Write the text from their answers and anything confirmed in Step 3. It has to stand on its own, so it can't depend on files. Include, in this order:

- Who they are: name, role and company, and what they do, in one or two sentences.
- What they mostly use Claude for (answer 4).
- Their AI: its name and the role it plays with them, one or two lines. Leave this out entirely if they kept "Claude" and named no role.
- Voice: the three or four rules that matter most, in their words. Always include no em dashes.
- How to respond: lead with the answer, the length they like, when to use structure.
- Working rules: ask before sending, posting, or deleting anything on their behalf, plus any habit they named.
- The link to the folder: "When my AI OS folder (<folder name>) is connected, read its CLAUDE.md before starting work there, and save finished work into that folder."

Leave out current focus, tools, projects, and anything else that changes often or only matters with files. If they notice it's missing, explain: "That changes too often for Settings. It goes in your folder, which I'll set up next."

Keep it under 250 words. Write it in the first person, in plain sentences, the way they'd type it themselves. No Markdown headers or formatting: the settings box shows plain text. If they pasted existing instructions in Step 2, keep everything still true, add what's missing, and tell them in one or two lines what changed.

Save it to `<OS_PATH>/settings/instructions-for-claude.md` (if that file already exists with their content, first save it as `settings/instructions-for-claude.backup-<date>.md`). Tell them: "I've also saved this text in your folder. Claude Code can't see your account settings, so your folder loads this copy. When you want to change your instructions, edit this file, then paste it into Settings again."

Show the full text in the conversation, then walk them through pasting it:

1. In the Claude app, click your name or initials in the lower left, then Settings.
2. Go to Your Claude (or Account in the older layout). If you can't find it, type "Instructions" into the Settings search box.
3. In the box called Instructions (or Instructions for Claude), replace what's there with this text. It already keeps what was true in your old instructions.
4. Save.

Don't describe menus beyond that; the layout changes. Wait for them to say they've pasted it. If they'd rather do it later, tell them the text is waiting in `settings/instructions-for-claude.md`.

## Step 6: Write the home folder

Say what this part is: "Now your folder. This is what Claude reads when you're working with your files, in the desktop app or Claude Code."

Write the files into `<OS_PATH>`. Confirmed existing context is the source of truth for facts; the interview fills gaps; on any conflict resolved in Step 3, use their decision. Use their own words. Keep files short and specific, with headers and bullets, one clear statement per line, and no contradictions across files. Tell them in one line what each file is for as you write it.

**`CLAUDE.md`** (the entry point; keep it well under 200 lines)
Title it for them ("[Name]'s AI OS"). Then:
```
Who I am and how I work, the same text as my account instructions (read it if it isn't already loaded):
@settings/instructions-for-claude.md

What I'm working on now:
@about-me/current-focus.md
```
Then a "Where things live" section naming the rest as files to read when needed, not loaded every time:
- `about-me/identity.md`: my background in more detail; read when my experience or role matters.
- `about-me/voice.md`: read before drafting anything I'll send or publish.
- `agent.md`: how my AI works with me, in more detail.
- `rules/writing-style.md`: read before drafting written content.
- `rules/communication.md`: how to format responses.
- `references/`: background material; open the relevant file when the topic comes up.
- `projects/`: one folder or file per piece of work; open it when that work comes up.
- Where finished work goes: save it in this folder, in the relevant `projects/` folder, with a clear file name.
End with a curation rule: review this file monthly and cut any line that wouldn't cause a mistake if it were removed.

**`about-me/identity.md`**
Who they are, from answers 1 to 3 and confirmed discovery, in the first person: name, role and company, what they do day to day, and relevant background. This is the fuller version of the first lines of their account instructions.

**`about-me/voice.md`**
How they write, from answer 5, turned into specific rules. Always include: no em dashes; no hedging ("try to", "might", "could" when they mean the thing); no filler openings ("I hope this finds you well", "Great question"); say it once, plainly. Then their stated preferences and dislikes, in their words. Their account instructions carry only the top few rules; this file has all of them.

**`agent.md`**
Their AI's identity, from answer 6. Lead with the name (or "Claude" if they skipped it), then a one-line statement of the role, three or four behavior traits in their language, and zero to two anti-patterns, only if they named things they don't want. It must agree with the AI lines in their account instructions.

**`about-me/current-focus.md`**
The two or three things from answer 7, each with a line of context. Date-stamp it today. Tell them: "This is the file you'll update most. It stays out of your account instructions because it changes too often."

**`rules/writing-style.md`**
Default writing rules for any drafted content: vary sentence length, lead with the point, use active voice and specific nouns, cut throat-clearing and filler, no em dashes. Fold in anything from answer 5 about mechanics rather than voice.

**`rules/communication.md`**
How Claude responds in conversation: lead with the answer then support it, skip preamble and restating the question, match the format they asked for, be direct without validation theater, ask one clarifying question when genuinely blocked rather than guessing. It must agree with the response lines in their account instructions.

**`references/tools.md`** (optional)
If answer 8 surfaced specific tools, a short list of them and what each is for. Skip it if the list was vague.

Also create `references/` and `projects/` as folders (each with a `.gitkeep`) for them to grow into.

**Never lose data (applies to every file above).** Before writing a file that already exists with real content the user wrote: read it, keep everything, add only what's missing, show a short summary of what you'll add and what you'll leave alone, back it up (`.backup` and today's date), and write only after they confirm. A file that's empty or placeholder scaffold you write directly. The folders (`about-me/`, `rules/`, `references/`, `projects/`, `settings/`) are additive: create what's missing, never disturb what's inside. After writing each file, confirm it exists before moving on.

## Step 7: Hand off

Brief them in a few short sections, in plain words:

- **What goes where.** Recap the three layers in three lines, using their own setup: "Your account instructions: [one-line summary]. Claude reads them everywhere. Your folder at <OS_PATH>: your voice guide, current focus, and projects. Claude reads it when the folder is connected. Memory: Claude builds it as you work."
- **How to work with your folder.** In the Claude desktop app, connect this folder to a conversation whenever the work involves your files; Claude decides on its own whether to answer directly or take on a longer task. In Claude Code, open this folder. Work somewhere else and Claude still knows who you are from your account instructions, but not your files.
- **Keeping it current.**
  - Update `about-me/current-focus.md` whenever your priorities change. That's the file you'll touch most.
  - To change your instructions, edit `settings/instructions-for-claude.md`, then paste it into Settings again. The app doesn't read the folder to refresh them.
  - Once a month, open Settings > Your Claude and click Manage next to Your memory. Fix or delete anything Claude got wrong.
- **Your skills.** Already in the `/` menu, installed by the plugin: `/aim-coach`, `/daily-brief`, `/whats-new`, `/meeting-prep`, `/humanize`, `/business-coach`, `/stress-test`, `/map-my-work`, `/break-down-workflow`, `/eval-coach`, `/deep-research` and `/decision-council`. Suggest starting with `/aim-coach` on any prompt, or `/humanize` on any draft that reads as AI-written.

End with a single line on what to do next. No congratulations padding, and no "Great answer!" along the way.
