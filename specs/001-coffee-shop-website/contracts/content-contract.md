# Structured Content Contract

This governs `src/content/*.json`; it is a build-time file contract, not a network API.

| File | Required content | Source IDs |
|---|---|---|
| `shop.json` | profile | FR-001, FR-008, FR-010-FR-012 |
| `menu.json` | categories, items, notices | FR-003-FR-007, FR-025, FR-026 |
| `hours.json` | time zone, weekly hours, exceptions | FR-008, FR-009, FR-024 |
| `site.json` | navigation and inquiry demo configuration | FR-002, FR-012-FR-016, FR-021, FR-023 |

Types and invariants are normative in [data-model.md](../data-model.md). Unknown fields, duplicate
IDs, broken references, invalid enums, missing text, overlapping hours, more than six featured items,
remote image URLs, or excluded-scope fields fail validation.

Publication requires traceable review, affected source IDs, passing content/browser tests, and clear
approved-snapshot wording. Exceptions replace weekly hours. Images are local and essential facts
remain in text. Inquiry copy states that processing is simulated and data is neither sent nor retained.

Illustrative menu item:

```json
{
  "id": "oak-latte", "categoryId": "hot-drinks", "name": "Oak Latte",
  "description": "House espresso with steamed milk.", "priceMinor": 525,
  "currency": "CAD", "available": true, "dietaryLabels": ["vegetarian"],
  "featured": true
}
```

Illustrative exception:

```json
{ "date": "2026-12-25", "label": "Christmas Day", "periods": [] }
```
