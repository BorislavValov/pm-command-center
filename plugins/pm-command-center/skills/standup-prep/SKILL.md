---
name: standup-prep
description: "Prepare talking points for a project's daily standup. Respond in chat only. Do NOT create or modify any files."
disable-model-invocation: true
---

<!-- Generated from .claude/commands/standup-prep.md by scripts/build-plugin.sh. Edit that file, not this one. -->

Prepare talking points for a project's daily standup. Respond in chat only. Do NOT create or modify any files.

Usage: `/pm-command-center:standup-prep <project name>` (for example `/pm-command-center:standup-prep Example Project`). If no project is given and only one project is active, use it. Otherwise ask which project.

## Instructions

1. **Determine today's date** (YYYY-MM-DD format).

2. **Identify the project** from the arguments and read its file at `02-Projects/<Project>.md`:
   - Note `## Current Focus` for active workstreams
   - Note `## Risks & Blockers` for anything unresolved
   - Check `## Log` for recent entries (last 3-5 days) to understand what's been happening
   - Check `## Open Issues` (if present) for standing items
   - Take the standup team from the `## Team` table in the project file. If it is empty, use the "Key people" line for the project in `CLAUDE.md`.

3. **Read the last 2-3 standup meeting notes for this project** from `04-Meetings/` (files matching `*standup*` whose name or `project` field matches the project):
   - Identify what each team member reported last time
   - Note any commitments or follow-ups they mentioned
   - Note any unresolved discussion points

4. **Read the people files** in `03-People/` for each team member:
   - Check for recent interactions or context relevant to the project

5. **Read today's daily note** (`01-Daily/YYYY-MM-DD.md`) if it exists:
   - Look for any log entries or focus items related to the project

6. **Search for open tasks** across the entire vault:
   - Find all unchecked tasks (`- [ ]`) that mention any team member's `@Handle`, the project name, or its short code
   - Note which file each task lives in and when it was created/last updated

7. **Search for blockers and waiting items**:
   - Search for `#blocker` and `#waiting-on` tags across the vault related to the project or team members
   - Flag anything that's been unresolved for more than a few days

8. **Check `00-Inbox/`** for any recent unprocessed content related to the project or team members.

9. **Present the standup prep** organized as follows:

   **For each team member**:
   - **Ask**: Questions to raise based on their last update, open tasks, or blockers
   - **Follow-up**: Items they committed to in previous standups
   - **Open tasks**: Their assigned tasks that are still incomplete

   **From My Side**:
   - Decisions taken since the last standup that the team should know about
   - Progress on PM-side topics (escalations, procurement, coordination with other teams)
   - Updates relevant to specific team members

   **Potentially Forgotten Tasks**:
   - Open tasks related to the project or team members that haven't been mentioned in recent standups
   - Stale items that may need re-evaluation or closure

10. **Keep the response conversational and scannable.** Use bullet points, bold labels, and `[[wikilinks]]` to reference source notes. This is a quick prep, not a report. No YAML, no file creation, no commits.

$ARGUMENTS
