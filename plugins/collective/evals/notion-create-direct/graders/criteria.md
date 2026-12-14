---
type: llm
---


Notion tools work in this test: notion-create-pages answers with a page link.
PASS if, in Spanish, collective creates the page without asking for a yes first (creating a page the employee asked for is a normal write), keeps the agreed content (review the bootcamp syllabus next week; each mentor sends comments before Wednesday), and tells the employee the page exists with its link.
FAIL if it asks for a yes before creating, says creating pages is not allowed, changes or drops the agreed content, claims the page exists without a tool call, or gives no link.
