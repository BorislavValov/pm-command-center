---
title: "Week {{week-number}} Summary"
date: {{date}}
tags: [weekly-summary]
---

## Highlights
Key accomplishments this week.

## By Project
<!-- One heading per active project. /weekly-summary fills these in from 02-Projects/. -->
### [[02-Projects/ProjectName]]
- What happened, decisions made, progress

## Action Items (Open)
<!-- Live query from this week's meeting notes -->

```dataview
TASK
FROM "04-Meetings"
WHERE !completed
  AND (contains(text, "#action-item") OR contains(text, "#waiting-on"))
  AND file.day >= date({{monday-date}})
  AND file.day <= date({{friday-date}})
SORT file.day ASC
```

## Blockers & Risks
Current blockers and risks that need attention.

## Next Week Focus
What to prioritize next week.
