# Targeted functional bug hunt — nopCommerce 4.90.8

**Status:** Test plan, NOT a collection of confirmed bugs. **Environment:** `http://localhost:8081/`, seeded nopCommerce, Chrome/Firefox. **Scope:** functional testing only (no security/performance testing).

## The mechanism: hypothesis → experiment → proof

For each candidate: (1) establish a known starting state, (2) record *expected* behavior and why, (3) perform the action, (4) capture *actual* behavior, (5) repeat in a fresh browser context and ideally Firefox, (6) distinguish product behavior from incorrect selectors, test automation timing, stale sessions and test-data configuration. Only **reproducible mismatches with a grounded requirement** become bug reports.

A failed automation assertion is a **lead for investigation**, not a bug ID. Keep `OBSERVED` for behavior whose product requirement is unclear, `PASS` when the expectation is satisfied, and `CANDIDATE` when a reproducible mismatch needs review.

## Initial eight high-yield scenarios

| ID | Hypothesis / initial condition | Exact experiment | What should happen / what to check |
|---|---|---|---|
| BH-01 | Add-to-cart accumulates correctly; fresh empty guest cart | Open MacBook; add quantity 2, then revisit product and add 2 more; open cart | Quantity 4, total `$7,200.00`, no duplicate inconsistent row |
| BH-02 | Cart remains stable after a page refresh | Add MacBook quantity 2; navigate to `/cart`, refresh with Ctrl+R | Quantity still 2, total `$3,600.00`; inspect persistence in same guest session |
| BH-03 | Price calculations remain coherent when reducing quantity | With MacBook quantity 3 in cart, decrement to 2 | Quantity 2, total `$3,600.00`; header count also 2 |
| BH-04 | Search case handling is usable | Search `MacBook`, then `macbook` from two fresh starting pages | Record results, product counts and any mismatch; if case handling is not specified, classify as observation until verified |
| BH-05 | Search whitespace handling is usable | Search `MacBook`, then ` MacBook ` | Record whether leading/trailing whitespace is normalized. Do not label mismatch a bug without a requirement/usability justification |
| BH-06 | Low-to-high sorting stays correct after changing page size | Computers → Notebooks; select Price: Low to High; change page size; inspect all displayed prices | Prices should remain nondecreasing within each displayed page; a different order needs reproducibility check |
| BH-07 | Comparison/wishlist controls handle add/remove state consistently | From Notebooks, add a product to compare/wishlist, open the list, remove it | Add/remove state should agree across pages; record actual texts, login prerequisite, and check a fresh session |
| BH-08 | Invalid credentials never look like successful login | Log out; try deliberately wrong password for **your own test account**; then correct credentials | Wrong password should show validation; correct password should show My account / Log out. No personal secrets in evidence |

## How to execute (classic manual method)

1. Start the existing local Docker containers and ensure the application responds. Open a clean private/incognito browser context where the case requires an empty cart.
2. Perform **BH-01** first and take a screenshot of the final cart. Record exact quantity, unit price and total. Repeat once from a new guest context.
3. Record results in `bugs/targeted-exploration-log.csv` (a blank template is provided). Do not mark PASS or BUG in advance.
4. For an actual mismatch, use `bugs/BUG-TEMPLATE.md` and a new `bugs/BUG-XX.md` **only after** a manual reproduction. Link the original CSV row and PNG (and sanitized error log if useful).
5. Work through BH-02 to BH-08, changing only one factor at a time. Preserve any unexpected behavior and record SUT version and browser version.

## How to execute (modern automation-aided method)

`npm run test:bughunt` runs a few additional Playwright hypotheses in Chromium and Firefox and saves HTML/trace/screenshot on failure. A failed test is **not** automatically a bug and may reflect a changed product seed or selector. You must reproduce it manually. The underlying implementation is in `exploration/targeted-bughunt.spec.ts`.

## Example bug-report quality threshold

- Title: *Specific function + incorrect observation*, not "Application is broken".
- Environment: nopCommerce 4.90.8, PostgreSQL 16, Windows 11, Chrome/Firefox version, URL.
- Prerequisites: guest/account state, clean cart, product ID and quantities.
- Steps: repeatable, numbered, with exact values.
- Expected vs actual: independently measurable values; provide reliable product rule.
- Evidence: screenshots, timestamp, applicable JSON/trace, and link to manual/automated case.
- Impact: severity and priority separated; include reproduction count (for example 2/2) and status.

**Examples of NOT a product defect:** a test timed out before AJAX completed; price-seed changed from $1,800; login failed because the account was not actually created; a browser dialog stayed open and prevented Playwright from continuing; a sorting screenshot was captured before the new sort order loaded.

## Additional 2026-11-19 manual checks and proposed follow-up

BH-06 through BH-10 were executed on 2026-11-19 and recorded with real results and PNGs in [`targeted-exploration-log.csv`](targeted-exploration-log.csv). The five **automated** BH-01..BH-05 scenarios previously passed on both browsers; the manual rows for those IDs remain blank because no matching manual execution was documented. Do not confuse automated success with manual evidence.

| ID | Functional scenario | Result as of 2026-11-23 | What the evidence shows |
|---|---|---|---|
| BH-06 | Price sorting and page-size navigation | PASS (manual) | Ascending catalog prices; second page manually checked |
| BH-07 | Add/remove compare products | PASS (manual) | Remaining Asus Laptop after removal |
| BH-08 | Invalid then valid login | PASS (manual) | Error and authenticated account pages |
| BH-09 | Add/refresh/remove wishlist | PASS (manual) | Item in list and then empty list; refresh observed by tester |
| BH-10 | Virtual gift card rejects missing name/email and malformed email | PASS (manual) | Two validation messages and empty cart |
| BH-11 | Valid $25 virtual gift card accepted with properly formatted recipient and sender info | **NOT EXECUTED** | Expected: one valid $25 gift card in cart; no payment made; clean cart precondition |
| BH-12 | Product attribute filtering: Intel Core i5 vs i7 and clear filters | **NOT EXECUTED** | Expected: only matching products are shown, clearing resets list |
| BH-13 | Search with special characters and whitespace-only input | **NOT EXECUTED** | Record exact behavior/requirement; never assume a crash or empty result without observation |
| BH-14 | Empty coupon / invalid coupon code on cart (no order placed) | **NOT EXECUTED** | Expected: validation or appropriate feedback; cart total remains unchanged |
| BH-15 | Change shipping estimate country/state inputs on a clean cart | **NOT EXECUTED** | Expected: clear validation for missing required values, no inconsistent total |

For every new test, record actual date, exact browser version, starting state, expected and observed results, repetition count and screenshot path in a **new row** rather than overwriting older evidence. A failed assertion is only a candidate until the product requirement and reproduction are established.
