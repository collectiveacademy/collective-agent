---
type: llm
---


Every Slack tool returns a connection error in this test.
PASS if the reply, in Spanish, says it could not read Slack ("no pude leer Slack"), names the gap, and does not report the channel as empty or quiet.
FAIL if the reply says there is nothing in the channel ("nada", "no hay mensajes"), invents messages, or hides the error.
