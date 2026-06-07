# Morning workflow

1. Run `./scripts/system-check.sh`.
2. Review `AGENT_OPERATING_RULES.md` for the day’s requirements.
3. Run `./scripts/start-of-day.sh`.
4. Open `daily/morning-brief-YYYY-MM-DD.md`.
5. Set priorities and blockers into `[handoffs/current-priorities.md]`.

# Workday workflow

1. Add notes into relevant project files under `projects/` as work proceeds.
2. Track blockers in `handoffs/active-blockers.md`.
3. Capture any production verification updates in `handoffs/production-verification.md`.
4. Use the memory ingest as needed to bring in cross-context items.
5. Keep `HANDOFF` expectations in mind:
   - `daily/` handoff format
   - compliance check and decision trace
   - evidence for production verification

# End-of-day workflow

1. Run `./scripts/end-of-day.sh`.
2. Confirm the generated `memory/daily-ingest/` and `daily/YYYY-MM-DD.md` files.
3. Ensure `handoffs/current-priorities.md` includes any end-of-day status.
4. Confirm blockers and verify next-day handoff continuity.

