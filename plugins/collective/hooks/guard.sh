#!/bin/sh
# collective pilot guard: read and draft only.
# Reads the PreToolUse JSON on stdin. Exit 2 blocks the call; stderr is the reason Claude sees.
# Mode "mcp": on claude.ai connectors (server claude_ai_* or a UUID, as the desktop app names them),
#   allow only read verbs and slack_send_message_draft. Other MCP servers are left alone.
# Browser and computer-use tools (claude-in-chrome, Claude_Browser, computer-use) are blocked under any prefix.
# Mode "files": block Bash, Write and Edit that touch the Google Drive for desktop folder (it syncs to Drive).
input=$(cat)
say() { printf '%s\n' "collective (piloto): solo lectura y borradores. $1 Deja el borrador en la conversación (o como borrador de Slack) para que la persona lo envíe. No busques otra forma." >&2; exit 2; }

case "$1" in
mcp)
  tool=$(printf '%s' "$input" | sed -n 's/.*"tool_name"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
  case "$tool" in
    *claude-in-chrome__*|*Claude_Browser__*|*computer-use__*|*remote-devices__computer_*)
      say "El navegador y el control del equipo están bloqueados en el piloto." ;;
  esac
  rest=${tool#mcp__}; server=${rest%%__*}; name=${tool##*__}
  is_connector=no
  case "$server" in claude_ai_*) is_connector=yes ;; esac
  if printf '%s' "$server" | grep -Eq '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'; then is_connector=yes; fi
  [ "$is_connector" = yes ] || exit 0
  [ "$name" = "slack_send_message_draft" ] && exit 0
  verb=${name#slack_}; verb=${verb#notion-calendar-}; verb=${verb#notion-}
  case "$verb" in
    search|fetch|page-view|memory-search|get[-_]*|list[-_]*|read[-_]*|search[-_]*|fetch[-_]*|query[-_]*|download[-_]*|view[-_]*|suggest[-_]*) exit 0 ;;
  esac
  say "La herramienta $name escribe o actúa en un espacio compartido y está bloqueada."
  ;;
files)
  if printf '%s' "$input" | grep -Eq 'CloudStorage/GoogleDrive|/My Drive/|/Mi unidad/|/Shared drives/|/Unidades compartidas/'; then
    say "Esa carpeta se sincroniza con Google Drive y está bloqueada."
  fi
  exit 0
  ;;
esac
exit 0
