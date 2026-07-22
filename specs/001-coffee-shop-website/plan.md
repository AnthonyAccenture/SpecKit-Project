# Implementation Plan: Ember & Oak Coffee Website

**Branch**: `001-coffee-shop-website` | **Date**: 2026-07-22 | **Spec**: [spec.md](./spec.md)

**Input**: Approved feature specification Draft 1 from `specs/001-coffee-shop-website/spec.md`

## Approval Record

| Gate | Artifact Version/Commit | Approver | Date | Disposition | Conditions |
|------|--------------------------|----------|------|-------------|------------|
| Implementation Plan | Draft 1 | Project owner (user) | 2026-07-22 | Approved | None stated |

**Recorded approval statement**: "I approve Draft 1 of the Ember & Oak Coffee implementation plan."

## Summary

Create a bounded, single-page informational website that lets customers understand Ember & Oak
Coffee, inspect its menu, determine when and how to visit, and exercise a clearly labeled
demonstration inquiry form. The implementation will use Vite 8.1.5, TypeScript 7.0.2, semantic HTML,
and mobile-first CSS without a UI framework or runtime dependencies. Version-controlled JSON content
will be validated at build/test time; pure TypeScript domain modules will calculate hours and validate
ephemeral inquiry input; presentation modules will progressively enhance a readable HTML shell.

Vitest will validate content and domain logic. Playwright will validate customer journeys across
Chromium, Firefox, and WebKit at representative widths, with `@axe-core/playwright` scans and a
documented manual WCAG 2.2 AA review. Test names and evidence records will cite `FR-###`, `SC-###`,
and `US#/AC#` identifiers.

## Technical Context

**Language/Version**: TypeScript 7.0.2 on Node.js 24 LTS (24.18.0 research baseline)

**Primary Dependencies**: Vite 8.1.5; no production/runtime package dependencies; development-only
Vitest 4.1.10, `@playwright/test` 1.61.1, and `@axe-core/playwright` 4.12.1

**Storage**: Version-controlled JSON and local image files only; inquiry values remain in memory only
for the duration of validation and simulated processing

**Testing**: Vitest unit/content-contract tests; Playwright browser journeys in Chromium, Firefox,
and WebKit; axe automated WCAG checks; documented manual WCAG 2.2 AA, keyboard, zoom, reflow, and
representative-user evidence

**Target Platform**: Static hosting and current browsers in Vite's Baseline Widely Available target;
responsive support from 320 through 1440 CSS pixels

**Project Type**: Single static web project, one customer-facing document with landmark sections and
hash-based navigation for home, menu, visit, story, and contact experiences

**Performance Goals**: Useful shop identity and primary navigation render from the static document
without waiting for JavaScript; local optimized images have explicit dimensions and lazy loading when
off-screen; automated checks record LCP <= 2.5 s, CLS <= 0.1, and INP <= 200 ms under the documented
representative browser profile

**Constraints**: No framework, backend, database, authentication, server storage, CMS, network API,
live inventory, production integration, or inquiry transmission; WCAG 2.2 Level AA; keyboard-complete;
visible focus; 200% zoom; no two-dimensional scrolling at required widths; minimal dependencies

**Scale/Scope**: One fictional location, one IANA time zone (`America/Toronto`), four menu categories,
a small approved content dataset, at most six featured items, five primary experiences, and one
demonstration inquiry form

## Constitution Check

### Pre-research gate

| Gate | Result | Evidence |
|------|--------|----------|
| Source of truth | PASS | Draft 1 of [spec.md](./spec.md) is approved by the project owner on 2026-07-22. |
| Traceability | PASS | Every plan decision in [research.md](./research.md) cites `FR-###`, `SC-###`, `US#/AC#`, or a constitution principle. |
| Approval | PASS | The specification approval record names the version, approver, date, disposition, and conditions. Plan approval remains the next gate. |
| Auditability | PASS | Inputs, decisions, alternatives, contracts, model, quickstart, and tracker entries are version-controlled artifacts. |
| Technology boundary | PASS | Technology choices begin in this plan; the approved specification remains technology-independent. |
| Validation | PASS | The validation matrix below covers every requirement and acceptance criterion with automated or documented manual evidence. |
| Repeatability | PASS | [quickstart.md](./quickstart.md) defines install, development, build, test, accessibility, and E2E commands. |
| Demonstration scope | PASS | Architecture is static and explicitly excludes all `FR-022` commercial-platform capabilities. |

No exceptions are required. Planning was authorized by the approved specification and passed all
pre-research gates.

### Post-design gate

| Gate | Result | Evidence |
|------|--------|----------|
| Source of truth | PASS | Data entities and UI contracts derive only from approved specification content. |
| Traceability | PASS | Research decisions and contracts carry source IDs; the validation matrix defines downstream evidence. |
| Approval | PASS | Draft 1 was approved by the project owner on 2026-07-22 with no conditions. |
| Auditability | PASS | `plan.md`, `research.md`, `data-model.md`, `contracts/`, and `quickstart.md` contain the complete design rationale. |
| Technology boundary | PASS | No implementation constraint was written back into `spec.md`. |
| Validation | PASS | Unit, contract, browser, automated accessibility, manual accessibility, and moderated usability evidence are defined. |
| Repeatability | PASS | Commands, expected paths, test projects, content-review rules, and evidence naming are documented. |
| Demonstration scope | PASS | No server, persistence, administration, ordering, or production integration appears in the design. |

No failed gate, approved exception, or unresolved technical question remains.

## Architecture and Design

### Delivery shape

`index.html` supplies the document title, skip link, major landmarks, core shop identity, and a
no-script message. TypeScript progressively renders structured content and dynamic states into those
landmarks. Hash links (`#menu`, `#visit`, `#story`, `#contact`) provide direct, durable navigation
without a client router. This preserves a useful static shell while keeping one deployable artifact.

### Separation of concerns

- `src/content/` owns approved business content only. JSON files conform to the content contract and
  are reviewed like source code (`FR-003`-`FR-012`, `FR-024`-`FR-026`).
- `src/domain/` contains pure, DOM-independent validation and scheduling logic. It receives the
  current instant as an argument so boundary and exception behavior is deterministic (`FR-009`,
  `FR-013`-`FR-016`, `FR-023`, `FR-024`).
- `src/ui/` maps validated domain data to semantic elements, focus behavior, and live status
  announcements (`FR-001`-`FR-021`, `FR-026`, `FR-027`).
- `src/styles/` contains mobile-first layout, tokens, visible focus, zoom/reflow, print-safe, and
  reduced-motion rules (`FR-017`-`FR-020`, `FR-027`).
- `tests/` verifies contracts, logic, customer journeys, accessibility, responsiveness, and failure
  recovery without mixing test fixtures with approved content.

### Time and inquiry behavior

The hours evaluator converts the injected instant into `America/Toronto` calendar parts with
`Intl.DateTimeFormat`. A matching date exception replaces that date's weekly periods. Opening is
inclusive and closing is exclusive. When closed, the evaluator scans chronological candidate periods
through the later of fourteen days or seven days after the last relevant future exception; invalid or
missing schedules fail content validation rather than publishing a misleading status.

Inquiry validation is local and synchronous. Valid input enters a short in-memory `processing` state,
with submission disabled, before a deterministic demo outcome adapter returns `success` or `failure`.
The adapter accepts no network or persistence capability. Input references are cleared when the
outcome is presented, and tests exercise both outcomes through injected fixtures.

## Project Structure

### Documentation (this feature)

```text
specs/001-coffee-shop-website/
|-- spec.md
|-- plan.md
|-- research.md
|-- data-model.md
|-- quickstart.md
|-- contracts/
|   |-- content-contract.md
|   |-- traceability-contract.md
|   `-- ui-behavior-contract.md
|-- checklists/
|   `-- requirements.md
`-- tasks.md                    # Created later by $speckit-tasks, after plan approval
```

### Expected source and test layout

```text
index.html
package.json
package-lock.json
tsconfig.json
vite.config.ts
vitest.config.ts
playwright.config.ts
public/
`-- images/
    |-- shop/
    `-- menu/
src/
|-- main.ts
|-- content/
|   |-- shop.json
|   |-- menu.json
|   |-- hours.json
|   |-- site.json
|   |-- types.ts
|   `-- validate.ts
|-- domain/
|   |-- hours.ts
|   |-- inquiry.ts
|   `-- menu.ts
|-- ui/
|   |-- app.ts
|   |-- home.ts
|   |-- menu.ts
|   |-- visit.ts
|   |-- story.ts
|   `-- contact.ts
`-- styles/
    |-- tokens.css
    |-- base.css
    |-- layout.css
    `-- components.css
tests/
|-- unit/
|   |-- content-validation.test.ts
|   |-- hours.test.ts
|   |-- inquiry.test.ts
|   `-- menu.test.ts
|-- contract/
|   `-- approved-content.test.ts
|-- e2e/
|   |-- home-visit.spec.ts
|   |-- menu.spec.ts
|   |-- contact.spec.ts
|   |-- responsive.spec.ts
|   `-- recovery.spec.ts
|-- accessibility/
|   |-- axe.spec.ts
|   `-- manual-wcag-22-aa.md
`-- fixtures/
    |-- content/
    `-- clocks.ts
```

**Structure Decision**: One Vite project at the repository root is the smallest structure that keeps
content, domain rules, presentation, and tests separate. A backend/frontend split, monorepo, component
framework, router, and content-management layer would add boundaries without satisfying an approved
requirement.

## Validation and Traceability Plan

Every automated test title starts with its applicable identifiers, for example
`FR-009 US1/AC3 handles a closing boundary`. Each manual evidence row records IDs, environment,
steps, expected result, actual result, reviewer, date, and disposition. Evidence belongs under
`artifacts/validation/001-coffee-shop-website/` when implementation begins.

| Coverage | Evidence type | Source identifiers |
|----------|---------------|--------------------|
| Identity, navigation, story, contact discovery | Playwright journeys and moderated-user evidence | FR-001, FR-002, FR-011, FR-012, FR-021; SC-001, SC-002; US1/AC1, US1/AC2, US1/AC4, US3/AC1 |
| Menu categories, fields, labels, features, unavailable and empty states | Content-contract/unit tests plus Playwright | FR-003-FR-007, FR-025, FR-026; SC-003, SC-004; US2/AC1-US2/AC4 |
| Address, hours, exceptions, boundaries, next opening, directions failure | Hours unit tests plus Playwright | FR-008-FR-010, FR-024; SC-002; US1/AC2, US1/AC3 |
| Inquiry fields, validation, duplicate prevention, success/failure, non-retention | Unit tests plus Playwright with injected demo outcomes | FR-013-FR-016, FR-023; SC-005; US3/AC2-US3/AC4 |
| Responsive widths, missing images, long content, 200% zoom | Playwright at 320, 768, 1440 plus documented manual review | FR-017, FR-019, FR-020; SC-006; USX/AC1, USX/AC3 |
| Keyboard operation, focus order/visibility, semantic names, live states, contrast | Playwright keyboard journeys, axe scans, and manual WCAG audit | FR-018-FR-020, FR-027; SC-006, SC-007; USX/AC2, USX/AC3 |
| Explicit exclusions | Repository/dependency review and completed-implementation checklist | FR-022; SC-008; all applicable acceptance criteria |

Automated accessibility scans run against each primary section and meaningful state using WCAG 2.2
A/AA tags supported by axe. Because automation cannot establish full conformance, the manual audit
covers keyboard sequence, visible focus, accessible names/descriptions, status announcements, image
alternatives, contrast, 200% text zoom, reflow, error identification, and error recovery.

## Approval and Delivery Gates

1. **Plan approval (complete)**: Project owner approved Draft 1 on 2026-07-22.
2. **Requirements-quality checklist (next)**: Re-run or extend the feature checklist.
3. **Task approval**: `$speckit-tasks` creates `T###` work; project owner approves before coding.
4. **Consistency gate**: `$speckit-analyze` reports no unresolved critical constitution or coverage issue.
5. **Implementation**: `$speckit-implement` executes only approved tasks.
6. **Convergence and validation**: `$speckit-converge` and all planned evidence show no remaining work.
7. **Implementation approval**: Project owner approves the completed implementation and evidence.

## Complexity Tracking

No constitution violations or exceptions require justification.
