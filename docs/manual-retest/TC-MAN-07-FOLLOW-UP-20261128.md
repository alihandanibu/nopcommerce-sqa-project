# TC-MAN-07 — supplemental manual verification on 2026-11-28

**Test:** Empty search validation on the nopCommerce homepage (original SUT on port 8081).

**Source:** Two screenshots supplied by the tester on 2026-11-28 after reproducing the scenario in a desktop browser. The exact browser version and clock time were not captured. This is a separate run from the original 2026-11-10 manual CSV; that older CSV and its screenshot remain unaltered.

| Step | Observation | Evidence |
|---|---|---|
| Homepage open; leave search input blank; click Search | Browser warning `Please enter some search keyword` appears with the homepage/banner visible behind the dialog | [Warning with homepage](evidence/TC-MAN-07_20261128_alert_homepage.png) |
| Dismiss alert | Homepage/header, search and promotional banner remain visible; no search-results page is displayed | [Homepage after dismissal](evidence/TC-MAN-07_20261128_homepage_after_dismiss.png) |

**Supplemental verdict: PASS — on the behavior visible in these two tester-supplied screenshots.** No product defect observed. The browser address bar is partly cropped in the supplied captures, so the screenshots independently establish the homepage layout and behavior but do not display a fully legible URL path. The local tester indicates that these were captured at `localhost:8081`.

**Corroborating automation:** [`e2e/empty-search.spec.ts`](../../e2e/empty-search.spec.ts) asserts the warning and final URL; its separately dated UI run is not counted as another manual execution.

**Original record:** [Manual case](../manual-test-cases/TC-MAN-07.md) and [2026-11-10 screenshot](evidence/TC-MAN-07_20261110.png) are kept unchanged. The original screenshot's Search-page background remains an accurately reported historical evidence limitation.
