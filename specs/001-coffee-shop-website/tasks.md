# Tasks: Ember & Oak Coffee Website

**Input**: Approved artifacts in `specs/001-coffee-shop-website/`  
**Prerequisites**: Approved specification and plan; passing post-plan requirements checklist  
**Validation**: Tests are mandatory. Write each test before its implementation and confirm the
expected failure. Test titles and evidence must cite the task's identifiers.

## Approval Record

| Gate | Artifact Version/Commit | Approver | Date | Disposition | Conditions |
|------|--------------------------|----------|------|-------------|------------|
| Implementation Tasks | Draft 1 | Project owner (user) | 2026-07-22 | Approved | None stated |
| Implementation Tasks | Draft 2 | Project owner (user) | 2026-07-22 | Approved | Remediates analysis findings C1, U1, U2, I1, I2, and I3 |

**Recorded approval statement**: "I approve the tasks."

**Draft 2 approval statement**: "I approve Draft 2 of the Ember & Oak Coffee implementation tasks."

Draft 1 was superseded after consistency analysis. Draft 2 is the implementation-authorizing task
baseline.

## GitHub Delivery Links

- **Milestone**: [Ember & Oak Coffee Website — Draft 2](https://github.com/AnthonyAccenture/SpecKit-Project/milestone/1)
- **Project**: [Ember & Oak Coffee Website](https://github.com/users/AnthonyAccenture/projects/1)
- **Issue mapping**: [github-issues.md](github-issues.md)

GitHub synchronization adds delivery metadata only; it does not change the approved task scope,
ordering, identifiers, or implementation authorization.

Tasks are grouped into shared setup, three independently testable user stories, cross-scenario
quality, and auditable validation. `[P]` means the task can run concurrently in a different file.

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Create the reproducible static TypeScript project and test toolchain.

- [ ] T001 [R-001] Create the npm project and pin Vite 8.1.5, TypeScript 7.0.2, Vitest 4.1.10, Playwright 1.61.1, and axe 4.12.1 in `package.json` and `package-lock.json`
- [ ] T002 [P] [R-001] Configure strict TypeScript and the framework-free Vite build in `tsconfig.json` and `vite.config.ts`
- [ ] T003 [P] [R-007] Configure unit and content-contract projects and report output in `vitest.config.ts`
- [ ] T004 [P] [R-006] Configure Chromium, Firefox, WebKit, 320/768/1440 widths, traces, and evidence output in `playwright.config.ts`
- [ ] T005 [CONST-VII] Define reproducible development, build, type, content, unit, contract, browser, accessibility, and full-validation scripts plus dependency-free `tsc --noEmit --noUnusedLocals --noUnusedParameters` linting in `package.json`
- [ ] T006 [P] [R-002] Create the exact planned directories `src/content/`, `src/domain/`, `src/ui/`, `src/styles/`, `tests/unit/`, `tests/contract/`, `tests/e2e/`, `tests/accessibility/`, `tests/fixtures/`, `public/images/shop/`, `public/images/menu/`, and `artifacts/validation/001-coffee-shop-website/`
- [ ] T007 [P] [CONST-VII] Add generated build, test, report, and local-environment exclusions to `.gitignore`

**Checkpoint**: `npm ci`, type checking, an empty build, and empty test projects run reproducibly.

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Establish shared content contracts, semantic shell, styling primitives, and bootstrap.

**CRITICAL**: No user-story work begins until this phase passes.

- [ ] T008 [P] [FR-003-FR-026] Write failing valid and invalid structured-content cases in `tests/contract/approved-content.test.ts`
- [ ] T009 [P] [FR-017-FR-021] Write failing semantic-shell and consistent-navigation checks in `tests/e2e/navigation.spec.ts`
- [ ] T010 [P] [R-003] Define Menu Category, Menu Item, Shop Profile, Opening Schedule, Site Configuration, and Inquiry Input types in `src/content/types.ts`
- [ ] T011 [FR-003-FR-026] Implement dependency-free runtime content validation with actionable errors in `src/content/validate.ts`
- [ ] T012 [P] [FR-017-FR-021] Create the static shell, skip link, landmarks, hash targets, fallback content, and module entry in `index.html`
- [ ] T013 [P] [FR-017-FR-020] Define color, spacing, type, focus, and motion tokens in `src/styles/tokens.css`
- [ ] T014 [P] [FR-017-FR-020] Implement semantic defaults, visible focus, readable controls, image fallback, and reduced motion in `src/styles/base.css`
- [ ] T015 [P] [FR-017-FR-021] Implement mobile-first section, navigation, grid, and reflow primitives in `src/styles/layout.css`
- [ ] T016 [P] [FR-017-FR-020] Implement shared card, badge, notice, status, form, and error styles in `src/styles/components.css`
- [ ] T017 [FR-001-FR-021] Implement validated content loading, section composition, and safe startup failure handling in `src/ui/app.ts` and `src/main.ts`

**Checkpoint**: Contract tests pass; the semantic shell renders and navigation targets work.

---

## Phase 3: User Story 1 — Understand and Visit the Shop (Priority: P1) MVP

**Goal**: Let customers understand the shop, find visit details, determine exception-aware status and
next opening, obtain directions, and read the story.

**Independent Test**: Without menu or inquiry behavior, a first-time customer can identify the
proposition, find address/telephone/hours/directions, observe status/next opening, and read the story.

### Tests for User Story 1

- [ ] T018 [P] [US1] [FR-008,FR-009,FR-024] Write failing weekly, closed-day, split-period, override, multiple-exception, IANA-zone, boundary, and next-week tests in `tests/unit/hours.test.ts`
- [ ] T019 [P] [US1] [US1/AC1-US1/AC4,SC-001,SC-002] Write failing home, visit, directions-recovery, and story journeys in `tests/e2e/home-visit.spec.ts`
- [ ] T020 [P] [US1] [FR-019,USX/AC3] Write the failing missing-shop-image fallback scenario in `tests/e2e/recovery.spec.ts`

### Implementation for User Story 1

- [ ] T021 [P] [US1] [FR-001,FR-008,FR-010,FR-011] Add approved identity, story, telephone, address, directions, and image metadata in `src/content/shop.json`
- [ ] T022 [P] [US1] [FR-008,FR-009,FR-024] Add `America/Toronto` weekly periods, closed days, split periods, and reviewed exceptions in `src/content/hours.json`
- [ ] T023 [P] [US1] [FR-001,FR-019] Add optimized local shop imagery and meaningful alternatives under `public/images/shop/`
- [ ] T024 [US1] [FR-008,FR-009,FR-024] Implement injected-clock IANA parts, exception replacement, inclusive-open/exclusive-close status, and next-opening search in `src/domain/hours.ts`
- [ ] T025 [P] [US1] [FR-001,FR-002,US1/AC1] Render shop identity and direct menu/visit actions in `src/ui/home.ts`
- [ ] T026 [P] [US1] [FR-011,US1/AC4] Render story, values, and coffee approach with semantic headings in `src/ui/story.ts`
- [ ] T027 [US1] [FR-008-FR-010,FR-024,US1/AC2,US1/AC3] Render contact details, hours, status, next opening, and directions recovery in `src/ui/visit.ts`
- [ ] T028 [US1] [SC-001,SC-002] Integrate User Story 1 and make its tests pass through `src/ui/app.ts`

**Checkpoint**: User Story 1 is independently functional and testable as the MVP.

---

## Phase 4: User Story 2 — Browse and Evaluate Menu Items (Priority: P2)

**Goal**: Let customers scan categories, compare items, understand dietary limitations, see
unavailable states, and reach the full menu from featured products.

**Independent Test**: A customer can inspect every item by category and report description, price,
snapshot availability, and dietary labels; empty and unavailable states remain clear.

### Tests for User Story 2

- [ ] T029 [P] [US2] [FR-003-FR-007,FR-025,FR-026,SC-004] Write failing ordering, price, label, feature-count, empty-category, unavailable-featured, and notice tests in `tests/unit/menu.test.ts`
- [ ] T030 [P] [US2] [US2/AC1-US2/AC4,SC-003,SC-004] Write failing category, dietary-notice, unavailable, empty-category, and featured journeys in `tests/e2e/menu.spec.ts`
- [ ] T031 [P] [US2] [FR-019,USX/AC3] Add failing missing-menu-image fallback coverage to `tests/e2e/recovery.spec.ts`

### Implementation for User Story 2

- [ ] T032 [P] [US2] [FR-003-FR-007,FR-025,FR-026] Add approved categories, items, CAD prices, labels, availability, featured selections, and notices in `src/content/menu.json`
- [ ] T033 [P] [US2] [FR-005,FR-019] Add optimized local menu imagery and meaningful alternatives under `public/images/menu/`
- [ ] T034 [US2] [FR-003-FR-007] Implement category ordering, CAD price formatting, featured selection, and unavailable precedence in `src/domain/menu.ts`
- [ ] T035 [US2] [FR-004-FR-007,FR-025,FR-026,US2/AC1-US2/AC3] Render categories, item details, labels, notices, unavailable states, and empty states in `src/ui/menu.ts`
- [ ] T036 [US2] [FR-003,US2/AC4] Render featured items and the full-menu action through `src/ui/home.ts`
- [ ] T037 [US2] [SC-003,SC-004] Integrate User Story 2 and make its tests pass through `src/ui/app.ts`

**Checkpoint**: User Stories 1 and 2 work independently; the informational MVP is complete.

---

## Phase 5: User Story 3 — Contact the Shop (Priority: P3)

**Goal**: Let customers locate direct contact details and exercise a private, accessible,
demonstration-only inquiry with clear validation and deterministic outcomes.

**Independent Test**: A customer can use only four approved fields, correct errors, avoid duplicate
processing, receive either outcome, and verify that no message or data was retained.

### Tests for User Story 3

- [ ] T038 [P] [US3] [FR-013-FR-016,FR-023] Write failing trim, required, email, length, transition, duplicate, outcome, and cleared-reference tests in `tests/unit/inquiry.test.ts`
- [ ] T039 [P] [US3] [US3/AC1-US3/AC4,SC-005] Write failing discovery, field, error-focus, keyboard, success, failure, retry, duplicate, and non-retention journeys in `tests/e2e/contact.spec.ts`

### Implementation for User Story 3

- [ ] T040 [P] [US3] [FR-012-FR-016,FR-023] Add navigation labels, field limits, demo/privacy copy, and deterministic outcome configuration in `src/content/site.json`
- [ ] T041 [US3] [FR-013-FR-016,FR-023] Implement pure inquiry validation and the capability-free ephemeral state machine in `src/domain/inquiry.ts`
- [ ] T042 [US3] [FR-012-FR-016,FR-018,FR-019,FR-023] Render the form, linked errors, focus management, disabled processing, announcements, and cleared outcomes in `src/ui/contact.ts`
- [ ] T043 [US3] [SC-005] Integrate User Story 3 and make its tests pass through `src/ui/app.ts`

**Checkpoint**: All three user stories are independently functional and testable.

---

## Phase 6: Cross-Scenario Accessibility, Responsive Use, and Resilience

**Purpose**: Validate and complete shared behavior across every primary experience.

- [ ] T044 [P] [FR-017,FR-020,USX/AC1,SC-006] Write responsive, long-content, 320/768/1440-width, overflow, and 200%-zoom journeys in `tests/e2e/responsive.spec.ts`
- [ ] T045 [P] [FR-018-FR-020,FR-027,USX/AC2,USX/AC3,SC-006,SC-007] Write keyboard, focus, semantic-label, status-announcement, and WCAG 2.2 A/AA axe checks in `tests/accessibility/axe.spec.ts`
- [ ] T046 [P] [FR-022,SC-008] Add a continuously passing prohibited-capability and dependency-boundary guard in `tests/contract/scope-boundary.test.ts`
- [ ] T047 [P] [SC-001-SC-003,SC-005,R-009] Add repeatable LCP, CLS, INP, and timed-journey evidence collection in `tests/e2e/performance.spec.ts`
- [ ] T048 [FR-017-FR-021,FR-027] Correct cross-section reflow, focus, contrast, announcement, fallback, and recovery findings in `src/styles/` and `src/ui/`
- [ ] T049 [CONST-VI] Create the manual WCAG 2.2 AA, keyboard, focus, 200%-zoom, reflow, missing-image, and recovery form in `tests/accessibility/manual-wcag-22-aa.md`

**Checkpoint**: Automated cross-scenario tests pass and the manual evidence form is executable.

---

## Phase 7: Polish and Stabilization

**Purpose**: Complete all implementation-changing work before producing final evidence.

- [ ] T050 [P] [R-008,R-009] Optimize images, verify dimensions and lazy loading, and record final asset sizes in `public/images/README.md`
- [ ] T051 [P] [FR-001-FR-027] Remove dead code and resolve lint and type warnings without changing approved behavior in `src/`

**Checkpoint**: The implementation and assets are frozen before final validation begins.

---

## Phase 8: Final Validation, Traceability, and Human Approval

**Purpose**: Validate the frozen implementation, produce auditable evidence, and satisfy the final gate.

- [ ] T052 [P] [CONST-IV,CONST-VI] Run `npm run validate` against the frozen implementation and store the dated command, environment, outcome, and report links in `artifacts/validation/001-coffee-shop-website/automated-validation.md`
- [ ] T053 [P] [FR-017-FR-020,FR-027,SC-006,SC-007] Execute manual accessibility review against the frozen implementation and record reviewer, date, and results in `artifacts/validation/001-coffee-shop-website/manual-wcag-22-aa.md`
- [ ] T054 [P] [SC-001-SC-003,SC-005] Conduct representative moderated journeys and record participants, timings, calculations, and outcomes in `artifacts/validation/001-coffee-shop-website/moderated-journeys.md`
- [ ] T055 [P] [FR-022,SC-008] Review the frozen build, dependencies, content, and UI for excluded capabilities in `artifacts/validation/001-coffee-shop-website/scope-review.md`
- [ ] T056 [CONST-VIII] Re-run the full quickstart against the frozen implementation and record final reproducibility and scope results in `artifacts/validation/001-coffee-shop-website/final-review.md`
- [ ] T057 [CONST-VII] Update verified install, development, build, unit, contract, browser, accessibility, and validation results after T052-T056 in `specs/001-coffee-shop-website/quickstart.md`
- [ ] T058 [CONST-II,CONST-VI] Map every FR-001-FR-027, SC-001-SC-008, and acceptance criterion to its task, frozen code path, and passing evidence in `artifacts/validation/001-coffee-shop-website/traceability-index.md`
- [ ] T059 [CONST-IV,CONST-VII] Record completed tasks, validation, decisions, exceptions, and pending approval state in `PROJECT_TRACKER.md`
- [ ] T060 [CONST-III] Present the frozen implementation and complete evidence for human review and record explicit disposition in `specs/001-coffee-shop-website/implementation-approval.md`

**Checkpoint**: Implementation is incomplete until T052-T060 finish and human approval is recorded.

## Dependencies and Execution Order

### Phase dependencies

- Phase 1 has no dependencies.
- Phase 2 depends on Phase 1 and blocks every user story.
- Phases 3, 4, and 5 depend on Phase 2. They may run in parallel, though priority order is US1 -> US2 -> US3.
- Phase 6 depends on all selected user stories.
- Phase 7 depends on Phases 1-6 and completes all implementation-changing work.
- Phase 8 depends on the frozen Phase 7 output. T057 follows T052-T056, T058 follows all evidence,
  T059 follows traceability, and T060 is the final task and human gate.

### User-story dependencies

- **US1 (P1)**: Starts after Phase 2; no dependency on US2 or US3.
- **US2 (P2)**: Starts after Phase 2. T036 shares the home renderer, but menu behavior is independently testable.
- **US3 (P3)**: Starts after Phase 2; no dependency on US1 or US2.

### Within each user story

1. Write tests and confirm expected failures.
2. Add approved content and local assets.
3. Implement pure domain logic.
4. Implement semantic presentation.
5. Integrate through `src/ui/app.ts` and pass the story checkpoint.

## Parallel Opportunities

- Phase 1: T002-T004, T006, and T007 can run after T001.
- Phase 2: T008-T010 and T012-T016 target separate files; T011 follows T010 and T017 follows shared work.
- US1: T018-T020, T021-T023, and T025-T026 form three parallel groups.
- US2: T029-T031 and T032-T033 form parallel groups.
- US3: T038-T040 can run in parallel; T042 follows T041.
- After Phase 2, different workers can implement US1, US2, and US3 concurrently while coordinating
  small shared edits to `src/ui/app.ts` and `src/ui/home.ts`.
- T044-T047 and T049 can run in parallel; T050-T051 can run in parallel before the implementation freeze.
- T052-T055 can run in parallel against the frozen implementation; T056 then confirms the combined
  quickstart, T057 records results, and T058-T060 execute sequentially.

## Parallel Examples

### User Story 1

```text
T018 hours tests || T019 home/visit tests || T020 recovery test
T021 shop content || T022 hours content || T023 shop images
T025 home renderer || T026 story renderer
```

### User Story 2

```text
T029 menu unit tests || T030 menu browser tests || T031 recovery test
T032 menu content || T033 menu images
```

### User Story 3

```text
T038 inquiry unit tests || T039 contact browser tests || T040 site configuration
```

## Implementation Strategy

### MVP first

1. Complete Phases 1 and 2.
2. Complete Phase 3 (US1).
3. Stop and validate the independent US1 checkpoint.
4. Demonstrate identity and visit behavior before adding menu/contact scope.

### Incremental delivery

1. Foundation -> deterministic static shell and contracts.
2. US1 -> understand and visit MVP.
3. US2 -> complete informational menu.
4. US3 -> demonstration inquiry.
5. Cross-scenario validation -> accessibility and resilience evidence.
6. Traceability and approval -> evidence-backed completion gate.

## Notes

- Every task has a checkbox, sequential ID, exact path, and traceability source.
- Shared-file edits are serialized even when adjacent tasks are parallel.
- No task introduces a backend, database, API, account, ordering, payment, reservation,
  administration, live inventory, multiple locations, or production integration.
- Commit after each task or logical group, update `PROJECT_TRACKER.md`, and stop at human gates.
