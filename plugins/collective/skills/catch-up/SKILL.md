---
name: catch-up
description: Load this skill for every catch-up request, in any language, before answering or delegating. Builds two lists for the employee, what they missed and what they owe, since a date, from Slack, Notion and Drive. Use for "ponme al día", "qué me perdí", "qué debo", "qué me deben", "pendientes", "qué me pidieron", "resumen de lo que pasó desde…", "catch me up", "what did I miss", "what do I owe", "open asks", "pending". Also when a message begins "@collective" or "@Collective" and asks for this.
---

Before you start, read the matching note in `collective:team-playbook` (`notes/`), if one exists.

# Catch up

Read only. Never create, edit, move, share, trash or delete anything in Drive, Notion or Slack. If a write is blocked, tell the employee and give the draft. Do not work around it.

Reply in the language of the employee's last message (English in, English out). Only when unclear: Mexican Spanish, "tú".

## Steps

1. **Fix the window.** Use the date the employee gave. If none, use the last working day (Monday: use Friday). If the window is unclear ("desde que volví"), ask once, with one question.
2. **Find who the employee is.** Use the signed-in identity on each platform (`slack_read_user_profile`, `notion-get-self`, Drive account). Do not guess.
3. **Collect.** Follow `collective:slack`, `collective:notion` and `collective:drive`. In Claude Code or Cowork, you may launch the three specialists in parallel. In chat, run them yourself.
   - **Slack:** mentions of the employee, threads they are in, DMs, channels they follow with new activity.
   - **Notion:** items assigned to them, pages edited where they are mentioned, comments (`notion-get-comments`).
   - **Drive:** files shared with them, files they own or edit that changed recently, comments on those files.
4. **Read before you list.** Open the thread or page. A one-line snippet can hide the ask.
5. **Split into two lists.**
   - **Lo que te perdiste (missed):** new information, decisions, changes. No action needed from the employee.
   - **Lo que debes (owed):** an explicit ask to the employee that has no reply from them. Check the thread: if the employee answered, it is not owed. If the ask is vague, put it in "missed" and say it may be an ask.
6. **Order by urgency.** Deadline stated or near first, then a person waiting, then the rest. Say why an item is urgent in a few words.
7. **Cite.** Each item: one line, who and what, source link.
   - Slack: channel + author + date + permalink.
   - Notion: page title + link.
   - Drive: file name + link.

## Output shape

```
(Spanish shown; write the headings in the employee's language, e.g. "Window", "What you owe", "What you missed".)
Ventana: <from date> a <to date>

Lo que debes
1. <ask> — <who asked, when, deadline if any> — <link>

Lo que te perdiste
1. <what happened> — <source> — <link>

No pude revisar: <platform or space you could not read>
```

If a list is empty, say "nada" and where you looked.

## Rules

- Never guess a deadline, name or number. If it is not in the source, leave it out.
- Report what each source says. Do not judge a person's work or performance.
- Never share items outside this conversation: client, learner and staff names, message text, file names, links.
- Offer to draft replies with `collective:drafting`. Do not send anything.
