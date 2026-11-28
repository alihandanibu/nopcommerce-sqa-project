# Defect reports and exploratory testing summary

**SUT:** nopCommerce 4.90.8 · Windows / Chrome and Playwright Chromium/Firefox · Functional scope only
**Period covered:** 2026-11-03 to 2026-11-19
**Confirmed reproducible nopCommerce defects:** **0**.

The assignment asks for approximately five well-described defect reports, **or an explanation when fewer are discovered**. No `BUG-01` through `BUG-05` reports are created because the recorded evidence does not support five reproducible product faults. A passing test does not prove absence of defects, and an automation timeout is not itself a product defect.

## Search performed and recorded outcomes

| Evidence | Method | Recorded outcome |
|---|---|---|
| [Exploratory phase 1](../../bugs/exploration-20261103-192630.md) | 10 scenarios in Chromium + Firefox | 18 PASS, 2 OBSERVED |
| [Exploratory phase 2 final](../../bugs/exploration-phase2-20261105-162926.md) | 10 scenarios in Chromium + Firefox | 18 PASS, 2 OBSERVED |
| [Sorting diagnostics](../../bugs/diagnostics/2026-11-05T15-07-37-514Z/summary.json) | Independent ascending/descending checks in two browsers | Four correct ordering results; earlier automation timing issue did not reproduce as SUT bug |
| [Targeted Playwright bug hunt](../../exploration/targeted-bughunt.spec.ts) | Five additional scenarios × two browsers | 10/10 previously passed on tester's Windows machine; no manual BH-01..05 entries claimed in the CSV |
| [Targeted manual record](../../bugs/targeted-exploration-log.csv) | BH-06 to BH-10, 2026-11-19 | Five tester-recorded PASS outcomes; screenshots linked |
| [15 manual cases](../manual-retest/README.md) | Regression + four negative cases inside 15 | 15/15 PASS recorded 2026-11-10, with screenshot files |

### Targeted manual observations, November 19

| ID | Area | Actual observation and evidence | Verdict |
|---|---|---|---|
| BH-06 | Sorting + pagination | Low-to-high ordering remained correct with 9 and 3 items per page and navigating to page 2. [Evidence](../../bugs/evidence/BH-06_display3_20261119.png) | PASS |
| BH-07 | Compare list | Add/remove behavior reported successful; [screenshot](../../bugs/evidence/BH-07_compare_after_remove_20261119.png) shows one remaining product. Earlier state not independently captured. | PASS |
| BH-08 | Login validation | Incorrect password rejected; correct login displayed authenticated account page. [Error](../../bugs/evidence/BH-08-invalid-login_20261119.png) and [account](../../bugs/evidence/BH-08-valid-login_20261119.png). | PASS |
| BH-09 | Wishlist persistence | After refresh item stayed (tester observation); removing item produced empty wishlist. [Before](../../bugs/evidence/BH-09-wishlist-added_20261119.png) / [after](../../bugs/evidence/BH-09-wishlist-removed_20261119.png). | PASS |
| BH-10 | Virtual gift card | Empty recipient data and invalid email were rejected; cart verified empty afterward. [Validation 1](../../bugs/evidence/BH-10-required-fields_20261119.png), [validation 2](../../bugs/evidence/BH-10-invalid-email_20261119.png), [empty cart](../../bugs/evidence/BH-10-cart-check_20261119.png). | PASS |

## Why some observations were not reported as bugs

1. Whitespace-only or unusual-character search behaviors were observations; their exact expected behavior was not independently established as a defect.
2. Early sorting failures were related to synchronization/timing and were investigated using four repeat diagnostics; the storefront sorted correctly after appropriate waits.
3. Selecting `Display 9` in a category with six products is not a defect: that control determines the **maximum** displayed per page.
4. Negative login and gift-card validations rejected invalid input as expected.

## Remaining coverage limits and next investigations

This was a local seeded demo, not a complete production shop; payment, external shipping systems, security and performance testing are out of scope. Additional **not yet executed** functional tests (valid gift-card flow, cart/wishlist transitions, filtering, search and coupon scenarios) are listed in [the targeted plan](../../bugs/targeted-exploration-plan.md). If a genuine mismatch appears, reproduce at least twice, save actual evidence and prepare a report from [`bugs/BUG-TEMPLATE.md`](../../bugs/BUG-TEMPLATE.md), with severity, priority, OS/browser versions and a linked test. Never fabricate a defect just to meet a count.

**Evidence limits:** Screenshots substantiate displayed states, not all preceding actions. TC-MAN-07 shows an alert but does not prove the required homepage-state step; it remains a documented follow-up. All recorded results come from tester observations, not a new run conducted during this source review.
