---
name: eod
description: "End of day wrap-up: summarize the day, update project files, and create tomorrow's note."
disable-model-invocation: true
---

<!-- Generated from .claude/commands/eod.md by scripts/build-plugin.sh. Edit that file, not this one. -->

End of day wrap-up: summarize the day, update project files, and create tomorrow's note.

## Instructions

1. **Read today's daily note** from `01-Daily/YYYY-MM-DD.md` (use today's date).
   - If it doesn't exist, let me know and stop. There's nothing to wrap up.

2. **Scan for incomplete tasks** across the entire note (all sections):
   - Look for unchecked items: `- [ ]` in `## Focus Today` and `## Log`
   - Note which items remain open, but do NOT copy them into tomorrow's note (the "My Open Tasks" live query handles this automatically)
   - Count `#focus` tasks vault-wide (search every Markdown file for `#focus`, excluding `Templates/`). If more than 3 are still tagged at end of day, mention in the EOD summary that the day looked over-committed.

3. **Fill in the `## End of Day Summary` section** of today's note:
   - Summarize what was accomplished based on completed tasks and log entries
   - Note key decisions, meetings, and communications from the day
   - Keep it concise (3-6 bullet points)
   - Link to relevant `[[02-Projects/...]]`, `[[03-People/...]]`, and `[[04-Meetings/...]]` notes

4. **Strip `#focus` from unfinished tasks across the vault.** This is the "fresh decision tomorrow" rule: focus is a one-day promotion, not a sticky label.
   - Find lines matching unchecked tasks containing `#focus`: search across all `*.md` files (exclude `Templates/`).
   - For each match, remove the ` #focus` token from the task line. Preserve all other tags, inline fields, indentation, and surrounding text.
   - Skip lines where the task is already completed (`- [x]`). Those drop out of queries anyway; leave them as a record.
   - Report which tasks were demoted: file path, line, and task description.

5. **Create tomorrow's daily note** at `01-Daily/YYYY-MM-DD.md` (next business day):
   - Use the template from `Templates/Daily Note.md`
   - Replace `{{date}}` with tomorrow's date
   - The `## My Open Tasks` section uses a live query that automatically shows all open tasks; no manual copying needed
   - Leave `## Focus Today` as the bare query block from the template. Do NOT pre-populate it. The user will tag 1-3 tasks with `#focus` during the morning `/pm-command-center:today` triage.

6. **Update project files** in `02-Projects/`:
   - For each project referenced in today's note, read the project file
   - Append a brief log entry under `## Log` with today's date summarizing what happened
   - Update `## Current Focus` if priorities shifted during the day
   - Update `## Risks & Blockers` if any new `#blocker` items appeared or existing ones were resolved

7. **Present a summary** of everything that was done:
   - What was accomplished today
   - What remains open (shown automatically via the live query in tomorrow's note)
   - Which `#focus` tags were stripped (from step 4)
   - Which project files were updated
   - Any open questions or items that need attention

8. **Commit (if enabled):**
   - Read the `## Version Control` section of the vault manual
   - If auto-commit is true, commit every change in the vault with the message "eod: YYYY-MM-DD" (today's actual date)
   - If auto-push is also true, push that commit to the vault's remote and confirm it succeeded

