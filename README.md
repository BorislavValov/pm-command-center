<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/readme-header-dark.png">
    <img alt="PM Command Center" src=".github/assets/readme-header-light.png" width="100%">
  </picture>
</p>

An Obsidian vault template for project managers, driven by Claude Code slash commands. You paste in emails and meeting notes, and the assistant files tasks, decisions and blockers into linked notes, drafts your messages in each stakeholder's preferred tone and language, and wraps up your day.

<p align="center">
  <picture>
    <source type="image/webp" srcset=".github/assets/demo.webp">
    <img alt="A CTO asks for a yes or no. /process-inbox files the standup into tasks, /draft-message writes the answer first." src=".github/assets/demo.gif" width="100%">
  </picture>
</p>

Built and used daily for about 5 months by a software project manager across 8 projects. This repo is the system only, with no data from that work.

## Who it is for

- Project, program and delivery managers who juggle several projects and many stakeholders
- People whose company blocks API integrations with mail, chat or the issue tracker, so everything arrives by copy-paste or through the browser
- Anyone who already likes Obsidian and wants an assistant to do the filing

## A day with it

```
08:45  /today              numbered briefing: focus, overdue, due soon, blockers
                            "focus on 2, 5"  -> those tasks get #focus at their source
09:10  /triage-email        reads today's webmail in Chrome (read-only), files a triage note
09:25  /standup-prep Apollo talking points per team member, forgotten tasks
11:00  /process-inbox       paste meeting notes -> meeting note, tasks, project log, people notes
14:30  /draft-message       "tell Sam the release slips two days" -> draft in Sam's tone,
                            stop-slop pass enforced by a hook, saved in 05-Comms/
16:00  /exec-meeting-prep Sam   top 3 asks, follow-ups, what not to bring up
18:00  /eod                 end-of-day summary, #focus stripped, tomorrow's note, auto-commit
Fri    /weekly-summary      week by project, open items, blockers, next week
```

Your dashboard and daily notes update on their own because they are live queries, not copies.

## Design principles

- **The daily loop.** `/today`, `/process-inbox`, `/triage-email`, `/draft-message`, `/eod`, `/weekly-summary`. Each command that changes files can finish with a git commit (and optional push), so the vault has a full history.
- **Single source of truth for tasks.** A task lives in exactly one note: the meeting, inbox item or project it came from. The Dashboard and the daily note's "My Open Tasks" are live [Tasks](https://github.com/obsidian-tasks-group/obsidian-tasks) and [Dataview](https://github.com/blacksmithgu/obsidian-dataview) queries. Nothing gets copied forward, so nothing goes stale.
- **`#focus` is a one-day flag.** You tag 1-3 tasks in the morning. They show up in Focus Today. `/eod` strips `#focus` from anything unfinished, so every morning starts with a fresh decision instead of a growing pile.
- **Per-stakeholder communication profiles.** A table in `CLAUDE.md` plus a note per person in `03-People/` records tone, quirks and the language you write to them in. Drafts follow it, so your CTO gets a two-line ask and a colleague gets a message in their own language.
- **An anti-AI-slop gate.** A Stop hook blocks the assistant from ending a turn if it drafted a message without running a cleanup pass on it. See [stop-slop](#stop-slop) below.
- **Read-only browser email triage.** For people who cannot connect a mail API, `/triage-email` reads the inbox through Claude in Chrome, the same way you would. It never replies to, moves, flags or deletes messages, though opening one can mark it as read.
- **One manual, three assistants.** `CLAUDE.md`, `AGENTS.md` and `GEMINI.md` are the same instructions for Claude Code, Codex and Gemini. Commands are mirrored in `.claude/commands/` and `.agent/workflows/`.

## Requirements

- [Obsidian](https://obsidian.md)
- Community plugins: **Dataview** and **Tasks** (required), **Task Board** (optional kanban view)
- [Claude Code](https://code.claude.com/docs/en/overview)
- `jq` for the Stop hook (`brew install jq` on macOS)
- `git` if you want auto-commit
- [Claude in Chrome](https://code.claude.com/docs/en/chrome) only for `/triage-email`
- Optional: the [stop-slop](https://github.com/hardikpandya/stop-slop) skill

Codex and Gemini work with the same vault through `AGENTS.md`, `GEMINI.md`, `.codex/` and `.agent/workflows/`. Claude Code is the primary and most tested path.

## Two ways to install

Pick one:

- **Clone the template** ([Quick start](#quick-start-clone-the-template)) for everything: all ten commands, the Stop hook that enforces the stop-slop pass, and `/triage-email`. This is the most tested path.
- **Install the plugin** ([below](#install-as-a-plugin)) for the nine local commands without the hook or `/triage-email`. It sets up any folder as a vault, and Claude Code installs its updates.

Don't use both in the same folder: you would get every command twice (`/today` and `/pm-command-center:today`).

## Install as a plugin

If you would rather not copy the repo, install the commands as a Claude Code plugin named `pm-command-center`. The plugin is a smaller, local-only version: it has every command except `/triage-email`, and no Stop hook (`/draft-message` still runs its cleanup pass, but nothing enforces it). Clone the template if you want those two.

```bash
claude plugin marketplace add BorislavValov/pm-command-center
claude plugin install pm-command-center@pm-command-center
```

Then open a terminal in the folder you want as your vault (an empty folder is fine), run `claude`, and run `/pm-command-center:setup`. If the folder does not have the vault structure yet, setup first copies it in (the manuals, Dashboard, Goals, Writing-Style, Templates and the numbered folders), never overwriting an existing file without asking. Then it runs the same interview as the clone-based setup. You still need to open the folder in Obsidian and install the Dataview and Tasks plugins (see Quick start, step 3).

Plugin commands are prefixed with the plugin name:

| Clone | Plugin |
|-------|--------|
| `/setup`, `/today`, `/eod` | `/pm-command-center:setup`, `/pm-command-center:today`, `/pm-command-center:eod` |
| `/process-inbox` | `/pm-command-center:process-inbox` (`/triage-email` is clone only) |
| `/draft-message`, `/daily-note` | `/pm-command-center:draft-message`, `/pm-command-center:daily-note` |
| `/standup-prep`, `/exec-meeting-prep`, `/weekly-summary` | `/pm-command-center:standup-prep`, `/pm-command-center:exec-meeting-prep`, `/pm-command-center:weekly-summary` |

The table further down and the "A day with it" example use the short names. Add `pm-command-center:` if you installed the plugin.

Requirements for the plugin: Obsidian with Dataview and Tasks, and `git` only if you want auto-commit. It needs no `jq`, bash or Claude in Chrome.

## Quick start (clone the template)

1. Clone the repo, or use it as a GitHub template:
   ```bash
   git clone https://github.com/BorislavValov/pm-command-center.git my-vault
   ```
2. In Obsidian, choose **Open folder as vault** and pick the folder.
3. Settings, Community plugins: turn off Restricted mode, then use **Browse** to install and enable **Dataview**, **Tasks** and optionally **Task Board**. The repo ships only their settings files, not the plugin code, so Obsidian may list them as failing to load until you install them. Installing keeps the settings.
4. In a terminal in the vault folder, run `claude`, then `/setup`. It asks about you, your projects, your stakeholders (tone and language), your webmail URL, and whether to auto-commit and push. Then it fills in the manuals, the Dashboard, and creates your first project and people notes. Last, it offers to delete the files that belong to this repo rather than your vault (`README.md`, `LICENSE`, `plugins/`, `scripts/`, `.github/`, `.claude-plugin/`).
5. Optional: install the stop-slop skill (see below).
6. If you want history, give the vault its own repository with a **private** remote. Your notes will contain real names and work details. A clone still carries this repo's history and its `origin` points here, so run `rm -rf .git && git init` first. A repo created with **Use this template** starts with fresh history; set it to Private when you create it.

## Commands

| Command | What it does | Changes files |
|---------|--------------|---------------|
| `/setup` | Interviews you and fills in `CLAUDE.md`, `AGENTS.md`, `GEMINI.md`, the Dashboard, and first project and people notes | Yes |
| `/today` | Morning briefing as one numbered list; asks which numbers to tag `#focus` | Only `#focus` tags |
| `/process-inbox` | Files pasted content: inbox note or meeting note, tasks, decisions, blockers, project log, people notes | Yes, commits |
| `/triage-email` | Reads today's webmail in Chrome (read-only) and writes one triage note | Yes, commits |
| `/draft-message` | Drafts an email, chat message or ticket in the recipient's style and language, runs the stop-slop pass, saves to `05-Comms/` | Yes |
| `/standup-prep <project>` | Questions and follow-ups per team member, plus forgotten tasks | No |
| `/exec-meeting-prep <person>` | Prep for a senior stakeholder: asks first, status second, follow-ups, what to leave out | No |
| `/daily-note` | Creates today's note or appends a log entry | Yes, commits |
| `/eod` | Day summary, strips `#focus`, creates tomorrow's note, updates project logs | Yes, commits |
| `/weekly-summary` | Weekly note grouped by project with open items and blockers | Yes, commits |

"Commits" means the command runs `git commit` (and `git push` if enabled) when auto-commit is on in `CLAUDE.md`.

## Vault layout

```
00-Inbox/      raw pasted content and email triage notes
01-Daily/      one note per day
02-Projects/   one running note per project
03-People/     one note per stakeholder (role, tone, language, history)
04-Meetings/   meeting notes, the source of truth for meeting tasks
05-Comms/      drafted messages
06-Weekly/     weekly summaries
Templates/     note templates used by the commands
Dashboard.md   live task views
Goals.md       longer-term #goal items
Writing-Style.md   your writing rules, used by /draft-message
```

## Stop-slop

`/draft-message` and the Stop hook in `.claude/hooks/stop-slop-enforcer.sh` use the **stop-slop** skill by Hardik Pandya (MIT): https://github.com/hardikpandya/stop-slop. It is not bundled here. To install it for Claude Code:

```bash
git clone https://github.com/hardikpandya/stop-slop ~/.claude/skills/stop-slop
```

How the hook behaves:

- **With the skill installed:** if `/draft-message` ran in a turn and the stop-slop skill did not run after it, the hook blocks the turn from ending and tells Claude to run it. `Writing-Style.md` wins where the two disagree (greetings, sign-offs, lowercase bullets, channel rules).
- **Without the skill:** the hook still blocks once per drafting turn. The block message tells Claude to use the fallback checklist at the end of `Writing-Style.md` instead. After that one block the turn can end (the hook checks `stop_hook_active` to avoid loops), so nothing gets stuck.
- **To turn it off:** remove the `Stop` entry from `.claude/settings.json`.

The Codex copy in `.codex/` uses the same script. It looks for Claude Code transcript markers, so under Codex it will usually allow the turn without blocking.

## Customization

- **Stakeholders and projects:** re-run `/setup` to add more, or edit the tables in `CLAUDE.md`. Keep `AGENTS.md` and `GEMINI.md` in sync if you use those assistants.
- **Writing style:** edit `Writing-Style.md`. Lines marked *(adjust)* are personal preferences.
- **Auto-commit and push:** the `## Version Control` section of `CLAUDE.md`.
- **Webmail:** the `## Email Triage` section of `CLAUDE.md`. The steps are written for Outlook on the web and work for other webmail with the same phases.
- **New commands:** add a markdown file to `.claude/commands/` (and `.agent/workflows/` for Gemini). Prep commands like `standup-prep` are a good pattern to copy: read-only, chat output, sources linked.
- **Task Board columns and tag colors:** `.obsidian/plugins/task-board/data.json`, or the plugin's settings screen.
- **Clean copy:** the `clean-copy` CSS snippet keeps theme colors out of text you copy from Reading view into email.

## For maintainers

The files in `.claude/commands/` (mirrored in `.agent/workflows/`), `Templates/`, `scripts/plugin-README.md` and the root vault files are the source of truth. `plugins/pm-command-center/` is generated from them by `scripts/build-plugin.sh`. Edit the sources, run the script, and commit the result. Users only receive updates when `version` changes, so bump `PLUGIN_VERSION` in the script and `version` in `.claude-plugin/marketplace.json` together. Check the result with `claude plugin validate plugins/pm-command-center` and `claude plugin validate .`. The same notes sit at the top of `CLAUDE.md` for AI agents working in this repo.

## Credits

- [obsidian-skills](https://github.com/kepano/obsidian-skills) by Steph Ango (kepano), MIT (the link redirects to its current home under the obsidianmd organization). Recommended companion: Claude skills for Obsidian markdown, Bases, JSON Canvas and the Obsidian CLI. Not bundled.
- [stop-slop](https://github.com/hardikpandya/stop-slop) by Hardik Pandya, MIT. Used by `/draft-message` and the Stop hook. Not bundled.
- [Dataview](https://github.com/blacksmithgu/obsidian-dataview), [Tasks](https://github.com/obsidian-tasks-group/obsidian-tasks) and [Task Board](https://github.com/tu2-atmanand/Task-Board) for Obsidian. Their settings files are included; the plugin code is installed from Obsidian's community plugin browser.

## License

MIT. See [LICENSE](LICENSE). Copyright (c) 2026 Borislav Valov.
