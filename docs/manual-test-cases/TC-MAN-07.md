# TC-MAN-07

**Latest separately dated manual execution:** 2026-11-10 — **PASS (tester-recorded)** — [Screenshot](../manual-retest/evidence/TC-MAN-07_20261110.png); [full re-execution log](../manual-retest/execution-log.csv). Historical execution date appears below and remains unknown.

**Title:** Search with empty input
**Type:** Negative / Regression
**Priority:** Medium

## Precondition
nopCommerce is running at http://localhost:8081/

## Test Steps
1. Open the homepage.
2. Leave the search field empty.
3. Click the Search button.
4. Observe the validation message.
5. Check whether the homepage remains open.

## Expected Result
The application displays a warning:
"Please enter some search keyword"
The search is not performed.
The user remains on the homepage.

**Actual Result:** The application displayed the expected warning for empty search input. After closing the warning, the user remained on the homepage.
**Status:** PASSED


**Execution Date:** Not recorded
**Bug ID:** N/A (no defect recorded)

## Step-level Expected Results

| Step | Expected observable result |
|---|---|
| 1 | Homepage opens |
| 2 | Search field remains empty |
| 3 | Validation is triggered |
| 4 | Warning dialog appears |
| 5 | Homepage remains open |

Note: these expected outcomes are documented acceptance criteria, not newly claimed execution evidence. Existing execution dates remain unverified.

## Separate manual re-execution (2026-11-10)

This is a **new, separately recorded manual run**; the historical execution date above remains unknown. The status below is the tester's recorded observation, not an automated verification.

| Field | Recorded value |
|---|---|
| Run date | 2026-11-10 |
| Run time | 02:12:51 Central European Standard Time |
| Environment | Windows 11; Chrome 156; local nopCommerce 4.90.8 |
| Tester-recorded status | **PASS** |
| Actual observed behavior | Empty search was rejected. The warning "Please enter some search keyword" appeared and the homepage remained open. |
| Linked defect | N/A |
| Screenshot | [View evidence](../manual-retest/evidence/TC-MAN-07_20261110.png) |
| Full log | [Execution CSV](../manual-retest/execution-log.csv) |

**Evidence scope note:** The screenshot shows the empty-search warning while the Search page is visible behind it. It proves the warning, but does not independently demonstrate the expected *homepage remains open* step. Recheck that step from the homepage before treating the full scenario as independently verified.

## Supplemental follow-up — 2026-11-28

The tester repeated the scenario starting from the homepage on the original 8081 storefront. The warning appeared over the homepage and the homepage remained visible after dismissal. **Supplemental PASS (tester-supplied screenshot evidence):** [dated follow-up report](../manual-retest/TC-MAN-07-FOLLOW-UP-20261128.md), [alert screenshot](../manual-retest/evidence/TC-MAN-07_20261128_alert_homepage.png), [after-dismissal screenshot](../manual-retest/evidence/TC-MAN-07_20261128_homepage_after_dismiss.png).

The 2026-11-10 execution CSV, historical screenshot and original unknown execution date above have not been overwritten; the old screenshot's Search-page background remains an evidence mismatch for that **older** run only.
