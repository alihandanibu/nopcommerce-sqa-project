# TC-MAN-05

**Latest separately dated manual execution:** 2026-11-10 — **PASS (tester-recorded)** — [Screenshot](../manual-retest/evidence/TC-MAN-05_20261110.png); [full re-execution log](../manual-retest/execution-log.csv). Historical execution date appears below and remains unknown.

**Title:** Reject product quantity below minimum
**Type:** Negative / Regression
**Priority:** High

## Precondition
nopCommerce is running at http://localhost:8081/
Shopping cart is empty.

## Test Steps
1. Open Apple MacBook Pro product page.
2. Enter quantity 1.
3. Click Add to cart.
4. Observe the validation message.
5. Check the shopping cart quantity.

## Expected Result
The application displays:
"The minimum quantity allowed for purchase is 2."
Product is not added to the cart.
Shopping cart remains empty (0).

**Actual Result:** The application displayed the minimum quantity validation message and rejected quantity 1. Shopping cart remained empty (0).
**Status:** PASSED


**Execution Date:** Not recorded
**Bug ID:** N/A (no defect recorded)

## Step-level Expected Results

| Step | Expected observable result |
|---|---|
| 1 | MacBook page opens |
| 2 | Quantity field contains 1 |
| 3 | Add is rejected |
| 4 | Minimum-quantity warning is shown |
| 5 | Cart count stays (0) |

Note: these expected outcomes are documented acceptance criteria, not newly claimed execution evidence. Existing execution dates remain unverified.

## Separate manual re-execution (2026-11-10)

This is a **new, separately recorded manual run**; the historical execution date above remains unknown. The status below is the tester's recorded observation, not an automated verification.

| Field | Recorded value |
|---|---|
| Run date | 2026-11-10 |
| Run time | 02:09:39 Central European Standard Time |
| Environment | Windows 11; Chrome 156; local nopCommerce 4.90.8 |
| Tester-recorded status | **PASS** |
| Actual observed behavior | Quantity 1 was rejected. The minimum quantity warning was displayed and the cart remained empty (0). |
| Linked defect | N/A |
| Screenshot | [View evidence](../manual-retest/evidence/TC-MAN-05_20261110.png) |
| Full log | [Execution CSV](../manual-retest/execution-log.csv) |
