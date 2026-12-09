# Sprint 4 Tester QA Pack — Hope, Inc. ERP

## Included Sprint 4 Tester tasks (from the Sprint 4 worksheet)
- **S4-TST-01:** Test cases: sales transaction and price-as-of-date
- **S4-TST-02:** Payment and balance tests
- **S4-TST-03:** Report tests: all seven reports (date range, Top N, per-report rights, Print / Save as PDF)
- **S4-TST-04:** End-to-end test: register, approve, assign rights, login, sell, pay, run reports
- **S4-TST-05:** Full regression across all modules
- **S4-TST-06:** Final test sign-off report

## Main workbook
`S4-Tester-Test-Suites-and-Signoff-Tracker.xlsx`

Contains:
- Summary
- Separate test-case worksheets for S4-TST-01 through S4-TST-05
- Defect Log
- Final Sign-off template

Total prepared test cases: **112**.

## Source basis and limitations
The exact task titles were read from the Sprint 4 worksheet in `HOPE_ERP_Sprint_2_to_4_PR_File_Mapping.xlsx`.
The application baseline was inspected from the supplied `INFOMAN FINAL(3).zip`, including `README.md`, `register.html`, `auth.js`, `users.html`, `sales.html`, `sale-form.html`, `sale-details.html`, `reports.html`, `pages.js`, `core.js`, and `supabase-schema.sql`.

Important baseline observations:
- Sales list, sale form, sale details, generated transaction numbers, product price lookup as of sales date, line totals and sale totals are present.
- The supplied baseline has no payment ledger/table, payment entry flow or customer/transaction balance view.
- The supplied baseline report page implements Top Sales and Top Customers. The other five report types in the Sprint 4 task are not present in this baseline.
- The report page checks `reports.view`; dedicated per-report rights appear in the rights data model/UI, but the inspected report execution path does not visibly enforce each report-specific right. Verify this against the actual Sprint 4 target build.
- New registration creates a profile with default role User. A distinct approval/pending registration workflow is not apparent in the supplied baseline.
- The audit viewer is not present in the supplied baseline.

These observations refer only to the supplied baseline ZIP. If the Sprint 4 implementation has since changed, retest against the current target branch/build and update the readiness notes.

## Execution integrity
All functional cases are initially `Not Run` or explicitly `Blocked - absent in supplied baseline`. No pass/fail execution is claimed because a running target environment, test accounts and current Supabase access were not supplied. Do not mark a case Pass without execution and evidence.

Use synthetic test accounts and records. Never attach passwords, Supabase service-role keys, or real employee/customer confidential information.

## Recommended Git paths
- `docs/qa/sprint-4/S4-Tester-Test-Suites-and-Signoff-Tracker.xlsx`
- `docs/qa/sprint-4/README.md`
- `docs/qa/sprint-4/S4-TST-06-Final-Test-Signoff-Report.md`

## Combined PR
**Title:** `[S4-TST] Complete Sprint 4 QA test suites, regression and sign-off documentation`

### PR description
```markdown
## Summary
Adds the consolidated Sprint 4 Tester QA artifacts for Hope, Inc. ERP.

## Included tasks
- [x] S4-TST-01 — Sales transaction and price-as-of-date test cases
- [x] S4-TST-02 — Payment and balance test cases
- [x] S4-TST-03 — Seven reports test cases (date range, Top N, per-report rights, Print / Save as PDF)
- [x] S4-TST-04 — End-to-end registration, approval, rights assignment, login, sales, payment and reports test plan
- [x] S4-TST-05 — Full regression test suite across modules
- [x] S4-TST-06 — Final test sign-off report template

## Files added
- `docs/qa/sprint-4/S4-Tester-Test-Suites-and-Signoff-Tracker.xlsx`
- `docs/qa/sprint-4/README.md`
- `docs/qa/sprint-4/S4-TST-06-Final-Test-Signoff-Report.md`

## QA notes
- Test cases are based on the supplied Sprint 4 task guide and Hope ERP source ZIP.
- All test execution statuses remain Not Run or Blocked until verified against the current Sprint 4 build.
- The supplied baseline does not include payment/balance implementation and contains only two of the seven requested report types. Confirm these features in the target branch before execution.
- Candidate observations are not confirmed defects until reproduced.
- Use synthetic data and attach sanitized evidence only.

## Validation checklist
- [ ] Confirm target build and environment.
- [ ] Execute sales and price-as-of-date tests.
- [ ] Execute payment and balance tests after feature implementation.
- [ ] Execute all seven reports and per-report permission tests.
- [ ] Complete end-to-end workflow.
- [ ] Complete cross-module regression.
- [ ] Retest all fixes and attach evidence.
- [ ] Complete final sign-off decision.
```

## Recommended target environment
Use a dedicated staging Supabase project and test accounts for Superadmin, Admin, and User with controlled per-right variations. Avoid destructive tests on production.
