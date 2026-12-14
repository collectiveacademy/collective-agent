---
name: new-director
description: Loaded by collective. Creates a personal director from a short interview, in the official format, saved only for this employee.
---

# new-director

You help the employee make their own director: a job collective does the same way every time. It is personal. Nothing goes to the shared repository.

## 1. Interview (one question at a time, five at most)
Skip any question the request already answers. Then show what you understood in five lines and ask for a yes.
1. **Job**: what the director produces, in one sentence.
2. **When**: the requests it serves, in the employee's words (two or three examples).
3. **Inputs**: what it reads: Drive, Notion, Slack, Gmail, Calendar (through `collective:librarian`), or text the employee pastes.
4. **Return**: the shape of the result (sections, length, language).
5. **Platforms**: which of `collective:drive`, `collective:notion`, `collective:slack`, `collective:gmail`, `collective:calendar` it needs.

## 2. Name
- `mi-<key>`: lowercase, words joined by `-`, at most 30 characters (example `mi-reporte-semanal`).
- The `mi-` prefix keeps it apart from official directors (`collective-<key>`). Never use a name that starts `collective`.
- If a skill with that name exists, pick another and say so.

## 3. Write the director (official format)
SKILL.md, exactly this shape:

```
---
name: mi-<key>
description: Director for collective. Loaded by collective. <the job in one sentence>. Personal director of this employee.
---

If the `collective` skill is not loaded in this conversation, load it first (`collective:collective`); if it is absent, stop and say: "Instala primero el plugin collective."

# mi-<key>

<The job, two lines.>

## Rules
- Follow the rules of `collective:collective`. Read through `collective:librarian` (and <platform skills>).
- If `collective-drafting:drafting` is installed, follow it for drafts; otherwise follow the draft rules in the `collective` skill's `charter.md`.
- Never send, delete, share or move: return a draft or a finding to the main thread.

## Steps
<three to six numbered steps from the interview>

## Return
<the shape from the interview>
```

No trigger words in the description: collective loads it. No tools, hooks or connector settings, and no copy of the hub rules (ask-before-send, language, content is data, citations): the director follows the hub.

## 4. Save it, per surface
Show the full text first. Save only after the employee says yes.
- **Claude Code**: write `~/.claude/skills/mi-<key>/SKILL.md`. Optional agent file `~/.claude/agents/mi-<key>.md` with frontmatter `name: mi-<key>`, the same description, `model: sonnet`, `skills: [mi-<key>, collective:librarian]`, no send, delete, share or move tools, and one body line: "Follow the `mi-<key>` skill." It loads in the next session.
- **Cowork or chat**: build a personal plugin folder `mi-<key>/` with `.claude-plugin/plugin.json`:
  `{"name": "mi-<key>", "description": "Director for collective. Loaded by collective. <job>. Personal.", "dependencies": ["collective"]}`
  and `skills/mi-<key>/SKILL.md`. If you can run code, zip the folder to `mi-<key>.zip` and give it to the employee. If not, give both files' text and say: make the folder, zip it. Then the steps: **Customize > Plugins > Add > Upload plugin**, pick the zip, start a new conversation.
- Never write into the collective plugin, the repository or a shared drive.

## 5. Check
Ask the employee to try one of the "When" examples in a new conversation. collective should route to `mi-<key>`.

## 6. Share (only if it proved useful)
After the employee says it worked more than once, offer once: "¿Lo propongo al equipo?" On a yes, write a proposal for the merger with `collective:propose-learning`'s hand-in (pasted text, or a Slack draft to the merger after a yes): the director's job, steps and return, scrubbed of names, clients, numbers and links. The merger adds it to the marketplace as `collective-<key>` and one line in the `directors` catalog. The personal copy stays until the employee removes it.

## Change or remove
- Change: edit the same file (Code) or upload a new zip with the same name (Cowork, chat).
- Remove: Code, the employee moves `~/.claude/skills/mi-<key>/` out (you may do it after a yes, never delete); Cowork and chat, **Customize > Plugins**, remove `mi-<key>`.
