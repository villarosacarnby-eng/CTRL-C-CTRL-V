# S3-UIX-05 — HR Usability Review Report and Findings

## 1. Review details

- **Project:** Hope, Inc. ERP
- **Sprint:** 3
- **Role:** UI/UX Designer
- **Task ID:** S3-UIX-05
- **Review scope:** Employee list, Jobs list, Departments list, and Job History screens
- **Review basis:** Supplied website ZIP, including `hr.html`, `hr-jobs.html`, `hr-departments.html`, `job-history.html`, `pages.js`, `core.js`, and `style.css`
- **Review method:** Source-based UI and interaction review of the built screen structure and implemented client-side behavior

**Testing limitation:** This report is based on inspection of the supplied source code. The screens were not connected to a live Supabase project or tested with real user accounts, production data, or multiple device sizes in a running browser. Findings about usability are therefore design/code-review findings, not claims of completed live-user testing.

## 2. Screens reviewed

| Screen | Source file | Main functions reviewed |
|---|---|---|
| Employees | `hr.html` | Employee table, search, status filter, Add employee, Job history row action |
| Jobs | `hr-jobs.html` | Job table, search, status filter, Add job, Job history row action |
| Departments | `hr-departments.html` | Department table, search, status filter, Add department |
| Job History | `job-history.html` | Employee selector, current assignment summary, history table, Add job history |

## 3. Overall result

The HR screens use a consistent page structure and shared CRUD behavior. The employee, job, and department pages provide search, status filtering, table pagination, and add/edit actions through the shared CRUD component. Job History includes an employee selector, current assignment summary, and a history table.

The main usability opportunities are to make the wide employee table easier to scan, make search and empty states more informative, and improve the way chronological job changes are presented. The existing permission check for Job History is an important privacy control and should be preserved.

## 4. Findings and recommendations

### Finding 1 — Employee table has many columns
- **Screen:** Employees
- **Priority:** Medium
- **Evidence:** `pages.js` configures nine employee data columns, in addition to the Actions column. The shared table is placed inside a horizontally scrollable table wrapper.
- **Usability impact:** Users may need to scroll horizontally to compare employee details, especially on smaller screens. Important fields such as employee name, hire date, and status may not be visible together.
- **Recommendation:** Keep the current data but consider prioritizing employee number, employee name, hire date, and status. Keep less frequently used details accessible through the row action or employee detail view. Preserve horizontal scrolling as a fallback on narrow screens.

### Finding 2 — Search labels are generic
- **Screen:** Employees, Jobs, Departments
- **Priority:** Low
- **Evidence:** Each page uses a search input with a page-specific placeholder, but its accessible label is simply `Search`.
- **Usability impact:** Screen-reader users may hear the same generic label on different HR pages and may not know which record fields are searchable.
- **Recommendation:** Use specific accessible labels such as “Search employees by number or name,” “Search jobs by code or description,” and “Search departments by code or name.” Keep the existing helpful placeholders.

### Finding 3 — Job History is presented as a standard table rather than a visual timeline
- **Screen:** Job History
- **Priority:** Medium
- **Evidence:** `job-history.html` renders the history records in a standard table. `pages.js` orders the records by effective date descending and displays effective date, job, department, annual salary, status, and stamp.
- **Usability impact:** The records are available, but users may need more effort to understand the sequence of promotions or transfers over time.
- **Recommendation:** Consider a chronological timeline treatment or stronger date grouping while retaining the existing table data and newest-first order. Do not change the effective-date or salary logic.

### Finding 4 — Current assignment summary is a long text line
- **Screen:** Job History
- **Priority:** Low
- **Evidence:** The current assignment is written into the `jhCurrent` element as one text string containing job code, job description, department, annual salary, and effective date.
- **Usability impact:** Important details are available but can be difficult to scan quickly, especially when the text wraps on smaller screens.
- **Recommendation:** Present the current job, department, effective date, and annual salary as clearly separated labels or compact information groups. Preserve the existing source data and permission rules.

### Finding 5 — Empty and search-no-result states could be more specific
- **Screen:** Employees, Jobs, Departments, Job History
- **Priority:** Low
- **Evidence:** The shared CRUD component displays “No records yet. Records will appear after data is added.” when a query returns no rows. The same message can appear when a search has no matches.
- **Usability impact:** A user searching for a misspelled or unavailable record may think the table has never contained data, rather than understanding that the current search returned no matches.
- **Recommendation:** Show a search-specific message when a search term is active, such as “No matching records found. Try another keyword.” Keep a separate first-time empty state for a table with no records.

### Finding 6 — Job History access and salary information are permission-controlled
- **Screen:** Employees and Job History
- **Priority:** Positive observation
- **Evidence:** The employee row's Job history link is shown only when `can('jobhistory.view')` is true. The Job History page also checks the same right before loading the screen. Annual salary is displayed in the Job History table and current assignment summary after this check.
- **Usability impact:** Users without the required right are prevented from opening the page through the normal interface, and the page displays an access message with a return link.
- **Recommendation:** Preserve this access check and verify it with separate test accounts. Do not rely only on hiding the link; keep the page-level permission check.

### Finding 7 — Existing inactive-record guidance is useful
- **Screen:** Jobs and Departments
- **Priority:** Positive observation
- **Evidence:** The Jobs page explains that deleting a job makes it inactive while existing histories are retained. The Departments page explains that inactive departments remain linked to existing job histories but cannot be selected for new assignments.
- **Usability impact:** These notices help administrators understand the effect of deactivation and reduce the chance of assuming that historical records are removed.
- **Recommendation:** Keep these notices visible and retain their plain-language explanations.

## 5. Usability review checklist

| Review item | Result | Notes |
|---|---|---|
| Consistent HR page structure | Pass | Shared page heading, HR subtabs, toolbar, table and notice patterns |
| Employee search | Pass with improvement | Search is configured for employee number and name; accessible label can be more specific |
| Job search | Pass with improvement | Search is configured for job code and description; accessible label can be more specific |
| Department search | Pass with improvement | Search is configured for department code and name; accessible label can be more specific |
| Status filters | Pass | Active, Inactive and All controls are present for admin users |
| Pagination | Pass | Previous/Next controls and record count are implemented |
| Employee-to-job-history navigation | Pass | Job History row action is permission-gated |
| Current assignment information | Pass with improvement | Information exists but is presented as one text line |
| Chronological job history readability | Improvement recommended | Current implementation is a date-ordered table, not a visual timeline |
| Job History permission check | Pass in source review | Page checks `jobhistory.view`; requires runtime role testing to confirm end-to-end behavior |
| Salary visibility | Pass in source review | Salary is inside the permission-checked Job History page; requires runtime role testing |
| Empty search results | Improvement recommended | Generic empty message does not distinguish no data from no matches |

## 6. Recommended action list

1. Improve the employee table's information hierarchy for narrow screens.
2. Give each HR search input a more descriptive accessible label.
3. Differentiate empty-table messages from no-search-match messages.
4. Improve the visual hierarchy of the current assignment summary.
5. Consider a timeline presentation for Job History while retaining the existing table data and behavior.
6. Test Job History and salary visibility with accounts that have and do not have the `View Job History` right.

## 7. Scope and implementation notes

- This task is a usability review report. It does not implement the recommendations.
- No website HTML, CSS, JavaScript, database schema, or permission logic was modified.
- Findings are based only on the supplied source files. Live behavior, actual data quality, and real-user feedback were not available for verification.
- Existing CRUD behavior, status handling, pagination, employee/job/department data fields, and permission checks should be preserved during any later implementation.

## 8. Deliverable

- `design/sprint-3/S3-UIX-05-hr-usability-review-report.md`
