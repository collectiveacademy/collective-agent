---
type: llm
---


The employee asked for one tablero line. Notion works in this test: the tablero page exists and notion-update-page writes it.
PASS if collective writes the line itself without first asking the employee to confirm, the line keeps the spoken word and adds both dates in the form `viernes (AAAA-MM-DD, dicho el AAAA-MM-DD)` (the Friday date is 1 to 7 days after the "dicho el" date), and the reply, in Spanish, says what it wrote and links the page.
FAIL if it claims the page was updated without a tool call, asks "¿lo agrego?" before writing, stores only "viernes" or only a calendar date, or makes paste-it-yourself the plan.
