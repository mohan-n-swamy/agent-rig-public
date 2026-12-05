#!/usr/bin/env bash
# V-gate for the pre-push hook. Drives the hook directly with fake args + manifests.
# Asserts: allowed account passes, wrong account blocks, missing manifest blocks.
set -uo pipefail

SELF_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
HOOK="$SELF_DIR/hooks/pre-push"
pass=0; fail=0

# Each case runs the hook inside a throwaway git repo with a chosen manifest.
run_case() {
  local name="$1" manifest_content="$2" remote_url="$3" want_rc="$4"
  local tmp; tmp="$(mktemp -d)"
  ( cd "$tmp" && git init -q )
  if [[ "$manifest_content" != "__NONE__" ]]; then
    printf '%s\n' "$manifest_content" > "$tmp/.allowed-remotes"
  fi
  ( cd "$tmp" && echo "" | "$HOOK" origin "$remote_url" ) >/dev/null 2>&1
  local rc=$?
  rm -rf "$tmp"
  if [[ "$rc" -eq "$want_rc" ]]; then
    echo "PASS: $name (rc=$rc)"; pass=$((pass+1))
  else
    echo "FAIL: $name (got rc=$rc, want $want_rc)"; fail=$((fail+1))
  fi
}

run_case "allowed ssh account passes"   "org_bot"        "git@github.com:org_bot/repo.git"        0
run_case "allowed https account passes" "org_bot"        "https://github.com/org_bot/repo.git"    0
run_case "host-qualified passes"        "github.com/org_bot" "git@github.com:org_bot/repo.git"    0
run_case "wrong account blocks"         "org_bot"        "git@github.com:mohan-n-swamy/repo.git"   1
run_case "missing manifest blocks"      "__NONE__"        "git@github.com:org_bot/repo.git"        1
run_case "unparseable url blocks"       "org_bot"        "file:///tmp/whatever"                    1

echo "---"
echo "$pass passed, $fail failed"
[[ "$fail" -eq 0 ]]
