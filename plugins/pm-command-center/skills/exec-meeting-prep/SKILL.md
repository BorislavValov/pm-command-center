---
name: exec-meeting-prep
description: "Prepare talking points for a meeting with a senior stakeholder (CTO, VP, director, your manager). Respond in chat only. Do NOT create or modify any files."
disable-model-invocation: true
---

<!-- Generated from .claude/commands/exec-meeting-prep.md by scripts/build-plugin.sh. Edit that file, not this one. -->

Prepare talking points for a meeting with a senior stakeholder (CTO, VP, director, your manager). Respond in chat only. Do NOT create or modify any files.

Usage: `/pm-command-center:exec-meeting-prep <person name>` (for example `/pm-command-center:exec-meeting-prep Sam Lee`). If no name is given, use the most senior person in the Key Stakeholders table in the vault manual and say which one you picked.

## Instructions

1. **Determine today's date** (YYYY-MM-DD format).

2. **Identify the stakeholder** from the arguments. Look them up in the Key Stakeholders table in the vault manual for role, communication style and language. Below, "the stakeholder" means this person.

3. **Read all active project files** in `02-Projects/` (every file with `status: active`, plus the project list in the vault manual):
   - For each: note current status, recent log entries (last 5-7 days), risks, blockers, and pending decisions

4. **Read the stakeholder's people file** at `03-People/<Name>.md`:
   - Note their role, communication preferences, and recent interactions
   - Check for any pending items or context from previous meetings

5. **Read the last 2-3 meeting notes involving the stakeholder** from `04-Meetings/` (files whose name or `attendees` field includes them):
   - Identify decisions they made or delegated
   - Note any follow-ups or commitments from those meetings
   - Check what was discussed last time to avoid repeating resolved topics

6. **Read today's daily note** (`01-Daily/YYYY-MM-DD.md`) and the previous 2-3 daily notes:
   - Look for escalation items, decisions taken, or anything flagged for the stakeholder
   - Note any updates since the last meeting with them

7. **Search for blockers and escalations** across the vault:
   - Search for `#blocker` tags across all project and inbox files
   - Search for items mentioning "escalat" or the stakeholder's name in recent notes
   - Flag anything that needs a decision at their level

8. **Search for open decisions and waiting items**:
   - Search for `#decision` and `#waiting-on` tags
   - Identify decisions that are pending or need the stakeholder's input
   - Note any decisions they made previously that now have updates

9. **Check `00-Inbox/`** for any recent unprocessed content that is relevant to the stakeholder's scope (cross-project, strategic, regulatory, infrastructure, budget).

10. **Search for open tasks** mentioning the stakeholder or topics in their scope:
    - Find unchecked tasks (`- [ ]`) related to escalations, decisions they own, or cross-project coordination

11. **Present the meeting prep** organized as follows:

    **Topics to Raise** (prioritized, max 3-4):
    - For each topic: lead with the conclusion or ask
    - State what happened, what the blocker/decision is, and what you need from them
    - Flag the urgency level (needs decision now, FYI, or can wait)

    **Status Updates** (brief, only if noteworthy):
    - Project progress worth mentioning (positive or concerning)
    - Keep these to 1-2 sentences each; senior stakeholders don't need granular details

    **Follow-ups from Last Meeting**:
    - Decisions they made or delegated: what's the outcome?
    - Commitments from either side: are they done?

    **Do NOT Bring Up** (optional):
    - Topics that are too granular for their level, to help the user stay focused

12. **Communication style reminder**: restate the stakeholder's preferred style from the vault manual or their people note in one line, and structure the prep so the user can mirror it in the meeting.

13. **Keep the response conversational and scannable.** Use bullet points, bold labels, and `[[wikilinks]]` to reference source notes. This is a quick prep, not a report. No YAML, no file creation, no commits.

