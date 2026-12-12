---
name: daily-note
description: "Create or update today's daily note."
disable-model-invocation: true
---

<!-- Generated from .claude/commands/daily-note.md by scripts/build-plugin.sh. Edit that file, not this one. -->

Create or update today's daily note.

## Instructions

1. Determine today's date in ISO format (YYYY-MM-DD).

2. Check if today's daily note exists at `01-Daily/YYYY-MM-DD.md`.

3. If it does NOT exist, create it:
   - Use the template from `Templates/Daily Note.md`
   - Replace `{{date}}` with today's date
   - The `## My Open Tasks` section uses a live query that automatically shows all open tasks across the vault; no manual task copying needed
   - Leave `## Focus Today` as the bare query block. The user picks focus items during `/pm-command-center:today`.

4. If it already exists, update it:
   - Append a new entry under `## Log` with the current time:
     ```markdown
     ### HH:MM - Entry Title
     Content here. Links to [[relevant notes]].
     ```
   - Do NOT overwrite existing content

5. If I ask for an end-of-day summary, fill in the `## End of Day Summary` section:
   - Summarize what was accomplished
   - Link to project notes, meetings, and people involved

6. Always link to relevant `[[02-Projects/...]]`, `[[03-People/...]]`, and `[[04-Meetings/...]]` notes.

7. **Commit (if enabled):**
   - Read the `## Version Control` section of the vault manual
   - If auto-commit is true, commit every change in the vault with the message "daily: YYYY-MM-DD" (today's actual date)
   - If auto-push is also true, push that commit to the vault's remote and confirm it succeeded

