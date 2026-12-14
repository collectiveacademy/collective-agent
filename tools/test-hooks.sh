#!/bin/sh
# test-hooks.sh: tests plugins/collective/hooks/guard.sh against its contract. POSIX sh, no jq.
# Run from anywhere. Exit 1 and print each failure.
#   ask:   a confirm tool -> permissionDecision "ask" (exit 0); a read tool -> no output (exit 0);
#          missing/unreadable tool_name or missing policy -> "ask".
#   block: a blocked tool -> exit 2; empty/unreadable tool_name or missing policy -> exit 2; else exit 0.
# The script under test runs from a temp copy, so the "missing policy" cases can delete the policy there.
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$ROOT/plugins/collective"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
fail=0

mkdir -p "$TMP/ok/hooks" "$TMP/ok/skills/collective" "$TMP/nopolicy/hooks"
cp "$SRC/hooks/guard.sh" "$TMP/ok/hooks/"
cp "$SRC/skills/collective/policy.json" "$TMP/ok/skills/collective/"
cp "$SRC/hooks/guard.sh" "$TMP/nopolicy/hooks/"   # no skills/collective/policy.json here

# check <name> <copy> <mode> <stdin> <want-exit> <want-stdout-kind: ask|none> [want-stderr-nonempty: yes|no]
check() {
  name=$1; copy=$2; mode=$3; input=$4; want_rc=$5; want_out=$6; want_err=${7:-no}
  out=$(printf '%s' "$input" | sh "$TMP/$copy/hooks/guard.sh" "$mode" 2>"$TMP/err"); rc=$?
  err=$(cat "$TMP/err")
  ok=1
  [ "$rc" = "$want_rc" ] || ok=0
  case "$want_out" in
    ask)  case "$out" in *'"permissionDecision":"ask"'*) ;; *) ok=0 ;; esac
          case "$out" in *'"hookEventName":"PreToolUse"'*) ;; *) ok=0 ;; esac ;;
    none) [ -z "$out" ] || ok=0 ;;
  esac
  [ "$want_err" = yes ] && [ -z "$err" ] && ok=0
  if [ "$ok" = 1 ]; then echo "ok   $name"; else echo "FAIL $name (exit $rc, want $want_rc; stdout: $out; stderr: $err)"; fail=1; fi
}

j() { printf '{"hook_event_name":"PreToolUse","tool_name":"%s","tool_input":{"x":"y"}}' "$1"; }
split='{
  "hook_event_name": "PreToolUse",
  "tool_name":
    "mcp__slack__slack_send_message",
  "tool_input": {}
}'
split_block='{
  "tool_name":
    "mcp__claude-in-chrome__navigate"
}'

# ask mode
check "ask: slack send asks"            ok ask "$(j mcp__slack__slack_send_message)"      0 ask
check "ask: gmail send asks"            ok ask "$(j mcp__gmail__send_message)"            0 ask
check "ask: gmail reply asks"           ok ask "$(j mcp__gmail__reply)"                   0 ask
check "ask: notion delete asks"         ok ask "$(j mcp__notion__notion-delete-pages)"    0 ask
check "ask: notion move asks"           ok ask "$(j mcp__notion__notion-move-pages)"      0 ask
check "ask: drive share asks"           ok ask "$(j mcp__drive__share_file)"              0 ask
check "ask: calendar create asks"       ok ask "$(j mcp__calendar__create_event)"         0 ask
check "ask: slack draft does not ask"    ok ask "$(j mcp__slack__slack_send_message_draft)" 0 none
check "ask: non-connector move does not ask" ok ask "$(j mcp__ccd_session__move_to_cloud)" 0 none
check "ask: gmail delete_draft does not ask" ok ask "$(j mcp__gmail__delete_draft)"   0 none
check "ask: read tool is silent"        ok ask "$(j mcp__slack__slack_read_channel)"      0 none
check "ask: search tool is silent"      ok ask "$(j mcp__notion__notion-search)"          0 none
check "ask: Bash is silent"             ok ask "$(j Bash)"                                0 none
check "ask: multi-line send asks"       ok ask "$split"                                   0 ask
check "ask: no tool_name asks"          ok ask '{"hook_event_name":"PreToolUse"}'         0 ask
check "ask: garbage asks"               ok ask 'not json at all'                          0 ask
check "ask: empty stdin asks"           ok ask ''                                         0 ask
check "ask: missing policy asks"        nopolicy ask "$(j mcp__slack__slack_read_channel)" 0 ask
# block mode
check "block: chrome blocked"           ok block "$(j mcp__claude-in-chrome__navigate)"   2 none yes
check "block: Claude_Browser blocked"   ok block "$(j mcp__Claude_Browser__navigate)"     2 none yes
check "block: computer-use blocked"     ok block "$(j mcp__computer-use__app_click)"      2 none yes
check "block: remote computer blocked"  ok block "$(j mcp__remote-devices__computer_click)" 2 none yes
check "block: multi-line chrome blocked" ok block "$split_block"                          2 none yes
check "block: slack read allowed"       ok block "$(j mcp__slack__slack_read_channel)"    0 none
check "block: slack send allowed (ask hook handles it)" ok block "$(j mcp__slack__slack_send_message)" 0 none
check "block: no tool_name blocked"     ok block '{"hook_event_name":"PreToolUse"}'       2 none yes
check "block: garbage blocked"          ok block 'not json at all'                        2 none yes
check "block: missing policy blocked"   nopolicy block "$(j mcp__slack__slack_read_channel)" 2 none yes

[ "$fail" = 0 ] && echo "all hook tests passed" || echo "hook tests failed"
exit "$fail"
