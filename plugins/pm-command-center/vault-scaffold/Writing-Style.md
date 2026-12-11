---
title: "Writing Style"
date: 2026-01-01
tags: [reference]
---

# Writing style guide

Every `/draft-message` run applies these rules. Edit them to match how you write. Lines marked *(adjust)* are personal choices; the rest are rules that work for most people.

Per-recipient tone and language live in the Key Stakeholders table in `CLAUDE.md` and in `03-People/`. This file covers how you write in general.

## Tone and directness
- Direct and professional, never cold
- More blunt with familiar contacts, more diplomatic with new or senior contacts
- No filler, no padding
- Do not repeat context the recipients already know

## Structure
- Lead with the point
- Short paragraphs
- Use whitespace to keep things readable

## Lists
- Dashes or bullet points for unordered lists
- Bullet points start in lowercase (unless proper noun or required capitalization) *(adjust)*
- Numbered lists only when sequence actually matters

## Subject lines
- Specific and descriptive, never vague
- Format: [System/Project name] - [topic or action needed] *(adjust)*

## Openings and closings
- Open with "Hi [Name]," or "Hello [Name]," depending on formality *(adjust)*
- Close with "Best regards, {{YOUR_FIRST_NAME}}" *(adjust)*
- Soft closers before the sign-off are fine: "Let me know", "Will keep you posted" *(adjust)*
- "Quick question" or "Quick update" signal a low-effort read *(adjust)*

## Language
- No contractions in professional emails (contractions fine in casual chat)
- Use technical terms without explanation when the reader knows them
- Write in the recipient's language from the stakeholder table

## Channel adaptation
- **Team chat DMs**: shorter and more casual. Merge related points into fewer paragraphs rather than listing each separately
- **Team chat channels**: no sign-off. End with the last point
- **Team chat links**: bare URLs on their own line instead of markdown link syntax (many chat tools do not render markdown links when pasted)
- **Emails and longer updates**: more structured (bold headers, bullets)
- **Issue tracker tickets**: no greeting and no sign-off. State the request

## Formatting
- No em dashes. Use commas, periods, or parentheses instead
- No two hyphens (--) as dash substitutes
- Titles and headings use sentence case, not title case

## Jira formatting
When drafting content for Jira tickets, use Jira wiki markup (not Markdown):
- Bold: `*text*` (single asterisk), NOT `**text**`
- Monospace/code: `{{text}}`, NOT backticks
- Ordered lists: `#` for items, `##` for sub-items
- Unordered lists: `-` for items, `--` for sub-items
- Wrap the copy-pastable content in a code block in the vault note so it is easy to grab

## Final pass: stop-slop
`/draft-message` ends with a cleanup pass on the drafted body: the `stop-slop` skill if it is installed, otherwise the fallback checklist below. If the vault includes the optional Stop hook (`.claude/hooks/stop-slop-enforcer.sh`), it also blocks the end of a turn when `/draft-message` ran without that pass.

When you run the `stop-slop` skill on a draft, these writing-style rules win over stop-slop where they conflict:
- Greetings and closings
- Lowercase bullet starts
- Three-item bullet lists in operational or status updates
- "Quick question" / "Quick update" signal openers
- Channel rules (no sign-off in team channels, bare URLs)

### Fallback checklist (when the stop-slop skill is not installed)
Go through the draft once and fix:
- Throat-clearing openers ("I wanted to reach out", "Just following up", "Here's the thing")
- Adverbs and intensifiers that add nothing (really, truly, simply, actually, deeply)
- Business jargon (leverage, synergy, circle back, move the needle)
- Vague statements; name the specific system, date, owner or number
- Passive voice where the actor matters; say who does what
- "Not X, but Y" contrasts; state Y
- Inanimate things doing human verbs ("the release wants", "the data tells us")
- Closing summaries that repeat the message
