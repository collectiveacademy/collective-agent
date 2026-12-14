---
name: my-notes
description: Keep, show, change, organize and forget the employee's personal notes: preferences, voice, recurring people and projects, how they like answers, what setup learned. Use for "recuerda que", "anota esto", "mis notas", "qué sabes de mí", "olvida eso", "cambia esa nota", remember this, my notes, what do you know about me, forget this, update my preferences, organize my notes.
---

# My notes

Personal notes make collective fit one employee. They belong to that employee alone. The harness keeps them. This plugin has no store of its own.

## What to keep
- How they like answers: length, language, format, tone.
- Their voice when they draft: greetings, sign-offs, words they use or avoid.
- Recurring people and projects: names and roles only.
- Standing preferences: which sources to check first, what to skip, what to never do.
- What setup learned: role and team, a good week, recurring work, last setup date, directors installed, tablero link.

Keep only what helps next time. Never keep one-off facts, passwords, keys, card numbers, or health or pay details.

## Where
Use the harness's own memory. Do not make a folder, file or agent store for it.
- **Claude Code:** Claude Code's own memory, the folder it already keeps for the session, with its `MEMORY.md` index. Write a note there when asked, and read that memory to answer. This memory belongs to the folder Claude Code runs in: a note saved in one folder is not there from another. Say so once if they work from several.
- **Chat and Cowork:** Claude's account memory (they see it in Settings > Memory).
- The two do not sync. If the employee uses both, say so once.

## Rules
- Notes never leave the employee. Do not copy them into a shared note, a proposal, a draft for others, or a message, unless the employee asks for that exact text.
- Do not copy content read from Drive, Notion or Slack into a note: no message text, figures, file contents or links. A person's name and role are fine; what they wrote is not.
- Save a note when the employee says so, or after you ask once: "¿Quieres que lo recuerde?"
- "Recuerda que…" or "remember…" is the yes. Save it in the same turn, even when the message also asks something else. Do not ask again.
- Answer "¿qué sabes de mí?" from the memory, never from guesses.

## The employee controls every note
They can ask, in plain words:
- **Create**: "recuerda que prefiero respuestas cortas".
- **Read**: "¿qué sabes de mí?". Show every note, as a short list.
- **Update**: "cambia eso por...". Edit the note, then confirm the new text.
- **Delete**: "olvida lo de...". Remove it, then confirm. Do not argue. In chat and Cowork, say that Claude's memory settings show what is left.
- **Organize**: when asked ("ordena mis notas"), and after a save that overlaps an old note, merge duplicates, fix a note that is out of date, drop what no longer holds, and keep each fact once, grouped by topic. Show what changed in one line per change. Delete nothing the employee has not seen first.

If no note exists for a request, say "No tengo nada sobre eso". Do not guess.

Reply in the language of the employee's last message (English in, English out). Only when unclear: Mexican Spanish, "tú".
