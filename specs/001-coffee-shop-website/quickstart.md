# Quickstart: Ember & Oak Coffee Website

These commands describe the approved implementation workflow; planning does not install packages or
generate application code.

## Prerequisites

- Git
- Node.js 24 LTS (planning baseline: 24.18.0) with npm
- PowerShell 7+ recommended on Windows

Verify:

```powershell
node --version
npm --version
```

## Install and run

After the approved tasks create `package.json` and `package-lock.json`:

```powershell
npm ci
npm run dev
```

Use the local URL printed by Vite. `npm ci` is the reproducible install command; dependency changes
use an explicit npm install command and review of the lockfile.

## Content validation and quality checks

```powershell
npm run validate:content
npm run typecheck
npm run lint
```

`validate:content` checks the model and [content contract](./contracts/content-contract.md), including
references, supported dietary labels, featured count, required notices, weekly/exception hours, local
image paths, and excluded-scope fields.

To preserve the approved minimal-dependency architecture, `npm run lint` is a dependency-free
TypeScript compiler check using `tsc --noEmit --noUnusedLocals --noUnusedParameters`; no separate
lint package or configuration file is required.

## Unit and contract tests

```powershell
npm run test:unit
npm run test:contract
```

Vitest covers content validation, inquiry validation/non-retention, unavailable/featured rules,
weekly and exceptional hours, split periods, exact boundaries, current status, and next opening.

## Build and preview

```powershell
npm run build
npm run preview
```

The build produces a static `dist/` directory. Review it to confirm there is no server code, secret,
inquiry endpoint, remote content dependency, or excluded feature.

## Browser journeys

Install Playwright browser binaries once after `npm ci`:

```powershell
npx playwright install
npm run test:e2e
```

The configured projects cover Chromium, Firefox, and WebKit and representative widths of 320, 768,
and 1440 CSS pixels. Scenarios include primary journeys, unavailable items, empty categories,
exceptional hours, exact boundaries, missing images, directions failure, long content, inquiry
validation, duplicate submission, and deterministic simulated success/failure.

## Accessibility validation

```powershell
npm run test:a11y
npm run test:e2e -- --grep "keyboard|focus|zoom|reflow"
```

Then complete `tests/accessibility/manual-wcag-22-aa.md` against the preview build. Automation does
not replace manual WCAG 2.2 AA review. Record keyboard-only journeys, focus order/visibility, 200%
text zoom, reflow, contrast, names/labels, alternatives, announcements, and error recovery.

## Full repeatable validation

```powershell
npm run validate
```

The implementation defines `validate` to run content validation, type checking, linting, unit and
contract tests, production build, browser journeys, and automated accessibility checks. Generated
evidence goes under `artifacts/validation/001-coffee-shop-website/` and follows the
[traceability contract](./contracts/traceability-contract.md).

## Human approval sequence

1. Approve this plan before `$speckit-tasks`.
2. Approve generated tasks before implementation.
3. Run `$speckit-analyze`; resolve all critical findings.
4. Implement approved tasks and run the commands above.
5. Complete manual/accessibility and representative-user evidence.
6. Run convergence and approve the completed implementation.
