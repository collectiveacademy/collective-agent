---
name: propose-learning
description: Loaded by collective. Turns what worked into a scrubbed proposal for the team playbook, only if the employee says yes.
---

# Propose learning

Reglas: las del hub (`collective:collective`).

Shared notes hold how a kind of job is done. They never hold what you read in a source.

Ask "¿Esto le sirve al equipo?" only after the employee corrects you or says a job worked. On no or silence, write nothing.

On a yes, write the proposal in Spanish in the format of `collective:team-playbook` (`notes/README.md`): kind of job, the `actualizado` line with today's date and `confirmaciones: 1`, **Qué funciona**, **Qué evitar**. 15 lines at most. Write only what the employee said worked or failed; if "Qué evitar" is empty, write "No sé todavía". Suggest a file name for the kind of job (such as `preparar-renovacion.md`).

## Scrub (rewrite every line that fails)
- No names of people, clients, learners or companies.
- No figures about clients, people or money. Method sizes stay ("un resumen de una página").
- No file names, links or channel names. No quotes. Nothing on anyone's performance.
- Nothing copied from the employee's personal notes.
- Test: a new hire and a client could both read it without harm.

When you say what you removed, name the kind ("el monto"), never the value. The merger also runs a scrub script; your check is the first gate.

## Hand-in
Show the final text. The employee sends it to an approver (a code owner in `.github/CODEOWNERS`; any one is enough). After the employee's yes you may leave a Slack draft (`slack_send_message_draft`) or a Gmail draft (`create_draft`) to that approver; drafts stay unsent. If Slack is not connected, say so and give the text to paste. Never write to the repository or open a pull request: the merger does that.
