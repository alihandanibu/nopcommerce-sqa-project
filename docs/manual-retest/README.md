# Manual verification — new independent execution log

**Status as of 2026-11-10: 15 of 15 manual test outcomes recorded as PASS.** New dated CSV and 15 PNGs exist. These are user-recorded outcomes; the screenshot audit cannot independently prove every action.

The 15 original case files already contain historical PASS narratives, but do not contain verifiable original execution dates. Do not overwrite those records or invent dates.

## How to complete on your Windows computer

1. Start Docker Desktop, wait for `nopcommerce490_db` to become healthy, start `nopcommerce490_web`, confirm `http://localhost:8081/` returns 200.
2. Open each `docs/manual-test-cases/TC-MAN-XX.md`. Follow every numbered step manually, one case at a time, in an isolated/clean session when its preconditions require it.
3. Record the **actual local execution date/time**, OS, browser and version, expected result, specific actual result, PASS/FAIL/BLOCKED, evidence screenshot filename and bug ID if genuinely confirmed.
4. Save screenshots under `docs/manual-retest/evidence/` using names `TC-MAN-01_YYYYMMDD_HHMMSS.png`, etc. Redact emails, passwords and tokens before commit.
5. For TC-MAN-14 use a new unique test email address. For TC-MAN-15 use a known valid test account; never include its password in documentation.
6. Enter results in `docs/manual-retest/execution-log.csv`; The CSV now contains the completed 2026-11-10 run; do not overwrite its rows when preparing a new run. If a case cannot run, record BLOCKED and why.
7. Ensure the recorded actual result is observable, not a copy of the expected result. Save after each test to avoid losing evidence.
8. Review screenshots for sensitive content, confirm TC-MAN-07 page-state limitation, rerun other checks when needed, and then commit reviewed evidence to GitHub.

## Source cases and intended observations

| ID | Case | Case description | Execution date | New result | Screenshot |
|---|---|---|---|---|---|
| TC-MAN-01 | [Instructions](../manual-test-cases/TC-MAN-01.md) | Verify homepage loads successfully | 2026-11-10 | PASS (recorded) | [Screenshot](evidence/TC-MAN-01_20261110.png) |
| TC-MAN-02 | [Instructions](../manual-test-cases/TC-MAN-02.md) | Search for an existing product | 2026-11-10 | PASS (recorded) | [Screenshot](evidence/TC-MAN-02_20261110.png) |
| TC-MAN-03 | [Instructions](../manual-test-cases/TC-MAN-03.md) | Add product to shopping cart | 2026-11-10 | PASS (recorded) | [Screenshot](evidence/TC-MAN-03_20261110.png) |
| TC-MAN-04 | [Instructions](../manual-test-cases/TC-MAN-04.md) | Remove product from shopping cart | 2026-11-10 | PASS (recorded) | [Screenshot](evidence/TC-MAN-04_20261110.png) |
| TC-MAN-05 | [Instructions](../manual-test-cases/TC-MAN-05.md) | Reject product quantity below minimum | 2026-11-10 | PASS (recorded) | [Screenshot](evidence/TC-MAN-05_20261110.png) |
| TC-MAN-06 | [Instructions](../manual-test-cases/TC-MAN-06.md) | Search for nonexistent product | 2026-11-10 | PASS (recorded) | [Screenshot](evidence/TC-MAN-06_20261110.png) |
| TC-MAN-07 | [Instructions](../manual-test-cases/TC-MAN-07.md) | Search with empty input | 2026-11-10 | PASS (recorded) | [Screenshot](evidence/TC-MAN-07_20261110.png) |
| TC-MAN-08 | [Instructions](../manual-test-cases/TC-MAN-08.md) | Reject zero product quantity | 2026-11-10 | PASS (recorded) | [Screenshot](evidence/TC-MAN-08_20261110.png) |
| TC-MAN-09 | [Instructions](../manual-test-cases/TC-MAN-09.md) | Verify product details page | 2026-11-10 | PASS (recorded) | [Screenshot](evidence/TC-MAN-09_20261110.png) |
| TC-MAN-10 | [Instructions](../manual-test-cases/TC-MAN-10.md) | Add product with quantity 3 | 2026-11-10 | PASS (recorded) | [Screenshot](evidence/TC-MAN-10_20261110.png) |
| TC-MAN-11 | [Instructions](../manual-test-cases/TC-MAN-11.md) | Update product quantity in shopping cart | 2026-11-10 | PASS (recorded) | [Screenshot](evidence/TC-MAN-11_20261110.png) |
| TC-MAN-12 | [Instructions](../manual-test-cases/TC-MAN-12.md) | Verify product category navigation | 2026-11-10 | PASS (recorded) | [Screenshot](evidence/TC-MAN-12_20261110.png) |
| TC-MAN-13 | [Instructions](../manual-test-cases/TC-MAN-13.md) | Sort products by price (low to high) | 2026-11-10 | PASS (recorded) | [Screenshot](evidence/TC-MAN-13_20261110.png) |
| TC-MAN-14 | [Instructions](../manual-test-cases/TC-MAN-14.md) | Register a new customer account | 2026-11-10 | PASS (recorded) | [Screenshot](evidence/TC-MAN-14_20261110.png) |
| TC-MAN-15 | [Instructions](../manual-test-cases/TC-MAN-15.md) | Login with valid customer credentials | 2026-11-10 | PASS (recorded) | [Screenshot](evidence/TC-MAN-15_20261110.png) |

**Note:** Results below are copied from the dated CSV, not inferred from ZIP timestamps. For historical manual runs, the original dates remain unknown.


**Follow-up:** The TC-MAN-07 screenshot captures the expected browser warning but has the Search page visible in the background. Independently reconfirm the homepage-state step; see the corresponding manual test case.

## Focused follow-up for TC-MAN-07 — 2026-11-28

After the 2026-11-10 screenshot was identified as insufficient to demonstrate the homepage-state step, the tester supplied two independent screenshots on 2026-11-28: [warning over homepage](evidence/TC-MAN-07_20261128_alert_homepage.png) and [homepage after dialog dismissal](evidence/TC-MAN-07_20261128_homepage_after_dismiss.png). See the [separate follow-up report](TC-MAN-07-FOLLOW-UP-20261128.md). The 15 original dated CSV entries were not changed.
