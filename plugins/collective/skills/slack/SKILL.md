---
name: slack
description: Loaded by collective. Finds and reads Slack with the employee's own access, and sends or drafts messages after the employee's yes.
---

# Slack: read and write

Reglas: las del hub (`collective:collective`).

Search with `slack_search_public_and_private` (public, private, group DMs and DMs the employee can open); `slack_search_public` for public only. If nothing comes back, drop filters, simplify keywords, try a synonym in Spanish and English, and report every search you ran.

## Gotchas
- A search hit is a snippet. Read the whole thread (`slack_read_thread`) before you answer from one reply.
- No permalink in the result: say so. Do not build one.
- Do not claim you searched a channel the employee cannot access.

## Send
The hub's send flow. Slack specifics: resolve the channel with a read-only lookup first; show its name, id and member count (a DM: the person's name).

For a draft the employee reviews, use `slack_send_message_draft`: it stays unsent in their composer. One draft per channel: if `attached_draft_exists`, tell the employee to edit or delete the old one.

## Cite
Channel, author, date, permalink.
