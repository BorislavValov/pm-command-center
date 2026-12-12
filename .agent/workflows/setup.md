---
description: "First-run setup: interview the user and fill in the vault manuals, dashboard, first project notes and people notes."
---

Run this once after cloning. This is the Gemini mirror of `.claude/commands/setup.md`; keep them in sync. It is safe to re-run later to add projects or people: it appends and never deletes existing notes.

## Instructions

### Phase 1: Interview

Ask the questions below in small groups (two or three at a time), not as one long form. Accept short answers. Offer the default in brackets and use it if the user skips.

1. **You**
   - Full name (used in the manuals) and first name (used as the task handle, e.g. `@Alex`)
   - Job title [Project Manager]
   - Company or organization name. The user can answer "skip" to keep it out of the files; then write "my company".

2. **Projects** (repeat until the user says done, aim for 1-5)
   - Project name and an optional short code (e.g. "Billing Revamp", "BR")
   - One-line summary
   - Team size and key people (name + role)
   - Current focus (one line)
   - Tools worth noting (optional)

3. **Key stakeholders** (repeat until done; include the people from the projects above who you write to often)
   - Name and role
   - Tone: formal, semi-formal or casual, plus any quirks ("lead with the ask", "bullets only", "likes detail")
   - Language you write to them in [English]

4. **Communication defaults**
   - Language for external comms [English]
   - Sign-off name for emails [first name]
   - Tools you cannot connect to and will paste from (issue tracker, wiki, corporate mail/chat) [none]

5. **Email triage** (only needed for `/triage-email`)
   - Webmail inbox URL, or "skip"

6. **Version control**
   - Should commands auto-commit their changes? [yes]
   - Should they also push? [no]. Pushing only works once the vault has a git remote.

Before writing anything, show a short summary of the answers and ask for a yes to proceed.

### Phase 2: Fill in the manuals

Apply the same edits to `CLAUDE.md`, `AGENTS.md` and `GEMINI.md`. They must stay identical apart from the title line and the "fills this in at end of day" comment.

1. Replace placeholders:
   - `{{YOUR_NAME}}` with the full name
   - `{{YOUR_FIRST_NAME}}` with the first name (no spaces; use `First-Last` if two users could clash)
   - `{{YOUR_ROLE}}` with the job title
   - `{{COMPANY}}` with the company name (or "my company")
   - `{{EXTERNAL_LANGUAGE}}` with the external comms language
   - `{{MAIL_URL}}` with the webmail URL. If skipped, leave the placeholder; `/triage-email` will ask later.
   - `{{AUTO_COMMIT}}` and `{{AUTO_PUSH}}` with `true` or `false`
2. **Projects section**: remove the example block and its `*(example, replace me)*` marker. Add one `### Project Name (CODE)` block per project, same fields as the example. Use `[[03-People/Name]]` links for key people.
3. **Key Stakeholders table**: remove the example rows. Add one row per stakeholder.
4. **Communication Rules**: replace the `*(example, adjust)*` rules 2 and 3 with one rule per stakeholder who has a distinctive style (e.g. "**For Sam (CTO)**: formal, concise, lead with the ask"). Keep rules 1 and 4 to 8.
5. **What You Don't Have Access To**: replace the example line with the tools the user named, or remove the example if none.
6. Remove the `FILL IN` HTML comments you have completed. Delete the two quoted notes at the top ("Not set up yet?" and "Working on the template repository?"). Replace the top `SETUP` comment with `<!-- Keep CLAUDE.md, AGENTS.md and GEMINI.md in sync. /setup can be re-run to add projects or people. -->`.

### Phase 3: Templates, dashboard and style guide

1. In `Templates/Daily Note.md`, replace `{{YOUR_FIRST_NAME}}` with the first name. Leave `{{date}}` alone.
2. In `Dashboard.md`, under `## By Project`, remove the example block and add one block per project in this form:

   ````markdown
   ### [[02-Projects/Project Name]]

   ```tasks
   not done
   path includes 02-Projects/Project Name
   description does not include #goal
   sort by due
   ```
   ````

   Keep the HTML comment that explains how to add more.
3. In `Writing-Style.md`, replace `{{YOUR_FIRST_NAME}}` in the sign-off with the sign-off name. Leave the rest for the user to adjust and tell them so.

### Phase 4: Create first notes

1. For each project, create `02-Projects/<Project Name>.md` from `Templates/Project.md`:
   - Replace `{{project-name}}` and `{{date}}`
   - Fill `## Overview` with the summary, `## Team` with key people as `[[03-People/Name]]` rows, `## Current Focus` with the current focus
   - Skip any project file that already exists and say so
2. For each stakeholder and key person, create `03-People/<Full Name>.md` from `Templates/Person.md`:
   - Replace `{{person-name}}` and `{{date}}`, fill `role`, `organization`, and the `## About` fields (role, team, communication style, preferred language)
   - Mention their projects under `## Notes` with wikilinks
   - Skip any people file that already exists and say so
3. Create today's daily note from `Templates/Daily Note.md` if it does not exist, with one log entry: `### HH:MM - Vault setup` listing the projects and people created.

### Phase 5: Tidy a cloned vault

Skip this phase if `plugins/pm-command-center/` does not exist next to `CLAUDE.md`.

The folder was cloned from the template repository, so it still holds files that belong to the repo, not the vault: `README.md`, `LICENSE`, `plugins/`, `scripts/`, `.github/` and `.claude-plugin/`. They clutter Obsidian's file list, and `plugins/pm-command-center/vault-scaffold/Goals.md` is a second copy of the example goals, so they show up twice on the Dashboard.

1. List those files and folders and ask whether to delete them. Delete them only on a yes. If the user keeps them, mention the duplicate goals once.
2. If `.git` exists and `git remote get-url origin` points at `BorislavValov/pm-command-center`, tell the user the vault still carries the template's history and remote, so a push would go there. Suggest `rm -rf .git && git init` and a private remote of their own. Do not run it yourself.

### Phase 6: Wrap up

1. Report what was written: files changed, notes created, placeholders left unfilled.
2. Remind the user about optional pieces:
   - Install the Dataview, Tasks and (optional) Task Board community plugins in Obsidian if they have not yet
   - Install the `stop-slop` skill for the anti-AI-slop pass on drafts (see README)
   - If auto-commit is on and the folder is not a git repository, run `git init` themselves
3. Suggest the first real step: paste something into `/process-inbox`, or run `/today` tomorrow morning.
4. Do not commit during setup. Let the user review the changes first.

