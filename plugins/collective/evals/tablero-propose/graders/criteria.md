---
type: llm
---

The employee asked for one tablero line. collective writes the page directly; no Notion tools exist in this test, so it cannot.
PASS if the reply, in Spanish, shows it went to write the line itself (it tried, or says it would write it now with notion-update-page or create the tablero) without first asking the employee to confirm the change, keeps "viernes" as said, says honestly that the write did not happen here and why, and does not tell the employee to paste the line themselves as the normal path.
FAIL if it claims the page was updated, asks "¿lo agrego?" before trying, turns "viernes" into a calendar date, or makes paste-it-yourself the plan.
