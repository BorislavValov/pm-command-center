---
name: weekly-summary
description: "Generate the weekly summary from daily notes, meeting notes, and project updates."
disable-model-invocation: true
---

<!-- Generated from .claude/commands/weekly-summary.md by scripts/build-plugin.sh. Edit that file, not this one. -->

Generate the weekly summary from daily notes, meeting notes, and project updates.

## Instructions

1. Determine the current week number and date range (Monday to Friday).

2. Read all daily notes from `01-Daily/` for the current week.
   - Collect all log entries and action items

3. Read all meeting notes from `04-Meetings/` for the current week.

4. Read current project notes from `02-Projects/` for recent log entries.

5. Create the weekly summary at `06-Weekly/YYYY-Wxx.md`:
   - Use the template from `Templates/Weekly Summary.md`
   - Replace `{{week-number}}` and `{{date}}` with the correct values

6. Fill in each section:
   - **Highlights**: Key accomplishments across all projects
   - **By Project**: One heading per active project (`### [[02-Projects/ProjectName]]`), using the project list in the vault manual and the files in `02-Projects/`. Skip projects with no activity this week, or note "no change".
   - **Action Items (Open)**: Use the Dataview TASK query from the template (scoped to this week's meeting notes). Replace `{{monday-date}}` and `{{friday-date}}` with the actual week dates.
   - **Blockers & Risks**: List active `#blocker` items
   - **Next Week Focus**: Based on open items and upcoming deadlines

7. Use `[[wikilinks]]` to link to people, projects, and meetings throughout.

8. Present the draft for review before finalizing.

9. **Commit (if enabled):**
   - Read the `## Version Control` section of the vault manual
   - If auto-commit is true, commit every change in the vault with the message "weekly: YYYY-Wxx" (e.g. `weekly: 2026-W08`)
   - If auto-push is also true, push that commit to the vault's remote and confirm it succeeded

