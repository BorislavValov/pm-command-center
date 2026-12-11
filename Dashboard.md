---
title: "PM Dashboard"
date: 2026-01-01
tags: [dashboard]
cssclasses: []
---

## Overdue

```tasks
not done
has due date
due before today
description does not include #goal
path does not include Templates
sort by due
group by filename
```

## Due This Week

```tasks
not done
has due date
due after yesterday
due before next week
description does not include #goal
path does not include Templates
sort by due
group by filename
```

## Open Action Items

```tasks
not done
description includes #action-item
description does not include #waiting-on
path does not include Templates
path does not include 01-Daily
sort by due
group by filename
```

## Waiting On

```tasks
not done
description includes #waiting-on
path does not include Templates
path does not include 01-Daily
sort by due
group by filename
```

## Goals

```tasks
not done
description includes #goal
path does not include Templates
sort by due
group by filename
```

## By Project

<!--
  One block per project. /setup writes these for you.
  To add a project by hand, copy the block below and change both the link
  and the "path includes" line to match the file name in 02-Projects/.
  Remove the example block once you have your own.
-->

### [[02-Projects/Example Project]]

```tasks
not done
path includes 02-Projects/Example Project
description does not include #goal
sort by due
```

## Active Blockers

> [!warning] Active blockers across the vault

```dataview
TASK
WHERE !completed AND contains(text, "#blocker") AND !contains(text, "~~")
GROUP BY file.link
```

## Recent Decisions

> [!info] Notes containing decisions (most recent first)

```dataview
LIST
FROM ""
WHERE contains(file.etags, "#decision")
SORT file.mtime DESC
LIMIT 10
```
