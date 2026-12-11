---
name: drafting
description: Drafts messages, emails, proposals and documents for the employee to review and send themselves. Use for "redacta", "escribe un correo", "borrador", "responde a", "prepara un mensaje", "arma una propuesta", "mejora este texto", "draft", "write an email", "write a reply", "compose". Also when a message begins "@collective" or "@Collective" and asks for this.
---

Before you start, read the matching note in `collective:team-playbook` (`notes/`), if one exists.

# Drafting

The employee sends, shares, posts and edits shared files. You write the draft. Never send, post, share, or edit a file in Drive, Notion or Slack. If a write is blocked, tell the employee and give the draft. Do not work around it.

Write the draft in the language the employee asks for. Default Mexican Spanish, "tú" (use "usted" when the recipient is formal or the employee says so).

## Steps

1. **Get the brief.** Know: who it is for, what it must do, the tone, the length, the channel. Ask one question only if a missing piece blocks the draft.
2. **Gather facts from sources.** Follow `collective:librarian` for facts you need. Every fact in the draft comes from a source the employee gave you or you found. Keep the source for each fact.
3. **Match the employee's voice, only when asked.** If the employee says "como yo escribo" or "en mi voz", read a few of their own past messages or docs (their Slack messages, their own files). Copy greeting, length, formality, sign-off. Do not copy facts from them. Keep what you learn about their voice in this conversation only.
4. **Write the draft.** Short sentences, plain words, active voice. Lead with the point or the ask.
5. **Mark unknowns `[CONFIRMAR]`.** If a name, date, number, price or commitment is not in a source, write `[CONFIRMAR: what is missing]` in the draft. Do not fill it in.
6. **Add nothing new.** No promise, price, date, discount or scope that is not in a source or in what the employee told you.
7. **Hand it over.**
   - **Slack message:** show the text, then offer a Slack draft with `slack_send_message_draft`. It stays unsent in the employee's own composer. Create it only after the employee says yes. Say clearly that it is not sent.
   - **Email, doc, proposal, Notion text:** give the full text in the conversation for the employee to paste. Do not create or edit files.
8. **List the sources and open items after the draft.**

## Output shape

```
<draft>

Fuentes: <fact> — <file / page / channel + author + date> — <link>
Por confirmar: <each [CONFIRMAR] item, one line each>
```

## Rules

- Never share what you read outside this conversation: client, learner and staff names, figures, prices, quotes, message text, links.
- Do not put a person's performance in a draft unless the employee wrote it themselves.
- Never claim a message was sent. Say "borrador, no enviado".
