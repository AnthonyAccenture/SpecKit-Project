# Technical Research: Ember & Oak Coffee Website

**Date**: 2026-07-22  
**Status**: Complete; all technical unknowns resolved  
**Input**: Approved specification Draft 1 and constitution version 1.0.0

Package versions below are planning baselines and will be pinned in `package.json` and
`package-lock.json` during implementation.

## R-001 — Runtime and package baseline

**Decision**: Use Node.js 24 LTS (24.18.0 research baseline), npm, TypeScript 7.0.2, and Vite
8.1.5. Pin exact development dependency versions and commit the npm lockfile.

**Rationale**: Node 24 is an LTS line through April 2028 and satisfies Vite 8's Node floor. Vite's
vanilla TypeScript template supports a framework-free static build. Exact versions make setup
repeatable.

**Alternatives considered**: Node 22 LTS has a shorter remaining lifecycle; Node 26 was Current, not
LTS, at planning time; unpinned ranges weaken reproducibility.

**Sources**: FR-022; Constitution VII-VIII. [Node.js releases](https://nodejs.org/en/about/previous-releases), [Vite guide](https://vite.dev/guide/), [Vite releases](https://vite.dev/releases).

## R-002 — Static, framework-free single-page architecture

**Decision**: Build one static HTML document enhanced by small TypeScript modules and mobile-first
CSS. Use semantic landmarks and hash navigation for home, menu, visit, story, and contact. Add no
runtime library or UI framework.

**Rationale**: Native browser capabilities cover content presentation, schedule calculation, and
local form simulation. One document permits direct section links and a useful HTML shell before
enhancement while minimizing build and navigation complexity.

**Alternatives considered**: React, Vue, or Svelte add dependencies without required behavior;
multiple pages duplicate shared navigation for five small experiences; a static-site generator adds
an authoring abstraction the approved scope does not need.

**Sources**: FR-001-FR-003, FR-008-FR-012, FR-021, FR-022; SC-001, SC-002, SC-008;
US1/AC1-US1/AC4; Constitution VIII.

## R-003 — Structured content and validation

**Decision**: Store shop, menu, hours, and site configuration in separate version-controlled JSON
files. Define TypeScript types and dependency-free runtime validators. Build/content tests fail for
invalid identifiers, references, prices, labels, feature counts, schedules, image paths, or required
copy.

**Rationale**: JSON is reviewable, diffable, deterministic, and directly supports the approved
content snapshot. Manual validators keep runtime dependencies at zero and provide targeted errors.

**Alternatives considered**: Hard-coded HTML mixes content and presentation; YAML needs a parser; a
CMS or database violates scope; a schema library is unnecessary for six bounded entities.

**Sources**: FR-003-FR-008, FR-011, FR-024-FR-026; SC-004, SC-008; US2/AC1-US2/AC4;
Constitution II, IV, VII-VIII.

## R-004 — Local-time schedule calculation

**Decision**: Configure `America/Toronto` as the reference zone. Use `Intl.DateTimeFormat` with an
injected instant to derive local calendar parts. A date exception replaces weekly periods for its
date. Opening boundaries are inclusive; closing boundaries are exclusive; split periods are
supported. Search through the later of 14 days or seven days after the final relevant future
exception. Invalid schedules block publication.

**Rationale**: IANA-zone conversion handles daylight-saving changes without another package.
Injected time makes boundary tests deterministic. Replacement implements the approved override.

**Alternatives considered**: Browser-local time is wrong for remote visitors; a fixed UTC offset
fails at daylight-saving transitions; a date library is unnecessary; merging exceptions with regular
hours conflicts with the specification.

**Sources**: FR-008, FR-009, FR-024; SC-002; US1/AC2, US1/AC3.

## R-005 — Ephemeral demonstration inquiry

**Decision**: Use native form semantics and TypeScript validation. A deterministic injected adapter
transitions `idle -> invalid` or `processing -> success|failure`; it has no fetch, storage, analytics,
or logging capability. Submission is disabled while processing, outcomes are announced accessibly,
the UI states that no message was sent, and input references are cleared after the outcome.

**Rationale**: Both approved outcomes remain testable while the architecture prevents transmission
and retention. Native controls preserve keyboard and assistive-technology behavior.

**Alternatives considered**: A form service/backend violates scope; browser storage violates
non-retention; random failures are not deterministic; browser validation alone gives insufficiently
controlled evidence.

**Sources**: FR-012-FR-016, FR-023; SC-005; US3/AC1-US3/AC4; Constitution VI-VIII.

## R-006 — Accessibility and responsive validation

**Decision**: Target WCAG 2.2 Level AA. Use semantic HTML, native controls, visible `:focus-visible`,
accessible status regions, meaningful image alternatives, and mobile-first reflow. Run Playwright
1.61.1 with `@axe-core/playwright` 4.12.1, supplemented by manual review. Test Chromium, Firefox, and
WebKit at 320, 768, and 1440 CSS pixels and at 200% text zoom.

**Rationale**: W3C requires all A and AA criteria across the full page and responsive variations.
Playwright's official guidance says automated accessibility checks must be combined with manual
assessment.

**Alternatives considered**: Automated scans alone cannot establish conformance; one browser or
viewport is insufficient; a UI framework does not remove validation obligations.

**Sources**: FR-017-FR-021, FR-027; SC-006, SC-007; USX/AC1-USX/AC3.
[WCAG 2.2](https://www.w3.org/TR/WCAG22/), [Playwright accessibility testing](https://playwright.dev/docs/accessibility-testing), [axe Playwright package](https://www.npmjs.com/package/@axe-core/playwright).

## R-007 — Test stack and identifier-level evidence

**Decision**: Use Vitest 4.1.10 for content/domain tests and Playwright Test 1.61.1 for browser
journeys. Prefix test titles with applicable `FR-###`, `SC-###`, and `US#/AC#` identifiers. Store
reports in `artifacts/validation/001-coffee-shop-website/`; manual records include environment, steps,
expected and actual results, reviewer, date, and disposition.

**Rationale**: Vitest shares Vite's TypeScript pipeline and Playwright provides the requested
cross-browser automation. Stable IDs turn reports into traceability evidence.

**Alternatives considered**: Jest duplicates transformation configuration; Cypress is capable but
does not improve this requested stack; a traceability database is excessive for the demonstration.

**Sources**: All FRs, SCs, and acceptance criteria; Constitution II, IV, VI-VII.
[Vitest guide](https://vitest.dev/guide/), [Playwright Test](https://playwright.dev/docs/intro).

## R-008 — Local images and fallbacks

**Decision**: Keep optimized WebP/AVIF files under `public/images/`, specify intrinsic dimensions,
use responsive sources where useful, and lazy-load below-the-fold images. Preserve essential meaning
in text. Meaningful images receive contextual alternatives; decorative images receive empty `alt`.

**Rationale**: Local assets avoid third-party failure/privacy dependencies. Text-first content keeps
the primary journeys understandable when an image fails.

**Alternatives considered**: A remote CDN adds an external dependency; meaningful CSS backgrounds
lack robust alternatives; image-only cards violate equivalent-information requirements.

**Sources**: FR-001, FR-005, FR-019, FR-027; SC-006, SC-007; USX/AC3.

## R-009 — Performance budgets

**Decision**: Preserve a useful static shell, minimize initial JavaScript, optimize images, and
record engineering targets of LCP <= 2.5 seconds, CLS <= 0.1, and INP <= 200 milliseconds under a
documented representative profile. These targets do not expand business scope.

**Rationale**: Fast, stable interaction supports timed findability outcomes. A documented profile
makes results repeatable.

**Alternatives considered**: No targets make regressions hard to assess; stricter custom targets
would be ungrounded for this reference implementation.

**Sources**: SC-001-SC-003, SC-005; Constitution VI-VII. [Web Vitals](https://web.dev/articles/vitals).
