#!/usr/bin/env bash
set -euo pipefail

ERRORS=0

REQUIRED_DIRS=(
  "daily"
  "projects"
  "handoffs"
  "scripts"
  "memory"
  "memory/daily-ingest"
  "memory/project-summaries"
  "memory/reference"
)

REQUIRED_HANDOFFS=(
  "handoffs/tomorrow-brief.md"
  "handoffs/active-blockers.md"
  "handoffs/production-verification.md"
  "handoffs/model-escalations.md"
  "handoffs/current-priorities.md"
)

if [[ ! -f AGENT_OPERATING_RULES.md ]]; then
  echo "MISSING: AGENT_OPERATING_RULES.md"
  ERRORS=$((ERRORS+1))
else
  echo "OK: AGENT_OPERATING_RULES.md"
fi

if [[ ! -x scripts/memory-sync.sh ]]; then
  echo "MISSING: scripts/memory-sync.sh (or not executable)"
  ERRORS=$((ERRORS+1))
else
  echo "OK: scripts/memory-sync.sh"
fi

if [[ ! -x scripts/new-daily-handoff.sh ]]; then
  echo "MISSING: scripts/new-daily-handoff.sh (or not executable)"
  ERRORS=$((ERRORS+1))
else
  echo "OK: scripts/new-daily-handoff.sh"
fi

for dir in "${REQUIRED_DIRS[@]}"; do
  if [[ ! -d "$dir" ]]; then
    echo "MISSING: $dir"
    ERRORS=$((ERRORS+1))
  else
    echo "OK: $dir"
  fi
done

for handoff in "${REQUIRED_HANDOFFS[@]}"; do
  if [[ ! -f "$handoff" ]]; then
    echo "MISSING: $handoff"
    ERRORS=$((ERRORS+1))
  else
    echo "OK: $handoff"
  fi
done

if [[ $ERRORS -gt 0 ]]; then
  echo "System check failed: $ERRORS issue(s)."
  exit 1
fi

echo "System check passed."
