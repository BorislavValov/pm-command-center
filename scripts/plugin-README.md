# PM Command Center

Slash commands for project managers who keep their work in an Obsidian vault. Paste in emails and meeting notes, and the commands file tasks, decisions and blockers into linked notes, draft messages in each stakeholder's tone and language, and write your end-of-day and weekly summaries.

## Getting started

Install the plugin in Claude Code:

```bash
claude plugin marketplace add BorislavValov/pm-command-center
claude plugin install pm-command-center@pm-command-center
```

Then open a terminal in the folder you want as your vault (an empty folder is fine), start Claude Code, and run `/pm-command-center:setup`. If the vault structure is missing, setup copies it in. It asks before replacing any file that already exists. It then asks about you, your projects and your stakeholders, and fills in the notes. Afterwards, open the folder in Obsidian and install the Dataview and Tasks community plugins.

You need Obsidian with the Dataview and Tasks community plugins. `git` is needed only if you turn on auto-commit.

## Commands

Every command starts with `/pm-command-center:`. None of them runs unless you call it.

| Command | What it does | Writes to the vault |
|---|---|---|
| `setup` | Copies the vault structure, interviews you, fills in the manuals and first notes | Yes |
| `today` | Morning briefing as one numbered list | Only `#focus` tags you choose |
| `process-inbox` | Files pasted emails and meeting notes into linked notes | Yes, can commit |
| `draft-message` | Drafts a message in the recipient's style and saves it. Never sends it | Yes |
| `standup-prep` | Questions and follow-ups for each team member | No |
| `exec-meeting-prep` | Preparation for a meeting with a senior stakeholder | No |
| `daily-note` | Creates or updates today's note | Yes, can commit |
| `eod` | Summarizes the day, removes `#focus` tags, creates the next note | Yes, can commit |
| `weekly-summary` | Writes a weekly note grouped by project | Yes, can commit |

## What this plugin runs, reads and sends

**Your notes and personal data.** The commands read and write Markdown notes in the folder where you run Claude Code. The notes hold whatever you paste in or tell Claude, which usually includes colleagues' names, roles, communication preferences and messages. They stay in that folder until you delete them. The plugin has no server, account or analytics, and its author receives nothing. What Claude reads while running a command becomes part of your Claude session and is handled under the terms of the Claude service you use.

**Git.** Setup asks whether commands may commit (suggested answer: yes) and push (suggested answer: no). With auto-commit on, the four commands marked "can commit" run `git add .` and `git commit`. **`git add .` stages every change under the current folder that git does not ignore**, so use a folder just for this vault. With auto-push on as well, they also run `git push`, which sends your committed notes, including personal data, to the remote you configured. Use a private remote. To change either setting, edit the Version Control section of the vault's `CLAUDE.md`.

**Optional writing skill.** If you have installed the separate [stop-slop](https://github.com/hardikpandya/stop-slop) skill, `draft-message` uses it. Otherwise it uses the checklist in `Writing-Style.md`. This plugin neither bundles nor downloads that skill.

The plugin includes no hooks, scripts or MCP servers, makes no network requests of its own, installs no packages, and does not change Claude's permission settings.

## Left out of the plugin

The [full template](https://github.com/BorislavValov/pm-command-center) has two more parts that this plugin leaves out to keep it simple and local:

- **A Stop hook** that blocks the end of a turn if `draft-message` ran without its cleanup pass. In the plugin, `draft-message` still runs that pass as its last step; nothing enforces it.
- **`triage-email`**, which reads your webmail through Claude in Chrome and files a triage note.

If you want either, clone the template instead of installing the plugin. Both are documented in its README.

## More information

Full documentation and source: https://github.com/BorislavValov/pm-command-center

MIT license. See `LICENSE`.
