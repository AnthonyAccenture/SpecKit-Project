# Project Activity Tracker

## Purpose

This file is the durable, chronological record of work performed in this repository. It captures
tooling changes, Spec Kit workflow stages, important decisions, generated or modified artifacts,
validation evidence, approval gates, and the next expected action.

All future tasks that change repository files or project state MUST update this tracker in the same
change. See `AGENTS.md` for the required logging rules.

## Current Status

- **Lifecycle stage**: Implementation plan Draft 1 approved; ready for requirements-quality checklist
- **Reference business case**: Coffee shop website
- **Primary objective**: Demonstrate a repeatable, auditable, AI-assisted, specification-driven
  delivery process
- **Last completed gate**: Ember & Oak Coffee implementation plan Draft 1 approved on 2026-07-22
- **Active feature**: `specs/001-coffee-shop-website`
- **Next workflow**: Run the requirements-quality checklist, then generate tasks with `$speckit-tasks`

## Tooling Baseline

| Tool | Version | Purpose |
|------|---------|---------|
| uv | 0.11.30 | Install and manage the Specify CLI |
| Specify CLI | 0.13.2 | Initialize and run the Spec Kit workflow |
| Codex CLI | 0.145.0 | Run the Codex agent and project-local Spec Kit skills |

The PowerShell user `PATH` was configured to include:

- `%USERPROFILE%\.local\bin` for `uv` and `specify`
- `%USERPROFILE%\.codex\packages\standalone\current\bin` for `codex`

## Activity Log

### 2026-07-21 — Installed and configured development tools

**Actions**

- Installed `uv` using the Astral Windows PowerShell installer.
- Installed Specify CLI 0.13.2 with `uv`.
- Installed Codex CLI 0.145.0 using the OpenAI Windows PowerShell installer.
- Diagnosed PowerShell command-discovery failures for `uv`, `specify`, and `codex`.
- Added their stable installation directories to the current and user-level PowerShell `PATH`.
- Verified that `uv`, `specify`, and `codex` were callable.

**Outcome**

The required command-line tools are installed and available to PowerShell.

### 2026-07-21 — Initialized Spec Kit for Codex

**Actions**

- Initialized the existing repository with the Codex integration and PowerShell scripts using:

  ```powershell
  specify init --here --integration codex --script ps
  ```

- Specify created the `.specify/` project structure, templates, memory, and PowerShell workflow
  scripts.
- Specify installed the Codex-native Spec Kit skills under `.agents/skills/`.

**Key artifacts**

- `.agents/skills/speckit-constitution/SKILL.md`
- `.agents/skills/speckit-specify/SKILL.md`
- `.agents/skills/speckit-clarify/SKILL.md`
- `.agents/skills/speckit-plan/SKILL.md`
- `.agents/skills/speckit-checklist/SKILL.md`
- `.agents/skills/speckit-tasks/SKILL.md`
- `.agents/skills/speckit-analyze/SKILL.md`
- `.agents/skills/speckit-implement/SKILL.md`
- `.agents/skills/speckit-converge/SKILL.md`
- `.agents/skills/speckit-taskstoissues/SKILL.md`
- `.specify/templates/`
- `.specify/memory/constitution.md`

**Outcome**

The repository is configured to run Spec Kit through Codex skills such as
`$speckit-constitution` and `$speckit-specify`.

### 2026-07-21 — Documented the project purpose

**Actions**

- Created `PROJECT_PURPOSE.md`.
- Established that the coffee shop website is a bounded reference implementation rather than the
  project's primary objective.
- Documented the objective of moving from business requirements to specifications, Jira work items,
  implementation tasks, code, and validation evidence with end-to-end traceability.

**Outcome**

The repository now contains a durable statement of project intent for humans and AI agents.

### 2026-07-21 — Created and synchronized the project constitution

**Input**

The constitution was created from `PROJECT_PURPOSE.md` and eight requested governing principles
covering source-of-truth specifications, traceability, human approval gates, AI auditability,
requirements quality, implementation validation, repeatability, and demonstration scope.

**Actions**

- Ran the `speckit-constitution` workflow.
- Replaced the unfilled constitution template with version 1.0.0.
- Ratified the initial document date as 2026-07-21; human content approval remains pending.
- Updated dependent Spec Kit templates so future artifacts enforce the constitution.
- Reviewed installed Spec Kit skills for conflicting agent-specific guidance.
- Validated that the constitution contains eight principles, valid ISO dates, no unexplained
  placeholders, and no trailing whitespace.

**Created or modified artifacts**

- `.specify/memory/constitution.md`
  - Defines eight non-negotiable principles.
  - Defines identifier conventions such as `FR-###`, `SC-###`, `US#/AC#`, and `T###`.
  - Defines approval gates, amendment rules, semantic versioning, compliance checks, and exception
    records.
- `.specify/templates/plan-template.md`
  - Adds source-of-truth, traceability, approval, auditability, validation, repeatability, and scope
    gates.
- `.specify/templates/spec-template.md`
  - Adds approval records, stable acceptance-criterion identifiers, and a mandatory traceability
    matrix.
- `.specify/templates/tasks-template.md`
  - Adds traceability labels and a required traceability, validation, and approval phase.

**Outcome**

The governing workflow is defined and its downstream templates are aligned. The constitution is at
the human approval gate and MUST be approved before feature specification begins.

### 2026-07-21 — Added durable repository activity tracking

**Actions**

- Created this `PROJECT_TRACKER.md` file and reconstructed the project history to date.
- Created root `AGENTS.md` instructions requiring future repository-changing work to update this
  tracker in the same change.

**Outcome**

Future human and AI work has a repository-level audit log and an explicit rule that keeps it current.

### 2026-07-21 — Approved constitution version 1.0.0

**Context**

The constitution required explicit human approval before the project could advance to feature
specification.

**Approval evidence**

- **Artifact**: `.specify/memory/constitution.md`
- **Version**: 1.0.0
- **Approver**: Project owner (user)
- **Date**: 2026-07-21
- **Disposition**: Approved
- **Conditions**: None stated
- **Recorded approval statement**: "I approve constitution version 1.0.0."

**Outcome**

The constitution approval gate is satisfied. The project may proceed to creation of the first feature
specification with `$speckit-specify`; no Git commit has been requested at this stage.

### 2026-07-22 — Created the Ember & Oak Coffee feature specification

**Context**

The project owner invoked `$speckit-specify` with the complete business description for the bounded
customer-facing coffee shop reference implementation.

**Actions**

- Assigned sequential feature directory `specs/001-coffee-shop-website`.
- Preserved the submitted intent as versioned business requirements with identifiers `BR-001`
  through `BR-012`.
- Created a draft specification with three prioritized user journeys, cross-scenario accessibility
  criteria, 22 functional requirements, eight measurable success criteria, assumptions, exclusions,
  entities, edge cases, and a complete traceability matrix.
- Recorded the business-requirements authorization supplied through the direct skill invocation.
- Set `.specify/feature.json` so downstream Spec Kit skills resolve the active feature without relying
  on a Git branch.
- Created and evaluated the specification quality checklist.

**Artifacts**

- `specs/001-coffee-shop-website/business-requirements.md` — durable source requirements and approval
  context.
- `specs/001-coffee-shop-website/spec.md` — Draft 1 feature specification.
- `specs/001-coffee-shop-website/checklists/requirements.md` — requirements-quality validation.
- `.specify/feature.json` — active-feature pointer.

**Validation**

- All 16 specification-quality checklist items passed on the first validation iteration.
- No `[NEEDS CLARIFICATION]` marker remains in the initial draft.
- Every `FR-###` maps to source business intent and acceptance criteria in the traceability matrix.
- The specification contains no language, framework, database, API, or code-structure selection.

**Outcome**

Draft 1 is ready for `$speckit-clarify`. Human specification approval remains pending and planning is
blocked until clarification and approval are complete.

### 2026-07-22 — Clarified the Ember & Oak Coffee feature specification

**Context**

The project owner ran `$speckit-clarify` and requested focused review of inquiry privacy, exceptional
hours, menu maintenance, dietary communication, accessibility, responsive use, and failure behavior.

**Accepted clarifications**

1. Inquiry submission is a clearly labeled demonstration: it validates input, simulates success and
   failure, and does not transmit, persist, log, or retain personal data.
2. Regular weekly hours support manually supplied date-specific exceptions; exceptions override the
   weekly schedule for current-status and next-opening calculations.
3. Menu availability and featured selections are approved source content maintained through
   traceable repository changes and reviewed before republication; they are not live inventory.
4. Approved vegetarian, vegan, and gluten-free labels are accompanied by a menu-level notice that
   they do not guarantee an allergen-free or cross-contamination-free environment; customers with
   allergies are directed to contact the shop.
5. The customer-facing experience must conform to WCAG 2.2 Level AA, support keyboard-complete
   primary journeys, remain readable at 200% text zoom, and reflow from 320 through 1440 CSS pixels
   except for inherently two-dimensional content.

**Artifacts**

- `specs/001-coffee-shop-website/spec.md` — added the 2026-07-22 clarification session and integrated
  each answer into acceptance criteria, edge cases, requirements, entities, success criteria,
  assumptions, and traceability.
- `specs/001-coffee-shop-website/checklists/requirements.md` — revalidated without checkbox changes.

**Validation**

- Five questions were asked and answered; the session contains one record per accepted answer.
- Specification quality remained 16/16 before and after clarification.
- No checklist regressions or unresolved clarification markers remain.
- New requirements FR-023 through FR-027 are uniquely identified and traceable.

**Outcome**

Clarification is complete. Draft 1 is ready for human review and explicit specification approval;
`$speckit-plan` remains blocked until that approval is recorded.

### 2026-07-22 — Approved Ember & Oak Coffee specification Draft 1

**Context**

The project owner reviewed the clarified feature specification after all five clarification decisions
were integrated and the requirements-quality checklist remained fully passing.

**Approval evidence**

- **Artifact**: `specs/001-coffee-shop-website/spec.md`
- **Version**: Draft 1
- **Approver**: Project owner (user)
- **Date**: 2026-07-22
- **Disposition**: Approved
- **Conditions**: None stated
- **Recorded approval statement**: "I approve Draft 1 of the Ember & Oak Coffee feature specification."

**Artifacts**

- `specs/001-coffee-shop-website/spec.md` — changed status to approved for implementation planning
  and completed the feature-specification approval record.

**Validation**

- The approval record identifies the artifact version, approver, date, disposition, and conditions.
- The specification remains free of unresolved clarification markers.
- The requirements-quality checklist remains 16/16 passing.

**Outcome**

The feature-specification approval gate is satisfied. `$speckit-plan` is now unblocked; no Git commit
was created.

### 2026-07-22 — Created Ember & Oak Coffee implementation plan Draft 1

**Context**

The approved feature specification unblocked technical planning. The project owner supplied the
static-site direction, validation stack, architecture constraints, and required planning outputs.

**Actions**

- Ran the `$speckit-plan` setup workflow for `001-coffee-shop-website`.
- Researched and pinned the planning baseline: Node.js 24 LTS, TypeScript 7.0.2, Vite 8.1.5,
  Vitest 4.1.10, Playwright 1.61.1, and `@axe-core/playwright` 4.12.1.
- Selected one static, framework-free Vite site with separate content, domain, presentation, and test
  directories; no backend, persistence, CMS, network API, or production integration.
- Defined IANA-zone schedule calculation, exception overrides, deterministic ephemeral inquiry
  simulation, structured content validation, responsive/accessibility validation, and identifier-level
  evidence conventions.
- Evaluated every constitution gate before research and after design.

**Artifacts**

- `specs/001-coffee-shop-website/plan.md` — Draft 1 architecture, project structure, validation map,
  constitution gates, and approval sequence.
- `specs/001-coffee-shop-website/research.md` — decisions, rationales, alternatives, versions, sources,
  and requirement identifiers.
- `specs/001-coffee-shop-website/data-model.md` — content entities, schedule rules, inquiry state, and
  invariants.
- `specs/001-coffee-shop-website/contracts/` — structured-content, UI behavior, and traceability
  contracts; no network API contract was invented.
- `specs/001-coffee-shop-website/quickstart.md` — reproducible planned commands and approval sequence.

**Validation**

- All eight constitution gates are `PASS` before research and after design; no exception is required.
- All technical unknowns are resolved and no unresolved clarification placeholder remains.
- The plan maps every FR, SC, and acceptance-criterion family to automated or manual evidence.
- Planning created no application code, package manifest, dependency installation, or implementation task.

**Outcome**

Implementation plan Draft 1 is ready for explicit human approval. Task generation remains blocked
until that approval is recorded; no Git commit was created.

### 2026-07-22 — Approved Ember & Oak Coffee implementation plan Draft 1

**Context**

The project owner reviewed the completed technical plan and its research, data model, contracts,
quickstart, validation mapping, and constitution-gate evidence.

**Approval evidence**

- **Artifact**: `specs/001-coffee-shop-website/plan.md`
- **Version**: Draft 1
- **Approver**: Project owner (user)
- **Date**: 2026-07-22
- **Disposition**: Approved
- **Conditions**: None stated
- **Recorded approval statement**: "I approve Draft 1 of the Ember & Oak Coffee implementation plan."

**Artifacts**

- `specs/001-coffee-shop-website/plan.md` — added the durable plan approval record and advanced the
  approval sequence.

**Validation**

- The approval identifies the artifact, version, approver, date, disposition, and conditions.
- All pre-research and post-design constitution gates remain passing.
- No application code, implementation tasks, dependency installation, or Git commit was created.

**Outcome**

The plan approval gate is satisfied. The project may proceed to the requirements-quality checklist
and then `$speckit-tasks`; task approval will still be required before implementation.

### 2026-07-22 — Created initial logical Git history and requested remote checkpoint

**Context**

The project owner requested that all work to date be staged, split into logical commits in delivery
order, committed, and pushed before continuing the Spec Kit lifecycle.

**Actions**

- Created root commit `a4a3ea7` (`chore: initialize Spec Kit governance`) containing the generated
  Spec Kit/Codex foundation, project purpose, agent instructions, constitution, and synchronized
  templates.
- Created commit `0a3ed80` (`docs: approve coffee shop feature specification`) containing the active
  feature pointer, source business requirements, clarified and approved specification, and
  requirements checklist.
- Created commit `f5a6d18` (`docs: approve coffee shop implementation plan`) containing the approved
  plan, research, data model, quickstart, and content/UI/traceability contracts.
- Reserved this final logical commit for the cumulative project activity tracker so the audit record
  reflects the complete sequence.

**Validation**

- Reviewed staged file statistics before every commit.
- Confirmed no credential or secret value was present in the committed project artifacts.
- Preserved the chronological dependency order: foundation and governance, approved specification,
  approved plan, then cumulative audit history.

**Outcome**

The local logical commit history is complete and ready to push to `origin/main`. The requirements
checklist and task-generation workflows remain the next lifecycle work after the checkpoint.

## Pending Decisions and Actions

1. Run the requirements-quality checklist for the approved feature and plan.
2. Generate the dependency-ordered task breakdown with `$speckit-tasks`.
3. Review and explicitly approve the generated tasks before implementation.
4. Create a Git checkpoint later when requested by the project owner.

## Logging Format for Future Entries

Append new entries under **Activity Log**, oldest to newest, using:

```markdown
### YYYY-MM-DD — Short action title

**Context**

[Why the work was performed.]

**Actions**

- [Commands, decisions, or material changes.]

**Artifacts**

- `path/to/file` — [What changed and why.]

**Validation**

- [Checks performed and their results.]

**Outcome**

[Current state and next relevant gate or action.]
```

Omit a subsection only when it genuinely does not apply. Never record secrets, access tokens,
credentials, or sensitive personal data.
