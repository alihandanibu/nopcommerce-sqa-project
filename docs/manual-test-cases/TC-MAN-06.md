# TC-MAN-06

**Latest separately dated manual execution:** 2026-11-10 — **PASS (tester-recorded)** — [Screenshot](../manual-retest/evidence/TC-MAN-06_20261110.png); [full re-execution log](../manual-retest/execution-log.csv). Historical execution date appears below and remains unknown.

**Title:** Search for nonexistent product
**Type:** Negative / Regression
**Priority:** Medium

## Precondition
nopCommerce is running at http://localhost:8081/

## Test Steps
1. Open the homepage.
2. Enter XYZNONEXISTENT98765 in the search field.
3. Click Search.
4. Observe the search results.

## Expected Result
The application displays:
"No products were found that matched your criteria."
No products are displayed in the search results.

**Actual Result:** The application displayed the expected no-products-found message. No matching products were shown.
**Status:** PASSED


**Execution Date:** Not recorded
**Bug ID:** N/A (no defect recorded)

## Step-level Expected Results

| Step | Expected observable result |
|---|---|
| 1 | Homepage opens |
| 2 | Search field contains unmatched string |
| 3 | Search is processed |
| 4 | No products found message appears |

Note: these expected outcomes are documented acceptance criteria, not newly claimed execution evidence. Existing execution dates remain unverified.

## Separate manual re-execution (2026-11-10)

This is a **new, separately recorded manual run**; the historical execution date above remains unknown. The status below is the tester's recorded observation, not an automated verification.

| Field | Recorded value |
|---|---|
| Run date | 2026-11-10 |
| Run time | 02:11:33 Central European Standard Time |
| Environment | Windows 11; Chrome 156; local nopCommerce 4.90.8 |
| Tester-recorded status | **PASS** |
| Actual observed behavior | Searching for XYZNONEXISTENT98765 displayed the message No products were found that matched your criteria. |
| Linked defect | N/A |
| Screenshot | [View evidence](../manual-retest/evidence/TC-MAN-06_20261110.png) |
| Full log | [Execution CSV](../manual-retest/execution-log.csv) |
