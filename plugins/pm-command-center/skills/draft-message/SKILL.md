---
name: draft-message
description: "Draft an email or chat message following stakeholder-specific communication rules."
disable-model-invocation: true
---

<!-- Generated from .claude/commands/draft-message.md by scripts/build-plugin.sh. Edit that file, not this one. -->

Draft an email or chat message following stakeholder-specific communication rules.

## Instructions

1. Identify the recipient and look up their preferences, in this order:
   - The **Key Stakeholders** table in the vault manual (role, communication style, language)
   - The **Communication Rules** section in the vault manual
   - The recipient's note in `03-People/` (`## About` and `## Notes` hold style, language and past interactions)
   - If the recipient is in none of these, ask me for their role, tone and language before drafting, and offer to create a `03-People/` note for them
   - Internal comms: write in the recipient's language from the stakeholder table
   - External comms: use the external language set in the vault manual

2. Gather context from the vault:
   - Read relevant project notes in `02-Projects/`
   - Check recent daily notes and meeting notes for context
   - Review any existing drafts in `05-Comms/`

3. Draft the message following `Writing-Style.md` in the vault root. Always:
   - Never use em dashes (the long dash character). Use commas, periods, or parentheses instead.
   - Professional but warm, solution-oriented, diplomatic
   - Adapt to the channel (email, team chat, issue tracker) as described in `Writing-Style.md`
   - Format ready to copy-paste into the target tool
   - **For Jira tickets**: Use Jira wiki markup, NOT Markdown. Bold: `*text*` (single asterisk). Monospace: `{{text}}`. Ordered lists: `#` / `##`. Unordered lists: `-` / `--`. Wrap the copy-pastable content in a code block in the vault note.

4. Re-check the draft with the stop-slop pass.
   - If the `stop-slop` skill is installed, invoke it on the drafted body. Apply its rules to message content: kill adverbs, throat-clearing, false agency, vague declaratives, passive voice, business jargon.
   - If it is not installed, run the fallback checklist at the end of `Writing-Style.md` instead.
   - `Writing-Style.md` rules take precedence where they conflict (for example: greetings and closings, lowercase bullet starts, three-item bullet lists in status updates, signal openers like "Quick question", channel rules such as no sign-off in team chat).
   - If stop-slop flags something covered by an explicit writing-style rule, ignore it. If it flags something the writing style does not address, apply the fix.

5. Save the draft in `05-Comms/`:
   - File name: `05-Comms/YYYY-MM-DD-brief-subject.md`
   - Use the template from `Templates/Comms.md`
   - Fill in the `to`, `channel`, and `## Context` fields

6. Update today's daily note with a log entry about the drafted message.

7. Present the draft for review and approval. Never send anything yourself.

