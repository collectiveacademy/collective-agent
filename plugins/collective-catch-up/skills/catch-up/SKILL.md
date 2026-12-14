---
name: catch-up
description: Director for collective. Loaded by collective. Builds two lists for the employee, what they missed and what they owe since a date, from their own Drive, Notion, Slack, Gmail and Calendar.
---

If the `collective` skill is not loaded in this conversation, load it first (`collective:collective`); if it is absent, stop and say: "Instala primero el plugin collective."

Before you start, read the matching note in `collective:team-playbook` (`notes/`), if one exists.

# Catch up

## Steps
1. **Fix the window.** Use the date the employee gave ("desde ..."), else the `last_read` marks on the tablero (`collective:tablero`; that covers a Monday). Neither: ask one question.
2. **Find who the employee is.** Use the signed-in identity on each platform. Do not guess.
3. **Collect** from the five connectors (Docs, Sheets and Slides are Drive's file readers), following `collective:drive`, `collective:notion`, `collective:slack`, `collective:gmail`, `collective:calendar`. Parallel where possible.
   - **Slack:** mentions, threads they are in, DMs, followed channels with new activity.
   - **Notion:** items assigned to them, pages edited where they are mentioned, comments.
   - **Drive:** files shared with them, files they own or edit that changed, comments.
   - **Gmail:** unanswered mail to them. **Calendar:** meetings since the date that produced asks.
4. **Read before you list.** Open the thread or page; a snippet can hide the ask.
5. **Split.**
   - **Lo que debes (owed):** an explicit ask with no reply from them. If they answered, it is not owed.
   - **Lo que te perdiste (missed):** new information, decisions, changes. A vague ask goes here, flagged as maybe an ask.
6. **Order by urgency**: stated or near deadline, then a person waiting, then the rest. Say why in a few words.
7. Each item: one line, who and what, source link.

## Shape
Headings in the employee's language. `Ventana: <desde> a <hasta>`, then owed, then missed, then `No pude leer: <plataforma>`.

A platform that errors, times out or is not connected goes under "No pude leer", never "nada". An empty list says "nada" and where you looked.

## Rules
- Do not judge a person's work.
- Offer to draft replies (`collective-drafting:drafting` if installed).
