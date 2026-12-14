---
name: tablero
description: Loaded by collective. The employee's board "Mi tablero", one Notion page with what they owe, who owes them, decisions waiting, and their config.
---

# Mi tablero

One page per person, in their own Notion. It holds what they owe, who owes them, what waits for a decision, and the config (below). Read it before "mi día", catch-up or any question about what is owed.

## The page
```
# Mi tablero
rol: · zona horaria: America/Mexico_City · idioma: · setup: 2026-12-14
last_read: gmail <ISO> · slack <ISO> · notion <ISO> · drive <ISO> · calendar <ISO>
## Debo
- <qué> · para <quién> · <fecha> · <fuente>
## Me deben
- <qué> · <quién> · <fecha> · <fuente>
## Decisiones pendientes
- <decisión> · <quién decide> · <fuente>
## Hecho (últimos 14 días)
- <qué> · <fecha>
```
Config block: `zona horaria` is an IANA name. Memory notes may link the page but are not the source: in Claude Code memory is per folder.

## Find it
Link in the employee's notes (`collective:my-notes`) or memory; else search Notion for a page titled "Mi tablero". Found: save the link. None, or no config block: NOT_CONFIGURED. Offer `collective:setup` in one line, then do the job with defaults.

## Set up
Say you create a private page, create it from the template, save the link, give it to the employee. Check the page's sharing is private; do not assume a page without a parent is.

## Change it
- **The employee asks** ("agrega", "ya lo hice", "quita"): write it now with `notion-update-page` (`insert_content` or `update_content`, never `replace_content`), then say what changed, with the link.
- **You found it** (a new ask in Gmail or Slack): propose lines with sources, write after one yes.
- Removing many lines or clearing a section: say what goes, wait for a yes.
- Edit only this page.

## Dates
Store both the words and the date: `viernes (2026-12-18, dicho el 2026-12-14)`. Compute the date in the config time zone. Overdue means the calendar date is before today. No date said: leave it out or mark `[CONFIRMAR]`; never guess an owner or date.
Keep "Hecho" to 14 days; propose moving older lines out.
