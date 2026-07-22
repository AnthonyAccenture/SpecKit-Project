# Feature Specification: Ember & Oak Coffee Informational Website

**Feature Directory**: `specs/001-coffee-shop-website`

**Created**: 2026-07-22

**Status**: Approved for implementation planning

**Input**: Approved business requirements in [business-requirements.md](business-requirements.md)

## Clarifications

### Session 2026-07-22

- Q: How should inquiries be handled and retained? → A: Use a clearly identified demonstration-only
  submission that validates inputs, simulates success and failure outcomes, and does not transmit or
  retain inquiry data.
- Q: How should exceptional hours affect current status and next-opening calculations? → A: Use
  regular weekly hours plus manually supplied date-specific exceptions; exceptions override the
  regular schedule.
- Q: How should menu availability and featured selections be maintained? → A: Maintain them as
  approved source content through traceable repository changes, then republish the site after review.
- Q: How should dietary labels and cross-contamination limitations be communicated? → A: Show
  approved vegetarian, vegan, and gluten-free labels with a clear menu-level notice that they do not
  guarantee an allergen-free or cross-contamination-free environment, and direct customers with
  allergies to contact the shop.
- Q: What accessibility and responsive-use standard applies? → A: Require WCAG 2.2 Level AA,
  keyboard completion of every primary journey, readable content at 200% text zoom, and reflow
  without two-dimensional scrolling from 320 through 1440 CSS pixels except for inherently two-
  dimensional content.

## Approval Record *(mandatory)*

| Gate | Artifact Version/Commit | Approver | Date | Disposition | Conditions |
|------|--------------------------|----------|------|-------------|------------|
| Business Requirements | BR v1.0 | Project owner (user) | 2026-07-22 | Approved for specification | None stated |
| Feature Specification | Draft 1 | Project owner (user) | 2026-07-22 | Approved | None stated |

Implementation planning MUST NOT begin until the feature specification gate is approved.

## User Scenarios & Testing *(mandatory)*

### US1 - Understand and Visit the Shop (Priority: P1)

A prospective or returning customer wants to quickly understand Ember & Oak Coffee and find accurate
information needed to visit the shop.

**Why this priority**: An informational coffee shop website provides no baseline value if customers
cannot determine what the business is, where it is, or when it is open.

**Independent Test**: A customer unfamiliar with the shop can identify its value proposition,
address, telephone number, hours, open or closed status, next opening time when closed, and directions
without using another source.

**Acceptance Criteria**:

1. **US1/AC1**: **Given** a first-time customer opens the home page, **When** the primary content is
   presented, **Then** the customer can identify the shop name, its neighborhood-coffee-shop
   proposition, and direct routes to the menu and visit information.
2. **US1/AC2**: **Given** a customer wants to visit, **When** they access location information,
   **Then** they can find the single shop address, telephone number, weekly opening hours, and a clear
   way to obtain directions.
3. **US1/AC3**: **Given** the shop is currently closed according to its weekly schedule and any
   date-specific exception, **When** a customer views visit information, **Then** the site states that
   the shop is closed and identifies the next scheduled opening day and time after applying all
   supplied exceptions.
4. **US1/AC4**: **Given** a customer wants context about the business, **When** they access the shop
   story, **Then** they can understand its values and approach to coffee.

---

### US2 - Browse and Evaluate Menu Items (Priority: P2)

A customer wants to browse the menu, compare products, and identify items that match dietary needs
before deciding whether to visit.

**Why this priority**: Product information is the main decision aid after basic visit information is
available.

**Independent Test**: A customer can browse every published item by category and determine its name,
description, price, availability, and applicable dietary labels.

**Acceptance Criteria**:

1. **US2/AC1**: **Given** menu items have been supplied, **When** a customer opens the menu, **Then**
   all items appear within clearly named categories and each category can be distinguished from the
   others.
2. **US2/AC2**: **Given** a customer examines an item, **When** its details are presented, **Then** its
   name, description, price, availability, and applicable vegetarian, vegan, or gluten-free labels
   are shown consistently and the menu provides access to the dietary-label limitation notice.
3. **US2/AC3**: **Given** an item is unavailable, **When** a customer browses or examines it, **Then**
   the unavailable state is clearly communicated without implying that the item can be ordered.
4. **US2/AC4**: **Given** featured products have been selected, **When** a customer views the home
   experience, **Then** a small featured selection is visible and the complete menu remains directly
   accessible.

---

### US3 - Contact the Shop (Priority: P3)

A customer wants to ask a question using direct contact information or a simple inquiry form without
creating an account or providing unnecessary personal information.

**Why this priority**: Contact capability supports questions not answered by the informational
content but is not required for the core visit and menu journeys.

**Independent Test**: A customer can find direct contact information or submit a valid inquiry and
receive an unambiguous success or failure result.

**Acceptance Criteria**:

1. **US3/AC1**: **Given** a customer wants to contact the shop directly, **When** they access contact
   information, **Then** the published telephone number and inquiry option are clearly available.
2. **US3/AC2**: **Given** a customer opens the inquiry form, **When** it is presented, **Then** only
   name, email address, subject, and message are requested and required fields are identified.
3. **US3/AC3**: **Given** a customer omits a required value or enters an invalid email address,
   **When** they attempt submission, **Then** submission is prevented and each correctable problem is
   explained clearly.
4. **US3/AC4**: **Given** a customer submits a complete and valid inquiry, **When** demonstration
   processing finishes, **Then** the customer receives a clearly labeled simulated success result or
   an actionable simulated failure result without duplicate submission ambiguity, transmission, or
   retention of the entered data.

### Cross-Scenario Accessibility and Responsive Use

1. **USX/AC1**: **Given** a customer uses a viewport from 320 through 1440 CSS pixels or increases
   text size to 200%, **When** they complete any primary journey, **Then** content and controls remain
   readable, reachable, and usable without two-dimensional scrolling except for content that is
   inherently two-dimensional.
2. **USX/AC2**: **Given** a customer navigates by keyboard, **When** they use menus, links, and form
   controls, **Then** every interactive element is reachable and operable in a logical order with a
   visible focus indicator.
3. **USX/AC3**: **Given** a customer uses assistive technology or needs enhanced readability,
   **When** content and status messages are presented, **Then** structure, labels, alternatives, and
   contrast communicate the same information available visually.

### Edge Cases

- A day is marked closed or has split opening periods.
- A date-specific exception shortens, extends, or closes hours that would otherwise be open.
- Multiple upcoming exceptions occur before the next regular opening period.
- The current time is exactly at opening or closing time.
- The next opening occurs in the following week.
- A menu category has no currently available items.
- An item has no dietary label because none of the supported labels apply.
- A customer interprets a dietary label as an allergen-safety guarantee; the menu-level notice must
  distinguish product attributes from preparation-environment guarantees.
- An unavailable item is also selected as featured; unavailable status takes precedence.
- Published availability becomes stale between reviewed content updates; the site represents the
  latest approved content snapshot and does not claim real-time inventory accuracy.
- Menu descriptions, prices, or inquiry messages contain long but valid text.
- The inquiry submission is interrupted or fails after the customer submits it.
- A customer attempts repeated inquiry submission while a previous submission is being processed.
- A customer mistakes the demonstration outcome for delivery to the fictional shop; the outcome must
  explicitly state that no message was sent.
- Location directions cannot be opened in the customer's preferred mapping service.
- Images are unavailable; essential product and shop information remains understandable in text.
- Text is enlarged to 200% or the viewport is reduced to 320 CSS pixels; primary content and controls
  retain their meaning, sequence, and operability.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The site MUST identify the business as Ember & Oak Coffee and communicate its
  neighborhood-coffee-shop identity and value proposition on the home experience.
- **FR-002**: The home experience MUST provide direct navigation to the complete menu and location
  information.
- **FR-003**: The home experience MUST display no more than six currently selected featured products
  while preserving direct access to the complete menu.
- **FR-004**: The site MUST organize all published menu items into clearly named categories.
- **FR-005**: Each menu item MUST present its name, description, price, and current availability.
- **FR-006**: Each menu item MUST display every applicable supported dietary label: vegetarian,
  vegan, and gluten-free.
- **FR-007**: The site MUST communicate unavailable menu items consistently wherever they appear.
- **FR-008**: The site MUST present the single shop address, weekly opening hours, and telephone
  number.
- **FR-009**: The site MUST identify whether the shop is currently open or closed using its published
  local hours after applying any date-specific exceptions and, when closed, MUST show the next
  scheduled opening day and time after applying upcoming exceptions.
- **FR-010**: The site MUST provide a clear action for obtaining directions to the shop address.
- **FR-011**: The site MUST present the shop's story, values, and approach to coffee.
- **FR-012**: The site MUST make direct contact information and the inquiry form easy to locate.
- **FR-013**: The inquiry form MUST collect only name, email address, subject, and message and MUST
  identify every required field.
- **FR-014**: The inquiry form MUST prevent submission when a required field is empty or the email
  address is invalid and MUST identify each correctable problem.
- **FR-015**: The inquiry experience MUST clearly identify itself as a demonstration, MUST simulate
  an unambiguous success or actionable failure result, and MUST state that no message was sent.
- **FR-016**: The inquiry experience MUST prevent ambiguous duplicate submissions while an inquiry
  is being processed.
- **FR-017**: All primary content and interactions MUST reflow and remain usable from 320 through
  1440 CSS pixels without two-dimensional scrolling, except where content is inherently two-
  dimensional.
- **FR-018**: All navigation links and inquiry controls MUST be keyboard reachable and operable in a
  logical sequence with visible focus.
- **FR-019**: Informational structure, form labels, status messages, and meaningful images MUST expose
  equivalent meaning to assistive technology.
- **FR-020**: Text and interactive elements MUST remain readable and distinguishable at 200% text
  zoom and MUST meet WCAG 2.2 Level AA contrast requirements.
- **FR-021**: The site MUST provide consistent navigation among the home, menu, visit, story, and
  contact experiences.
- **FR-022**: The feature MUST NOT expose customer accounts, authentication, ordering, carts,
  payments, scheduling, loyalty, gift cards, reservations, employee functions, administration, live
  inventory, multiple locations, or production-system integrations.
- **FR-023**: The inquiry experience MUST NOT transmit, persist, log, or otherwise retain the
  customer's name, email address, subject, or message after the demonstration outcome is presented.
- **FR-024**: The opening schedule MUST support manually supplied date-specific opening, closing, or
  closed-all-day exceptions, and each exception MUST override the regular weekly schedule for its
  date.
- **FR-025**: Menu availability and featured selections MUST be maintained as approved source content
  through traceable repository changes and MUST be reviewed before the updated site is published.
- **FR-026**: The menu MUST provide a clearly visible notice that dietary labels reflect approved
  product information, do not guarantee an allergen-free or cross-contamination-free preparation
  environment, and direct customers with allergies to contact the shop before visiting or purchasing.
- **FR-027**: The customer-facing experience MUST conform to WCAG 2.2 Level AA across the home, menu,
  visit, story, and contact experiences.

### Key Entities

- **Menu Category**: A named grouping used to organize related menu items, with a display order.
- **Menu Item**: A product with a name, description, price, approved availability state, category,
  zero or more supported dietary labels, and approved featured status. Availability represents the
  latest published content snapshot rather than live inventory.
- **Shop Profile**: The shop name, value proposition, story, values, coffee approach, telephone
  number, and single location.
- **Opening Schedule**: Weekly local opening periods, explicitly closed weekdays, and manually
  supplied date-specific exceptions. A date-specific exception overrides the weekly schedule when
  communicating current status and next opening time.
- **Inquiry Input**: Ephemeral name, email address, subject, and message values used only to validate
  the demonstration form and present a simulated outcome. The values are not transmitted, persisted,
  logged, or retained.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: At least 90% of representative first-time users can identify the shop's purpose and
  reach menu or visit information within 30 seconds without assistance.
- **SC-002**: At least 95% of representative users can find the address, today's hours, current open
  or closed status, telephone number, and directions within 60 seconds.
- **SC-003**: At least 90% of representative users can locate an item in a requested category and
  report its price, availability, and applicable dietary labels within 60 seconds.
- **SC-004**: All published menu items display a name, description, price, availability, category,
  and complete applicable dietary-label information during content validation.
- **SC-005**: At least 90% of representative users can complete a valid inquiry on their first
  attempt, excluding intentional service failures.
- **SC-006**: All primary journeys can be completed using keyboard-only navigation, at 200% text
  zoom, and across viewports from 320 through 1440 CSS pixels without loss of information or required
  two-dimensional scrolling except for inherently two-dimensional content.
- **SC-007**: Combined automated and documented manual evaluation confirms WCAG 2.2 Level AA
  conformance for the home, menu, visit, story, and contact experiences with no unresolved Level A or
  Level AA failure.
- **SC-008**: Review of the delivered feature finds no capability from the explicit exclusion list.

## Traceability Matrix *(mandatory)*

| Source | Requirement | User Story | Acceptance Criteria | Planned Validation Evidence |
|--------|-------------|------------|---------------------|-----------------------------|
| BR-001 | FR-001, FR-002 | US1 | US1/AC1 | Home journey review and SC-001 evidence |
| BR-004 | FR-003, FR-025 | US2 | US2/AC4 | Featured-product scenario, approval record, and count check |
| BR-002 | FR-004 | US2 | US2/AC1 | Menu category content validation |
| BR-003 | FR-005, FR-006, FR-007, FR-025, FR-026 | US2 | US2/AC2, US2/AC3 | Menu item, dietary-notice, approval-record, and SC-003/SC-004 evidence |
| BR-005 | FR-008, FR-009, FR-010, FR-024 | US1 | US1/AC2, US1/AC3 | Regular and exceptional-hours scenarios and SC-002 evidence |
| BR-006 | FR-011 | US1 | US1/AC4 | Story content review |
| BR-007 | FR-012, FR-013 | US3 | US3/AC1, US3/AC2 | Contact discovery and form-field review |
| BR-008 | FR-014, FR-015, FR-016, FR-023 | US3 | US3/AC3, US3/AC4 | Form validation, simulated outcome, non-retention, and duplicate-submission scenarios |
| BR-009 | FR-017 | Cross-scenario | USX/AC1 | Responsive journey evidence at supported sizes |
| BR-010 | FR-018, FR-019, FR-020, FR-027 | Cross-scenario | USX/AC2, USX/AC3 | Keyboard, reflow, zoom, and WCAG 2.2 AA evidence for SC-006/SC-007 |
| BR-011 | FR-021 | US1, US2, US3 | US1/AC1, US2/AC1, US3/AC1 | Cross-journey navigation review |
| BR-012 | FR-022 | All | All applicable | Scope review and SC-008 evidence |

## Assumptions

- Ember & Oak Coffee operates one fictional location in one local time zone.
- The business supplies and approves menu content, prices, availability, dietary labels, shop copy,
  location details, hours, telephone number, and featured selections.
- Menu availability and featured status communicate the latest reviewed content snapshot; they are
  not claims of real-time stock levels.
- Dietary labels communicate business-approved product attributes and are not guarantees against
  allergens or cross-contamination in the preparation environment.
- Exceptional hours are supplied as approved content alongside the weekly schedule; no employee,
  administrative, or scheduling interface is required to maintain them.
- Directions may transfer the published address to a generally available mapping experience; the
  website does not calculate routes.
- Inquiry inputs are general questions and must not request payment details, credentials, medical
  information, or other sensitive data. The reference implementation simulates submission outcomes
  and does not deliver a message to the fictional shop.
- English is the only required language for this initial reference implementation.
- Representative-user evaluations may use a small moderated test group suitable for a demonstration
  project, provided participant count and results are recorded with the validation evidence.

## Out of Scope

- Customer accounts or authentication
- Online ordering, shopping carts, payments, delivery, or pickup scheduling
- Loyalty points, gift cards, or table reservations
- Employee, administrative, or content-management interfaces
- Live inventory management
- Multiple shop locations
- Integrations with production business systems
- Route calculation, map hosting, or navigation services owned by the website
