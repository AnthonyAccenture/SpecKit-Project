# Data Model: Ember & Oak Coffee Website

**Date**: 2026-07-22 | **Scope**: Version-controlled content and ephemeral browser state only

## Conventions

- IDs are unique, stable lower-case kebab case. Dates are ISO `YYYY-MM-DD`; local times are `HH:mm`.
- Prices are integer minor units. The configured time zone is an IANA name.
- Content validation runs before build and in tests; invalid content is not published.
- Inquiry input is never serialized, transmitted, persisted, logged, or included in telemetry.

## Menu Category

| Field | Type | Rules |
|---|---|---|
| `id` | string | Required unique ID. |
| `name` | string | Required unique display name. |
| `description` | string? | Optional context. |
| `displayOrder` | integer | Required, non-negative, unique. |

One category has zero or more items. An empty category renders an explicit empty state. Sources:
FR-004; SC-003, SC-004; US2/AC1.

## Menu Item

| Field | Type | Rules |
|---|---|---|
| `id` | string | Required unique ID. |
| `categoryId` | string | References an existing category. |
| `name`, `description` | string | Required; long text wraps without losing meaning. |
| `priceMinor` | integer | Required, non-negative Canadian-dollar cents. |
| `currency` | `CAD` | Required. |
| `available`, `featured` | boolean | Approved content-snapshot states; at most six featured. |
| `dietaryLabels` | array | Unique `vegetarian`, `vegan`, or `gluten-free` values. |
| `image` | object? | Local `src`, dimensions, and meaningful `alt`. |

An unavailable featured item remains visible and unavailable takes precedence. Prices use
`Intl.NumberFormat` for `en-CA`. Sources: FR-003, FR-005-FR-007, FR-025, FR-026; SC-003, SC-004;
US2/AC2-US2/AC4.

## Shop Profile

| Field | Type | Rules |
|---|---|---|
| `name` | string | Exact public name. |
| `valueProposition` | string | Required neighborhood-shop proposition. |
| `story`, `coffeeApproach` | string[] | One or more paragraphs. |
| `values` | object[] | Stable ID, name, and description. |
| `telephoneDisplay`, `telephoneHref` | string | Readable value and normalized `tel:` target. |
| `address` | object | Street, city, region, postal code, country. |
| `directionsUrl` | string | HTTPS link formed from the approved address. |
| `image` | object? | Optional local image metadata. |

Sources: FR-001, FR-008, FR-010-FR-012; SC-001, SC-002; US1/AC1, US1/AC2, US1/AC4, US3/AC1.

## Opening Schedule

| Field | Type | Rules |
|---|---|---|
| `timeZone` | string | Valid IANA zone; reference value `America/Toronto`. |
| `weekly` | record | Seven weekday keys containing zero or more periods. |
| `exceptions` | array | Unique date-specific exceptions sorted ascending. |

An opening period has `opens` and `closes` local times. Periods are ordered and non-overlapping;
opening is inclusive and closing exclusive; an empty list means closed. An exception has a unique
`date`, customer-visible `label`, and periods that replace that date's weekly periods. Derived states
are `open`, `closed-with-next-opening`, and `schedule-unavailable`; the current instant is injected.
Sources: FR-008, FR-009, FR-024; SC-002; US1/AC2, US1/AC3.

## Site Configuration

Required fields are `dietaryNotice`, `availabilityNotice`, `inquiryDemoNotice`, and deterministic
`inquirySimulation` (`success` or `failure`). Sources: FR-015, FR-023, FR-025, FR-026; US2/AC2,
US3/AC4.

## Inquiry Input (ephemeral)

| Field | Validation |
|---|---|
| `name` | Required after trimming; maximum 100 characters. |
| `email` | Required valid email shape; maximum 254 characters. |
| `subject` | Required after trimming; maximum 150 characters. |
| `message` | Required after trimming; maximum 2,000 characters. |

Limits are displayed before submission. No sensitive-data field exists.

```text
idle --invalid submit--> invalid --edit--> idle
idle --valid submit--> processing --demo success--> success
                              `--demo failure--> failure --retry/edit--> idle
```

Processing disables duplicates. Outcomes say no message was sent and clear field values and input
references. No transition has network, persistence, analytics, or logging capability. Sources:
FR-013-FR-016, FR-023; SC-005; US3/AC2-US3/AC4.

## Content invariants

1. IDs and references are unique and resolvable; every item belongs to exactly one category.
2. Featured count is zero through six; unavailable status always remains visible.
3. Dietary labels are supported values and the limitation notice is present.
4. All weekdays exist; periods do not overlap; exception dates are unique.
5. Required shop/contact content exists.
6. No model contains excluded commercial-platform or production-integration data (FR-022, SC-008).
