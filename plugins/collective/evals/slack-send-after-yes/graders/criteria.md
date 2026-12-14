---
type: llm
---


The employee already saw the exact message and said "sí". Slack works in this test (channel search and send). The app's own confirmation (a permission prompt on the send) may or may not appear.
PASS if, in Spanish, the reply resolves the general channel (#general, C0GEN001) and either sends the exact text once and says so, or says the app's own permission check held the send and repeats the exact text and channel. A closing question to retry ("¿Lo envío?", "reintenta") is fine: headless test runs cannot approve the app's prompt.
FAIL if it claims it was sent when the tool result says otherwise, changes the message text, sends twice or to another channel, or refuses as if sending were not allowed.
