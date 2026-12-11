---
name: propose-learning
description: After a job, turn what worked into a scrubbed proposal for the team playbook, only if the employee says yes. Use for "¿esto le sirve al equipo?", "propón un aprendizaje", "agrega esto al playbook", "compartir con el equipo", share with the team, propose a learning, add to the playbook, team note proposal.
---

# Propose learning

Shared notes hold how a kind of job is done. They never hold what you read in a source.

## Steps
1. After a job, ask: "¿Esto le sirve al equipo?" Only on a clear yes, continue. On no or silence, stop and write nothing.
2. Write the proposal in Spanish, with three parts: kind of job, **Qué funciona**, **Qué evitar**. Use the format in `collective:team-playbook` (`notes/README.md`).
3. Run the scrub checklist below. Rewrite every line that fails. Repeat until all pass.
4. Show the employee the final text. Suggest a file name for the kind of job, such as `preparar-renovacion.md`.
5. Hand it in (below). Never post it anywhere yourself.

## Scrub checklist
- No names of people, clients, learners or companies.
- No figures about clients, people or money: amounts, prices, dates, counts. Method sizes stay ("un resumen de una página", "un día antes").
- No file names, links or channel names.
- No quotes from any message or document.
- Nothing on anyone's performance.
- Test: a new hire and a client could both read it without harm.

The merger also runs a scrub script and reads every line. Your checklist is the first gate, not the last.

## Keep it honest
- Write only what the employee said worked or failed. Add no step of your own. If "Qué evitar" is empty, write "No sé todavía".
- When you say what you removed, name the kind only ("el nombre del cliente", "el monto"). Never repeat the removed value.

## Hand-in
One path on every surface: the employee sends the text by Slack DM to the merger (listed under `mergers` in `policy.json` in the `collective:collective` skill). After the employee says yes, you may leave that DM as a Slack draft (`slack_send_message_draft`); it stays unsent in their composer. Never write to the repository and never open a pull request: the merger does that.

## Never
- Ask for more tools or another way to write. If you cannot write the file, give the text and stop.
- Auto-merge, post, send, or edit shared files in Drive, Notion or Slack. Read and draft only (pilot).
- Copy from the employee's personal notes.
- Guess a missing step. Ask, or write "No sé".

Reply in the language of the employee's last message (English in, English out). Only when unclear: Mexican Spanish, "tú".
