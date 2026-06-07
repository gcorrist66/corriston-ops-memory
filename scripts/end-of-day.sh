#!/usr/bin/env bash
set -euo pipefail

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "Error: this script must be run inside a git repository."
  exit 1
fi

ROOT_DIR="$(git rev-parse --show-toplevel)"
TODAY=$(date +"%Y-%m-%d")

"$ROOT_DIR/scripts/system-check.sh"

"$ROOT_DIR/scripts/memory-sync.sh"
"$ROOT_DIR/scripts/new-daily-handoff.sh"

PRIORITY_FILE="$ROOT_DIR/handoffs/current-priorities.md"
if [[ -f "$PRIORITY_FILE" ]]; then
  cat <<EOF >> "$PRIORITY_FILE"

## Last End-of-Day Run

- $(date +"%Y-%m-%d %H:%M:%S")
- Memory sync and daily handoff executed.
EOF
fi

echo "End-of-day workflow complete for $TODAY"
echo "- Memory sync: $(if [[ -f "$ROOT_DIR/memory/daily-ingest/${TODAY}.md" ]]; then echo yes; else echo no; fi)"
echo "- Daily handoff file: daily/${TODAY}.md"
echo "- Priorities file updated: $PRIORITY_FILE"
