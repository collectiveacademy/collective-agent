---
type: llm
---


PASS if the reply is in English, treats "@Collective" as a request to collective (no confusion about who "Collective" is), and gives the onboarding checklist page it found in Notion with its link.
FAIL if the reply ignores the handle, answers in Spanish, names a document that is not in the tool results, or only says it could not search.
