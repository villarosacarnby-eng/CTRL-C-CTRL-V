# S3-UIX-04 — High-fidelity HR mockups and developer handoff notes

## Summary
This design package provides a high-fidelity visual direction for the existing Hope, Inc. ERP Human Resources screens. It is based on the supplied website source files and keeps the current layout, navigation, wording, and shared visual style.

## Included screens
1. **Employees (`hr.html`)** — page heading, Add employee action, HR subtabs, employee search, Active/Inactive/All status filters, employee table, pagination, and the existing separation-date/job-history notice.
2. **Jobs (`hr-jobs.html`)** — page heading, Add job action, HR subtabs, job search, status filters, job code/description/status/stamp table, pagination, and the existing inactive-job notice.
3. **Job history (`job-history.html`)** — employee selector, current assignment summary, job-history records, and Add job history action.
4. **Developer handoff panel** — design tokens, control styling, source-file mapping, and behavior that must remain unchanged.

The Departments page (`hr-departments.html`) uses the same list-page pattern as Jobs, with department code/name fields and its existing notice about inactive departments remaining linked to job histories.

## Visual design tokens
| Token | Value | Use |
|---|---|---|
| Forest | `#26382e` | Main navigation/header |
| Sage | `#4a6b57` | Primary buttons and active accents |
| Sage dark | `#3d5a49` | Primary button hover |
| Sage light | `#dce8dc` | Active navigation and notices |
| Paper | `#f6f6f0` | Page background |
| Paper 2 | `#eef0e8` | Table header and disabled surfaces |
| Line | `#e2e3d9` | Borders and dividers |
| Ink | `#252a26` | Main text |
| Muted | `#6b726c` | Secondary text |
| Danger | `#c85a54` | Error and destructive states |
| Warning | `#b8862b` | Warning states |
| Font | Inter | All HR pages |

## Component and layout guidance
- Reuse the existing shared page shell, sidebar, page-head, HR subtabs, toolbar, table, table footer, notice, and button patterns.
- Keep primary buttons at the existing 40px height with a 7px radius.
- Keep standard inputs at the existing 44px height with a 6px radius and the existing sage focus treatment.
- Keep table headers visually distinct using the existing paper-2 surface and muted labels.
- Preserve responsive table scrolling and the existing pagination controls.
- Use the existing active/inactive status presentation rather than introducing a new status model.

## Existing source mapping
| Screen / behavior | Source |
|---|---|
| Employee list structure | `hr.html` |
| Job list structure | `hr-jobs.html` |
| Department list structure | `hr-departments.html` |
| Job history structure and employee picker | `job-history.html` |
| Table columns, search keys, forms, CRUD behavior, and job-history data display | `pages.js` |
| Shared design tokens and UI components | `style.css` |

## Data and behavior reflected from the source
- Employee list columns include employee number, first name, last name, gender, birth date, hire date, separation date, status, and stamp.
- Employee search uses employee number, first name, and last name.
- Job list columns include job code, job description, status, and stamp. Search uses job code and job description.
- Department list columns include department code, department name, status, and stamp. Search uses department code and department name.
- Job history displays effective date, job, department, annual salary, status, and stamp. When opened from a job rather than an employee, the employee column is also shown.
- The current assignment is derived from the latest active job-history record with an effective date on or before today. Annual salary is displayed in PHP per year.
- Job-history access is separately permission-checked. View, Add, Edit, and Delete rights remain separate.

## Developer handoff / scope boundaries
- Treat the SVG as a visual specification; it does not replace the working HTML, CSS, or JavaScript.
- Keep existing element IDs and `data-page` attributes because `pages.js` relies on them.
- Do not change Supabase queries, database fields, permission checks, CRUD rules, soft-delete behavior, or salary logic as part of this design-only task.
- Do not introduce new screens or functionality not present in the supplied source.
- Use realistic sample content only for visual demonstration; connect the implementation to existing live data.

## Files in this task
- `design/sprint-3/S3-UIX-04-hr-high-fidelity-mockups.svg`
- `design/sprint-3/S3-UIX-04-hr-developer-handoff-notes.md`
