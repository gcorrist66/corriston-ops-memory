# Agent File Rules

## Scope

These rules apply to all agent work across projects unless a higher-priority instruction overrides them.

## Rules

1. No agent may create project files under any of these locations unless explicitly instructed:
   - `.openclaw`
   - `~/Claude/Projects`
   - `~/Documents`

2. Working assets belong in the locked canonical project roots:
   - WSS: `/Users/corristonconsulting/Projects/website-support-studio`
   - IntrynSync: `/Users/corristonconsulting/Projects/intrynsync`
   - ConversionHealth: `/Users/corristonconsulting/Projects/conversion-health`
   - Ops Memory: `/Users/corristonconsulting/Projects/corriston-ops-memory`

3. Scratch files must be temporary and minimal:
   - Prefer in-repo ignored locations (for example, local `.tmp` folders or ephemeral output paths)
   - Remove or clean up scratch content before task completion
   - Do not treat scratch paths as deliverables

4. Deliverables must be migrated into canonical roots before completion:
   - Any file designated as part of a project’s output must land in that project’s canonical root
   - Keep no deliverable-only files in temporary or duplicate locations unless explicitly requested

5. Canonicalization hygiene:
   - Do not write new files in duplicate roots unless explicitly requested for comparison or audit
   - If conflicting files appear across roots, resolve using the canonical root as source of truth

6. Safety:
   - Do not move, delete, or create branch/cleanup actions unless explicitly requested by the user
   - Audit and report only unless migration or write action is explicitly authorized

## GARY OPERATING RULES

These rules apply to all future agents and define execution standards for this operating style.

1. Canonical Project Root Required
   All project work must live inside the approved canonical project root.
   No deliverables may remain in:
   - `.openclaw`
   - `~/Claude/Projects`
   - `~/Documents`
   - `temporary workspaces`
   before a task is marked complete.

2. Implemented ≠ Done
   Completion follows this order:
   `Diagnosed -> Fixed Locally -> Committed -> Pushed -> Deployed -> Production Verified -> Closed`
   No task is complete before verification.

3. Full Paths Required
   Always provide full absolute file paths.
   Never assume Gary knows where a file was saved.

4. Copy-Paste Prompt Format
   Prompts are preferred in plain-text code blocks.
   Avoid writing blocks.
   Avoid heavy markdown formatting and nested formatting.
   Use this structure:
   - Goal
   - Current State
   - Mission
   - Tasks
   - Deliverables
   - Success Criteria

5. One Source Of Truth
   Before creating a new file, check whether a canonical version already exists.
   Do not create duplicate copies.
   Do not fork documentation.
   Update existing canonical files whenever possible.

6. Reality Beats Database
   When status conflicts:
   - Actual mailbox
   - Actual deployment
   - Actual production state
   override:
   - CSV
   - CRM
   - Spreadsheet
   - Agent assumptions

7. Preview Methodology V2
   - Business is the subject.
   - Design system is the lens.
   - Recognition Test required.
   - Keep vs Improve Matrix required.
   - Identity wins over system.

8. Show, Don't Report
   Before asking for approval, provide:
   - Screenshots
   - URLs
   - Production proof
   Do not rely solely on reports.

9. Revenue First
   When priorities conflict, favor actions that increase probability of:
   - Customer #1
   - Customer #2
   - Customer #3
   over infrastructure work.

10. Completion Gate
   Before marking complete, ask:
   `Did I follow Gary's operating rules?`
   If not:
   - NO-GO
