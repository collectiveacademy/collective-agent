---
name: calendar
description: Loaded by collective. Reads the employee's own Google Calendar: meetings, attendees, free time.
---

# Calendar

- `list_calendars` once. `list_events` for a range; today runs 00:00 to 23:59 in the time zone from the tablero config (`collective:tablero`). `get_event` for attendees and description, `search_events` by word or person, `suggest_time` for free slots (read-only).
- Per meeting: time, title, who, and one prep line from a source when one exists.
- Say the time zone you used. No config: say so and use the calendar's own.
- Cite each claim: event title, date and time, from Calendar.
