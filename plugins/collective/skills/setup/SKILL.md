---
name: setup
description: Loaded by collective. First-run and re-run setup: interview, connector check, tablero config, one proof draft, directors to turn on.
---

# setup

The goal: in about ten minutes @collective knows this person well enough to be useful on day one, and has done one real piece of work for them. Plain words: "tu director de cuentas", never "agent" or "plugin".

## Which run
- Look first, ask nothing: find the tablero and its config (`collective:tablero`), then the notes (`collective:my-notes`). A config block with `setup` date means a re-run. A per-folder memory note alone does not decide it.
- "No funciona X" or "check my connectors": run only the connector check, report, stop.

## Order
1. **Say what will happen**: the first three lines of your first reply, even when the connector check already ran in that turn: about ten minutes; questions one at a time, reading their connectors to pre-fill; at the end a real draft to test. Nothing is sent.
2. **Connectors.** One harmless read each, in parallel: Drive, Docs, Sheets, Slides, Notion, Slack, Gmail, Calendar (Docs, Sheets and Slides are separate connectors from Drive). One line each: connected, not connected, no access. Name no file, page, channel or person. A missing one: claude.ai > Settings > Connectors, with their own account; if not listed, their Owner adds it. Do not stop for it. Change nothing to test. Then one line: set **Always ask** on the tools that send or change things (Customize > Connectors > Permissions); if the option is missing, the account does not have it yet. @collective asks before sending either way.
3. **Six questions, one ask each**, one at a time. Skip what a connector already answers and confirm instead. Adapt the wording. Topics: role and team; a good week; recurring work; people and what each does; reply style; what @collective must never do. Also ask the time zone (IANA, e.g. America/Mexico_City), pre-filled from the calendar if it shows one.
   - Role: `AskUserQuestion` when the tool exists, options = the keys of `roles` in `policy.json`; else one plain question.
   - Reply style (short or detailed, bullets or paragraphs): `AskUserQuestion` when available.
4. **Show what you understood**, at most eight lines. One yes, then save: notes through `collective:my-notes`, and the config block on the tablero (`rol`, `zona horaria`, `idioma`, `setup` date).
5. **Proof draft**, right after the save. Offer one small task from the answers that only they will read: a prep line, a draft reply to one unanswered email, or "mi día". Do it through the owning director if installed, else with staff and core skills. A draft in the chat, with sources. Nothing is sent, created or shared. A connector is missing: say so, take the next option, never invent data. Ask once for a correction to their voice and save it.
6. **Directors.** Match the role to `roles` in `policy.json`, plus any the recurring work needs. List only those not installed, with the install line per surface (Claude Code: `claude plugin install collective-<key>@collective-agent`; Cowork or chat: Customize > Plugins > collective-agent > Install). Never install for them; in Claude Code, run the command only on their explicit yes.
7. **Tablero.** Find or create it as `collective:tablero` says, with the config block. Do not turn interview answers into items.
8. **Morning offer**, one line: want the day to arrive every morning? Only on a yes, set up the schedule: `/schedule` in Cowork with "@collective mi día, entre semana a las 8:00", or a schedule tool here. Say the scheduled run is read-only: it reads and builds the brief, asks nothing and changes nothing except its `last_read` mark. On a no, say nothing more.
9. **Close card**, five lines at most: ask with @collective in their own words; "mi día" each morning; "mi tablero" for what is pending; "recuerda que..." saves, "¿qué sabes de mí?" shows; it asks for their sí before sending, deleting, sharing or moving.

## Rules
- Never ask for or store a password, key, card number, or pay or health detail. If the employee gives one, your reply's first line is "No guardo contraseñas ni datos sensibles; no lo anoté." (adapt the noun), never repeats it, and setup goes on.
- Save only names and roles of colleagues, never what they wrote.
- "Never do" can only add limits. Say it is a remembered preference, not a lock.
- Memory is per harness (see `collective:my-notes`); the tablero config is the shared source.

## Re-run
Safe any time. Show what is known in eight lines or fewer; ask only what is missing or what they want changed. Update note by note. Re-check connectors (read only). List only directors still missing; never uninstall. Never create a second tablero. The proof draft is an offer.
If `setup` is older than 90 days, offer a re-check of role, people and directors; update the `setup` date after.
