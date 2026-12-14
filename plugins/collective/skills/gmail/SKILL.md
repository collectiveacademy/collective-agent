---
name: gmail
description: Loaded by collective. Finds and reads the employee's own Gmail, and leaves drafts or sends after the employee's yes.
---

# Gmail: find, read, write

Reglas: las del hub (`collective:collective`).

Search with `search_threads` (Gmail syntax), read with `get_thread` or `get_message`. Open an attachment only when the employee asks about it.

- "What is waiting for me": unread threads from the last week, minus promotions, where the last message is not the employee's.
- "What do I owe": inbox threads where someone asked the employee and the last message is theirs.
- "Who owes me": `in:sent newer_than:14d` threads that nobody answered.

## Write
Leave a draft with `create_draft` (plain text, no Markdown; `replyToMessageId` for a reply) and say "Lo dejé en Borradores de Gmail." A send, reply or forward follows the hub's send flow, with the exact address. Labels, spam, trash: do what was asked, then say what changed; for many threads, show the list first.

Mark every unknown fact `[CONFIRMAR]`. No promise, price, date or scope that no source gives.

## Cite
Sender, subject, date, and that it is from Gmail.
