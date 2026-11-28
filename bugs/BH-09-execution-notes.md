# BH-09 - Wishlist add, refresh and remove

- **SUT:** nopCommerce 4.90.8, local http://localhost:8081/
- **Execution date:** 2026-11-19 (time not recorded)
- **Environment:** Google Chrome on Windows (exact versions not recorded)
- **Type:** Exploratory functional test; state transition and persistence
- **Verdict:** **PASS**, from tester-reported execution and saved screenshots
- **Confirmed defect:** None

## Actions, expected and observed results

1. While authenticated as Test Student, add Apple MacBook Pro to the Wishlist.
   - Expected: the product appears in the Wishlist.
   - Observed: the saved screenshot shows one Apple MacBook Pro row with quantity **2** and line total **$3,600.00**. The `Wishlist (2)` badge represents quantity, not necessarily two distinct products.
   - Evidence: [wishlist with product](evidence/BH-09-wishlist-added_20261119.png).
2. Refresh the Wishlist page using `Ctrl + R`.
   - Expected: the product persists after reload.
   - Observed: the tester reports that the product remained visible; no separate before/after refresh pair is available.
3. Remove the product from the Wishlist.
   - Expected: product removed; Wishlist is empty.
   - Observed: the saved screenshot shows `Wishlist (0)` and the message *The wishlist is empty!*
   - Evidence: [empty wishlist](evidence/BH-09-wishlist-removed_20261119.png).

## Interpretation and limits

This is a positive exploratory test outcome, **not a nopCommerce defect report**. The screenshots independently show the product-present and empty states. The refresh step is a tester-reported observation and is not independently proven by the two static screenshots. No login credentials or passwords are stored here.
