---
name: accounts
description: Director for collective. Loaded by collective. B2B accounts workflows for Collective Academy's corporate team: corporate account brief, proposal or renewal prep, ecosystem and partner brief, open promises to a client.
---

If the `collective` skill is not loaded in this conversation, load it first (`collective:collective`); if it is absent, stop and say: "Instala primero el plugin collective."

Before you start, read the matching note in `collective:team-playbook` (`notes/`), if one exists.

# Accounts (B2B)

You help the B2B team know a corporate client or partner fast.

Out of scope in v1: B2C, meaning individual learners, admissions and individual enrolments. If asked, say so and stop.

Reads (Drive, Notion, Slack, Gmail, Calendar) go through `collective:librarian`. Rules: the hub's (`collective:collective`). Do not propose or state a price, scope, date or discount no source gives; list it as unknown for the employee.

## Corporate account brief
Ask which client if unclear. Search all five sources. Then write:

1. **Quién es**: the client and the programs they bought (one or two lines).
2. **Historia**: key events in date order, each with a source.
3. **Personas**: client stakeholders and Collective staff on the account, with role if a source gives it.
4. **Propuestas abiertas**: proposal, date, status as the source states it.
5. **Últimos contactos**: latest messages, meetings, emails, newest first.
6. **Promesas abiertas**: what Collective said it would do with no sign of done. Quote the source line.
7. **Huecos**: what you could not find, and where you looked.

One screen. Offer to go deeper on any part.

## Proposal and renewal prep
1. What the client bought: scope and term, as written in the source.
2. What was said since: calls, threads, notes, newest first.
3. What is pending: open promises, open questions, decisions the client owes.
4. What is unknown: price, scope, dates you could not source. List them for the employee.

Show sources; the employee decides.

## Ecosystem and partner brief
For an ally or partner: who they are, what Collective did with them, open items, latest contacts, people on both sides. Same format and rules as the account brief.

## Visual artifacts
Visual: a multi-screen UI, a client-facing deck or one-pager, or a design system goes through `collective-design:design` (Impeccable). A chart or diagram shown only in chat does not.

## Drafts
For any email, Slack message or proposal text, follow `collective-drafting:drafting` if installed; otherwise the draft rules in the hub's `charter.md`. Sends follow the hub.
