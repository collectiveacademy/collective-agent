---
name: mi-dia
description: The employee's morning brief, on demand: today's meetings with one line of prep each, what they owe, who owes them, and decisions waiting, from their tablero, Calendar, Gmail and Slack. Use for "mi día", "@collective mi día", "buenos días", "qué tengo hoy", "my day", "good morning".
---

# Mi día

On demand only. One screen. Reply in the language of the employee's last message. Only when unclear: Mexican Spanish, "tú".

## Steps
1. **Tablero.** Load `collective:tablero` and read the page. No tablero: say so in one line, offer to set it up after the brief, and go on.
2. **Today.** Follow `collective:calendar`: today's events in the employee's time zone.
3. **New since yesterday.** In parallel where agents exist (Code, Cowork: `collective:calendar`, `collective:gmail`, `collective:slack`; chat: one after another): unread or unanswered email from the last day (`collective:gmail`), Slack mentions and DMs from the last day (`collective:slack`). Skip a platform that is not connected and say so.
4. **Prep.** For each meeting, one line from a source (last thread with those people, the doc in the invite). No source: no line.
5. **Changes.** Propose tablero changes from what you read (new asks, things done), as `collective:tablero` says, and write them after one yes.

## Shape
**Hoy**: the one thing that matters most, first line.
- **Juntas**: time · title · prep line with source.
- **Debo**: from the tablero, overdue first.
- **Me deben**: from the tablero.
- **Decisiones**: waiting on the employee.
- **Nuevo**: what came in since yesterday that is not on the tablero.
- **Propongo para el tablero**: the change list, then one question: "¿Los agrego?"

Each platform you read gets its line, or "nada". Never invent a meeting, ask or date.
