# Diagrama de sistema (system diagram with labels, many boxes)

Job: show how a system, its people or agents, and its information flow fit together, for a reader who needs labels.
Example: `ejemplo-diagrama-2026-12-11.html` (a diagram of @collective as of 2026-12-11). Quality example only; the architecture has changed since.

## What works
- Plan first. List every box and every arrow, each tied to a source. Name the open questions as `[CONFIRMAR]`; default each one in writing.
- Build by hand: one SVG inside one self-contained HTML file (opens offline). In Claude Code, also a PNG at 2x for slides and Notion.
- Bands for layers, top to bottom, labels in a left rail. A numbered flow strip below the bands tells the information path in order.
- Draw roles, not people's names, unless the employee says names are fine.
- Dashed line or box: "next phase" or a read-only dependency. Solid: a call.
- One accent colour, only on the main element and on the step that needs a person's yes.
- Keep the team's own terms and language.
- Where a written description and the real files disagree, draw the files and flag the description.

## What to avoid
- A fan of arrows that seems to start from one box when it comes from a group. Start it from a bus line or a group bracket.
- Reviewing a sample only. Review the whole file, then read every arrow against the plan.
- Forcing a tool that does not fit the job.
