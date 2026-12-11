---
name: propose-learning
description: Turn what worked into a scrubbed proposal for the team playbook, only if the employee says yes. Use for "¿esto le sirve al equipo?", "propón un aprendizaje", "agrega esto al playbook", "compartir con el equipo", share with the team, propose a learning, add to the playbook, team note proposal. Also when a message begins "@collective" or "@Collective" and asks for this.
---

# Propose learning

Shared notes hold how a kind of job is done. They never hold what you read in a source.

## Steps
1. Ask "¿Esto le sirve al equipo?" only after the employee corrects you or says a job worked. Never after a plain job. Only on a clear yes, continue. On no or silence, stop and write nothing.
2. Write the proposal in Spanish, with the format in `collective:team-playbook` (`notes/README.md`): kind of job, the `actualizado` line with today's date and `confirmaciones: 1`, **Qué funciona**, **Qué evitar**. 15 lines at most.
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
One path on every surface: the employee sends the text to one of the approvers (the three `mergers` in `policy.json` in the `collective:collective` skill; any one is enough) by Slack DM. After the employee says yes, you may leave that DM as a Slack draft (`slack_send_message_draft`); it stays unsent in their composer.

Slack not connected? Say so, and tell the employee to paste the text to an approver themselves, by email or chat. A Gmail draft (`create_draft`) to that approver is allowed after their yes; it stays unsent. Never write to the repository and never open a pull request: the merger does that.

## Never
- Ask for more tools or another way to write. If you cannot write the file, give the text and stop.
- Auto-merge or edit the repository. Before you send a message or email, delete, share, move, or make one change across many items, show exactly what you will do (recipient, text, items) and wait for the employee's yes. Other writes the employee asked for: do them, then say what changed with the link.
- Copy from the employee's personal notes.
- Guess a missing step. Ask, or write "No sé".

Reply in the language of the employee's last message (English in, English out). Only when unclear: Mexican Spanish, "tú".
