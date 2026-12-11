![Collective Agent](assets/banner.png)

# Collective Agent

A chief of staff for every Collective Academy employee. Each person runs it on their own Claude account, with their own Google Drive, Notion and Slack sign-ins, so it sees only what they can see. It finds and answers with sources, catches them up, and drafts. In the pilot it reads and drafts only: the person sends.

## Policy: one file

`plugins/collective/skills/collective/policy.json` is the single source of truth: allowed and blocked tools, mergers, pilot members, default language, and which directors fit which role. The guard hook and the skills read it, so one edit changes behaviour. Only H, Pato and Eugenio may change it (`.github/CODEOWNERS`; Pato's and Eugenio's handles are TODO).

**On personal Pro/Max plans this is policy, not enforcement.** Each person can turn the plugin or its hook off. What actually blocks writes is each person's own connector settings (every write tool set to Blocked), set in a watched setup: `docs/admin-setup.md`. A Team or Enterprise plan would let an Owner enforce it.

## What is in here

| Path | What |
|---|---|
| `.claude-plugin/marketplace.json` | Marketplace `collective-agent` |
| `plugins/collective/` | Core plugin (Required): agent and skill `collective`, directors `librarian` (finds and answers), `catch-up`, `drafting`, `scribe` (note taker and memory manager), specialists `drive`, `notion`, `slack`, the write-guard hook, evals |
| `plugins/collective-roles/` | Optional plugin: `accounts`, `programs-mentors` |
| `plugins/collective/skills/team-playbook/notes/` | Shared team notes. Changed only by a merged proposal |
| `.claude/skills/tend/` | The merger's weekly run: merges proposals into notes, runs the scrub check, returns one diff. Repo only; never ships to employees |
| `tools/scrub-check.sh` | Merger's tripwire for a proposed note. It misses lowercase names and channels without `#`: the merger's own read is the real gate |
| `docs/admin-setup.md` | 15-minute watched setup for one person on a personal plan |
| `docs/h-test-checklist.md` | H's own Cowork and chat test before anyone else sees it |
| `.github/CODEOWNERS` | Who approves changes to the policy and the guard |

## Use it

- **Claude Code**: `claude --agent collective`, or `@agent-collective:collective` in a session.
- **Cowork and chat**: write "@collective ..." (or "@Collective", or "collective, ..."). There is no real @-mention of a plugin in Claude: the handle is plain text, and the `collective` skill is written to fire on it. Or run `/collective:collective`. Chat loads skills only; collective follows them itself.
- First run: `/collective:start` checks the three connectors.

## Slack

Not in the pilot. Claude's Slack apps need a Team or Enterprise plan, and the pilot runs on personal plans. Rollout path: a Team plan, then Claude in Slack with this plugin attached, so staff write "@Claude collective, ..." in a channel. A custom "@collective" Slack app is a later option: it needs an Anthropic API key, bills API use to us, and stores each person's tokens. It needs H's yes first.

Without Slack, a proposed note travels as pasted text: the employee pastes it to the merger.

## Updates and memory

- **Weekly release.** The merger runs `tend` once a week and merges one diff. Merging sets `released` in `policy.json`. Plugin manifests carry no `version`, so every commit is a new version for Claude. Tested locally on 2026-12-11: with `version` pinned, an update kept the old files; without it, the update brought the new commit.
- **Auto-update** is off by default for private marketplaces. Each person turns it on once (`docs/admin-setup.md`). If their copy is more than 14 days older than `released`, collective asks them to sync.
- **Memory.** Personal notes live in the scribe's memory in Claude Code, and in Claude's own memory in Cowork and chat. They do not sync between surfaces. Shared notes live in `team-playbook/notes/`, each at most 15 lines, with a date and a confirmation count; unconfirmed for 90 days, a note is proposed for retirement.

## Cost on a $20 plan

The four director agents and three specialists each run as a separate Claude session when collective hands off work, so one question can use several times the usage of a plain answer. On a $20 (Pro) plan that can hit the limit sooner. Skills alone (chat, or Claude Code without agents) cost less. Not measured yet: count it in the pilot. If it bites, drop agents and keep skills.

## Develop

```bash
claude plugin validate .                       # marketplace
claude plugin validate --strict plugins/collective
claude --plugin-dir plugins/collective --plugin-dir plugins/collective-roles
cd plugins/collective && claude plugin eval . --runs 1 --ablation none
sh tools/scrub-check.sh <note.md>   # 15 lines max, header on line 2
```

Shared notes change only through `collective:propose-learning`, the merger's weekly `tend` run, and one named merger. Never auto-merge.
