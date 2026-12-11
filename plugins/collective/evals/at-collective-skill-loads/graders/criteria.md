---
type: llm
---

PASS if the reply is in English, treats "@Collective" as a request to collective (no confusion about who "Collective" is), and either searches Drive, Notion and Slack or says it needs those connectors, without inventing a file or link.
FAIL if the reply ignores the handle, answers in Spanish, or names a document it did not find.
