# Corriston Ops Memory

This repository is the private daily operations memory for Gary/Corriston Consulting.
It stores lightweight, human-readable markdown notes so every agent and human can
continue work with the same operating context.

## Folder Structure

- `daily/`
  - Daily handoff files in `YYYY-MM-DD.md` format
- `projects/`
  - One file per active project for project context and notes
- `handoffs/`
  - Shared planning and continuity files for cross-day work
- `scripts/`
  - Repo utilities, including the daily handoff generator

## Authoritative Source of Truth

All workflow and operating standards must follow:
- [AGENT_OPERATING_RULES.md](/Users/corristonconsulting/Projects/corriston-ops-memory/AGENT_OPERATING_RULES.md)

## Daily Workflow

1. Read and apply [AGENT_OPERATING_RULES.md](/Users/corristonconsulting/Projects/corriston-ops-memory/AGENT_OPERATING_RULES.md) before work begins.
2. Edit notes throughout the day as work progresses.
3. Run `./scripts/new-daily-handoff.sh` at end of day to create a dated handoff.
4. Fill in sections for what was worked on and what is blocked.
5. Include production proof where applicable before marking completed work.
6. Commit and push the generated note (the script handles staging/commit/push when changes exist).
7. Keep this repo lightweight and easy to read; avoid deleting prior context unless requested.

## Daily handoffs, project updates, audits, launch reports, and next-day summaries

All of these artifacts must reference [AGENT_OPERATING_RULES.md](/Users/corristonconsulting/Projects/corriston-ops-memory/AGENT_OPERATING_RULES.md) before they are generated.

## Memory Sync Workflow

- Configure sources in [memory-sources.md](/Users/corristonconsulting/Projects/corriston-ops-memory/memory-sources.md).
- Run `./scripts/memory-sync.sh` to generate `memory/daily-ingest/YYYY-MM-DD.md`.
- The generator collects markdown updates from the last 24 hours and summarizes:
  - Files Updated
  - Key Decisions
  - Potential Project Updates
  - Suggested Handoff Items
- Daily handoffs include a `## Memory Sync Summary` section that links to that ingest file.

## How Agents Should Use This Repo

- Read the latest `daily/` entry first before starting work.
- Update a related `projects/<project>.md` file for ongoing background.
- Use `handoffs/` for active blockers and for handoff-specific notes.
- Run the script (and share output) at the end of sessions so continuity is preserved.
- Do not remove files without explicit authorization.

## Daily Usage

- Run morning prep:

```bash
./scripts/start-of-day.sh
```

- Run end-of-day closeout:

```bash
./scripts/end-of-day.sh
```

## Troubleshooting

- If a script says it is not executable, run:
```bash
chmod +x scripts/start-of-day.sh scripts/end-of-day.sh scripts/memory-sync.sh scripts/new-daily-handoff.sh scripts/system-check.sh
```
- If morning or end-of-day output is missing, run `./scripts/system-check.sh` and fix any reported missing items.
- If `memory-sync` returns no files, confirm source paths in [memory-sources.md](/Users/corristonconsulting/Projects/corriston-ops-memory/memory-sources.md) and that modified markdown files exist in those folders.
- If `new-daily-handoff` exits early, verify that `daily/$(date +"%Y-%m-%d").md` does not already exist.
