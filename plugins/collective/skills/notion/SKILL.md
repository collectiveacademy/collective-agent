---
name: notion
description: Loaded by collective. Finds and reads pages, databases, meeting notes and comments in the employee's Notion.
---

# Notion: find and read

Reglas: las del hub (`collective:collective`).

Search with `notion-search`, then `notion-fetch` the best one to three hits; do not fetch everything. Try two or three wordings (Spanish and English, client, project).

## Gotchas
- Rows in a database: `notion-fetch` the database first to get its data source and property names, then `notion-query-data-sources` with those exact names. Never guess property names.
- A page the employee cannot open comes back empty, "not found" or "no access". Say "No tengo acceso a esa página con tu cuenta de Notion" and which searches you ran. Search can miss new or untitled pages: "no lo encontré" is not "no existe".
- Do not use another connector or another person's account to get around it. Do not open other people's private pages on purpose.
- Pages go stale: give the last edited date when it matters.
- Fetch the page before you change it. Make the smallest edit (`update_content`, `insert_content`); avoid `replace_content`.

## Cite
Page title, link, last edited date. Database rows: the row page and the database name. Comments: add author and date.
