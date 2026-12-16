# RiftLab AI OS

An AI operating system for business leaders and founders.

A set of Claude skills for business leaders, founders, and anyone building their own business. It helps you set up an AI operating system for your work: Claude learns who you are and how you work, helps you find the work worth handing to AI and build it, and supports the thinking a leader does every week, from research and decisions to growing a business.

You install it once as a Claude plugin. A one-time `/setup-my-context` interview then teaches Claude about you, so every conversation starts from your context.

![RiftLab AI OS: your context, and five groups of skills built on it](assets/architecture.svg)

## What you get

Type `/` to run a skill, or describe what you want and Claude reaches for the right one.

**Set up your AI OS**
- `/setup-my-context`: interviews you once, gives you the instructions to paste into your Claude account, and sets up a home folder for your work
- `/aim-coach`: coaches any prompt or instruction into shape

**Run your day**
- `/daily-brief`: a morning brief shaped to your role and priorities
- `/whats-new`: a monthly update on what changed in Claude, picked for your work, with things to try and changes to things you already use
- `/meeting-prep`: a strategic brief for any upcoming meeting
- `/humanize`: rewrites AI-sounding text to match your voice

**Hand work to AI**
- `/map-my-work`: finds the repeating tasks in your work, ranks them by time, and picks the first one to build
- `/break-down-workflow`: turns one task into a plan Claude can follow, tests it on a real case, then builds it as a skill
- `/eval-coach`: coaches you through checking a skill or Project: you call each output Pass or Fail, it finds where the Fails cluster and proposes one fix at a time

**Think and decide**
- `/deep-research`: a team of research agents that returns verified, cited findings (runs in Claude Code)
- `/decision-council`: a board of advisors, one each for money, marketing, operations, and legal risk, that weighs a real decision and hands back one recommendation in a plain-language report, with every prompt and advisor memo attached (runs in Claude Code)
- `/stress-test`: tests a decision with real stakes before you commit, in nine steps, ending with a plan, checkpoints, and a date to decide

**Build a business**
- `/business-coach`: coaches you from an idea to first customers, making it pay, and growing, one question at a time, with notes that carry over between sessions

## Install

Two steps: install the plugin, then run `/setup-my-context`.

### Step 1: Install the plugin

This adds the skills and the agents behind them. Nothing in this repo is executed during install; Claude's plugin system reads the plugin and registers its parts.

**Claude desktop app:** open the Customize menu and go to the Plugins tab. Under Personal plugins, click the "+" button, choose **Add marketplace**, then **Add from a repository**, and paste:

```
https://github.com/sash-rift/riftlab-personal-os
```

Then install `riftlab-os` from the marketplace.

**Claude Code (Code tab or terminal):**

```
/plugin marketplace add sash-rift/riftlab-personal-os
/plugin install riftlab-os@riftlab
```

### Step 2: Set up your context

The plugin gives Claude skills. This step gives Claude *you*. Run `/setup-my-context` (or say "help me set up my context"). It interviews you, then:

- gives you a short set of instructions to paste into your Claude account settings, so every conversation knows who you are
- sets up a home folder for your work (suggested `~/intelligence/`), with files Claude Code reads when you work there

## Where things run

Every skill runs in the Claude app and in Claude Code, except two. `/deep-research` and `/decision-council` run a team of agents, so run them in Claude Code (the Code tab in the desktop app, or the terminal).

## License

MIT. Open for anyone to install, use, and adapt.

## Built by

Sash Mohapatra. I build and teach AI-native work at RiftLab. This plugin runs the way I actually work: Claude directing a set of skills and a team of agents.

- RiftLab: https://riftlab.ai
- What I build: https://buildwithsash.com

---

<sub>Other agents: the plugin also includes three older agents, `researcher`, `critical-thinker`, and `coach` (soon to be retired). They stay for now so existing setups keep working. For decisions, use `/stress-test`.</sub>
