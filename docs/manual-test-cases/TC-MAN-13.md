# TC-MAN-13

**Latest separately dated manual execution:** 2026-11-10 — **PASS (tester-recorded)** — [Screenshot](../manual-retest/evidence/TC-MAN-13_20261110.png); [full re-execution log](../manual-retest/execution-log.csv). Historical execution date appears below and remains unknown.

**Title:** Sort products by price (low to high)
**Type:** Positive / Regression
**Priority:** Medium

## Precondition
nopCommerce is running at http://localhost:8081/

## Test Steps
1. Open the homepage.
2. Navigate to Computers.
3. Open the Notebooks category.
4. Find the Sort by dropdown menu.
5. Select Price: Low to High.
6. Verify that products are sorted by ascending price.

## Expected Result
Products are displayed in ascending price order.
The cheapest product appears first.
No errors are displayed.

**Actual Result:** Products in the Notebooks category were successfully sorted by price from low to high. Products appeared in ascending price order without errors.
**Status:** PASSED


**Execution Date:** Not recorded
**Bug ID:** N/A (no defect recorded)

## Step-level Expected Results

| Step | Expected observable result |
|---|---|
| 1 | Homepage opens |
| 2 | Computers category opens |
| 3 | Notebooks category opens |
| 4 | Sort control is visible |
| 5 | Low-to-high sort is selected |
| 6 | Displayed prices are ascending |

Note: these expected outcomes are documented acceptance criteria, not newly claimed execution evidence. Existing execution dates remain unverified.

## Separate manual re-execution (2026-11-10)

This is a **new, separately recorded manual run**; the historical execution date above remains unknown. The status below is the tester's recorded observation, not an automated verification.

| Field | Recorded value |
|---|---|
| Run date | 2026-11-10 |
| Run time | 02:39:04 Central European Standard Time |
| Environment | Windows 11; Chrome 156; local nopCommerce 4.90.8 |
| Tester-recorded status | **PASS** |
| Actual observed behavior | Selected Price: Low to High in the Notebooks category. Products were displayed in ascending order of price. |
| Linked defect | N/A |
| Screenshot | [View evidence](../manual-retest/evidence/TC-MAN-13_20261110.png) |
| Full log | [Execution CSV](../manual-retest/execution-log.csv) |
