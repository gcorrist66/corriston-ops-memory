#!/usr/bin/env bash
set -euo pipefail

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "Error: this script must be run inside a git repository."
  exit 1
fi

TODAY=$(date +"%Y-%m-%d")
FILE="daily/${TODAY}.md"

if [[ -f "$FILE" ]]; then
  echo "Daily handoff already exists: $FILE"
  exit 0
fi

cat <<EOF_HANDF > "$FILE"
# Daily Ops Handoff

Rules Reference:
AGENT_OPERATING_RULES.md

## Compliance Check

- Completion standard followed?
- Production verification required?
- GPT-5.5 escalation needed?
- Open blockers documented?

# Daily Handoff - $TODAY

## Projects touched today
- 

## Work completed
- 

## Decisions made
- 

## Blockers
- 

## Production proof
- 

## Open loops for tomorrow
- 

## Best next prompt
- 

## Memory Sync Summary
- [Daily ingest summary](memory/daily-ingest/${TODAY}.md)
EOF_HANDF

git add "$FILE"

if git diff --cached --quiet; then
  echo "No staged changes to commit."
  exit 0
fi

git commit -m "chore: add daily handoff ${TODAY}" >/dev/null

echo "Created and committed: $FILE"

if git remote get-url origin >/dev/null 2>&1; then
  git push >/dev/null
  echo "Pushed changes to origin"
else
  echo "No git remote named origin. Commit created locally only."
fi
