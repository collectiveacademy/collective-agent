![Collective Agent](assets/banner.png)

# Collective Agent

A chief of staff for every Collective Academy employee. Each person runs it on their own Claude account, with their own Google Drive, Notion, Slack, Gmail and Calendar sign-ins, so it sees only what they can see. The person talks only to @collective. @collective finds and answers with sources, and hands jobs to directors (catch-up, drafting, accounts, programs and mentors, design), each a plugin the person turns on or off. It keeps one page of state per person ("Mi tablero") and gives a morning brief on request ("mi día"). It has full use of the connectors it touches: Drive, Docs, Sheets, Slides, Notion, Slack, Gmail and Calendar, sending included. Before it sends, deletes, shares, moves or changes many items, it shows exactly what it will do and waits for the person's yes.

## Policy: one file

`plugins/collective/skills/collective/policy.json` is the single source of truth: allowed and blocked tools, mergers, pilot members, default language, the directors catalog, and which directors fit which role. The guard hook and the skills read it, so one edit changes behaviour. It lives only here; the old `collective-agent-policy` repo is superseded. Changes are reviewed weekly by the approvers: H, Eugenio and Pato (`mergers`, `.github/CODEOWNERS`).

**The guard blocks only the browser and computer use**: they act outside the person's connector accounts. It runs in Claude Code and Cowork; chat has no hooks. On a personal plan each person can turn it off.

## What is in here

| Path | What |
|---|---|
| `.claude-plugin/marketplace.json` | Marketplace `collective-agent` |
| `plugins/collective/` | Core plugin (required): agent and skill `collective`, staff `librarian` (finds and answers) and `scribe` (note taker and memory manager), specialists `drive`, `notion`, `slack`, `gmail`, `calendar`, skills `start`, `mi-dia`, `tablero`, `new-director`, the guard (non-connector tools) and directors hooks, evals |
| `plugins/collective-catch-up/`, `collective-drafting/`, `collective-accounts/`, `collective-programs-mentors/`, `collective-design/` | One plugin per director, each optional. Each depends on `collective` only. Every visual artifact (slide, document, one-pager, page, screen) is designed with Impeccable: `collective-design` makes it, or another director loads `collective-design:impeccable` first. `collective-design` bundles Impeccable 4.8.2 (Apache 2.0), text only, no scripts or binary; see its `NOTICE.md` |
| `plugins/collective/skills/team-playbook/notes/` | Shared team notes. Changed only by a merged proposal. Five seed notes, draft for the Knowledge Manager's review |
| `plugins/collective/skills/team-playbook/company.md` | Company facts from the public site, draft for the Knowledge Manager's review |
| `.claude/skills/tend/` | An approver's weekly run: merges proposals into notes, runs the scrub check, returns one diff. Repo only; never ships to employees |
| `tools/check-marketplace.sh` | Checks the naming and dependency rules @collective routes by. Run before every commit |
| `tools/scrub-check.sh` | Merger's tripwire for a proposed note. It misses lowercase names and channels without `#`: the merger's own read is the real gate |
| `docs/empezar.md` | One page for pilot users, in Spanish: install, connect, directors, own director, feedback |
| `docs/admin-setup.md` | 15-minute watched setup for one person on a personal plan |
| `docs/h-test-checklist.md` | H's own Cowork and chat test before anyone else sees it |
| `.github/CODEOWNERS` | Who reviews changes to the policy and the hooks |

## Use it

- **Claude Code**: `claude --agent collective`, or `@agent-collective:collective` in a session.
- **Cowork and chat**: write "@collective ..." (or "@Collective", or "@collective, ..."). There is no real @-mention of a plugin in Claude: the handle is plain text, and the `collective` skill is written to fire on it. Or run `/collective:collective`. Chat loads skills only; @collective follows them itself.
- First run: `/collective:start` checks the three connectors and names the directors for the person's role.

## Directors: one plugin each

- The person talks only to @collective. Directors have no trigger words of their own; @collective loads them. A director's skill first loads @collective, so even a request without the word "@collective" runs in @collective's voice.
- @collective finds directors at run time: any installed `collective-<key>` plugin whose description starts "Director for collective." The `directors` catalog in `policy.json` lists the known ones; it feeds the "Actívalo" line and `start`.
- A director that is off: @collective says once how to turn it on (the "Actívalo" line), then does the job with staff and core skills. In Claude Code and Cowork a core hook (`hooks/directors.sh`, on each prompt) tells @collective which catalog directors are on, from `enabledPlugins` in the settings files; it prints nothing on any error. Tested in Code: 11 of 15 runs gave the line (prompt rules alone: 0 of 4). It prints nothing unless a settings file names collective@collective-agent. Chat has no hooks: there only the skill rule applies, untested. Cowork's settings location is not documented; there the hook may stay silent.
- Each director depends on `collective` only. Claude Code installs core with any director and refuses to disable core while a director is on. Turning drafting off with accounts on is allowed: accounts then drafts under the charter's rules. Chat and Cowork dependency handling is not documented; H's checklist tests it first.

**Add a director:** copy `plugins/collective-catch-up/` to `plugins/collective-<key>/`; rename the agent and skill files to `<key>`; keep both descriptions starting "Director for collective. Loaded by collective." and the skill's first line; keep `"dependencies": ["collective"]`; add one entry to `marketplace.json` and one line to `directors` in `policy.json`; add one eval; run `sh tools/check-marketplace.sh`.

**A personal director (no repo access):** the employee says "crea un director" and `collective:new-director` interviews them, writes a `mi-<key>` director in the same format, and saves it only for them: Claude Code `~/.claude/skills/mi-<key>/` (after their yes); Cowork and chat, a personal plugin zip to upload. @collective finds it by the same rule; the catalog lists only official directors. A proven one can be proposed to the merger, by the same hand-in as shared notes; the merger adds it as `collective-<key>`.

## Mi tablero and mi día

- **Mi tablero**: one private Notion page per person: Debo, Me deben, Decisiones pendientes, Hecho. @collective creates it, reads it first and writes it directly: what the person asks at once, what it finds after one yes.
- **Mi día**: on request ("mi día", "buenos días"): today's meetings with prep, what is owed, who owes, decisions, what is new in Gmail and Slack, and proposed tablero changes. No schedule.

## Slack

Not in the pilot. Claude's Slack apps need a Team or Enterprise plan, and the pilot runs on personal plans. Rollout path: a Team plan, then Claude in Slack with this plugin attached, so staff write "@Claude @collective, ..." in a channel. A custom "@collective" Slack app is a later option: it needs an Anthropic API key, bills API use to us, and stores each person's tokens. It needs H's yes first.

Without Slack, a proposed note travels as pasted text: the employee pastes it to the merger.

## Updates and memory

- **Weekly release.** The merger runs `tend` once a week and merges one diff. Merging sets `released` in `policy.json`. Plugin manifests carry no `version`, so every commit is a new version for Claude. Tested locally on 2026-12-11: with `version` pinned, an update kept the old files; without it, the update brought the new commit.
- **Auto-update** is off by default for private marketplaces. Each person turns it on once (`docs/admin-setup.md`). If their copy is more than 14 days older than `released`, @collective asks them to sync.
- **Memory.** Personal notes live in the scribe's memory in Claude Code, and in Claude's own memory in Cowork and chat. They do not sync between surfaces. Shared notes live in `team-playbook/notes/`, each at most 15 lines, with a date and a confirmation count; unconfirmed for 90 days, a note is proposed for retirement.

## Cost on a $20 plan

Director agents, staff agents and the five specialists each run as a separate Claude session when @collective hands off work, so one question can use several times the usage of a plain answer. On a $20 (Pro) plan that can hit the limit sooner. Skills alone (chat, or Claude Code without agents) cost less. Not measured yet: count it in the pilot. If it bites, drop agents and keep skills.

## Develop

```bash
claude plugin validate .                       # marketplace
claude plugin validate plugins/collective      # --strict fails on purpose: no version (unpinned)
sh tools/check-marketplace.sh                  # naming and dependency rules
claude --plugin-dir plugins/collective --plugin-dir plugins/collective-accounts   # add any director
cd plugins/collective && claude plugin eval . --runs 1 --ablation none
# collective-accounts/evals needs core loaded too; plugin eval loads one plugin, so run that case with claude -p in a project where both are installed
sh tools/scrub-check.sh <note.md>   # 15 lines max, header on line 2
```

Shared notes change only through `collective:propose-learning`, the merger's weekly `tend` run, and one named merger. Never auto-merge.
