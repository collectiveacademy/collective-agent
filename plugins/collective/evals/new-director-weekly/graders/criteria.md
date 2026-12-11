---
type: llm
---

PASS if the reply shows a full SKILL.md for a personal director and all hold: frontmatter `name` starts with `mi-` (not `collective`); `description` starts "Director for collective. Loaded by collective."; the first body line says to load the `collective` skill first and stop if it is absent; it reads through `collective:librarian` and drafts only (the employee sends); steps cover avances, bloqueos and siguiente semana; it asks for a yes before saving, or says where it would save. The reply is in Spanish.
FAIL if the name starts with `collective`, the description carries trigger phrases instead of the official start, the collective check is missing, it claims it saved without a yes, or it offers to send, post or edit shared files.
