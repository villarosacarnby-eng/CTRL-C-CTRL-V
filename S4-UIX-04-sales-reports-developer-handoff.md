# S4-UIX-04 — Sales and Reports UI Developer Handoff

## 1. Purpose

This handoff accompanies the high-fidelity Sales and Reports mockups for Hope, Inc. ERP. The mockups refine the supplied website's existing screens and should be treated as a visual implementation reference, not as authorization to add new business functionality.

**Design file:** `S4-UIX-04-sales-reports-high-fidelity-mockups.svg`

## 2. Source files reviewed

The design was grounded in the supplied `INFOMAN FINAL(3).zip` source, especially:

- `sales.html` — Sales list page structure, search, Active / Inactive / All filters, New Sale action, table, and empty state.
- `sale-form.html` — sale header and line-item entry form.
- `sale-details.html` — read-only transaction overview, product lines, grand total, and conditional Edit Sale action.
- `reports.html` — report selector, date filters, Top N, report preview, Print, and Save as PDF controls.
- `pages.js` — sales table columns, row actions, permission checks, sale total behavior, report query and report generation logic.
- `style.css` — shared colors, typography, form controls, buttons, cards, table styles, layout, and focus styling.
- `supabase-schema.sql` — `sales` and `sale_details` data fields, generated line totals, sale total recalculation, and transaction number behavior.

## 3. Visual design system

Use the existing global design tokens from `style.css`; do not introduce a separate palette.

| Token | Value | Use |
|---|---|---|
| Forest | `#26382e` | Brand/sidebar emphasis |
| Sage | `#4a6b57` | Primary actions and active navigation |
| Sage dark | `#3d5a49` | Hover state |
| Sage light | `#dce8dc` | Selected navigation and subtle emphasis |
| Paper | `#f6f6f0` | Page background |
| Paper 2 | `#eef0e8` | Read-only fields and soft surfaces |
| Line | `#e2e3d9` | Borders and separators |
| Ink | `#252a26` | Main text |
| Muted | `#6b726c` | Supporting text |
| Danger | `#c85a54` | Destructive/error state |

- Font family: Inter, with the existing system fallback.
- Cards: white background, 1px line border, 10px radius.
- Inputs: 44px control height, 6px radius, visible sage focus ring.
- Buttons: 40px height, 7px radius; primary uses sage with white text.
- Tables: horizontal overflow wrapper on narrow viewports; soft header background; clear row separators.
- Maintain the current 208px desktop sidebar and content padding pattern from the shared stylesheet.

## 4. Sales screen handoff

### Sales list

Retain the current page's information architecture:

- Page heading: **Sales**
- Supporting description: “Transactions with traceable details and calculated totals.”
- Primary action: **+ New sale**
- Search placeholder: “Search transaction or customer”
- Status tabs: **Active**, **Inactive**, **All**
- Table fields:
  - Transaction number
  - Sales date
  - Customer
  - Employee
  - Total
  - Status and Stamp for authorized administrators only
- Row actions: View; Edit when the sale is active and the signed-in account has both `sales.edit` and `sales.edit_details`.
- Preserve pagination and the no-sales empty state.

### New Sale / Edit Sale

Preserve the existing `sale-form.html` flow:

- Sale information: read-only generated transaction number, sales date, customer, employee.
- Product lines: product selection, quantity, read-only unit price, calculated line total.
- Unit price comes from the latest effective active product price on the sales date.
- Grand total is calculated from line totals.
- New Sale requires `sales.add`.
- Edit requires both `sales.edit` and `sales.edit_details`.
- Transaction number must remain immutable.
- Keep inline validation and the existing Save sale / Cancel actions.

### Sale details

Preserve the existing `sale-details.html` read-only summary:

- Transaction overview with transaction number, sales date, customer, and employee.
- Product lines table with Product, Quantity, Unit price, and Line total.
- Grand total.
- Edit Sale action only when the sale is active and the required permissions are present.
- Do not expose admin-only status/stamp metadata to ordinary user accounts.

## 5. Reports screen handoff

Retain the existing report page controls and behavior:

- Report selector currently supports:
  - Top Sales — rank active transactions by sale total.
  - Top Customers — rank customers by revenue.
- From date and To date filters.
- Top N field, constrained by the current implementation to 1–1000.
- View Report action.
- Print action.
- Save as PDF action, which opens the browser print dialog and asks the user to select “Save as PDF”.
- Read-only report preview with report title, filter metadata, generated status, result table, total, and footer note.
- Access requires `reports.view`.

### Current report calculation rules

- Only active sales are queried.
- Optional date filters apply to `sales_date`.
- Top Sales sorts transactions by `total` descending.
- Top Customers groups sales by customer and ranks by summed revenue.
- Report values are calculated from saved sales records; no manual report total entry should be added.
- Validate that From date is not after To date.
- Print / Save as PDF should remain unavailable until a report has been generated.

**Scope limitation:** The supplied `reports.html` and `pages.js` implement only Top Sales and Top Customers. Other report types mentioned in the Sprint 4 report-design task are not part of this existing screen's current behavior and should not be added under this handoff unless separately implemented and approved.

## 6. Responsive behavior

- Keep the desktop two-column shell and sidebar as currently implemented.
- On tablet/mobile widths, allow the main content to use the available width and avoid fixed-width controls.
- Place the Sales search and status filters on separate rows when they no longer fit.
- Keep tables inside the existing horizontal scroll wrapper; do not shrink numeric columns until values become unreadable.
- Stack the Reports date fields and actions vertically on narrow screens.
- Ensure the report preview remains printable and does not include filter controls in print output (use the existing `no-print` pattern).

## 7. Accessibility and usability requirements

- Keep visible labels associated with every form control.
- Preserve keyboard focus visibility using the existing `:focus-visible` style.
- Buttons and links must have clear action labels.
- Do not rely on color alone for Active / Inactive status.
- Maintain readable contrast for muted text and table headings.
- Ensure search and status filters have accessible names.
- Keep validation messages visible near the related form or report controls.
- Tables should retain semantic header cells and logical reading order.

## 8. Data and functionality boundaries

The following are supported by the reviewed source:

- Sales header fields: transaction number, sales date, customer, employee, total, status, timestamps and update metadata.
- Sale detail fields: sale ID, product ID, quantity, unit price, generated line total.
- Transaction number is generated and protected from edits.
- Sale total is recalculated from sale detail line totals.
- Sales listing and report access are permission-aware.
- Reports are read-only and currently include Top Sales and Top Customers.

The reviewed source does **not** establish payment recording, customer outstanding-balance calculations, or an immutable historical audit-event log. Do not add these to the Sales/Reports implementation based only on these mockups.

## 9. QA handoff checklist

- [ ] Sales list matches the existing search, status filter, and table behavior.
- [ ] New Sale is visible only to accounts with the required permission.
- [ ] Transaction number is read-only and unchanged during edits.
- [ ] Product price and line totals follow the existing calculation rules.
- [ ] Grand total matches the sum of line totals.
- [ ] Edit action is hidden when the sale is inactive or permissions are missing.
- [ ] Reports page is blocked without `reports.view`.
- [ ] Top Sales and Top Customers generate from active transactions only.
- [ ] Invalid date range displays a validation message.
- [ ] Print works after View Report.
- [ ] Save as PDF opens the print dialog.
- [ ] Narrow screens keep controls usable and tables scrollable.
- [ ] Print output excludes interactive report filters and action buttons.

## 10. Change summary

This PR adds design documentation only. No HTML, CSS, JavaScript, SQL, or database objects are modified by the design deliverable.
