# Functional exploratory testing — BH-06 and BH-07

**SUT:** nopCommerce 4.90.8, local store at `http://localhost:8081/`
**Test date:** 2026-11-19 (exact times not independently recorded)
**Tester:** Ali Handan
**Browser:** Google Chrome (exact version not recorded)
**Status:** Two manual scenarios reported **PASS**; **no confirmed defects**.

These are **exploratory test execution records**, **not bug reports**. They do not replace the 15-case regression suite or historical test runs. The linked images are the screenshots supplied by the tester; the screenshots alone do not prove every action in the sequence.

## BH-06 — Sorting is preserved across page-size changes and pagination

**Starting state:** Computers → Notebooks; six products in the category.
**Test technique:** boundary/partition testing plus state-transition testing.

| Step | Action | Expected result | Observed / evidence |
|---|---|---|---|
| 1 | Select **Sort by → Price: Low to High** | Products ordered by ascending price | Sorted prices observed: $1,350, $1,360, $1,460, $1,500, $1,590, $1,800 |
| 2 | Set **Display → 9 per page** | All six products visible (maximum 9, not exactly 9) | Six products displayed; [screenshot](evidence/BH-06_display9_20261119.png) |
| 3 | Set **Display → 3 per page** | Three products on the first page | Three displayed at $1,350, $1,360, $1,460; [screenshot](evidence/BH-06_display3_20261119.png) |
| 4 | Navigate to **page 2** | Remaining products displayed in ascending order | Tester confirmed page 2 existed and remaining products were correctly sorted. This step does **not** have an independent page-2 screenshot. |

**Verdict: PASS** — the selected behavior was correct. Displaying fewer products than the selected maximum is not a defect.

## BH-07 — Compare products: add two, remove one

**Starting state:** Notebooks product listing; pre-existing comparison-list contents not independently documented.
**Test technique:** state-transition testing of the compare list.

| Step | Action | Expected result | Observed / evidence |
|---|---|---|---|
| 1 | Add two distinct notebook products to **Compare products** | Both products appear in the comparison list | Tester reported both appeared correctly; no intermediate screenshot supplied |
| 2 | Remove one compared product | Removed product disappears; other remains | Tester reported successful removal |
| 3 | Inspect the remaining product | Compare page still shows the product not removed | [Screenshot](evidence/BH-07_compare_after_remove_20261119.png) shows **Asus Laptop** remaining, with its price and attributes |

**Verdict: PASS**, based on tester-reported sequence and final-state screenshot. No bug identified. The screenshot proves the final remaining product, not the entire preceding click sequence.

## Evidence integrity / next steps

- The original screenshots are preserved unchanged in `bugs/evidence/`.
- The result rows in `bugs/targeted-exploration-log.csv` are updated by `scripts/record-bh06-bh07.ps1`, which preserves existing non-empty values and creates a backup of the CSV outside the Git project.
- An independent repeat in a fresh browser context would strengthen reproducibility but is not claimed here.
- For any **future suspected defect**, record initial state, expected/actual values, browser, exact steps, two reproductions, and screenshots **before** writing a `BUG-XX.md` report.
