# TC-MAN-03

**Latest separately dated manual execution:** 2026-11-10 — **PASS (tester-recorded)** — [Screenshot](../manual-retest/evidence/TC-MAN-03_20261110.png); [full re-execution log](../manual-retest/execution-log.csv). Historical execution date appears below and remains unknown.

**Title:** Add product to shopping cart
**Type:** Positive / Regression
**Priority:** High

## Precondition
nopCommerce is running at http://localhost:8081/
Shopping cart is empty.

## Test Steps
1. Open the homepage.
2. Search for MacBook.
3. Open Apple MacBook Pro.
4. Set quantity to 2.
5. Click Add to cart.
6. Check the shopping cart quantity.

## Expected Result
Product is added successfully.
Shopping cart displays (2).

**Actual Result:** Apple MacBook Pro was successfully added to the shopping cart with quantity 2. Cart displayed (2).
**Status:** PASSED


**Execution Date:** Not recorded
**Bug ID:** N/A (no defect recorded)

## Step-level Expected Results

| Step | Expected observable result |
|---|---|
| 1 | Homepage is shown |
| 2 | Search results contain MacBook |
| 3 | Apple MacBook Pro page opens |
| 4 | Quantity field contains 2 |
| 5 | Add to cart succeeds |
| 6 | Cart count becomes (2) |

Note: these expected outcomes are documented acceptance criteria, not newly claimed execution evidence. Existing execution dates remain unverified.

## Separate manual re-execution (2026-11-10)

This is a **new, separately recorded manual run**; the historical execution date above remains unknown. The status below is the tester's recorded observation, not an automated verification.

| Field | Recorded value |
|---|---|
| Run date | 2026-11-10 |
| Run time | 02:05:31 Central European Standard Time |
| Environment | Windows 11; Chrome 156; local nopCommerce 4.90.8 |
| Tester-recorded status | **PASS** |
| Actual observed behavior | Apple MacBook Pro was added to the shopping cart. Quantity was 2, unit price $1800, and total $3600. |
| Linked defect | N/A |
| Screenshot | [View evidence](../manual-retest/evidence/TC-MAN-03_20261110.png) |
| Full log | [Execution CSV](../manual-retest/execution-log.csv) |
