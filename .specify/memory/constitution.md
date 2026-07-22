<!--
Sync Impact Report
- Version change: template (unratified) -> 1.0.0
- Modified principles: none; initial ratification
- Added principles:
  - I. Specifications Are the Source of Truth
  - II. End-to-End Traceability Is Mandatory
  - III. Human Approval Gates
  - IV. AI Work Must Be Reviewable and Auditable
  - V. Requirements Must Be Clear and Technology-Independent
  - VI. Validation Against Approved Intent
  - VII. Repeatable Delivery Process
  - VIII. Reference Implementation, Not Product Objective
- Added sections: Artifact and Traceability Standards; Workflow and Approval Gates; Governance
- Removed sections: none; template placeholders replaced
- Templates:
  - ✅ .specify/templates/plan-template.md
  - ✅ .specify/templates/spec-template.md
  - ✅ .specify/templates/tasks-template.md
  - ✅ Installed Spec Kit skills reviewed; no agent-specific conflicts found
- Follow-up TODOs: none
-->
# AI-Assisted Delivery Demonstration Constitution

## Core Principles

### I. Specifications Are the Source of Truth

Business intent, scope, requirements, acceptance criteria, assumptions, and exclusions MUST be
documented in an approved specification before planning or implementation begins. Plans, Jira
stories, tasks, code, and tests MUST conform to the approved specification. When implementation
intent changes, the specification MUST be amended and re-approved before downstream artifacts are
updated. This ensures that code implements an explicit business decision rather than an inferred
prompt or undocumented conversation.

### II. End-to-End Traceability Is Mandatory

Every requirement and acceptance criterion MUST have a stable, unique identifier. Each identifier
MUST be traceable through its related Jira story, implementation task, code change, and validation
evidence. Downstream artifacts MUST reference the identifiers they satisfy, and no implementation
task may be considered complete without those links. Traceability enables audits, impact analysis,
and proof that the delivered solution addresses the approved business need.

### III. Human Approval Gates

A designated human approver MUST explicitly approve requirements, the feature specification, the
implementation plan, the task breakdown, and the completed implementation before work advances
past each respective gate. Approval evidence MUST identify the artifact version or commit, approver,
date, and disposition. AI agents MUST stop at an unmet gate and MUST NOT infer approval from silence,
artifact creation, or earlier approval of a different stage.

### IV. AI Work Must Be Reviewable and Auditable

Material AI inputs, outputs, assumptions, decisions, and exceptions MUST be captured in
version-controlled artifacts or linked systems of record. Generated content MUST be reviewable by a
human without relying on inaccessible chat history. Changes MUST be attributable through commits or
equivalent records, and important decisions MUST include their rationale and alternatives when
applicable. This preserves accountability while using AI throughout delivery.

### V. Requirements Must Be Clear and Technology-Independent

Requirements and acceptance criteria MUST be unambiguous, testable, uniquely identified, and written
in business or user terms. Feature specifications MUST describe what is needed and why; they MUST NOT
select frameworks, languages, databases, APIs, or code structures. Necessary implementation choices
belong in the approved plan. Any unresolved ambiguity that could materially change scope, user
experience, security, validation, or architecture MUST be clarified before planning.

### VI. Validation Against Approved Intent

Every implemented requirement and acceptance criterion MUST have objective validation evidence.
Automated tests MUST cover behavior wherever automation is practical; any manual validation MUST be
documented with steps, expected results, actual results, date, and reviewer. Validation MUST compare
the implementation with the approved specification and plan, not merely demonstrate that the code
runs. Failed or missing evidence blocks implementation approval.

### VII. Repeatable Delivery Process

The delivery workflow MUST use documented commands, templates, naming conventions, artifact
locations, and quality checks. A reviewer with the documented prerequisites MUST be able to repeat
the process without relying on undocumented knowledge. Manual deviations MUST be recorded as
exceptions with justification and follow-up action. Repetition is necessary to evaluate and improve
the AI-assisted process consistently across business cases.

### VIII. Reference Implementation, Not Product Objective

The coffee shop website MUST be treated as a bounded reference implementation used to evaluate the
AI-assisted, specification-driven delivery process. Feature, architecture, and tooling decisions MUST
serve the demonstration and its learning objectives. Unrequested production scope MUST NOT be added
solely to make the sample resemble a full commercial coffee shop platform.

## Artifact and Traceability Standards

- Functional requirements MUST use `FR-###`; success criteria MUST use `SC-###`; user stories MUST
  use `US#`; acceptance criteria MUST use `US#/AC#`; and implementation tasks MUST use `T###`.
- Every plan decision MUST cite the requirements or constraints that motivated it.
- Every Jira story MUST cite its source user story, requirements, and acceptance criteria.
- Every implementation task MUST cite at least one requirement, acceptance criterion, plan decision,
  or constitution obligation and MUST name the expected file or artifact it changes.
- Code changes and pull requests MUST list the task and requirement identifiers they implement.
- Validation evidence MUST link to the corresponding requirement and acceptance-criterion IDs.
- Assumptions, dependencies, exclusions, decisions, approvals, and exceptions MUST be stored in the
  repository or linked to a durable system of record.

## Workflow and Approval Gates

Work MUST proceed in this order: business requirements -> specification -> clarification -> plan ->
requirements-quality checklist -> tasks -> consistency analysis -> implementation -> convergence and
validation. A stage MAY be repeated, but MUST NOT be skipped when it carries a mandatory approval or
quality gate.

At each human approval gate, record the artifact, immutable version or commit, approver, ISO date,
decision (`approved`, `approved-with-conditions`, or `rejected`), and any conditions. Conditional
approval MUST include tracked follow-up work. Rejection returns the artifact to its authoring stage.
Changes after approval invalidate downstream approval when they alter scope, behavior, architecture,
task coverage, or validation expectations; affected artifacts MUST be regenerated or amended and
re-approved.

Before implementation, the consistency analysis MUST report no unresolved critical constitution or
coverage issue. Before completion approval, all required tasks MUST be complete, validation evidence
MUST be present, traceability links MUST be intact, and convergence MUST find no remaining specified
work.

## Governance

This constitution is the highest-authority process document for the project. Where another project
artifact conflicts with it, the constitution governs and the conflicting artifact MUST be corrected.

Amendments require a documented proposal describing the change, rationale, affected principles and
templates, migration impact, and alternatives considered. A designated human owner MUST approve the
proposal before the constitution or dependent templates are changed. The amendment and all required
template migrations MUST be committed together unless an explicitly approved migration plan records
the temporary inconsistency.

Constitution versions follow semantic versioning:

- MAJOR for removal or incompatible redefinition of a principle or governance obligation.
- MINOR for a new principle, section, gate, or materially expanded obligation.
- PATCH for clarifications that do not change required behavior.

Every specification, plan, task review, implementation review, and pull request MUST include a
constitution compliance check. Non-compliance blocks progression unless an exception is approved.
An exception MUST identify the violated rule, business justification, scope, risks, compensating
controls, human approver, approval date, expiry or review date, and remediation owner. Exceptions MUST
be narrow, time-bound, version-controlled or durably linked, and MUST NOT silently amend this
constitution.

**Version**: 1.0.0 | **Ratified**: 2026-07-21 | **Last Amended**: 2026-07-21
