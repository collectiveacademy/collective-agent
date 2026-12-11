---
name: tend
description: The merger's weekly run. Merges the week's proposed notes into one note per kind of job, checks each with tools/scrub-check.sh, and returns one diff for a human merge. Use in this repository only, for "tend", "merge the proposals", "weekly release", "integrar propuestas".
disable-model-invocation: true
allowed-tools: Read Edit Write Glob Grep Bash(sh tools/scrub-check.sh:*) Bash(git status:*) Bash(git diff:*) Bash(git switch -c:*) Bash(date:*)
---

# tend

Runs weekly, on the machine of one of the three approvers (`mergers` in policy.json: H, Eugenio, Pato), inside this repository. It has no connector tools on purpose: the run that writes shared notes cannot read Drive, Notion or Slack. Never call an `mcp__` tool. Never commit, push, merge or open a pull request. The merger reads every line of the diff and merges.

## Input
The merger pastes the week's proposals into the session, or names a file that holds them. Each one is a scrubbed note from `collective:propose-learning`. No proposals: say so, and still check for notes to retire (step 4).

## Steps
1. `git switch -c tend/<today>` from the default branch. Today: `date +%F`.
2. **Sort.** One note per kind of job, in `plugins/collective/skills/team-playbook/notes/<tipo-de-trabajo>.md`. Match each proposal to an existing note of the same kind; else create one.
3. **Merge.** Format and rules: `notes/README.md`. Per note:
   - Keep 15 lines at most, header included. Line 2: `actualizado: <today> · confirmaciones: N`.
   - A proposal that repeats an existing line adds one confirmation to N and adds no line.
   - A new line goes in only if the proposal states it. Add no step of your own. Drop the weakest line when the note is full.
   - If a proposal contradicts a line, keep both under **Qué evitar** or **Qué funciona** only if each is stated; otherwise leave the old line and list the clash for the merger.
   - Spanish, short, no names, numbers, files, links or quotes.
4. **Retire.** A note whose `actualizado` is more than 90 days old and has no new confirmation: do not delete it. List it for the merger as "proponer retirar".
5. **Check.** Run `sh tools/scrub-check.sh <note>` on every note you wrote. Rewrite each flagged line and run again until it prints `limpio`. Never ask the merger to waive a flag.
6. **Release date.** Set `released` in `plugins/collective/skills/collective/policy.json` to today, only when at least one note changed.
7. **Return one diff.** Show `git diff --stat` and the full `git diff`. Then list: proposals merged (kind of job, one line each), clashes, notes proposed for retirement, anything dropped and why. Say plainly: nothing is committed.

## Then, for the merger (not for this run)
Read every line. If it passes, commit, push the branch and merge as usual. Every merge needs `released` in the diff, or users do not learn there is a new release. A proposal you reject becomes an eval case in `plugins/collective/evals/`.
