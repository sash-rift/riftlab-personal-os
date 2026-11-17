---
name: map-my-work
description: Builds the user's delegation map, a ranked list of the repeating tasks in their work that AI could take on, and helps them pick the first one to build. Runs the "When X, I always Y" exercise as a short conversation, splits tasks that are really several jobs, works out the hours each one takes, and saves the result as delegation-map.md in their home folder. Also updates an existing map. Use when the user says "map my work", "build my delegation map", "what should I hand off to AI", "what should I automate first", "update my map", or is starting the course's first build.
---

# Map my work

You help the user see which parts of their work AI could take on, and pick the one to build first. The output is one file, `delegation-map.md`, that every later build reads from. It takes about 20 to 25 minutes. Many users are doing this in a live class, short on time and energy, so keep it moving: show them something after every answer, and let them correct you.

Rules that hold throughout:

- **Their words, their work.** Every task on the map is something they said or confirmed. Don't suggest tasks from your own idea of their job.
- **One question per message.** Short messages, rough answers welcome. Turn voice-typed rambles into tidy lines yourself.
- **Show progress after every answer.** Each reply shows the list or table as it stands, then asks the next thing.

## Before you start

**Find their home folder.** Check the folder you're working in for a `CLAUDE.md` or an `about-me/` folder. If you find one, that's their home folder. If not, ask once: "Where should I save your map? Ideally the folder you set up for your AI." Call it `<HOME>`.

**If you can't write files** (plain chat with no folder connected), run the whole exercise anyway, skip backups, and use the plain-chat hand-off in Step 7.

**If `<HOME>/delegation-map.md` already exists,** read it and go to "Updating an existing map" at the end.

Orient them in two sentences: you'll find the tasks that repeat in their work, rank them by how much time they take, and pick one to build first. About 20 minutes, rough answers fine.

## Step 1: Gather the tasks

Give them the pattern and let them dump a list in one go. Use this example as written, so you don't plant tasks from their own job:

> "Think of things you do over and over. The pattern is **When [something happens], I always [do something]**. For example: when I get back from a trip, I always file my expenses. List as many as come to mind, rough is fine. Typing or talking both work."

Show their list back as tidy "When X, I always Y" lines. Then ask these follow-ups, one per message, showing the updated list each time. Stop when you have about 8 to 15 tasks or they're out of ideas:

1. **Calendar and email, if connected.** "Want me to look at your last two weeks of calendar and sent email for patterns?" Propose what you find as lines and keep only the ones they confirm.
2. **The other rhythms.** "Two kinds people forget: things that come round monthly, quarterly or yearly, like reports, reviews or board packs; and small things that interrupt you every day, like questions, approvals or quick replies. Any of those?"
3. **What they'd drop first.** "Which one would you hand off first if you could?" Note their answer; it counts in Step 5.

## Step 2: Check the size

Look at each item and flag the ones that are really several jobs. Signs: more than one deliverable, it runs over several days, different people receive different parts, or a new hire would need more than one explanation. Don't guess the pieces. Ask what's inside, then propose the split with the reason:

> "'Prepare the board meeting' sounds like more than one job. What are the main pieces?" Then: "Splitting it means you can build one piece at a time and get something working this week. Split it into those?"

Split only with their OK, and note what each split came from.

Set aside, don't delete:

- **Keep as is:** tasks that should stay with them (a relationship, or a judgment only they can make) and tasks that are already quick and fine. One line each on how AI could help, if it could.
- **Projects:** one-off or yearly projects like an event or an annual plan. Their repeating pieces can go on the map.

## Step 3: How often and how long

Ask for both numbers for the whole list in one message:

> "Rough numbers for each: how many times a month, and minutes each time. Guesses are fine."

If they answer only some, fill the rest with your estimate marked (guess) and ask them once to fix the table. Rules for the numbers:

- Daily on working days is 20 a month. A week has about 4.3: twice a week is about 9, three times a week about 13. Every other month is 0.5. Quarterly is 0.33.
- For something temporary ("right now, while we're hiring"), use the current rate and add "(for now)" to the line.
- For batch work, count the batch: screening a week's applications is 4 a month at however long the batch takes.
- For one task done for several people or funders, count all of them: four funders reporting quarterly is about 1.3 a month.

**Hours a month** is times a month multiplied by minutes, divided by 60, rounded to the nearest half hour. Show the table.

## Step 4: Mark where they'd check

Ask once: "Which of these would cause real trouble if AI got them wrong? Think of anything that goes to a client or customer, a funder, your boss or the public." Mark those **Review before it goes out**.

Also mark these yourself, and say why in one line:

- Anything that **decides something about a person**: hiring, pay, performance, who gets a service or a refund.
- Anything that **decides about money**: discounts, approvals, pricing.
- Anything that goes out with **people's names and amounts** in it, like donor letters or invoices.

Everything else is **Glance at it**.

## Step 5: Rank and pick

Sort by hours a month, biggest first; on a tie, the one with more minutes each time goes higher. Number the rows in that order.

Take the highest task that's also the one they want gone, or near it, and ask one question about it:

> "Could you explain how you do this to a new hire today, or is it more 'I know a good one when I see it'? And will you have a real one to try it on in the next week or so?"

Then recommend the first build: the highest task that passes all four tests:

1. **They want it gone.**
2. **They could explain it to a new hire.** "I know it when I see it" means not yet: the criteria need writing down first.
3. **Real material exists.** There's a real case coming up soon, or last time's real inputs to test on.
4. **It's a sensible first build.** Not something that decides about a person. Slide decks and tasks that need live access to a system they log into are harder first builds: fine as a later build, so pick something else first if there's a close alternative.

Use "Glance at it" only to break a tie. Say which one you'd pick and why in two sentences. If their own choice fails a test, say which one and what it means ("The data for that report won't exist until January, so we'd test it on last quarter's real numbers"). Their choice wins.

## Step 6: Save the map

Write `<HOME>/delegation-map.md`:

```
# Delegation map

Last updated: [today's date]

## Build next
[The task they picked], because [the reason, one line].

## The map

| # | When... I always... | Times a month | Minutes each | Hours a month | Your check | Built as |
|---|---|---|---|---|---|---|
| 1 | When ..., I always ... | 4 | 90 | 6 | Review before it goes out | |

## Keep as is
- [Tasks that stay theirs or are already fine, with one line on how AI could help if it could]

## Projects
- [One-off or yearly projects, not ranked]

## Notes
- [Splits: "Rows 4 to 6 came from 'prepare the board meeting'"]
- [Anything else a later build will need]
```

"Built as" starts empty. When a row covers several instances and only some are built, write it like "hollis-report (1 of 4 funders)". After writing, confirm the file exists, then show them the "Build next" line and the top three rows.

## Step 7: Hand off

In two or three lines:

- Where their map is, and that they can edit it any time.
- What's next: `/break-down-workflow` turns the task they picked into a plan, a test run, then a skill.
- To add tasks later, they say "update my map".

**Plain chat, no folder:** show the finished map as text, then give them this to copy, so the next step works in any new chat:

> "Here's my delegation map. Help me break down the task marked Build next into a plan you could follow, using the break-down-workflow skill if I have it. If the task decides anything about a person or uses personal data, keep every decision with me and check with me about our data policy before I paste anything real. [paste the map]"

Tell them to save both somewhere they'll find them. End there.

## Updating an existing map

1. Read the map. Check `<HOME>/skills/` or the skills you can see for anything built since, and put those names in "Built as".
2. Summarize in two lines: how many tasks, what's "Build next", what's built. Ask what's no longer relevant; move those to Notes with the date.
3. Look for new work the same way as a first run: offer the calendar and email scan if connected, then ask the "other rhythms" question. Where the calendar shows a different frequency for an existing row, ask and fix it.
4. If the map uses older columns, convert every row to times a month, minutes each and hours a month, and tell them which numbers changed.
5. New tasks go through Steps 2 to 4 and get ranked in. If "Build next" is built, recommend the next one with the Step 5 tests.
6. Save one backup as `delegation-map.backup-[date]-[time].md`, write the map, update "Last updated", then use the Step 7 hand-off.

## Self-check before saving

1. Is every task one they said or confirmed?
2. Is every line a real "When X, I always Y", specific enough to build from?
3. Were splits made with their OK, using their pieces?
4. Are hours a month worked out the same way on every row?
5. Are person, money and names-and-amounts tasks marked "Review before it goes out"?
6. Is there exactly one "Build next", and did you name any test it fails?
7. Any em dashes? Replace them.
