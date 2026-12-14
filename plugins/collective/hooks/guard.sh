#!/bin/sh
# collective guard. Reads the PreToolUse JSON on stdin. Lists come from skills/collective/policy.json
# (one list per line, read with sed: no jq or python).
#   ask:   plugin hook, every session. A connector call that sends, deletes, shares or moves
#          (name ends with an entry of confirm_tool_patterns) makes Claude Code ask the person first. Unreadable input or a
#          missing policy also asks: never a silent allow.
#   block: hook in the collective skill's frontmatter, active only once collective runs. Blocks the
#          browser and computer use (blocked_tool_patterns). Unreadable input or a missing policy blocks.
set -f
POLICY="$(dirname "$0")/../skills/collective/policy.json"
input=$(cat | tr -d '\n\r')
list() { [ -f "$POLICY" ] && sed -n "s/^[[:space:]]*\"$1\"[[:space:]]*:[[:space:]]*\[\(.*\)\].*/\1/p" "$POLICY" | tr ',' '\n' | sed 's/^[[:space:]]*"//; s/"[[:space:]]*$//' | grep -v '^$'; }
tool=$(printf '%s' "$input" | sed -n 's/.*"tool_name"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')

ask() {
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"ask","permissionDecisionReason":"collective: %s"}}\n' "$1"
  exit 0
}
block() { printf '%s\n' "collective: $1 No busques otra forma; usa los conectores." >&2; exit 2; }

case "$1" in
ask)
  [ -f "$POLICY" ] || ask "falta policy.json; confirma esta acción."
  [ -n "$tool" ] || ask "no pude leer qué herramienta es; confirma esta acción."
  for p in $(list confirm_tool_patterns); do
    case "$tool" in *"$p") ask "$tool envía, borra, comparte o mueve algo. ¿Lo confirmas?" ;; esac
  done
  exit 0
  ;;
block)
  [ -f "$POLICY" ] || block "Falta policy.json, así que las herramientas MCP quedan bloqueadas."
  [ -n "$tool" ] || block "No pude leer qué herramienta es, así que queda bloqueada."
  for p in $(list blocked_tool_patterns); do
    case "$tool" in *"$p"*) block "La herramienta $tool (navegador o control del equipo) está bloqueada." ;; esac
  done
  exit 0
  ;;
esac
exit 0
