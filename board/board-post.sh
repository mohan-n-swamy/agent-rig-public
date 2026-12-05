#!/usr/bin/env bash
# Atomic append-only multi-agent status board writer (flock-serialized).
# Usage: board-post.sh <project> <start|working|handoff|done|blocked> "<summary>"
set -euo pipefail
BOARD_DIR="${AGENT_BOARD_DIR:-$HOME/.local/share/agent-board}"
mkdir -p "$BOARD_DIR"
PROJECT="${1:?project required}"
KIND="${2:?kind required (start|working|handoff|done|blocked)}"
TEXT="${3:?summary text required}"
HOST="${AGENT_HOST_LABEL:-$(hostname -s)}"
HARNESS="${AGENT_HARNESS_LABEL:-cli}"

case "$KIND" in
  start|working|handoff|done|blocked) ;;
  *) echo "Invalid kind: $KIND" >&2; exit 2 ;;
esac

LINE="$(date -u +%FT%TZ) | $HOST | $HARNESS | $PROJECT | $KIND | $TEXT"
printf '%s\n' "$LINE" | flock "$BOARD_DIR/.lock" tee -a "$BOARD_DIR/BOARD.md" >/dev/null
echo "$LINE"
