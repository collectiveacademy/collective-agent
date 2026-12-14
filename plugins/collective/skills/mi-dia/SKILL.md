---
name: mi-dia
description: Loaded by collective. The employee's morning brief: today's meetings with prep, what they owe, who owes them, decisions waiting.
---

# Mi día

One screen. Runs on demand and, if the employee said yes in setup, on a schedule.

## Steps
1. **Tablero and config.** Read the page with `collective:tablero`. Its config block gives the time zone and `last_read` per platform. No tablero or config: one line offering `collective:setup`, then go on with defaults (say which time zone you used).
2. **Today.** Events from `collective:calendar`, in the tablero's time zone.
3. **New.** Gmail and Slack since that platform's `last_read` (no `last_read`: the last day). A Monday or a return from a weekend needs no special case: the bookmark covers it. Use `collective:gmail` and `collective:slack`.
4. **Prep.** One line per meeting, from a source. No source, no line.
5. **Re-check before output.** Verify each open item's live status. Drop closed items silently. Carry open ones with age ("día 3").

## Shape
**Hoy**: the one thing that matters most.
- **Juntas**: time, title, prep line with source.
- **Debo** (overdue first), **Me deben**, **Decisiones**: from the tablero.
- **Nuevo**: arrived since `last_read`, not on the tablero.

A platform that errors, times out or is not connected: "no pude leer <plataforma>", never "nada". "Nada" only after a successful read. Never invent a meeting, ask or date.

## On demand
Propose tablero changes from what you read, as `collective:tablero` says, and ask once: "¿Los agrego?".

## Scheduled
Read-only. Ask nothing, propose nothing, write nothing except `last_read` on the tablero, after the brief is built, and only for platforms read without error: a failed platform keeps its old mark.
