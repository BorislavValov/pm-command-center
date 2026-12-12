---
name: today
description: "Show what I should focus on today based on vault context. Do NOT create or modify any files, except tagging `#focus` after I pick items."
disable-model-invocation: true
---

<!-- Generated from .claude/commands/today.md by scripts/build-plugin.sh. Edit that file, not this one. -->

Show what I should focus on today based on vault context. Do NOT create or modify any files, except tagging `#focus` after I pick items.

## Instructions

1. **Determine today's date** (YYYY-MM-DD format).

2. **Read all `#focus` tasks across the vault** (`grep -rn "#focus" --include="*.md" .` excluding `Templates/`). These are tasks the user has already promoted as today's focus.
   - Surface them at the very top of the briefing under a **"Today's Focus"** header, *before* High/Medium/Carry Forward.
   - For each: brief description, source file, why it matters, links to people/projects.
   - If there are 0 focus tasks: after presenting the briefing, prompt the user to pick 1-3 from High Priority and tag them `#focus` at their canonical source.
   - If there are more than 3 focus tasks: warn that the day looks over-committed and suggest narrowing.

3. **Read today's daily note** from `01-Daily/YYYY-MM-DD.md` (if it exists):
   - The `## Focus Today` section is a live query that renders any `#focus`-tagged tasks (covered in step 2 above)
   - Check the `## End of Day Summary` (should be empty if the day hasn't wrapped up)

4. **Read yesterday's daily note** (or the most recent prior daily note):
   - Check `## End of Day Summary` for carry-forward items

5. **Read active project files** in `02-Projects/`:
   - Check `## Current Focus` for active workstreams
   - Check `## Risks & Blockers` for anything urgent or time-sensitive
   - Check `## Log` for recent entries (last 3-5 days) to understand momentum

6. **Scan for upcoming deadlines**:
   - Search for `[due::` fields with dates within the next 7 days across the vault
   - Flag anything overdue or due today

7. **Check recent inbox items** in `00-Inbox/` (last 3 days):
   - Look for unprocessed items that may need attention

8. **Check Goals.md** for any active goals that need progress today.

9. **Present a prioritized focus list** organized as:
   - **Today's Focus** (from step 2): tasks already tagged `#focus`
   - **High Priority**: Urgent, time-sensitive, or blocking items (deadlines, carry-forwards, blockers to unblock)
   - **Medium Priority**: Important but not urgent (project progress, reviews, follow-ups)
   - **Carry Forward / Watch**: Items to keep an eye on but not necessarily act on today

   **Format every work item as a numbered list.** Use a single continuous numbering scheme across all sections (1, 2, 3, ...) so each item has a unique number across the whole briefing. The user references items by number when picking `#focus` ("put focus on 1, 3, 5"), so numbers must not repeat across sections.

   For each item, include:
   - A brief description of what needs to happen
   - Why it matters or what it unblocks
   - Links to relevant people, projects, or meetings using `[[wikilinks]]`

10. **At the end of the briefing, ask which numbers to tag `#focus`.** Do not pre-recommend a set; just prompt for the numbers. Once the user replies, tag those tasks with `#focus` at their canonical source.

11. **Keep the response conversational and concise.** This is a quick morning briefing, not a report. No YAML, no new files, no commits. Just tell me what to focus on.

$ARGUMENTS
