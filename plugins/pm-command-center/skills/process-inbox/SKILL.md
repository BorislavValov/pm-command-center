---
name: process-inbox
description: "Process raw content from inbox (emails, meeting notes, decisions) into structured vault notes."
disable-model-invocation: true
---

<!-- Generated from .claude/commands/process-inbox.md by scripts/build-plugin.sh. Edit that file, not this one. -->

Process raw content from inbox (emails, meeting notes, decisions) into structured vault notes.

## Instructions

1. Read the raw content carefully and identify:
   - Action items -> use format: `- [ ] #action-item @Person - Description [due:: YYYY-MM-DD]`
   - Decisions -> tag with `#decision`
   - Blockers or risks -> tag with `#blocker`
   - People mentioned
   - Projects referenced

2. Create an inbox note in `00-Inbox/` using the template from `Templates/Inbox.md`:
   - File name: `00-Inbox/YYYY-MM-DD-brief-subject.md`
   - Paste the original raw content in the `## Content` section
   - **If the content is a meeting** (step 6 will create a meeting note): Do NOT put action items, decisions, or blockers in the inbox note. Instead, replace the `## Extracted Items` section with a wikilink to the meeting note (e.g., "Extracted items filed in [[04-Meetings/YYYY-MM-DD-meeting-name]]"). The meeting note is the single source of truth for all tasks.
   - **If the content is NOT a meeting** (email, raw notes, etc.): Fill in the `## Extracted Items` section with action items, decisions, and blockers as normal. The inbox note is the single source of truth for these tasks.

3. Update the relevant project note in `02-Projects/`:
   - Append a new log entry under `## Log` with today's date
   - Include key decisions, action items, and status changes
   - Use `[[wikilinks]]` to link to people and meetings

4. Update today's daily note in `01-Daily/`:
   - If it doesn't exist, create it using the template from `Templates/Daily Note.md`
   - Add a log entry under `## Log` with the current time (HH:MM)
   - Reference the inbox item with a wikilink, but do NOT duplicate action item checkboxes into the daily note (they live at their source and are queried automatically via the "My Open Tasks" live query)

5. Create or update people notes in `03-People/` if new context emerges:
   - Use `Templates/Person.md` for new people
   - Add interaction notes under `## Interactions`
   - Update role/preferences if new information is available

6. If the content is meeting notes, also create a meeting note:
   - File: `04-Meetings/YYYY-MM-DD-meeting-name.md`
   - Use the template from `Templates/Meeting Note.md`
   - Fill in attendees (as wikilinks), summary, decisions, and action items
   - **This is the single source of truth** for all action items, decisions, and blockers from this meeting. Do NOT duplicate them into the inbox note (see step 2).

7. Link everything using `[[wikilinks]]`, connecting people, projects, meetings, and daily notes.

8. Report back with a summary of what was filed and any open questions.

9. **Commit (if enabled):**
   - Read the `## Version Control` section of the vault manual
   - If auto-commit is true, commit every change in the vault with the message "inbox: <brief subject>" (e.g. `inbox: team standup notes`)
   - If auto-push is also true, push that commit to the vault's remote and confirm it succeeded

