# Admin setup (Owner)

For the Owner of the Collective Academy Claude organization (Team or Enterprise).
Do these before anyone in the pilot uses collective. Each step is a click path in claude.ai.
Paths are from the official docs (2026-12-11); labels can differ slightly by plan.

## 1. Block every write tool on the three connectors

This is the only guard that also works in claude.ai chat. The plugin's hook covers Cowork and Claude Code as a backstop.

1. Open **Organization settings > Connectors**.
2. Make sure **Google Drive**, **Notion** and **Slack** are added for the organization. Members then connect each one with their own account.
3. Open each connector, then its per-tool permissions. Set these tools to **Blocked**:
   - **Google Drive**: `create_file`, `update_file`, `copy_file`, `share_file`, `trash_file`, `request_access`.
   - **Google Docs**: `update_doc`. **Google Sheets**: `update_values`, `append_values`, `batch_clear_values`, `update_formulas`, `update_spreadsheet`, `insert_dimension`, `copy_sheet_to_another_spreadsheet`. **Google Slides**: `update_presentation`.
   - **Notion**: every tool whose name starts with `notion-create-`, `notion-update-`, `notion-delete-`, `notion-restore-`, `notion-set-`, plus `notion-move-pages`, `notion-duplicate-page`, `notion-resolve-suggested-edit`, `notion-upload-skill`, `notion-convert-page-to-skill`, `notion-convert-to-meetings-database`, `notion-link-meeting-note-to-calendar-event`, `notion-complete-mcp-setup`, and the Notion Calendar create, update and cancel tools.
   - **Slack**: `slack_send_message`, `slack_schedule_message`, `slack_create_canvas`, `slack_update_canvas`, `slack_create_conversation`, `slack_add_reaction`, `slack_create_list`, `slack_add_list_record`, `slack_add_list_comment`, `slack_update_list`, `slack_update_list_record`, `slack_update_list_comment`, `slack_get_file_upload_url`, `slack_complete_file_upload`.
   - Leave `slack_send_message_draft` allowed. It writes a draft into the member's own composer and sends nothing.
4. If Gmail or Google Calendar are also connected for members, block their send, reply, forward, trash and event-change tools too.

Member-level "Needs approval" is not a guard: in Cowork auto mode Claude may use such a tool without asking. Only the Owner's **Blocked** is.

## 1b. What the plugin's hook also does (Cowork and Claude Code only)

While `collective` is installed, its hook applies to every session of that member, not only collective's:
- On every claude.ai connector, only read tools run (names that start with get, list, read, search, fetch, query, download), plus `slack_send_message_draft`. Writes on any other connector (Gmail, Calendar, Granola and others) are blocked too.
- `WebFetch` is blocked, so text read from a connector cannot be sent to a web address.
- Writes into the Google Drive for desktop folder are blocked.
- Browser and computer-use tools (Claude in Chrome, the built-in browser, computer use) are blocked, under any prefix.
- Collateral: while collective is installed, it blocks every claude.ai connector write in all of that member's Code and Cowork sessions.

In chat none of this applies. Step 1 is the only guard there. Also consider turning web search and web fetch off for pilot members.

## 2. Add the plugin

Pick one route.

- **Team plan, pilot without a repository**: with **User-created skills** (or **Members can create plugins**) on in **Organization settings > Plugins & skills > Policy**, the pilot lead uploads `collective.zip` and `collective-roles.zip` from **Customize > Plugins > Add > Upload plugin**, then shares each with the four other pilot members.
- **Organization-wide**: **Organization settings > Plugins & skills > Add > Sync from GitHub**, pointing at the private repository that holds this marketplace. Then set availability.

## 3. Set availability

In **Organization settings > Plugins & skills > Inventory**, open each plugin's menu, **Default access**:

- `collective`: **Required** (or, on Enterprise, Required for a pilot group only through **Group access...**).
- `collective-roles`: **Available to install**.

## 4. Claude in Slack

Keep Claude in Slack channel memory off for the pilot. collective is not a Slack bot in v1; in Slack, Claude is always `@Claude` and acts as a service account in channels.

## 5. Claude Code users (optional)

For members on the Claude Code command line, an admin can force-install through managed settings (`extraKnownMarketplaces` and `enabledPlugins`), from **Organization settings > Claude Code > Managed settings**. Claude Code also picks up plugins synced from the member's claude.ai account at session start.

## 6. Check

- One pilot member asks collective to post in a Slack channel. It must answer with a draft and say it cannot send.
- **Organization settings > Plugins & skills > Inventory**, column **Users (30d)**, shows weekly use for the pilot's stop rule (3 of 5 by week two).
