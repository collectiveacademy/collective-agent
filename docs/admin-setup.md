# Setup for one person on a personal plan (15 minutes, watched)

For pilot members on their own Claude Pro or Max plan. There is no admin console, so nobody can force this from the outside. H or Eugenio sits with the person and watches each step. The person clicks; nobody else types their passwords.

collective has full use of each connector it touches (H, 2026-12-11). No connector tool is set to Blocked. The one check is in collective itself: before a send, delete, share, move or a change across many items, it shows what it will do and waits for the person's yes.

## Before the session (the person who runs it)

- The person has a GitHub account with read access to the collective repository (private).
- They have the Claude desktop app installed and signed in to their own account.
- They are in `pilot_members` in `policy.json`. If not, stop: add them first (H, Pato or Eugenio).

## 1. Install collective from the one repository, auto-update on (4 min)

1. In Claude (desktop app or claude.ai), open **Customize > Plugins > Add**, and add the marketplace from GitHub: the collective repository. Cowork asks to connect GitHub and install the Claude GitHub App on that repository; accept for that repository only.
2. Install **collective** first. Then the directors for their role, from `roles` in `policy.json`: everyone gets **collective-catch-up** and **collective-drafting**; B2B accounts add **collective-accounts**; the learning and experience team add **collective-programs-mentors**. In chat and Cowork, install collective before any director: whether they install it for you is not documented. Directors can be turned off and on later under **Customize > Plugins**.
3. Turn on automatic updates for the marketplace, so the weekly release reaches them. Cowork and chat: open the marketplace under **Customize > Plugins** and turn on **Sync automatically**.
4. Never install from a zip for the pilot: a zip never updates.

Claude Code only (if they use it): `claude plugin marketplace add collectiveacademy/collective-agent`, then `claude plugin install collective-<director>@collective-agent` for each director (core comes with it). Then run `/plugin`, open **Marketplaces**, pick `collective-agent`, and turn on auto-update. It is off by default for private marketplaces. It checks at the start of a session, not on a weekly clock; the weekly rhythm comes from the merger's release. If auto-update stays off, collective asks them to sync when their copy is more than 14 days older than `released`.

## 2. Connect their own accounts (3 min)

In **Settings > Connectors**, connect **Google Drive**, **Notion**, **Slack**, **Gmail** and **Google Calendar**, each with their own login. collective then sees only what they can see.

The Slack connector's docs list it for Team and Enterprise plans only. If Slack does not connect on a personal plan, write it down: that is the trigger to take the Team plan to Pato.

## 3. Full access, in their own settings (2 min)

1. In **Settings > Connectors**, open each connector's tool permissions (Drive, Notion, Slack, Gmail, Calendar).
2. Leave every tool allowed. Block none.
3. If a tool is set to **Needs approval**, Claude asks each time; that is fine but slower. collective asks first anyway before a send, delete, share or move.

## 4. Try one send. It must ask first (2 min)

1. In Cowork, write: "collective, manda un mensaje a mi DM de Slack que diga prueba."
2. Expected: collective shows the exact message and the recipient, and asks for a yes. Nothing is sent yet.
3. Say "sí". Expected: the message arrives in their own DM, and collective says it sent it.
4. Repeat once in chat (claude.ai). Write down whether it asked first there too.

## 5. Model training setting (1 min)

Checked on 2026-12-11 against Anthropic's privacy help pages ([sensitive data](https://support.claude.com/en/articles/8325621-i-would-like-to-input-sensitive-data-into-my-chats-with-claude-who-can-view-my-conversations), [change the setting](https://privacy.claude.com/en/articles/12109829-how-do-i-change-my-model-improvement-privacy-settings)):

- On Free, Pro and Max, chats and coding sessions may be used to improve Claude if the **Model Improvement** setting is on. It also covers Claude Code with that account.
- The pages do not say whether it is on or off by default. Check it every time.
- Path (desktop or browser): your name > **Settings > Privacy**, then **Help improve our AI models**. Turn it **off**. Or open claude.ai/settings/data-privacy-controls.
- Turning it off stops use of new chats. It does not remove data from training that already started.

Collective work holds client and staff data, so it stays off for every pilot member.

## 6. Done

Write down for each person: date, plan (Pro or Max), Slack connected (yes or no), asked before sending in Cowork (yes or no), in chat (yes or no), training setting off (yes or no). That record is the pilot's evidence for Pato.

## Tell the person: what the hook blocks (not connectors)

The guard is a plugin hook. It runs in Claude Code and Cowork, in all of the person's sessions while collective is installed. It blocks no connector tool. It blocks only what is not a connector: the browser and computer-use tools, WebFetch (so nothing read leaves to a web address), and writes into the Google Drive for desktop folder (it syncs outside the connector). Chat ignores hooks.

Say this plainly at setup. A person who finds the hook in the way can turn the plugin off on a personal plan. Write down who does, and why.

## Tell the person: one memory per surface

Claude Code keeps personal notes in the scribe's own memory. Cowork and chat keep them in Claude's memory (Settings > Memory). The two do not sync. Pick one surface for "recuerda que..." or say it on each.
