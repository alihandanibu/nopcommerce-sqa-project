# TC-MAN-01

**Latest separately dated manual execution:** 2026-11-10 — **PASS (tester-recorded)** — [Screenshot](../manual-retest/evidence/TC-MAN-01_20261110.png); [full re-execution log](../manual-retest/execution-log.csv). Historical execution date appears below and remains unknown.

**Title:** Verify homepage loads successfully
**Type:** Positive / Smoke
**Priority:** High

## Precondition
nopCommerce application is running at http://localhost:8081/

## Test Steps
1. Open a web browser.
2. Navigate to http://localhost:8081/
3. Wait for the homepage to load.
4. Verify that the homepage content is displayed.

## Expected Result
Homepage loads successfully without errors.

**Actual Result:** Homepage loaded successfully; products, navigation menu and search field were visible without errors.
**Status:** PASSED


**Execution Date:** Not recorded
**Bug ID:** N/A (no defect recorded)

## Step-level Expected Results

| Step | Expected observable result |
|---|---|
| 1 | Browser starts |
| 2 | Application URL loads |
| 3 | Homepage finishes loading |
| 4 | Store elements are visible and no error is shown |

Note: these expected outcomes are documented acceptance criteria, not newly claimed execution evidence. Existing execution dates remain unverified.

## Separate manual re-execution (2026-11-10)

This is a **new, separately recorded manual run**; the historical execution date above remains unknown. The status below is the tester's recorded observation, not an automated verification.

| Field | Recorded value |
|---|---|
| Run date | 2026-11-10 |
| Run time | 01:55:51 Central European Standard Time |
| Environment | Windows 11; Chrome 156; local nopCommerce 4.90.8 |
| Tester-recorded status | **PASS** |
| Actual observed behavior | Homepage loaded successfully. Navigation, search and products were visible. |
| Linked defect | N/A |
| Screenshot | [View evidence](../manual-retest/evidence/TC-MAN-01_20261110.png) |
| Full log | [Execution CSV](../manual-retest/execution-log.csv) |
