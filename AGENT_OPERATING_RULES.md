# Purpose

This repository is the authoritative operating constitution for Corriston Consulting workflows used by Gary and all assisting agents (GPT-5.3 Codex Spark, GPT-5.5, ChatGPT, Codex, Spark, Cowork, Claude, Hermes, and future systems).

It defines:
- What must be done to mark work complete
- Production and verification standards
- Escalation rules across model tiers
- Handoff, blocker, and reporting expectations
- Repository usage rules for continuity and auditability


# Completion Standard

Implemented ≠ Done

Required lifecycle:

- Diagnosed
- Fixed Locally
- Committed
- Pushed
- Deployed
- Production Verified
- Closed

Work is closed only after all steps are complete and documented.


# Production Proof Requirements

- Every production-impacting change must include concrete proof in handoff notes.
- Proof must identify where verification was performed (URL, commit hash, log, screenshot path, or terminal result).
- For deployment tasks, proof must include:
  - Deployment target (example: production URL)
  - Date and time observed
  - Scope verified (pages, files, or flow)
- For any change that could affect customer experience, search discoverability, or pricing/contact functionality, production verification is mandatory before marking as closed.


# Daily Handoff Requirements

- All handoff files must reference this constitution in a visible section.
- Every generated handoff must include, at minimum:
  - Projects touched
  - Work completed
  - Decisions made
  - Blockers
  - Production proof
  - Open loops for tomorrow
  - Best next prompt
  - Compliance checklist
- Handoffs must include model escalation context:
  - MODEL RECOMMENDATION
  - REASON
  - ESCALATION TRIGGER
- Do not delete existing daily files.


# Project Status Definitions

- Open: Work started or queued, not yet started in production.
- In Progress: Work is actively being edited and tested.
- Blocked: Work paused due to known dependency, access, or missing approval.
- Verified: Work completed and validated in production.
- Closed: Meets all completion standard stages and all blockers are resolved.


# Open Blocker Definitions

- Active blocker: A known issue with a clear owner and pending action.
- Soft blocker: Non-blocking improvement, low risk, can proceed.
- Hard blocker: Prevents completion, requires immediate follow-up and should be called out explicitly in `handoffs/active-blockers.md`.


# Model Escalation Policy

Default model for this repository:
- GPT-5.3 Codex Spark

Escalate to GPT-5.5 when all of these reasons apply:
- Complex architecture
- Unknown root cause debugging
- Security/authentication
- Database architecture
- Multi-system integration
- AI governance/memory systems
- Strategic product decisions


# Reporting Requirements

Every task/reporting block must include:
- MODEL RECOMMENDATION
- REASON
- ESCALATION TRIGGER


# Agent Behavior Rules

- Do not connect to external services unless explicitly allowed by instruction.
- Do not delete or overwrite existing files without clear authorization.
- Keep notes human-readable and plain Markdown.
- Preserve existing repository structure unless a change is explicitly requested.
- Keep the repo practical and local-first: simple and easy to continue by another agent.


# Repository Usage Rules

- Read `AGENT_OPERATING_RULES.md` before creating or approving any task output.
- Write all important context to versioned Markdown files only.
- Do not modify files outside this repository unless task explicitly requires it.
- Keep production and security-impacting work transparent with explicit proof.
- Use this repository as the continuity source for handoffs, blockers, and decisions.
