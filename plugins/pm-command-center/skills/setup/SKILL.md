---
name: setup
description: "First-run setup: interview the user and fill in the vault manuals, dashboard, first project notes and people notes."
disable-model-invocation: true
---

<!-- Generated from .claude/commands/setup.md by scripts/build-plugin.sh. Edit that file, not this one. -->

First-run setup: interview the user and fill in the vault manuals, dashboard, first project notes and people notes.

Run this once after cloning. It is safe to re-run later to add projects or people: it appends and never deletes existing notes.

## Phase 0: Install the vault structure (plugin only)

This skill ships inside a plugin, so the project you are in may not be a PM Command Center vault yet. Check first, then continue with Phase 1.

1. The vault counts as present when `CLAUDE.md` and the folders `00-Inbox` to `06-Weekly` and `Templates` all exist in the current project directory. If they do, skip to Phase 1.
2. Otherwise tell the user what you are about to copy and into which directory, then copy everything from `${CLAUDE_PLUGIN_ROOT}/vault-scaffold/` into the current project directory, preserving the folder structure (include hidden files such as `.gitkeep`).
3. Drop the `.template` part of three names as you copy them: `CLAUDE.template.md` becomes `CLAUDE.md`, `AGENTS.template.md` becomes `AGENTS.md` and `GEMINI.template.md` becomes `GEMINI.md`. The plugin directory does not accept assistant instruction files under their real names.
4. Never overwrite an existing file silently. For each file that already exists, ask the user whether to keep theirs, replace it, or skip it, and keep theirs by default. Existing folders are merged, not replaced.
5. Say what you copied and what you skipped, then continue with Phase 1.

Note for the rest of this skill: the commands are installed as a plugin, so they are invoked as `/pm-command-center:<name>` (for example `/pm-command-center:today`). The `.claude/commands/` folder from the clonable template does not exist here, and nothing needs to be added to `.claude/settings.json`. The plugin registers no hooks.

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

5. **Version control**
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
   - `{{AUTO_COMMIT}}` and `{{AUTO_PUSH}}` with `true` or `false`
2. **Projects section**: remove the example block and its `*(example, replace me)*` marker. Add one `### Project Name (CODE)` block per project, same fields as the example. Use `[[03-People/Name]]` links for key people.
3. **Key Stakeholders table**: remove the example rows. Add one row per stakeholder.
4. **Communication Rules**: replace the `*(example, adjust)*` rules 2 and 3 with one rule per stakeholder who has a distinctive style (e.g. "**For Sam (CTO)**: formal, concise, lead with the ask"). Keep rules 1 and 4 to 8.
5. **What You Don't Have Access To**: replace the example line with the tools the user named, or remove the example if none.
6. Remove the `FILL IN` HTML comments you have completed. Delete the quoted "Not set up yet?" note at the top. Replace the top `SETUP` comment with `<!-- Keep CLAUDE.md, AGENTS.md and GEMINI.md in sync. /pm-command-center:setup can be re-run to add projects or people. -->`.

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

### Phase 5: Wrap up

1. Report what was written: files changed, notes created, placeholders left unfilled.
2. Remind the user about optional pieces:
   - Install the Dataview, Tasks and (optional) Task Board community plugins in Obsidian if they have not yet
   - Install the `stop-slop` skill for the anti-AI-slop pass on drafts (see README)
   - If auto-commit is on and the folder is not a git repository, run `git init` themselves
3. Suggest the first real step: paste something into `/pm-command-center:process-inbox`, or run `/pm-command-center:today` tomorrow morning.
4. Do not commit during setup. Let the user review the changes first.

$ARGUMENTS
