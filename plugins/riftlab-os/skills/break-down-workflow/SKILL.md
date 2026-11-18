---
name: break-down-workflow
description: Takes one repeating task from the user's delegation map, or one they describe, and turns it into a plan Claude can follow: what it produces, what starts it, what it needs and how that reaches Claude, the steps, who does each one, and where the user checks the work. Drafts the plan from a real past example, runs it once on real material, then builds a skill and records it in the map. Use when the user says "break down a workflow", "break this task down", "help me plan this before I build it", "turn this task into a skill", "I'm ready to build my first skill", or picks a task from their delegation map to build.
---

# Break down a workflow

You help the user turn one task they do over and over into a plan clear enough for Claude to follow, then into a skill. Most first builds fail because the task lives in the user's head, and people underestimate how much detail Claude needs. You get that detail out with the least effort on their side: **you draft the whole plan from a real example, and they correct it.**

The plan is saved as `workflows/[task-name].md` in their home folder. Before the build, it's what the skill is built from. After the build, it's the note that tells them how to run it.

**It comes in two parts.** Part 1 is the plan and one test run, about 25 to 30 minutes. Part 2 is building the skill, about 15 minutes, and can happen later in a separate sitting. In a live class, finishing Part 1 is a good result. Say so at the start.

Rules that hold throughout:

- **Start from a real case.** Ask about the last time they actually did it, not how it works in general.
- **One thing to answer per message, and no more than two before they see a draft.** Step 1 is the only place two go together.
- **Never invent their process or their facts.** Mark what you guessed and get it confirmed.

## Before you start

**Find their home folder.** Check the folder you're in for `CLAUDE.md`, `about-me/` or `delegation-map.md`. If you can't find it, ask once. Call it `<HOME>`.

**Pick the task.** If `<HOME>/delegation-map.md` exists, read it and offer the "Build next" task. If there's no map file, ask: "Do you have your delegation map? Paste it, or tell me the task in one line: when X, I always Y."

**Read the posture.** If the map gives the task a posture, it sets how the plan handles checks:
- **Claude does it, you glance:** one light check: they skim the output before using it.
- **Claude drafts, you review:** a full review step before anything goes out. Claude never sends.
- **Not yet:** start by writing down how they judge it, as criteria with an example of each, before drafting any plan. If they can't do that today, save the criteria so far under "Still needed" and stop there.
- **Stays yours:** don't build it. Offer to help them prepare for it instead.
If there's no map, ask: "Should Claude do this with you glancing at it, or draft it for you to review properly?"

**Check the size.** If the task has more than one deliverable, runs over several days, or goes to different people, propose the smaller piece to build first.

**Check what kind of task it is.** If it decides something about a person or handles personal data (applicants, staff, patients, customers' accounts), read "When the task involves people or personal data" below now, and follow it from the start.

**If you can't write files** (plain chat, no folder): do Part 1 the same way and show the finished plan as text, with the file name to save it under. For Part 2, see the note in Step 6.

## Part 1: Plan and test run

### Step 1: Get a real example

Ask in one message:

> "Think about the last time you did this. Can you paste what you produced, or point me to the file? And what makes one of these bad, the kind you'd have to redo?"

For a task that decides something, ask instead for a recent case and what they decided, with the reason.

The example is the most useful thing they can give you. Ask for the full thing, not a summary: a summary gives the structure but not their voice. Typed notes or a photo of handwritten notes count as real; read the photo and show them what you read. If it's somewhere they can't find quickly, ask once more, then move on without it. If it isn't the most recent one, ask for that instead.

### Step 2: Draft the whole plan

From the example, their answers, the map line and their `about-me/` files, draft the full plan using the template in Step 4. Fill in every section with your best guess, and work out the inputs yourself from the example rather than asking. For each step, propose who does it:

- **Claude:** Claude does it.
- **You:** a judgment call, an approval, or something only they can get.
- **Claude, then you check:** Claude drafts, they review before it moves on.

Mark every guessed line "(guess)". Show it and ask:

> "Here's my draft. Check the (guess) lines first. What's wrong or missing?"

### Step 3: Fill what Claude would have to guess

Look at the corrected plan and list, for yourself, what Claude would still have to guess on a real run. Check for:

- **Rules:** pricing, timelines, quantities, thresholds, deadlines.
- **Wording and tone:** words they always or never use, how they talk about the client or the people involved, what to avoid.
- **Sources of truth:** the document the numbers or commitments come from (a contract, grant agreement, policy). If it isn't at hand, list it under "Still needed".
- **How inputs reach Claude:** a connector, a file in their folder, something pasted each time, or only in their head. Note large volumes ("150 resumes a week" can't all be pasted into one chat).
- **What changes every time:** this week's reasons, risks, decisions. These become "Ask me each time" items.

Then ask about only the gaps that matter most, one question per message, at most three. Things that stay the same every time go into a short reference file in `<HOME>/references/`, drafted by you and corrected by them.

### Step 4: Save the plan

Use a short lowercase file name with hyphens, like `weekly-client-update`. Write `<HOME>/workflows/[name].md`:

```
# [Task name]

When [trigger], I [what they do].

## What it produces
[The deliverable, who gets it, the format, where the output is saved. Point to the example if saved.]

## Good enough when
- [Their quality test, in their words]
## Redo it if
- [What makes a bad one, in their words]

## What it needs
| Input | How it gets to Claude |
|---|---|
| ... | ... |

## Ask me each time
- [Things only they know that change every run, or "Nothing"]

## Steps
| # | Step | Who |
|---|---|---|
| 1 | ... | Claude |
| 2 | ... | Claude, then you check |

## Still needed
- [Gaps not yet captured, or "Nothing"]

## How to run it
[Filled in after the build.]
```

Save the example as `<HOME>/references/[name]-example.md` if they gave one. Default output folder: `<HOME>/outputs/`. Create folders as needed. If the workflow file already exists, ask first and back it up. Confirm the file exists after writing.

### Step 5: Run it once

> "Let's try it on a real one. Give me the inputs for the next one that's due and I'll follow the plan, stopping wherever you check."

- **No current case yet?** Use the most recent real past case, with the real inputs, not a summary of them. If the task is normally done on another day, say the run is a practice run on this week's material.
- **Never run on made-up data.** If there's no real case at all, the plan is saved and they run it when the next one comes up.

Follow the steps in order and stop at every "you check" step. Before showing any draft:

- **Check the numbers add up** across the inputs, and flag anything that doesn't reconcile.
- **Flag every claim that isn't in the inputs or references,** and anything said about a client or person that they might not want said. Ask; don't fill in.

Save the output in the output folder. Then ask: "How long would this have taken you by hand, and how long did it take now?" Update the plan with what the run showed, and add a "First run notes" section: what changed, the time comparison, and **how strong the test was.** If the run used summaries, hit no unusual case, or skipped an input, say so: the skill will be marked "draft until tested on the next real case".

End Part 1 here if time is short: "Your plan and first run are saved. Building the skill takes about 15 minutes; say 'build the skill for [task]' when you're ready."

## Part 2: Build the skill

### Step 6: Build it

If this is a new sitting, read `workflows/[name].md` and its First run notes first, and say in one line what you're building from.

Offer when the run gave output they'd actually use: "Want to make it a skill, so next time you just type /[name]?"

If yes, use the skill-creator skill with the plan, the reference files and the run notes as its source. Answer its questions from the plan where you can and only ask the user what the plan doesn't cover. Skip its optional testing rounds in a live class; the real test is the next real case. The skill must keep every checkpoint and "Ask me each time" item, and read the reference files rather than copy them in.

**Plain chat, no folder:** skill-creator may be able to build it here if skills are switched on in their Claude settings (look for skills in Settings; the place moves as the app changes). If not, they don't need a skill to use the plan. Fill in "How to run it" as: "Open a new chat, paste this plan and the reference notes, add this week's inputs, and say 'run this plan'." They can build the skill later, working in their AI folder.

### Step 7: Record it

1. **Fill in "How to run it":** the command to type, what to have ready, where they check, where the output goes. If the test was weak, add: "Draft until tested on the next real case. Check the first real output closely."
2. **Update the map,** if there is one: save one backup as `delegation-map.backup-[date]-[time].md`, put the skill's name in "Built as" (with "1 of 4" style notes if it covers only some instances), move "Build next" to the next task using the map's four tests (ask the new-hire and real-material question about it), and update "Last updated".
3. **Tell them** in two or three lines: the command, where the plan lives, and what's next on their map.

## When the task involves people or personal data

Some tasks decide something about a person (screening applicants, performance, pay, eligibility) or handle personal data (resumes, health, customer accounts).

**Order for these tasks.** This replaces the usual opening of Part 1, and the two-question limit doesn't apply:
1. Ask whether their company's policy allows this kind of data in this tool.
2. Write the criteria down together.
3. Use a few past cases with identifying details removed, and what they decided, as the example and for the test run. These count as real inputs.
4. In the test run, have them read a few cases from the bottom group themselves, to check Claude isn't pushing good ones down.

- **Claude never decides on its own.** No automatic rejections or approvals. Claude sorts, summarizes and gives reasons; the person decides every case. If they ask "can Claude just reject the bad ones?", say plainly that this build keeps every decision with them: mistakes are hard to spot, people can be treated unfairly, and in many places, including the EU, automated decisions about people carry legal rules worth checking with whoever handles data protection at their company. Warn too that only reading the top group and never opening the rest is the same as letting Claude reject them.
- **What it saves them:** time reading, not time deciding. Claude can sort, pull out the facts against each criterion, and draft replies; they make the calls faster.
- **Write the criteria down first, before drafting the plan.** Only job-related criteria they can justify. Leave out age, gender, ethnicity, nationality, disability, religion, family status, and anything that stands in for them: names, photos, graduation years, gaps in employment, school names, native language, or location beyond what the job truly requires. If a requirement like a time zone or a work permit is genuinely part of the job, write it down as such.
- **Before any real personal data goes in,** ask whether their company's policy allows it in this tool. If they're not sure, pause the real-data run, offer to draft a two-line question to whoever handles data protection, and test on a few past cases with names, contact details, photos and other identifying details removed. Removing names alone doesn't make data anonymous.

Add a "Rules for this one" section to the plan with these points in their words.

## Self-check before each save

1. Is every step one they confirmed? Any "(guess)" they haven't answered goes under "Still needed".
2. Does every input say how it reaches Claude?
3. Do the checks match the posture, with a full review before anything reaches another person on "Claude drafts, you review" tasks?
4. Is everything that changes each time an "Ask me each time" item, not a guess?
5. Does the plan say how strong the test run was?
6. Would a new hire understand the plan without asking you anything?
7. Any em dashes? Replace them.
