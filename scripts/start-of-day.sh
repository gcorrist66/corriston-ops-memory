#!/usr/bin/env bash
set -euo pipefail

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "Error: this script must be run inside a git repository."
  exit 1
fi

ROOT_DIR="$(git rev-parse --show-toplevel)"
TODAY=$(date +"%Y-%m-%d")
YESTERDAY=$(date -v -1d +"%Y-%m-%d")
BRIEF_FILE="$ROOT_DIR/daily/morning-brief-${TODAY}.md"

get_block() {
  local source_file=$1
  local start_heading=$2
  if [[ ! -f "$source_file" ]]; then
    echo "- Source file missing: $source_file"
    return 0
  fi
  awk -v heading="$start_heading" '
    $0 ~ "^# " heading { capture=1; next }
    capture && /^# / { capture=0 }
    capture && $0 !~ /^$/ { print "- " $0 }
  ' "$source_file"
}

if [[ ! -f "$ROOT_DIR/AGENT_OPERATING_RULES.md" ]]; then
  echo "Error: missing AGENT_OPERATING_RULES.md"
  exit 1
fi

cat <<EOF > "$BRIEF_FILE"
# Current Priorities

$(get_block "$ROOT_DIR/handoffs/current-priorities.md" "Current Priorities")

# Open Blockers

$(get_block "$ROOT_DIR/handoffs/active-blockers.md" "Current blockers")

# Production Verification Needed

$(get_block "$ROOT_DIR/handoffs/production-verification.md" "Scope")

# Yesterday's Handoff Summary

$(if [[ -f "$ROOT_DIR/daily/${YESTERDAY}.md" ]]; then
  echo "- Source file: ${YESTERDAY}.md"
  echo "- Projects touched:"
  get_block "$ROOT_DIR/daily/${YESTERDAY}.md" "Projects touched today"
  echo
  echo "- Blockers:"
  get_block "$ROOT_DIR/daily/${YESTERDAY}.md" "Blockers"
else
  echo "- No daily handoff found for ${YESTERDAY}."
fi)

# Memory Sync Summary

$(if [[ -f "$ROOT_DIR/memory/daily-ingest/${TODAY}.md" ]]; then
  echo "- [Today's memory ingest](memory/daily-ingest/${TODAY}.md)"
else
  echo "- No memory ingest found for today. Run ./scripts/memory-sync.sh to create one."
fi)

# Recommended Focus Today

- Convert high-priority items from Active Blockers into the start of work.
- Confirm production verification tasks before marking anything closed.
- Carry forward confirmed decisions into project files.

EOF

echo "Created morning brief: $BRIEF_FILE"
