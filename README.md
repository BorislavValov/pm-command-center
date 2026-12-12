<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/readme-header-dark.png">
    <img alt="PM Command Center" src=".github/assets/readme-header-light.png" width="100%">
  </picture>
</p>

An Obsidian vault for project managers, run by Claude Code slash commands. You paste in emails and meeting notes. Claude files the tasks, decisions and blockers into linked notes, drafts your messages in each stakeholder's tone and language, and writes up your day.

<p align="center">
  <picture>
    <source type="image/webp" srcset=".github/assets/demo.webp">
    <img alt="A CTO asks for a yes or no. /process-inbox files the standup into tasks, /draft-message writes the answer first." src=".github/assets/demo.gif" width="100%">
  </picture>
</p>

It needs no API access to your mail, chat or issue tracker. A software project manager built it and used it daily for about 5 months across 8 projects. This repo holds the system and none of the data from that work.

## A day with it

| When | Command | What you get |
|------|---------|--------------|
| 08:45 | `/today` | A numbered briefing: focus, overdue, due soon, blockers. Answer "focus on 2, 5" and those tasks get `#focus`. |
| 09:10 | `/triage-email` | A triage note from today's webmail, read through Chrome. It never replies to, moves, flags or deletes mail, though opening a message can mark it as read. Template only. |
| 09:25 | `/standup-prep Apollo` | Talking points per team member, plus forgotten tasks. |
| 11:00 | `/process-inbox` | Paste meeting notes. You get a meeting note, tasks, a project log entry and people notes. |
| 14:30 | `/draft-message` | "Tell Sam the release slips two days" comes back as a draft in Sam's tone, saved in `05-Comms/`. |
| 16:00 | `/exec-meeting-prep Sam` | Your top 3 asks, follow-ups, and what to leave out. |
| 18:00 | `/eod` | A day summary and tomorrow's note. Unfinished tasks lose `#focus`. |
| Friday | `/weekly-summary` | The week by project, with open items and blockers. |

Two more: `/setup` interviews you once and fills in the vault, and `/daily-note` creates today's note or adds a log entry.

`/today`, `/standup-prep` and `/exec-meeting-prep` change nothing, apart from the `#focus` tags you pick. `/draft-message` sends nothing. With auto-commit on, `/process-inbox`, `/triage-email`, `/daily-note`, `/eod` and `/weekly-summary` end with a git commit.

## How it works

- **One home per task.** A task stays in the note it came from. The Dashboard and your daily note show it through live [Tasks](https://github.com/obsidian-tasks-group/obsidian-tasks) and [Dataview](https://github.com/blacksmithgu/obsidian-dataview) queries, so you copy nothing forward.
- **`#focus` lasts one day.** You tag 1-3 tasks in the morning, and `/eod` removes the tag from the ones you did not finish.
- **A profile per stakeholder.** A table in `CLAUDE.md` and a note per person in `03-People/` record tone, quirks and language. Your CTO gets a two-line ask, and a colleague gets a message in their own language.
- **Drafts ready to paste.** `/draft-message` ends with [stop-slop](#stop-slop), which strips AI-sounding phrasing. In the template, a `clean-copy` snippet keeps theme colors out of text you copy from Obsidian into email.
- **One manual, three assistants.** `CLAUDE.md`, `AGENTS.md` and `GEMINI.md` carry the same instructions for Claude Code, Codex and Gemini. Claude Code is the most tested of the three.

## Two ways to install

| | Plugin | Template |
|---|--------|----------|
| How | Two commands in Claude Code | Clone this repo |
| Commands | 9, typed as `/pm-command-center:today` | All 10, typed as `/today` |
| `/triage-email` | No | Yes |
| Stop hook that enforces the cleanup pass | No | Yes |
| Updates | Claude Code installs them | Manual |
| Extra requirements | None | bash and `jq` for the hook (`brew install jq` on macOS), [Claude in Chrome](https://code.claude.com/docs/en/chrome) for `/triage-email` |

Both need [Obsidian](https://obsidian.md) with the **Dataview** and **Tasks** community plugins, [Claude Code](https://code.claude.com/docs/en/overview), and `git` if you want auto-commit. The template is the most tested path.

Pick one per folder. With both installed you get each command twice (`/today` and `/pm-command-center:today`).

### Install the plugin

```bash
claude plugin marketplace add BorislavValov/pm-command-center
claude plugin install pm-command-center@pm-command-center
```

1. Open a terminal in the folder you want as your vault (an empty one is fine) and run `claude`.
2. Run `/pm-command-center:setup`. It copies the vault structure in, asks before it replaces a file, then interviews you about your projects and stakeholders.
3. Open the folder in Obsidian and install Dataview and Tasks (step 3 below).

This README uses the short command names. Put `pm-command-center:` in front of each if you installed the plugin.

### Clone the template

1. Clone the repo, or press **Use this template** on GitHub:
   ```bash
   git clone https://github.com/BorislavValov/pm-command-center.git my-vault
   ```
2. In Obsidian, choose **Open folder as vault** and pick the folder.
3. Under Settings, Community plugins, turn off Restricted mode. Use **Browse** to install and enable **Dataview** and **Tasks**, plus **Task Board** if you want a kanban view. Obsidian may say they failed to load until you do, because the repo ships their settings without the plugin code.
4. In a terminal in the vault folder, run `claude`, then `/setup`. It asks about your projects, stakeholders, webmail URL and auto-commit, fills in the manuals and the Dashboard, and offers to delete this repo's own files (`README.md`, `scripts/` and the like).
5. Before you push anywhere, use a **private** remote: your notes will hold real names and work details. A clone carries this repo's history and `origin`, so run `rm -rf .git && git init` first. A repo made with **Use this template** starts with fresh history.

## Vault layout

```
00-Inbox/         raw pasted content and email triage notes
01-Daily/         one note per day
02-Projects/      one running note per project
03-People/        one note per stakeholder (role, tone, language, history)
04-Meetings/      meeting notes, the source of truth for meeting tasks
05-Comms/         drafted messages
06-Weekly/        weekly summaries
Templates/        note templates used by the commands
Dashboard.md      live task views
Goals.md          longer-term #goal items
Writing-Style.md  your writing rules, used by /draft-message
```

## Stop-slop

`/draft-message` ends with a cleanup pass on the draft. It uses the [stop-slop](https://github.com/hardikpandya/stop-slop) skill by Hardik Pandya (MIT) if you have it, and the checklist at the end of `Writing-Style.md` if you don't. `Writing-Style.md` wins where the two disagree. The skill is not bundled. To install it:

```bash
git clone https://github.com/hardikpandya/stop-slop ~/.claude/skills/stop-slop
```

**Template only:** a Stop hook (`.claude/hooks/stop-slop-enforcer.sh`) blocks Claude from ending a turn in which it drafted a message and skipped the pass. Without the skill, the hook blocks once and points Claude to the checklist. To turn it off, remove the `Stop` entry from `.claude/settings.json`.

## Customization

| To change | Where |
|-----------|-------|
| Stakeholders and projects | Re-run `/setup`, or edit the tables in `CLAUDE.md` (and in `AGENTS.md` and `GEMINI.md` if you use those assistants) |
| Writing style | `Writing-Style.md`. Lines marked *(adjust)* are personal preferences. |
| Auto-commit and push | `## Version Control` in `CLAUDE.md` |
| Webmail (template) | `## Email Triage` in `CLAUDE.md`. The steps target Outlook on the web and work for other webmail with the same phases. |
| Commands | Add a markdown file to `.claude/commands/`, and to `.agent/workflows/` for Gemini. `standup-prep` is a good one to copy. |
| Task Board columns and tag colors | The Task Board settings screen in Obsidian |

## For maintainers

`plugins/pm-command-center/` is generated, so edit the sources, run `scripts/build-plugin.sh` and commit the result. The note at the top of `CLAUDE.md` lists the sources and the steps to validate and ship an update.

## Credits

- [stop-slop](https://github.com/hardikpandya/stop-slop) by Hardik Pandya, MIT. Used by `/draft-message` and the template's Stop hook. Not bundled.
- [obsidian-skills](https://github.com/kepano/obsidian-skills) by Steph Ango (kepano), MIT. A recommended companion: Claude skills for Obsidian markdown, Bases and JSON Canvas. Not bundled.
- [Dataview](https://github.com/blacksmithgu/obsidian-dataview), [Tasks](https://github.com/obsidian-tasks-group/obsidian-tasks) and [Task Board](https://github.com/tu2-atmanand/Task-Board) for Obsidian. The repo includes their settings files. You install the plugin code from Obsidian.

## License

MIT. See [LICENSE](LICENSE). Copyright (c) 2026 Borislav Valov.
