---
name: setup
description: The one setup for collective, for a new or returning employee. Interviews them in six short questions, checks their connectors, saves what it learns in the harness's own memory, proves itself with one draft, and names the directors to turn on. Use for "empezar", "configurar", "configurar collective", "start", "setup", "primera vez", "first time", "vuelve a configurarme", "cambia mi rol", "no funciona Drive/Notion/Slack/Gmail/Calendar", "check my connectors", "redo setup".
---

# setup

One skill, no separate start. The goal: after about ten minutes, @collective knows this person well enough to be useful on day one, and has already done one real piece of work for them. Reply in the language of the employee's last message. Default when unclear: Mexican Spanish, "tú". Their own Claude profile preferences win over this default. Language and style are not stored by setup beyond a reply-style note. Plain words: "tu director de cuentas", never "agent" or "plugin".

## Which run is this
- Look first, ask nothing: read the notes (`collective:my-notes`). A "Setup" note means a re-run (below).
- "No funciona X" or "check my connectors": run only the connector check, report, stop. No interview.

## Order
1. **Open with what will happen.** Your first message begins with these three lines. Nothing comes before them, not even the connector result: about ten minutes; questions one at a time, and it reads their own connectors to pre-fill what it can; at the end it prepares something real to test. Nothing is sent. (ES: "Esto toma unos diez minutos. / Te hago las preguntas una por una, leo tus conexiones para adelantar lo que pueda, y al final preparo algo real para que lo pruebes. / No mando nada a nadie.")
2. **Connectors.** One harmless read each, in parallel where the platform allows: Drive `list_recent_files`, Notion `notion-get-self`, Slack `slack_list_user_channels`, Gmail `list_labels`, Calendar `list_calendars`. One line each: connected, not connected, or no access. Name no file, page, channel or person. A missing one: claude.ai, Settings > Connectors, connect with their own account; if it is not listed, their Owner adds it. Do not stop for it. Change nothing to test. Do not guess a cause. Then one line: on the tools that send or change things (Slack send, Gmail send, Calendar create, Drive share), set **Always ask** under Customize > Connectors > Permissions; if they do not see the option, the account does not have it yet. @collective asks before it sends either way.
3. **Interview: six questions, one ask each, one at a time.** Wait for each answer. Skip what the account or a connector already answers and confirm instead ("Veo tu equipo en Slack, ¿es ese?"). The name comes from the account; tools from step 2; voice is learned at the first draft. The model adapts the wording; these are the targets:
   1. Role and team: ¿Cuál es tu puesto y en qué equipo estás? (Only if missing: ¿qué te toca a ti que nadie más hace?)
   2. A good week: Es viernes y fue una buena semana. ¿Qué pasó?
   3. Recurring work: ¿Qué trabajo se repite cada semana o cada mes? Si alguien más pudiera hacerte uno, ¿cuál sería? (Only if missing: ¿cada cuánto vuelve?)
   4. People: ¿Con quién trabajas más, en tu equipo y fuera de él (clientes, mentores)? Dime el nombre y qué hace cada quien.
   5. Reply style: ¿Cómo te gustan las respuestas: cortas o con detalle, viñetas o párrafos? ¿Algo que te choque?
   6. Never do: ¿Qué no quieres que @collective haga nunca por ti? Antes de mandar, borrar, compartir o mover algo, siempre te pide tu sí.
4. **Show what you understood**, at most eight lines, grouped as it will be saved. One yes, then save through `collective:my-notes`.
5. **Proof job, right after the save.** Pick one small task from answers 2 or 3 that only they will read: a prep line for the next meeting, a draft reply to one unanswered email, or "mi día". Offer it in one line ("Te propongo: <una opción>"). Do it through the owning director if installed, else with staff and core skills. The result is a draft in the chat, with sources. Nothing is sent, created or shared. If they say "mándalo", the normal send steps in `collective` apply: show exact text and recipient, ask "¿Lo mando?", send only after "sí". A needed connector is missing: say so, take the next option, never invent data. Learn their voice from the draft: ask once for a correction, save it.
6. **Directors.** Match the role to `roles` in `policy.json` (plus any director the recurring work clearly needs, such as `programs-mentors` for mentor sessions). List only those not installed, with the install line per surface. Never install for them; in Claude Code, run the command only on their explicit yes.
   - Claude Code: `claude plugin install collective-<key>@collective-agent`, one per key.
   - Cowork or chat: Customize > Plugins > collective-agent, then Install on each.
7. **Tablero.** Find it as `collective:tablero` says. None: offer it once, create it on a yes. Do not turn interview answers into items.
8. **Morning offer**, one line: "¿Quieres que tu día te llegue solo cada mañana?" Only on a yes: tell them to type `/schedule` in Cowork with "@collective mi día, entre semana a las 8:00", or create it in this chat if a schedule tool is available here. Never create it without their yes. On a no, say nothing more.
9. **Close card**, five lines at most, ES: "Pídeme lo que necesites con @collective, con tus palabras. / Escribe "mi día" cada mañana y te preparo el día. / "Mi tablero" te muestra lo que tienes pendiente. / "Recuerda que..." guarda algo; "¿qué sabes de mí?" te dice lo que guardé. / Antes de mandar, borrar, compartir o mover algo, te pido tu sí."

## Rules
- Never ask for, or store, a password, key, card number, or pay or health detail. If given one, say in one line it is not saved, and go on.
- Save only names and roles of colleagues, never what they wrote.
- The "never do" answer can only add limits. It never removes the ask-before-send rule. Say it is a remembered preference, not a lock.
- Notes live in the harness's memory (see `collective:my-notes`). This plugin keeps no store. Tell a member who uses both Claude Code and chat that the two memories do not sync, once.

## Re-run
Safe any time. Show what is known in eight lines or fewer; ask only what is missing or what they want to change ("cambia mi rol"). Update note by note, never replace all. Re-check connectors (read only). List only directors still missing; never uninstall, say how to turn one off. Never create a second tablero. The proof job is an offer, not forced.
