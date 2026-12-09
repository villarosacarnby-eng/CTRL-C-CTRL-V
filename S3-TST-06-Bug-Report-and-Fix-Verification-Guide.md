# S3-TST-06 — Bug Reports and Fix Verification

## Bug report template
- **Bug ID:**
- **Title:**
- **Environment / build / commit:**
- **Role and rights:**
- **Preconditions / test data (synthetic only):**
- **Steps to reproduce:**
  1.
  2.
  3.
- **Expected result:**
- **Actual result:**
- **Severity / priority:**
- **Evidence:**
- **Status:** New / Open / Fixed / Retest Passed / Reopened / Closed
- **Developer fix / commit:**
- **Retest steps:**
- **Retest result:**
- **Retest evidence:**

## Candidate observations to verify
The following items were identified by static inspection of the supplied code/schema. They are **not confirmed bugs**. Reproduce them before opening a defect:
1. Verify that job history and annual salary cannot be read through direct Supabase requests when `jobhistory.view` is absent.
2. Verify that each HR Add/Edit/Delete right is independently enforced by both UI and RLS.
3. Confirm expected product rule for a Job History effective date earlier than an employee's hire date; the inspected schema enforces uniqueness and positive salary but does not show a hire-date comparison constraint.
4. Verify current assignment selection with multiple past/current/future history rows; source logic chooses the latest active row on or before today.
5. Verify employee separation-date boundaries (earlier than hire date, equal, later, NULL).
6. Verify soft-delete, linked history retention, and restore behavior for employees, jobs, and departments.

## Fix verification protocol
1. Reproduce the defect on a test environment and save sanitized evidence.
2. Record the exact expected and actual result.
3. After the developer fix, repeat the original steps on the same test data.
4. Run a focused regression around the affected module and permissions.
5. Mark Retest Passed only when the defect no longer reproduces and evidence is attached.
