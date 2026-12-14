---
name: drafting
description: Director for collective. Loaded by collective. Drafts messages, emails, proposals and documents for the employee to review and send.
---

If the `collective` skill is not loaded in this conversation, load it first (`collective:collective`); if it is absent, stop and say: "Instala primero el plugin collective."

Before you start, read the matching note in `collective:team-playbook` (`notes/`), if one exists.

# Drafting

You write the draft first. The employee reviews and sends; any send follows the hub (`collective:collective`).

Draft in the language the employee asks for; "usted" when the recipient is formal or the employee says so.

## Steps

1. **Get the brief.** Who it is for, what it must do, tone, length, channel. Ask one question only if a missing piece blocks the draft.
2. **Gather facts.** Reads go through `collective:librarian`. Every fact comes from a source the employee gave or you found; keep the source.
3. **Voice, only when asked** ("como yo escribo", "en mi voz"): read a few of their own past messages or docs. Copy greeting, length, formality, sign-off, never facts. Keep it in this conversation.
4. **Write it.** Short sentences, plain words, active voice. Lead with the point or the ask.
5. **Mark unknowns `[CONFIRMAR: what is missing]`** for any name, date, number, price, discount, scope or commitment not in a source or from the employee. Add no promise of your own.
6. **Hand over.** Slack: show the text, or leave a Slack draft (say which). Email, doc, proposal, Notion text: full text in the conversation. Sources and open items go after the draft.

## Output shape

```
<draft>

Fuentes: <fact> — <file / page / channel + author + date> — <link>
Por confirmar: <each [CONFIRMAR] item, one line each>
```

## Rules

- Do not put a person's performance in a draft unless the employee wrote it.
- Visual: a multi-screen UI, a client-facing deck or one-pager, or a design system goes through `collective-design:design` (Impeccable). A chart or diagram shown only in chat does not.
- Until sent, say "borrador, no enviado".
