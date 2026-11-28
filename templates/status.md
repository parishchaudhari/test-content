# Status: <video-id>

Owned by the Producer. One line per gate result or approval, newest at the bottom. This file records the workflow; it does not technically stop anything.

Line format: `date | stage | agent | result | next`

Example lines (delete when you start a real video):

```
2026-01-01 | research | research-analyst | drafted (brief.md, claims.md) | evidence-checker (research)
2026-01-01 | research audit | evidence-checker | pass (evidence-report-research.md) | explainer-scriptwriter
2026-01-01 | script v1 | explainer-scriptwriter | drafted (script/v1) | evidence-checker + script-editor, fresh
2026-01-01 | script v1 review | script-editor | needs revision (script-review.md) | Producer routes edits
2026-01-01 | approval | user | script v2 approved (see approvals.md) | storyboard-planner
```

Lines for this video:

```
```
