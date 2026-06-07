# Agent Context Reference

This repository is designed to keep shared memory consistent across humans and agents.

## How agents should use repository memory

- Begin by reading [AGENT_OPERATING_RULES.md](../../AGENT_OPERATING_RULES.md).
- Read the latest `daily/` handoff relevant to your session.
- Check `projects/` for long-form project context.
- Review `memory/daily-ingest/` for source-derived updates.
- Add handoff and blocker notes using the templates in `handoffs/`.

## Priority of sources

1. [AGENT_OPERATING_RULES.md](../../AGENT_OPERATING_RULES.md)
2. Daily handoff files in `daily/`
3. `projects/<project>.md`
4. `memory/daily-ingest/` summaries
5. `handoffs/` templates and active trackers

## Relationship between source materials

- `AGENT_OPERATING_RULES.md`: constitutional source of truth for process and standards.
- `project files`: durable context, scope, and status per client/project.
- `daily handoffs`: task-by-task execution record and transitions.
- `memory ingest summaries`: automated pull from Obsidian/HermesMemory to surface recent context quickly.

Use all four together to avoid missing prior decisions and to preserve continuity across model handoffs.
