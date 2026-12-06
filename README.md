# RiftLab Personal AI OS

A personal AI operating system you install as a Claude plugin. It gives Claude a set of skills, two of which run a team of agents. A one-time `/setup-my-context` skill then sets up your identity files so every session knows who you are.

Built for the AI Orchestration for Non-technical operators course at RiftLab.

![RiftLab Personal AI OS architecture](assets/architecture.svg)

## What you get

**Skills** (type `/` to run one, or let Claude reach for it):

- `/aim-coach`: coach any prompt or system instruction into shape
- `/daily-brief`: a morning brief shaped to your role and priorities
- `/meeting-prep`: a strategic brief for any upcoming meeting
- `/humanize`: rewrite AI-sounding text to match your voice
- `/business-coach`: a coach for starting or growing a business, one question at a time, with notes that carry over between sessions
- `/stress-test`: test a decision with real stakes before you commit, in nine steps, ending with a plan, checkpoints, and a date to decide
- `/deep-research`: a four-agent research team that returns verified, cited findings
- `/decision-council`: a board of advisors that pressure-tests a real decision and hands back one recommendation
- `/setup-my-context`: run once after installing to interview you and write your identity files
- `/map-my-work`: find the repeating tasks in your work, rank them by time, and pick the first one to build
- `/break-down-workflow`: turn one task into a plan Claude can follow, test it on a real case, then build it as a skill

**Agents** that power two of the skills: oracle, hermes, athena, and scribe behind `/deep-research`; CMO, CFO, COO, GC, and a challenger behind `/decision-council`.

## Install

Two steps: install the plugin, then run `/setup-my-context`.

### Step 1: Install the plugin

This adds the skills and agents. Nothing in this repo is executed during install; Claude's plugin system reads the plugin and registers its components.

**Claude Desktop (Cowork):** open the Customize menu, go to the Plugins tab. Under Personal plugins, click the "+" button, choose **Add marketplace**, then **Add from a repository**, and paste:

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

The plugin gives Claude capabilities. This step gives Claude *you*. After installing, run `/setup-my-context` (or just say "help me set up my context"). It interviews you and writes your identity files (CLAUDE.md, voice, rules) into a folder you pick (suggested `~/intelligence/`). Launch Claude from inside that folder and your context loads automatically.

## Where things run

The everyday skills (`/aim-coach`, `/daily-brief`, `/meeting-prep`, `/humanize`, `/business-coach`, `/stress-test`) run everywhere, including Cowork. `/deep-research` and `/decision-council` run a live agent team. Use the Code tab or the CLI for those two.

## License

MIT. Open for anyone to install, use, and adapt.

## Built by

Sash Mohapatra. I build and teach AI-native work at RiftLab. This plugin runs the way I actually work: Claude in the terminal, directing a set of skills and a team of agents.

- RiftLab: https://riftlab.ai
- What I build: https://buildwithsash.com
