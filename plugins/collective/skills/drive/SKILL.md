---
name: drive
description: Loaded by collective. Finds and reads files in the employee's Google Drive, and the Docs, Sheets and Slides connectors that open them.
---

# Drive: find, read, cite

Reglas: las del hub (`collective:collective`).

Drive search takes a structured query: `term operator 'value'`. Filter file type with `mimeType`, never with the words "doc", "sheet" or "pdf" inside `title` or `fullText`. Start with a short `title contains`; if empty, try `fullText contains`, a synonym, Spanish and English. For "what changed lately", use `list_recent_files`.

## Read

Drive reads PDFs, Word, Excel and text. Google Docs, Sheets and Slides are separate connectors, each with its own tools: `read_doc`, `get_spreadsheet` and `get_values`, `read_presentation`. If one is not connected, say "no pude leer Docs" (or Sheets, Slides) and name the file.

## Gotchas
- `read_file_content` returns only the first 80 pages of a PDF and can look complete. Before you say something is not in a PDF longer than a few pages, get the whole file with `download_file_content`. If you cannot, say you may have seen only the first 80 pages.
- Drive can change only its own files. If it refuses a file, do not retry or copy it: name the file and link, and the employee makes the change.
- A file that will not open may be a permissions limit. Do not request access; the employee asks the owner.

## Cite
File name and link (the hub's format). Add owner and last modified date (`get_file_metadata`) when freshness matters. When several versions look alike, say which you read; prefer the newest.
