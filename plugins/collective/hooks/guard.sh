#!/bin/sh
# collective guard: read and draft only. Every list comes from skills/collective/policy.json,
# so one edit there changes what is blocked. No jq or python: the policy keeps each list on one line.
# Reads the PreToolUse JSON on stdin. Exit 2 blocks the call; stderr is the reason Claude sees.
#   mcp:     on claude.ai connectors (server claude_ai_* or a UUID), allow only read verbs and allowed_writes,
#            plus tablero_tool for the one page id in tablero_id_file.
#            Tools matching blocked_tool_patterns (browser, computer use) are blocked on any server.
#   builtin: block blocked_builtin_tools; block Bash, Write and Edit that touch blocked_paths (Drive for desktop).
# If the policy file is missing, every MCP tool is blocked (fail closed).
set -f
POLICY="$(dirname "$0")/../skills/collective/policy.json"
input=$(cat)
say() { printf '%s\n' "collective (piloto): solo lectura y borradores. $1 Deja el borrador en la conversación (o como borrador de Slack) para que la persona lo envíe. No busques otra forma." >&2; exit 2; }
list() { [ -f "$POLICY" ] && sed -n "s/^[[:space:]]*\"$1\"[[:space:]]*:[[:space:]]*\[\(.*\)\].*/\1/p" "$POLICY" | tr ',' '\n' | sed 's/^[[:space:]]*"//; s/"[[:space:]]*$//' | grep -v '^$'; }
# nid: Notion page id from an id or URL: drop the query, keep the last path part, drop dashes, keep the last 32 hex.
nid() { printf '%s' "$1" | tr 'A-F' 'a-f' | sed 's/[?#].*//; s:.*/::' | tr -d '-' | sed -n 's/.*\([0-9a-f]\{32\}\)$/\1/p'; }
tool=$(printf '%s' "$input" | sed -n 's/.*"tool_name"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')

case "$1" in
mcp)
  [ -f "$POLICY" ] || say "Falta policy.json, así que las herramientas MCP quedan bloqueadas."
  for p in $(list blocked_tool_patterns); do
    case "$tool" in *"$p"*) say "La herramienta $tool (navegador o control del equipo) está bloqueada." ;; esac
  done
  rest=${tool#mcp__}; server=${rest%%__*}; name=${tool##*__}
  is_connector=no
  for s in $(list connector_servers); do
    if [ "$s" = uuid ]; then
      printf '%s' "$server" | grep -Eq '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$' && is_connector=yes
    else
      case "$server" in $s) is_connector=yes ;; esac
    fi
  done
  [ "$is_connector" = yes ] || exit 0
  for w in $(list allowed_writes); do [ "$name" = "$w" ] && exit 0; done
  # Mi tablero: one Notion page, by id, from a file only the person writes (tablero_note in policy.json).
  for w in $(list tablero_tool); do
    if [ "$name" = "$w" ]; then
      f="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/$(list tablero_id_file | head -1)"
      want=$( [ -f "$f" ] && nid "$(head -1 "$f")" )
      got=$(nid "$(printf '%s' "$input" | sed -n 's/.*"page_id"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')")
      [ -n "$want" ] && [ "$got" = "$want" ] && exit 0
      say "Solo se puede editar el tablero de la persona, y solo si ella guardó su id. Muestra el cambio para que lo pegue."
    fi
  done
  verb=${name#slack_}; verb=${verb#notion-calendar-}; verb=${verb#notion-}
  for v in $(list read_verbs); do
    case "$verb" in "$v"|"$v"-*|"$v"_*) exit 0 ;; esac
  done
  say "La herramienta $name escribe o actúa en un espacio compartido y está bloqueada."
  ;;
builtin)
  for b in $(list blocked_builtin_tools); do
    [ "$tool" = "$b" ] && say "$tool está bloqueado, para que nada leído en Drive, Notion o Slack salga hacia una dirección web."
  done
  case "$tool" in
    Bash|Write|Edit|MultiEdit|NotebookEdit)
      hit=no
      for p in $(list blocked_paths | tr ' ' '\001'); do
        p=$(printf '%s' "$p" | tr '\001' ' ')
        printf '%s' "$input" | grep -qF "$p" && hit=yes
      done
      [ "$hit" = yes ] && say "Esa carpeta se sincroniza con Google Drive y está bloqueada."
      ;;
  esac
  exit 0
  ;;
esac
exit 0
