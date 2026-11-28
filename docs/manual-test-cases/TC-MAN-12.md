# TC-MAN-12

**Latest separately dated manual execution:** 2026-11-10 — **PASS (tester-recorded)** — [Screenshot](../manual-retest/evidence/TC-MAN-12_20261110.png); [full re-execution log](../manual-retest/execution-log.csv). Historical execution date appears below and remains unknown.

**Title:** Verify product category navigation
**Type:** Positive / Regression
**Priority:** Medium

## Precondition
nopCommerce is running at http://localhost:8081/

## Test Steps
1. Open the homepage.
2. Click Computers in the navigation menu.
3. Verify that the Computers category page opens.
4. Click Notebooks.
5. Verify that the Notebooks category page opens.
6. Verify that products are displayed.

## Expected Result
Computers category opens successfully.
Notebooks subcategory opens successfully.
Products are displayed without errors.

**Actual Result:** Computers and Notebooks categories opened successfully. Products were displayed correctly without errors.
**Status:** PASSED


**Execution Date:** Not recorded
**Bug ID:** N/A (no defect recorded)

## Step-level Expected Results

| Step | Expected observable result |
|---|---|
| 1 | Homepage opens |
| 2 | Computers category is selected |
| 3 | Computers page is visible |
| 4 | Notebooks category is selected |
| 5 | Notebooks page is visible |
| 6 | Catalog items are present |

Note: these expected outcomes are documented acceptance criteria, not newly claimed execution evidence. Existing execution dates remain unverified.

## Separate manual re-execution (2026-11-10)

This is a **new, separately recorded manual run**; the historical execution date above remains unknown. The status below is the tester's recorded observation, not an automated verification.

| Field | Recorded value |
|---|---|
| Run date | 2026-11-10 |
| Run time | 02:37:22 Central European Standard Time |
| Environment | Windows 11; Chrome 156; local nopCommerce 4.90.8 |
| Tester-recorded status | **PASS** |
| Actual observed behavior | Navigated from the homepage to Computers and then Notebooks. The Notebooks category opened and displayed product listings. |
| Linked defect | N/A |
| Screenshot | [View evidence](../manual-retest/evidence/TC-MAN-12_20261110.png) |
| Full log | [Execution CSV](../manual-retest/execution-log.csv) |
