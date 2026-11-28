# TC-MAN-10

**Latest separately dated manual execution:** 2026-11-10 — **PASS (tester-recorded)** — [Screenshot](../manual-retest/evidence/TC-MAN-10_20261110.png); [full re-execution log](../manual-retest/execution-log.csv). Historical execution date appears below and remains unknown.

**Title:** Add product with quantity 3
**Type:** Positive / Regression
**Priority:** High

## Precondition
nopCommerce is running at http://localhost:8081/
Shopping cart is empty.

## Test Steps
1. Open Apple MacBook Pro product page.
2. Enter quantity 3.
3. Click Add to cart.
4. Check the shopping cart quantity.
5. Open the shopping cart.
6. Verify that Apple MacBook Pro has quantity 3.

## Expected Result
Product is successfully added to the shopping cart.
Shopping cart displays (3).
Apple MacBook Pro quantity is 3.

**Actual Result:** Apple MacBook Pro was successfully added with quantity 3. The cart displayed (3), and the product quantity in the shopping cart was 3.
**Status:** PASSED


**Execution Date:** Not recorded
**Bug ID:** N/A (no defect recorded)

## Step-level Expected Results

| Step | Expected observable result |
|---|---|
| 1 | MacBook page opens |
| 2 | Quantity field contains 3 |
| 3 | Add succeeds |
| 4 | Cart count shows (3) |
| 5 | Cart page opens |
| 6 | Product line quantity equals 3 |

Note: these expected outcomes are documented acceptance criteria, not newly claimed execution evidence. Existing execution dates remain unverified.

## Separate manual re-execution (2026-11-10)

This is a **new, separately recorded manual run**; the historical execution date above remains unknown. The status below is the tester's recorded observation, not an automated verification.

| Field | Recorded value |
|---|---|
| Run date | 2026-11-10 |
| Run time | 02:34:38 Central European Standard Time |
| Environment | Windows 11; Chrome 156; local nopCommerce 4.90.8 |
| Tester-recorded status | **PASS** |
| Actual observed behavior | Apple MacBook Pro was successfully added to the shopping cart with quantity 3. The cart displayed (3). |
| Linked defect | N/A |
| Screenshot | [View evidence](../manual-retest/evidence/TC-MAN-10_20261110.png) |
| Full log | [Execution CSV](../manual-retest/execution-log.csv) |
