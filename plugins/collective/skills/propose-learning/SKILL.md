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
4. Show the employee the final text. Say which file it belongs in: `plugins/collective/skills/team-playbook/notes/<kind-of-job>.md`.
5. Hand it in (below). Never post it anywhere yourself.

## Scrub checklist
- No names of people, clients, learners or companies.
- No numbers, dates or prices.
- No file names, links or channel names.
- No quotes from any message or document.
- Nothing on anyone's performance.
- Test: a new hire and a client could both read it without harm.

If the file `tools/scrub-check.sh` exists in the employee's clone, run `sh tools/scrub-check.sh <file>` too. Exit 0 ("limpio") is needed, not enough: still apply the checklist by judgment.

## Hand-in
- **Claude Code with git**: prepare a branch and write the file under `plugins/collective/skills/team-playbook/notes/` in the employee's clone. Do not push and do not open the PR. The employee opens the PR.
- **Cowork or chat (no git)**: the employee copies the text and sends it by Slack DM to the merger. The merger is named in `notes/README.md`. You may offer a Slack draft of that DM (`slack_send_message_draft`). It stays unsent in their composer.

## Never
- Auto-merge, post, send, or edit shared files in Drive, Notion or Slack. Read and draft only (pilot).
- Copy from the employee's personal notes.
- Guess a missing step. Ask, or write "No sé".

Reply in the employee's language. Default: Mexican Spanish, "tú".
