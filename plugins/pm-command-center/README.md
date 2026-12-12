# PM Command Center

Slash commands for project managers who keep their work in an Obsidian vault. You paste in emails and meeting notes. Claude files the tasks, decisions and blockers into linked notes, drafts your messages in each stakeholder's tone and language, and writes up your day. It needs no API access to your mail, chat or issue tracker.

## Install

```bash
claude plugin marketplace add BorislavValov/pm-command-center
claude plugin install pm-command-center@pm-command-center
```

1. Open a terminal in the folder you want as your vault (an empty one is fine) and run `claude`.
2. Run `/pm-command-center:setup`. It copies the vault structure in, asks before it replaces a file, then interviews you about your projects and stakeholders.
3. Open the folder in Obsidian, then install and enable the **Dataview** and **Tasks** community plugins.

You need [Obsidian](https://obsidian.md) with those two plugins, and `git` only if you turn on auto-commit.

## A day with it

Every command starts with `/pm-command-center:`.

| When | Command | What you get |
|------|---------|--------------|
| 08:45 | `today` | A numbered briefing: focus, overdue, due soon, blockers. Answer "focus on 2, 5" and those tasks get `#focus`. |
| 09:25 | `standup-prep Apollo` | Talking points per team member, plus forgotten tasks. |
| 11:00 | `process-inbox` | Paste meeting notes. You get a meeting note, tasks, a project log entry and people notes. |
| 14:30 | `draft-message` | "Tell Sam the release slips two days" comes back as a draft in Sam's tone, saved in `05-Comms/`. |
| 16:00 | `exec-meeting-prep Sam` | Your top 3 asks, follow-ups, and what to leave out. |
| 18:00 | `eod` | A day summary and tomorrow's note. Unfinished tasks lose `#focus`. |
| Friday | `weekly-summary` | The week by project, with open items and blockers. |

Two more: `setup` interviews you once and fills in the vault, and `daily-note` creates today's note or adds a log entry.

None of them runs unless you call it. `today`, `standup-prep` and `exec-meeting-prep` change nothing, apart from the `#focus` tags you pick. `draft-message` sends nothing.

## How it works

The vault is a folder of Markdown notes, plus a manual that tells Claude where things go.

- **Filing.** You paste an email or meeting notes. Claude writes the note, pulls out the tasks, decisions and blockers, and links them to the project and the people involved.
- **Tasks.** A task stays in the note it came from. The Dashboard and your daily note find it with live queries, so you copy nothing forward. Each morning you tag 1-3 tasks `#focus`, and `eod` clears the tag from the ones you did not finish.
- **Messages.** The vault records each stakeholder's tone and language. `draft-message` writes to that profile, then runs a cleanup pass that strips AI-sounding phrasing.

## What this plugin runs, reads and sends

**Your notes.** The commands read and write Markdown notes in the folder where you run Claude Code. The notes hold whatever you paste in or tell Claude, which usually includes colleagues' names, roles, communication preferences and messages. They stay in that folder until you delete them. The plugin has no server, account or analytics, and its author receives nothing. What Claude reads while running a command becomes part of your Claude session and is handled under the terms of the Claude service you use.

**Git.** Setup asks whether commands may commit (suggested: yes) and push (suggested: no). With auto-commit on, `process-inbox`, `daily-note`, `eod` and `weekly-summary` run `git add .` and `git commit`. **`git add .` stages every change under the current folder that git does not ignore**, so use a folder just for this vault. With auto-push on as well, they also run `git push`, which sends your notes, personal data included, to the remote you configured. Use a private remote. To change either choice later, edit the Version Control section of the vault manual.

**Optional writing skill.** If you have the separate [stop-slop](https://github.com/hardikpandya/stop-slop) skill (Hardik Pandya, MIT), `draft-message` uses it for the cleanup pass. Otherwise it uses the checklist in `Writing-Style.md`. The plugin neither bundles nor downloads it.

The plugin contains only instructions and note templates. It ships no scripts or servers, makes no network requests of its own, installs no packages, and does not change what Claude is allowed to do.

## Left out of the plugin

The [full template](https://github.com/BorislavValov/pm-command-center) has two more parts, left out here to keep the plugin simple and local:

- **`triage-email`**, which reads your webmail through Claude in Chrome and files a triage note.
- **An enforcement step** that stops Claude from finishing a turn if `draft-message` skipped its cleanup pass. The plugin still runs that pass, but nothing enforces it.

Want either? Clone the template instead. Pick one per folder, or you get each command twice.

## More

Docs, demo and source: https://github.com/BorislavValov/pm-command-center

MIT license. See `LICENSE`.
