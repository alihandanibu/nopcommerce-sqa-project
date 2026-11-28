# TC-MAN-09

**Latest separately dated manual execution:** 2026-11-10 — **PASS (tester-recorded)** — [Screenshot](../manual-retest/evidence/TC-MAN-09_20261110.png); [full re-execution log](../manual-retest/execution-log.csv). Historical execution date appears below and remains unknown.

**Title:** Verify product details page
**Type:** Positive / Regression
**Priority:** High

## Precondition
nopCommerce is running at http://localhost:8081/

## Test Steps
1. Open the homepage.
2. Search for MacBook.
3. Click Apple MacBook Pro.
4. Verify the product name.
5. Verify the Add to cart button is visible.
6. Verify the quantity field is displayed.

## Expected Result
The product details page opens successfully.
Product name is Apple MacBook Pro.
Add to cart button and quantity field are visible.

**Actual Result:** Apple MacBook Pro details page opened successfully. Product name, Add to cart button, and quantity field were visible.
**Status:** PASSED


**Execution Date:** Not recorded
**Bug ID:** N/A (no defect recorded)

## Step-level Expected Results

| Step | Expected observable result |
|---|---|
| 1 | Homepage opens |
| 2 | MacBook search returns result |
| 3 | Details page opens |
| 4 | Product name equals Apple MacBook Pro |
| 5 | Add to cart is available |
| 6 | Quantity input is visible |

Note: these expected outcomes are documented acceptance criteria, not newly claimed execution evidence. Existing execution dates remain unverified.

## Separate manual re-execution (2026-11-10)

This is a **new, separately recorded manual run**; the historical execution date above remains unknown. The status below is the tester's recorded observation, not an automated verification.

| Field | Recorded value |
|---|---|
| Run date | 2026-11-10 |
| Run time | 02:32:31 Central European Standard Time |
| Environment | Windows 11; Chrome 156; local nopCommerce 4.90.8 |
| Tester-recorded status | **PASS** |
| Actual observed behavior | Apple MacBook Pro product page displayed the product name, price, quantity field and Add to cart button. |
| Linked defect | N/A |
| Screenshot | [View evidence](../manual-retest/evidence/TC-MAN-09_20261110.png) |
| Full log | [Execution CSV](../manual-retest/execution-log.csv) |
