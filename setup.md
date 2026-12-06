# This kit is now a Claude plugin

The RiftLab AI OS is no longer installed by running this file. It installs through Claude's plugin system, plus a one-time `/setup-my-context` skill.

If you were told to "follow setup.md," do these two steps instead:

1. **Install the plugin.** See [README.md](README.md) for the steps in the Claude desktop app and in Claude Code. This adds the skills and the agents behind them.
2. **Set up your context.** Run the `/setup-my-context` skill (or say "help me set up my context"). It interviews you, gives you instructions to paste into your Claude account settings, and sets up a home folder for your work.

Why the change: the plugin system installs and updates the skills for you, so the old copy-everything recipe is no longer needed.
