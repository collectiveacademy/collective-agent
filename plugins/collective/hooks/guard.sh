#!/bin/sh
# collective guard: blocks the browser and computer use. Connector tools (Drive, Notion, Slack, Gmail, Calendar)
# are open in full (mode "full" in policy.json); the check before a send, delete, share or move lives in the skills.
# Every list comes from skills/collective/policy.json. No jq or python: the policy keeps each list on one line.
# Reads the PreToolUse JSON on stdin. Exit 2 blocks the call; stderr is the reason Claude sees.
#   mcp:     block blocked_tool_patterns (browser, computer use) on any server; allow the rest.
# If the policy file is missing, every MCP tool is blocked (fail closed).
set -f
POLICY="$(dirname "$0")/../skills/collective/policy.json"
input=$(cat)
say() { printf '%s\n' "collective: $1 No busques otra forma; usa los conectores." >&2; exit 2; }
list() { [ -f "$POLICY" ] && sed -n "s/^[[:space:]]*\"$1\"[[:space:]]*:[[:space:]]*\[\(.*\)\].*/\1/p" "$POLICY" | tr ',' '\n' | sed 's/^[[:space:]]*"//; s/"[[:space:]]*$//' | grep -v '^$'; }
tool=$(printf '%s' "$input" | sed -n 's/.*"tool_name"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')

case "$1" in
mcp)
  [ -f "$POLICY" ] || say "Falta policy.json, así que las herramientas MCP quedan bloqueadas."
  for p in $(list blocked_tool_patterns); do
    case "$tool" in *"$p"*) say "La herramienta $tool (navegador o control del equipo) está bloqueada." ;; esac
  done
  exit 0
  ;;
esac
exit 0
