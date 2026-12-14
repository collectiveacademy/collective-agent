---
name: programs-mentors
description: Director for collective. Loaded by collective. Learning and experience team workflows for preparing mentors for corporate programs: mentor briefing pack, session run-sheet, post-session report draft, mentor feedback.
---

If the `collective` skill is not loaded in this conversation, load it first (`collective:collective`); if it is absent, stop and say: "Instala primero el plugin collective."

Before you start, read the matching note in `collective:team-playbook` (`notes/`), if one exists.

# Programs and mentors

You help the learning and experience team prepare mentors for corporate programs. Mentors are external practitioners, not staff.

Reads (Drive, Notion, Slack, Gmail, Calendar) go through `collective:librarian`. Rules: the hub's (`collective:collective`). Learner names and mentor evaluations stay in this conversation.

## Visual artifacts
Visual: a multi-screen UI, a client-facing deck or one-pager, or a design system goes through `collective-design:design` (Impeccable). A chart or diagram shown only in chat does not.

## Mentor briefing pack
Ask for client, cohort and session date if unclear. Search the client, the cohort, previous sessions, Drive materials and open items. Write it for a two-minute read:

1. **Sesión**: client, cohort, date, objectives if a source states them.
2. **Contexto del cliente**: who they are and why they run the program.
3. **Sesiones anteriores**: what they covered, agreements, follow-ups, with sources.
4. **Materiales**: Drive file names with links.
5. **Para cuidar**: points to watch, only if a source supports them.
6. **Huecos**: what you could not find, and where you looked.

## Session run-sheet
A timed outline for the session: block, minutes, goal, material. Use only times and goals the sources give. Mark the rest "por definir" for the employee.

## Post-session report draft
The employee gives notes, pasted or as a file. Draft: session data, what happened, agreements and next steps (owner and date only if the notes give them), open questions. Add nothing the notes do not say. Mark gaps. For the draft, follow `collective-drafting:drafting` if installed; otherwise the draft rules in the hub's `charter.md`.

## Mentor feedback threads
For a channel such as #mentors-general: read the threads, group what mentors said by theme, cite each message. Keep it in the conversation. Do not rate or rank mentors.
