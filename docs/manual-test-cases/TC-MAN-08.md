# TC-MAN-08

**Latest separately dated manual execution:** 2026-11-10 — **PASS (tester-recorded)** — [Screenshot](../manual-retest/evidence/TC-MAN-08_20261110.png); [full re-execution log](../manual-retest/execution-log.csv). Historical execution date appears below and remains unknown.

**Title:** Reject zero product quantity
**Type:** Negative / Regression
**Priority:** High

## Precondition
nopCommerce is running at http://localhost:8081/
Shopping cart is empty.

## Test Steps
1. Open Apple MacBook Pro product page.
2. Enter quantity 0.
3. Click Add to cart.
4. Observe the application's response.
5. Check the shopping cart quantity.

## Expected Result
The application rejects quantity 0.
A validation message is displayed.
The shopping cart remains empty (0).

**Actual Result:** The application rejected quantity 0, displayed a validation message, and the shopping cart remained empty (0).
**Status:** PASSED


**Execution Date:** Not recorded
**Bug ID:** N/A (no defect recorded)

## Step-level Expected Results

| Step | Expected observable result |
|---|---|
| 1 | MacBook page opens |
| 2 | Quantity field contains 0 |
| 3 | Add action is rejected |
| 4 | Validation appears |
| 5 | Cart count stays (0) |

Note: these expected outcomes are documented acceptance criteria, not newly claimed execution evidence. Existing execution dates remain unverified.

## Separate manual re-execution (2026-11-10)

This is a **new, separately recorded manual run**; the historical execution date above remains unknown. The status below is the tester's recorded observation, not an automated verification.

| Field | Recorded value |
|---|---|
| Run date | 2026-11-10 |
| Run time | 02:14:47 Central European Standard Time |
| Environment | Windows 11; Chrome 156; local nopCommerce 4.90.8 |
| Tester-recorded status | **PASS** |
| Actual observed behavior | Quantity 0 was rejected and the shopping cart remained empty (0). |
| Linked defect | N/A |
| Screenshot | [View evidence](../manual-retest/evidence/TC-MAN-08_20261110.png) |
| Full log | [Execution CSV](../manual-retest/execution-log.csv) |
