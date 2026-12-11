![collective](assets/banner.png)

# collective

A chief of staff for every Collective Academy employee. Each person runs it on their own Claude account, with their own Google Drive, Notion and Slack sign-ins, so it sees only what they can see. It finds and answers with sources, catches them up, and drafts. In the pilot it reads and drafts only: the person sends.

## What is in here

| Path | What |
|---|---|
| `.claude-plugin/marketplace.json` | Marketplace `collective-cos` |
| `plugins/collective/` | Core plugin (Required): agent and skill `collective`, directors `find-and-answer`, `catch-up`, `drafting`, `librarian`, specialists `drive`, `notion`, `slack`, the write-guard hook, evals |
| `plugins/collective-roles/` | Optional plugin: `accounts`, `programs-mentors` |
| `plugins/collective/skills/team-playbook/notes/` | Shared team notes. Changed only by a merged proposal |
| `tools/scrub-check.sh` | Merger's tripwire for a proposed note. It misses lowercase names and channels without `#`: the merger's own read is the real gate |
| `docs/admin-setup.md` | Owner steps: block write tools, add the plugin, set availability |

## Use it

- **Claude Code**: `claude --agent collective`, or `@agent-collective:collective` in a session.
- **Cowork**: write "collective, ..." or run `/collective:collective`.
- **Chat**: write "@collective ..." or "collective, ...". Chat loads skills only; collective follows them itself.
- First run: `/collective:start` checks the three connectors.

## Develop

```bash
claude plugin validate .                       # marketplace
claude plugin validate --strict plugins/collective
claude --plugin-dir plugins/collective --plugin-dir plugins/collective-roles
cd plugins/collective && claude plugin eval . --runs 1 --ablation none
sh tools/scrub-check.sh <note.md>
```

Shared notes change only through `collective:propose-learning` and one named merger. Never auto-merge.
