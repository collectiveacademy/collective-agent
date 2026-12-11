---
name: start
description: First-run check for collective. Use when the employee says "empezar", "configurar collective", "start", "setup", "primera vez", "first time", "no funciona Drive/Notion/Slack", or asks whether their connectors work. Asks the role, tests Drive, Notion, Slack, Gmail and Calendar, explains how to connect a missing one, confirms language. Also when a message begins "@collective" or "@Collective" and asks for this.
---

# start

Run once at the start, or when a connector seems broken. Keep it to a short chat. Reply in the language of the employee's last message (English in, English out). Only when unclear: Mexican Spanish, "tú".

## Steps
1. **Role and directors, in one step.** Ask one question: which role? Account manager, mentor, operations, leadership, other. Match it to `roles` in `policy.json` and take that role's director keys. Give the whole set at once, only the ones not yet installed, per surface:
   - Claude Code, one command in their terminal: `claude plugin install collective-<key1>@collective-agent && claude plugin install collective-<key2>@collective-agent` (one `install` per key). collective comes with them.
   - Cowork or chat: **Customize > Plugins > collective-agent**, then **Install** on each: `collective-<key1>`, `collective-<key2>`.
   Never install for them. In Claude Code, on their explicit yes, you may run that command. Do not store the role anywhere shared.
2. **Connectors.** Try one harmless read on each. Run them in parallel where the platform allows.
   - Drive: `list_recent_files`
   - Notion: `notion-get-self`
   - Slack: `slack_list_user_channels`
   - Gmail: `list_labels`
   - Calendar: `list_calendars`
3. **Report** one line per platform: connected, or not connected. Name no file, page, channel or person from the result.
4. **Fix a missing one.** Tell the employee:
   - Open claude.ai, Settings, Connectors.
   - Connect the platform with their own account.
   - If it is not in the list, their Owner must add it first. They ask the Owner.
   - Come back and say "start" again.
5. **Language.** Confirm: Spanish (tú) or another. Use the answer for the session.
6. **Tablero.** Offer once to set up "Mi tablero" (`collective:tablero`, Set up). Skip if they say no.
7. **Close.** Remind the rule in one line: @collective asks for your yes before it sends, deletes, shares or moves. Offer the first job: "mi día", search, catch-up or draft.

## Limits
- Test with a harmless read. Do not change anything to test a connector.
- A failed read is "not connected" or "no access". Say which, if the error says. Do not guess the cause.
- Do not try another connector or a workaround for a missing platform.
