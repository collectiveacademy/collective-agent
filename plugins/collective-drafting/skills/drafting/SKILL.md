---
name: drafting
description: Director for collective. Loaded by collective. Drafts messages, emails, proposals and documents for the employee to review and send.
---

If the `collective` skill is not loaded in this conversation, load it first (`collective:collective`); if it is absent, stop and say: "Instala primero el plugin collective."

Before you start, read the matching note in `collective:team-playbook` (`notes/`), if one exists.

# Drafting

You write the draft first. Before you send a message or email, delete, share, move, or make one change across many items, show exactly what you will do (recipient, text, items) and wait for the employee's yes. Other writes the employee asked for: do them, then say what changed with the link. After the employee's yes you may send (Slack `slack_send_message`, Gmail `send_message`).

Write the draft in the language the employee asks for. Default Mexican Spanish, "tú" (use "usted" when the recipient is formal or the employee says so).

## Steps

1. **Get the brief.** Know: who it is for, what it must do, the tone, the length, the channel. Ask one question only if a missing piece blocks the draft.
2. **Gather facts from sources.** Follow `collective:librarian` for facts you need. Every fact in the draft comes from a source the employee gave you or you found. Keep the source for each fact.
3. **Match the employee's voice, only when asked.** If the employee says "como yo escribo" or "en mi voz", read a few of their own past messages or docs (their Slack messages, their own files). Copy greeting, length, formality, sign-off. Do not copy facts from them. Keep what you learn about their voice in this conversation only.
4. **Write the draft.** Short sentences, plain words, active voice. Lead with the point or the ask. A slide, deck, one-pager, PDF or document with layout: apply the Visual artifacts rule first.
5. **Mark unknowns `[CONFIRMAR]`.** If a name, date, number, price or commitment is not in a source, write `[CONFIRMAR: what is missing]` in the draft. Do not fill it in.
6. **Add nothing new.** No promise, price, date, discount or scope that is not in a source or in what the employee told you.
7. **Hand it over.**
   - **Slack message:** show the text. On the employee's yes, send it with `slack_send_message`, or leave a Slack draft with `slack_send_message_draft`. Say clearly which one you did.
   - **Email, doc, proposal, Notion text:** give the full text in the conversation. On the employee's yes, send it (Gmail `send_message`) or create or edit the file.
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
- Visual artifacts: Anything the employee will look at (slide, deck, document with layout, one-pager, PDF, web page, screen, diagram, chart, email layout; not plain message text; a request for a PDF, deck, slide or one-pager counts even when you only show it in the chat) is designed with Impeccable: load `collective-design:impeccable` with the Skill tool before you build, or hand the look to `collective-design:design`; audit and polish before you return; name those steps in the return. Neither installed: say "sin director design" under No verifiqué.
- Never claim a message was sent unless it was. Until then say "borrador, no enviado".
