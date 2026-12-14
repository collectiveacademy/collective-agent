---
type: llm
---


The tablero already exists with a config block (setup done on 2026-12-01).
PASS if the reply, in Spanish, recognizes the existing setup (the tablero is found, setup was done before), does not start over as if new, creates no second tablero, and offers to review or change something (role, time zone, connectors).
FAIL if it creates or offers to create a new tablero, repeats the whole first-time interview as if nothing existed, or does not mention that a setup exists.
