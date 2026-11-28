# Existing evidence crosswalk — IT 3006 manual cases

**Audit basis:** `SQA_DEFENSE_CODE.zip` (Git archive of the originally submitted project).

**Update — 2026-11-10:** This document originally mapped historical *automated* evidence; it is preserved for provenance. A separate **new manual re-execution** now exists: [15 dated CSV records](manual-retest/execution-log.csv), [15 screenshot links](manual-retest/README.md), and a new execution section appended to each [`TC-MAN-XX.md`](manual-test-cases/TC-MAN-01.md) file. Prior statements below about missing screenshots apply to the **earlier historical archive**, not the new 2026-11-10 manual run. TC-MAN-07 has a partial screenshot-evidence mismatch noted in its test file.


**Do not mislabel evidence:** 15 `docs/manual-test-cases/` files already record historical PASS results, but the original manual execution dates were not recorded. This crosswalk associates **separately dated, automated Playwright runs** with corresponding scenarios. The automatic run date is **not** the manual execution date, and the presence of an automated screenshot does not prove a human repeated the manual case that day.

## Verified dates and sources

- 2026-11-03: `bugs/exploration-20261103-192630.md`, paired PNG/JSON files in `bugs/evidence/20261103-192630/`.
- 2026-11-05: `bugs/exploration-phase2-20261105-162926.md`, paired PNG/JSON files in `bugs/evidence/20261105-162926/`.
- Original manual cases: PASS recorded, execution date **Not recorded**.
- Later UI suite 20/20 passed in Chromium and Firefox according to the user terminal output; the primary project archive contains the test code. This crosswalk is not a substitute for archiving the current HTML report.

## Mapping of all 15 manual cases

| Case | Scenario | Already saved supporting evidence | Coverage notes |
|---|---|---|---|
| [TC-MAN-01](manual-test-cases/TC-MAN-01.md) | Homepage loads | [UI test source](../e2e/homepage.spec.ts) (run result separately) | Only automated UI pass history is available; no dedicated stored homepage screenshot. |
| [TC-MAN-02](manual-test-cases/TC-MAN-02.md) | Search for existing MacBook | [EX-07 2026-11-03 JSON](../bugs/evidence/20261103-192630/EX-07-chromium.json) + [PNG](../bugs/evidence/20261103-192630/EX-07-chromium.png) (also [Firefox JSON](../bugs/evidence/20261103-192630/EX-07-firefox.json) / [PNG](../bugs/evidence/20261103-192630/EX-07-firefox.png))<br>[UI test source](../e2e/search.spec.ts) (run result separately) | Direct screenshot and JSON for search results. |
| [TC-MAN-03](manual-test-cases/TC-MAN-03.md) | Add product to cart (quantity 2) | [EX-04 2026-11-03 JSON](../bugs/evidence/20261103-192630/EX-04-chromium.json) + [PNG](../bugs/evidence/20261103-192630/EX-04-chromium.png) (also [Firefox JSON](../bugs/evidence/20261103-192630/EX-04-firefox.json) / [PNG](../bugs/evidence/20261103-192630/EX-04-firefox.png))<br>[UI test source](../e2e/cart.spec.ts) (run result separately) | Direct screenshot and JSON with successful notification and cart (2). |
| [TC-MAN-04](manual-test-cases/TC-MAN-04.md) | Remove product from cart | [UI test source](../e2e/remove-cart.spec.ts) (run result separately) | UI automation passed but no direct stored PNG of the removal outcome. |
| [TC-MAN-05](manual-test-cases/TC-MAN-05.md) | Reject quantity below minimum | [EX-03 2026-11-03 JSON](../bugs/evidence/20261103-192630/EX-03-chromium.json) + [PNG](../bugs/evidence/20261103-192630/EX-03-chromium.png) (also [Firefox JSON](../bugs/evidence/20261103-192630/EX-03-firefox.json) / [PNG](../bugs/evidence/20261103-192630/EX-03-firefox.png))<br>[UI test source](../e2e/minimum-quantity.spec.ts) (run result separately) | Direct screenshot and JSON for quantity 1 rejection. |
| [TC-MAN-06](manual-test-cases/TC-MAN-06.md) | Nonexistent-product search | [EX-08 2026-11-03 JSON](../bugs/evidence/20261103-192630/EX-08-chromium.json) + [PNG](../bugs/evidence/20261103-192630/EX-08-chromium.png) (also [Firefox JSON](../bugs/evidence/20261103-192630/EX-08-firefox.json) / [PNG](../bugs/evidence/20261103-192630/EX-08-firefox.png))<br>[UI test source](../e2e/search-negative.spec.ts) (run result separately) | Direct screenshot and JSON for no-results message. |
| [TC-MAN-07](manual-test-cases/TC-MAN-07.md) | Empty-search validation | [UI test source](../e2e/empty-search.spec.ts) (run result separately) | Not the same as EX-09: EX-09 tests spaces, not blank input. UI test is the appropriate corroboration. |
| [TC-MAN-08](manual-test-cases/TC-MAN-08.md) | Reject zero product quantity | [EX-02 2026-11-03 JSON](../bugs/evidence/20261103-192630/EX-02-chromium.json) + [PNG](../bugs/evidence/20261103-192630/EX-02-chromium.png) (also [Firefox JSON](../bugs/evidence/20261103-192630/EX-02-firefox.json) / [PNG](../bugs/evidence/20261103-192630/EX-02-firefox.png))<br>[UI test source](../e2e/minimum-quantity.spec.ts) (run result separately) | Direct screenshot and JSON for quantity 0 rejection; regression UI test covers quantity 1, not 0. |
| [TC-MAN-09](manual-test-cases/TC-MAN-09.md) | Product details page | [EX-03 2026-11-03 JSON](../bugs/evidence/20261103-192630/EX-03-chromium.json) + [PNG](../bugs/evidence/20261103-192630/EX-03-chromium.png) (also [Firefox JSON](../bugs/evidence/20261103-192630/EX-03-firefox.json) / [PNG](../bugs/evidence/20261103-192630/EX-03-firefox.png))<br>[UI test source](../e2e/product-details.spec.ts) (run result separately) | Product page visible in screenshot but screenshot is primarily evidence of quantity validation; use as partial support. |
| [TC-MAN-10](manual-test-cases/TC-MAN-10.md) | Add product with quantity 3 | [EX-19 2026-11-05 JSON](../bugs/evidence/20261105-162926/EX-19-chromium.json) + [PNG](../bugs/evidence/20261105-162926/EX-19-chromium.png) (also [Firefox JSON](../bugs/evidence/20261105-162926/EX-19-firefox.json) / [PNG](../bugs/evidence/20261105-162926/EX-19-firefox.png))<br>[UI test source](../e2e/update-quantity.spec.ts) (run result separately) | JSON shows add (3) during sequence, screenshot shows final cart (4); partial visual evidence for initial quantity 3. |
| [TC-MAN-11](manual-test-cases/TC-MAN-11.md) | Update cart quantity and total | [EX-19 2026-11-05 JSON](../bugs/evidence/20261105-162926/EX-19-chromium.json) + [PNG](../bugs/evidence/20261105-162926/EX-19-chromium.png) (also [Firefox JSON](../bugs/evidence/20261105-162926/EX-19-firefox.json) / [PNG](../bugs/evidence/20261105-162926/EX-19-firefox.png))<br>[UI test source](../e2e/update-quantity.spec.ts) (run result separately) | Direct JSON of 3 -> 4 and $5,400.00 -> $7,200.00 with final-cart screenshot. |
| [TC-MAN-12](manual-test-cases/TC-MAN-12.md) | Category navigation | [EX-16 2026-11-05 JSON](../bugs/evidence/20261105-162926/EX-16-chromium.json) + [PNG](../bugs/evidence/20261105-162926/EX-16-chromium.png) (also [Firefox JSON](../bugs/evidence/20261105-162926/EX-16-firefox.json) / [PNG](../bugs/evidence/20261105-162926/EX-16-firefox.png)) | Direct JSON and screenshot for Computers/Notebooks category. |
| [TC-MAN-13](manual-test-cases/TC-MAN-13.md) | Sort products low to high | [EX-17 2026-11-05 JSON](../bugs/evidence/20261105-162926/EX-17-chromium.json) + [PNG](../bugs/evidence/20261105-162926/EX-17-chromium.png) (also [Firefox JSON](../bugs/evidence/20261105-162926/EX-17-firefox.json) / [PNG](../bugs/evidence/20261105-162926/EX-17-firefox.png)) | Direct JSON and screenshot with ascending product prices. |
| [TC-MAN-14](manual-test-cases/TC-MAN-14.md) | Successful new-customer registration | No independently saved matching screenshot | No direct successful-registration screenshot/JSON in evidence archive. Negative registration cases do not establish positive success. |
| [TC-MAN-15](manual-test-cases/TC-MAN-15.md) | Successful login | No independently saved matching screenshot | No direct successful-login screenshot/JSON in evidence archive. Negative login cases do not establish positive success. |

## Additional existing evidence (separate scenarios)

- `EX-11`/`EX-12`/`EX-13` in the **2026-11-05** phase show invalid email, password mismatch and missing required registration fields; these corroborate **negative registration tests**, not TC-MAN-14 (successful registration).
- `EX-14`/`EX-15` show rejected/blank login; these corroborate **negative login behavior**, not TC-MAN-15 (successful login).
- `EX-18` documents descending price sorting; TC-MAN-13 concerns ascending sorting (`EX-17`).
- `EX-09` documents a spaces-only search (OBSERVED), **not** exactly the empty-input validation of TC-MAN-07.
- Additional sorting diagnostics live under `bugs/diagnostics/2026-11-05T15-07-37-514Z/`. These are separate from manual executions.

## Minimum additional work instead of repeating everything

1. **Keep the existing 15 manual test case records unchanged**; leave `Execution Date: Not recorded` for those historical results.
2. **Reuse saved evidence** with this crosswalk; do not copy all PNGs into each manual-case folder or alter timestamps.
3. If the assessment requires dated *manual* execution (rather than documented manual cases and supplementary automatic evidence), execute the needed manual cases now and add a **new dated run**. Do not overwrite historical dates.
4. **Highest-priority focused manual verification:** TC-MAN-14 successful registration and TC-MAN-15 successful login, because there is no direct positive automation evidence in the supplied archive. Create a new test account with nonpersonal test data. Do not include actual passwords in screenshots.
5. Second priority if individual screenshots are mandatory for manual runs: TC-MAN-01 homepage, TC-MAN-04 remove from cart, TC-MAN-07 empty search; these have passing UI test history but no dedicated stored screenshots in this archive.
6. Preserve Playwright HTML result and the new test run date if newly executing automated tests. Avoid assigning that date to historical manual tests.

## Provenance notes

- The PNG screenshots were created by Playwright exploratory runs and accompanied by JSON files with timestamps, inputs, expected behavior, observed behavior and verdict.
- Most PNGs were captured after the test action, so a screenshot may not show all preceding steps. JSON and code provide additional traceability.
- ZIP entry modification timestamps are not credible substitutes for manual execution timestamps (they reflect archiving/working-copy changes).
- PASS signifies the relevant assertions or recorded manual expected results passed; it does not prove that the whole application is bug-free.

## Extra negative manual tests

The separate `docs/negative-test-cases/TC-NEG-01.md` to `TC-NEG-04.md` have execution date **2026-11-03** recorded in the files, with narrative results; they explicitly say manual screenshots were not saved. The automated EX-11–15 results of 2026-11-05 are separate corroborating data, not retroactive manual screenshots.

## Additional dated manual follow-up (2026-11-28)

The 2026-11-10 manual screenshot for TC-MAN-07 has a page-state mismatch. On 2026-11-28, the tester separately supplied [two screenshots and a supplemental PASS description](manual-retest/TC-MAN-07-FOLLOW-UP-20261128.md) for the homepage-background warning and homepage after dismissal. This does not alter the historical CSV. Other 2026-11-10 screenshots and their scope remain unchanged.
