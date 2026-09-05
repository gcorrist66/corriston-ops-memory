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


# Deployment Rules

Added 2026-07-24 after three production regressions in one day, all from the same
root cause: multiple machines (Mac mini + MacBook Pro) and multiple agents
deploying from whatever source happened to be local.

- **Fetch before you reason about branches.** A stale clone makes `origin/*` refs
  lie. On 2026-07-24 a clone last fetched the previous afternoon reported that a
  live production feature "did not exist on any branch." It existed on real
  `origin/main`. Run `git fetch --all` first, and if it fails (no credentials),
  say so instead of drawing conclusions from stale refs.
- **Deploy production only from clean `origin/main`.** Never from a local
  feature branch, never from a working tree with uncommitted changes. Deploying
  a branch that lacks work already on main silently reverts that work — this
  removed the Content Miner portal routes from production for roughly 40 minutes.
- **Merge to main first, then deploy.** If the work is on a feature branch,
  merge and push before deploying, and confirm nothing on main is lost in the
  resolution. Enumerate every conflict resolved in favor of one side, and name
  the commits whose changes were dropped.
- **Before deploying, diff what production has against what you are about to
  ship.** State plainly which routes, pages, or features exist in one and not the
  other. "It builds" is not the same as "it does not remove anything."
- **Never run a legacy build/generator script without checking it can still
  reproduce production.** `_build_pages.py` in jags-consultants regenerates every
  HTML file from templates that drifted months behind the hand-edited live site;
  running it stripped GA4 and LocalBusiness schema from all pages. If production
  HTML contains anything no script generates, the generator is retired — edit the
  HTML directly and say so.
- **Verify after deploy against the live URL**, not the build log. Confirm both
  the thing you shipped and at least one unrelated existing feature still works.

# Client-Facing Links

Added 2026-08-06 during the MindCloud proposal build.

- **Never put a raw third-party URL in front of a client.** Stripe Payment Links
  (`buy.stripe.com/fZu9ALbsK8Ht11Y4Tt9Zm0c`), and anything else that is a
  vendor domain plus a random hash, read as phishing. A prospect being asked for
  $2,500/month should never be sent to a domain that does not carry the
  Corriston name. This applies to payment links, scheduling links, file links,
  and form links.
- **Client-facing URLs live on corristonconsulting.com and are human-readable.**
  Route payments through a Corriston path that redirects, or configure Stripe's
  custom-domain option for Checkout and Payment Links. The destination can be
  Stripe; the link the client sees should not be.
- **The same applies to slugs.** Machine-looking suffixes on proposal URLs
  (`/proposals/mindcloud-link-authority-8f42`) undercut a document that is
  otherwise arguing for credibility. If a proposal needs an unguessable URL,
  gate it behind portal auth rather than obfuscating the slug — obfuscation
  looks cheap and protects nothing once the link is forwarded.
- **Rule of thumb before sending anything:** read every URL in the message as if
  it arrived from a stranger. If any of them would make you hesitate, replace it.
