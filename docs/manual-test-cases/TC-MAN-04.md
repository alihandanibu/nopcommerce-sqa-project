# TC-MAN-04

**Latest separately dated manual execution:** 2026-11-10 — **PASS (tester-recorded)** — [Screenshot](../manual-retest/evidence/TC-MAN-04_20261110.png); [full re-execution log](../manual-retest/execution-log.csv). Historical execution date appears below and remains unknown.

**Title:** Remove product from shopping cart
**Type:** Positive / Regression
**Priority:** High

## Precondition
nopCommerce is running at http://localhost:8081/
Shopping cart contains 2 Apple MacBook Pro items.

## Test Steps
1. Open the shopping cart.
2. Verify that Apple MacBook Pro is present.
3. Click the Remove button next to the product.
4. Check the shopping cart contents.

## Expected Result
Apple MacBook Pro is removed from the cart.
Message "Your Shopping Cart is empty!" is displayed.

**Actual Result:** Apple MacBook Pro was successfully removed from the shopping cart. The empty cart message was displayed.
**Status:** PASSED


**Execution Date:** Not recorded
**Bug ID:** N/A (no defect recorded)

## Step-level Expected Results

| Step | Expected observable result |
|---|---|
| 1 | Cart page opens |
| 2 | Apple MacBook Pro is listed |
| 3 | Item is removed |
| 4 | Empty-cart message is displayed |

Note: these expected outcomes are documented acceptance criteria, not newly claimed execution evidence. Existing execution dates remain unverified.

## Separate manual re-execution (2026-11-10)

This is a **new, separately recorded manual run**; the historical execution date above remains unknown. The status below is the tester's recorded observation, not an automated verification.

| Field | Recorded value |
|---|---|
| Run date | 2026-11-10 |
| Run time | 02:07:30 Central European Standard Time |
| Environment | Windows 11; Chrome 156; local nopCommerce 4.90.8 |
| Tester-recorded status | **PASS** |
| Actual observed behavior | Apple MacBook Pro was removed successfully. Shopping cart is empty. |
| Linked defect | N/A |
| Screenshot | [View evidence](../manual-retest/evidence/TC-MAN-04_20261110.png) |
| Full log | [Execution CSV](../manual-retest/execution-log.csv) |
