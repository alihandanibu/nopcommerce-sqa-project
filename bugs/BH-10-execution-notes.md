# BH-10 — Virtual Gift Card: required fields and invalid recipient email

- **System under test:** nopCommerce 4.90.8, local installation at `http://localhost:8081/`
- **Date:** 2026-11-19 (exact execution time not recorded)
- **Browser:** Google Chrome on Windows (exact version not recorded)
- **Feature:** `$25 Virtual Gift Card`
- **Technique:** Negative testing, equivalence partitioning, input validation
- **Current status:** **PASS** — completed 2026-11-19; no defect identified.

## Scenario A — Missing required recipient data

1. Open `/25-virtual-gift-card` and leave required recipient details empty.
2. Click `Add to cart`.
3. **Expected:** valid recipient name and e-mail are required, and the incomplete product is not added to the cart.
4. **Observed:** red validation messages **Enter valid recipient name** and **Enter valid recipient email**.
5. **Evidence:** [Screenshot A](evidence/BH-10-required-fields_20261119.png).

## Scenario B — Incorrect recipient email format

1. On the same product, set recipient name to `Test Recipient` and email to `invalid-email`.
2. Leave the other required sender details populated with valid test values.
3. Click `Add to cart`.
4. **Expected:** the invalid recipient email is rejected without adding the product to the cart.
5. **Observed:** red validation message **Enter valid recipient email**.
6. **Evidence:** [Screenshot B](evidence/BH-10-invalid-email_20261119.png).

## Final cart verification — 2026-11-19

After the two invalid-input attempts, the tester opened `/cart`.

- Expected: the invalid gift card must not be added.
- Actual: Shopping cart (0), with the message "Your Shopping Cart is empty!"
- Evidence: [Cart screenshot](evidence/BH-10-cart-check_20261119.png).
- Final result: PASS.
- Confirmed defect: None.

The two earlier screenshots prove the validation messages.
The final screenshot proves the observed cart state after both attempts.
