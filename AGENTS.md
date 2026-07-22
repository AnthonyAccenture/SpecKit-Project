# Repository Instructions

These instructions apply to the entire repository.

## Project Intent

Read `PROJECT_PURPOSE.md` before making product or workflow decisions. The coffee shop website is a
reference implementation for evaluating an AI-assisted, specification-driven delivery process; it is
not the primary project objective.

Read `.specify/memory/constitution.md` before creating or changing specifications, plans, tasks,
implementation, tests, Jira mappings, or validation evidence. Constitution `MUST` rules are
non-negotiable unless a formally approved, documented exception exists.

## Mandatory Activity Tracking

`PROJECT_TRACKER.md` is the repository's durable activity record.

Every task that changes repository files or project state MUST update `PROJECT_TRACKER.md` in the
same change. Do not report a task as complete until its tracker entry is present and accurate.

For each material action, append a dated entry under **Activity Log** that records, as applicable:

- the context and purpose;
- commands or Spec Kit skills used;
- decisions, assumptions, and approval-gate outcomes;
- files created, modified, moved, or removed and why;
- external work items or durable links created, including Jira or GitHub identifiers;
- validation performed and its result;
- failures or deviations that materially affected the outcome;
- the resulting state and next relevant action.

Also update **Current Status**, **Tooling Baseline**, and **Pending Decisions and Actions** whenever the
work changes those sections.

Read-only exploration that produces no decision, state change, or durable finding does not require a
separate log entry. Summarize related commands and edits in one entry rather than logging every shell
invocation. Never place secrets, credentials, tokens, or sensitive personal data in the tracker.

## Spec Kit Workflow

Follow the approved lifecycle and approval gates in the constitution. Use the project-local skills in
`.agents/skills/` for Spec Kit stages. Maintain stable identifiers and traceability across business
needs, specifications, stories, acceptance criteria, tasks, code, and validation evidence.

When a task changes a Spec Kit artifact or template, record the workflow stage, inputs, affected
artifacts, validation, version impact, and next approval gate in `PROJECT_TRACKER.md`.

## Completion Check

Before completing any repository-changing task:

1. Verify the requested artifacts and code changes.
2. Run checks appropriate to the change.
3. Update `PROJECT_TRACKER.md` in the same change.
4. Confirm that the tracker reflects the new current status and pending actions.
