#!/bin/sh
# collective directors: on each prompt, tell collective which catalog directors are on and which are off.
# Catalog: "directors" in skills/collective/policy.json (one "key": "what it does" per line).
# On/off: "collective-<key>@collective-agent": true|false in enabledPlugins, read from the settings
# scopes in precedence order (managed, local, project, user); the first scope that names it wins.
# Fails open: any error, or no settings file naming collective@collective-agent (state unknown), prints nothing and exits 0. Chat has no hooks.
{
POLICY="$(dirname "$0")/../skills/collective/policy.json"
[ -f "$POLICY" ] || exit 0
P=${CLAUDE_PROJECT_DIR:-$PWD}
H=${CLAUDE_CONFIG_DIR:-$HOME/.claude}
SCOPES="/Library/Application Support/ClaudeCode/managed-settings.json
/etc/claude-code/managed-settings.json
$P/.claude/settings.local.json
$P/.claude/settings.json
$H/settings.json"
IFS='
'
on=""; off=""; seen=""
# State is known only when a settings file names core itself; otherwise stay silent.
for f in $SCOPES; do [ -f "$f" ] && grep -q '"collective@collective-agent"' "$f" && seen=1; done
cat=$(sed -n '/^[[:space:]]*"directors"[[:space:]]*:[[:space:]]*{/,/^[[:space:]]*}/p' "$POLICY" | sed -n 's/^[[:space:]]*"\([a-z0-9-]*\)"[[:space:]]*:[[:space:]]*"\(.*\)",\{0,1\}[[:space:]]*$/\1|\2/p')
[ -n "$cat" ] || exit 0
for row in $cat; do
  key=${row%%|*}; what=${row#*|}
  state=""
  for f in $SCOPES; do
    [ -f "$f" ] || continue
    v=$(sed -n -E "s/.*\"collective-$key@collective-agent\"[[:space:]]*:[[:space:]]*(true|false).*/\1/p" "$f" | head -1)
    [ -n "$v" ] && { state=$v; break; }
  done
  if [ "$state" = true ]; then on="$on${on:+, }$key"; else off="$off${off:+; }$key ($what)"; fi
done
[ -n "$seen" ] || exit 0
printf 'collective. Directores instalados: %s. No instalados: %s. Si la petición encaja con uno no instalado, la primera línea de la respuesta es la línea "Actívalo" del skill collective.\n' "${on:-ninguno}" "${off:-ninguno}"
} 2>/dev/null || true
exit 0
