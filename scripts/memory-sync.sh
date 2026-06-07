#!/usr/bin/env bash
set -euo pipefail

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "Error: this script must be run inside a git repository."
  exit 1
fi

ROOT_DIR="$(git rev-parse --show-toplevel)"
SOURCES_FILE="$ROOT_DIR/memory-sources.md"
DAILY_DIR="$ROOT_DIR/memory/daily-ingest"
TODAY=$(date +"%Y-%m-%d")
INGEST_FILE="$DAILY_DIR/${TODAY}.md"
SINCE_TS=$(date -u -v -24H +"%Y-%m-%d %H:%M:%S")

if [[ ! -f "$SOURCES_FILE" ]]; then
  echo "Missing source config: $SOURCES_FILE"
  exit 1
fi

mkdir -p "$DAILY_DIR"

SOURCE_DIRS=()
while IFS= read -r SRC_LINE || [[ -n "$SRC_LINE" ]]; do
  if [[ "$SRC_LINE" == \#* ]]; then
    continue
  fi

  if [[ "$SRC_LINE" =~ ^[[:space:]]*-[[:space:]]*.+ ]]; then
    SRC_LINE="${SRC_LINE#-}"
    SRC_LINE="${SRC_LINE# }"
    if [[ -n "$SRC_LINE" ]]; then
      SOURCE_DIRS+=("$SRC_LINE")
    fi
  fi
done < "$SOURCES_FILE"

if ((${#SOURCE_DIRS[@]} == 0)); then
  echo "No source directories configured in $SOURCES_FILE"
  exit 1
fi

TMP_FILES="$(mktemp)"
TMP_DECISIONS="$(mktemp)"
trap 'rm -f "$TMP_FILES" "$TMP_DECISIONS"' EXIT

> "$TMP_FILES"

for SRC in "${SOURCE_DIRS[@]}"; do
  SRC_CLEAN="${SRC//$'\r'/}"
  if [[ "$SRC_CLEAN" == /* ]]; then
    RESOLVED_DIR="$SRC_CLEAN"
  else
    RESOLVED_DIR="$ROOT_DIR/$SRC_CLEAN"
  fi

  if [[ ! -d "$RESOLVED_DIR" ]]; then
    echo "Warning: source path missing, skipping: $RESOLVED_DIR" >&2
    continue
  fi

  find "$RESOLVED_DIR" -type f -name "*.md" -newermt "$SINCE_TS" -print >> "$TMP_FILES"
done

sort -u "$TMP_FILES" -o "$TMP_FILES"

KEY_DECISIONS=()
PROJECT_UPDATES=()

while IFS= read -r FILE_PATH || [[ -n "$FILE_PATH" ]]; do
  if [[ -z "$FILE_PATH" ]]; then
    continue
  fi

  while IFS= read -r DEC_LINE || [[ -n "$DEC_LINE" ]]; do
    KEY_DECISIONS+=("$FILE_PATH: $DEC_LINE")
  done < <(grep -nEi "(decision|decided|decision was|decision:|resolution|resolved)" "$FILE_PATH" || true)

  REL_NAME="$(basename "$(dirname "$FILE_PATH")")"
  if [[ -n "$REL_NAME" ]]; then
    PROJECT_UPDATES+=("$REL_NAME")
  fi
done < "$TMP_FILES"

sort -u <<< "${PROJECT_UPDATES[*]}" > "$TMP_DECISIONS" 2>/dev/null || true

{
  echo "# Files Updated"
  if [[ -s "$TMP_FILES" ]]; then
    while IFS= read -r FILE_PATH || [[ -n "$FILE_PATH" ]]; do
      echo "- ${FILE_PATH}"
    done < "$TMP_FILES"
  else
    echo "- No markdown files modified in the last 24 hours in configured sources."
  fi

  echo
  echo "# Key Decisions"
  if (( ${#KEY_DECISIONS[@]} > 0 )); then
    for DEC in "${KEY_DECISIONS[@]}"; do
      echo "- ${DEC}"
    done
  else
    echo "- No explicit decision lines detected."
  fi

  echo
  echo "# Potential Project Updates"
  if [[ -s "$TMP_DECISIONS" ]]; then
    while IFS= read -r PROJ || [[ -n "$PROJ" ]]; do
      [[ -z "$PROJ" ]] && continue
      echo "- ${PROJ}"
    done < "$TMP_DECISIONS"
  else
    echo "- No new project-level updates inferred from changed files."
  fi

  echo
  echo "# Suggested Handoff Items"
  if [[ -s "$TMP_FILES" ]]; then
    echo "- Review updated source notes and propagate confirmed items into project files."
    echo "- Add decisions above into today's handoff if they affect active work."
    echo "- Update blockers if any source updates changed delivery assumptions."
  else
    echo "- No new items to propagate from memory sources."
  fi
} > "$INGEST_FILE"

echo "Created daily ingest: $INGEST_FILE"
