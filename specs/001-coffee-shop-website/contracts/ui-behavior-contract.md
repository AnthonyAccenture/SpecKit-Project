# Customer-visible UI Behavior Contract

This defines observable static-site behavior, not a network API.

## Global

- Semantic landmarks, a skip link, and consistent hash links expose all five experiences.
- Controls are keyboard operable in document order with visible focus.
- Content reflows at 320, 768, and 1440 CSS pixels and 200% zoom.
- Failed images do not remove essential text; dynamic messages are announced accessibly.

Sources: FR-017-FR-021, FR-027; SC-006, SC-007; USX/AC1-USX/AC3.

## Content experiences

Home identifies the shop and links to menu/visit. Zero through six featured items use the same
unavailable, price, and dietary semantics as the menu. Story communicates values and coffee approach.
Menu categories use approved order; items show every required field; empty/unavailable states use
explicit text; the dietary notice is visible. Sources: FR-001-FR-007, FR-011, FR-025, FR-026;
SC-001, SC-003, SC-004; US1/AC1, US1/AC4, US2/AC1-US2/AC4.

## Visit

Address, telephone, hours, applicable exception, status, and directions are visible. Closed status
includes the next exception-aware opening. Exact opening is open; exact closing is closed. If
directions fail, address and recovery guidance remain. Sources: FR-008-FR-010, FR-024; SC-002;
US1/AC2, US1/AC3.

## Inquiry states

| State | Observable behavior |
|---|---|
| `idle` | Four labeled required fields, limits, demo/privacy notice, enabled submit. |
| `invalid` | Submission prevented; linked errors; focus moves to summary/first error. |
| `processing` | Submit disabled; repeat activation ignored; status announced. |
| `success` | Simulated success announced; says no message was sent; input cleared. |
| `failure` | Actionable failure announced; says no message was sent; retry/edit available. |

No state sends, stores, logs, or retains input. Outcomes are injected deterministically in tests.
Sources: FR-012-FR-016, FR-023; SC-005; US3/AC1-US3/AC4.
