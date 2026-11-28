# Understand and defend the IT 3006 project — learning notes

**What the lecturer can ask:** Show that the tests were designed to verify observable behavior, that your expected results have a reason, and that you can reproduce or investigate a failure yourself. Do not memorize only `PASS` counts.

## 1. Five parts and the reasoning behind them

**Strategy** answers *what, why and when*: we prioritize cart values, account access and input validation because these affect core customer flows. Risk = likelihood of failure × business impact; the exact score is a prioritization tool, not a factual defect count.

**Regression scope** chooses 15 repeatable scenarios, including four negative cases inside the 15. *Regression* means verifying existing behavior still works after a change; it does **not** mean every test must be automated.

**Manual testing** records concrete actions, expected result for each action, actual result, status and evidence. A screenshot normally shows one state, not the entire action sequence. The original undated manual narratives and the new 2026-11-10 recorded manual execution are **separate records**.

**Playwright E2E** performs browser actions and makes assertions. `@smoke` selects five quick foundational checks, `@regression` selects five checks mapped to the manual regression suite. Both run in Chromium and Firefox, so 10 scenarios × 2 browsers = 20 executions.

**API + unit** work at lower levels: GitHub API tests verify HTTP behavior and state mutation with a disposable private test repo; PHPUnit verifies business logic from your *previous web project*, not nopCommerce. The API test suite needs token access and the original unit tests are in a separately linked repository.

## 2. Read this Playwright test line by line

From `e2e/minimum-quantity.spec.ts`:

```ts
import { test, expect } from '@playwright/test';

test('@regression TC-AUTO-04: Reject quantity below minimum', async ({ page }) => {
  await page.goto('http://localhost:8081/apple-macbook-pro');
  await page.locator('input.qty-input').fill('1');
  await page.locator('#add-to-cart-button-4').click();

  await expect(page.locator('.bar-notification'))
    .toContainText('The minimum quantity allowed for purchase is 2.');
  await expect(page.locator('.cart-qty')).toContainText('(0)');
});
```

- `import` gives us Playwright's **test runner** and its **assertion** API.
- `test('...', async ({ page }) => {...})` declares a test. Playwright supplies a fresh browser `page` within its test context; `async` lets the code wait for browser operations.
- `@regression` is a **tag embedded in the test title**. The npm `--grep @regression` command selects it without changing the code.
- `await page.goto(url)` navigates to the test product page. `await` matters because the following action depends on navigation finishing.
- `page.locator('input.qty-input')` finds the quantity input using a CSS selector; `.fill('1')` types a value below the known minimum 2.
- `#add-to-cart-button-4` finds the product's button by its HTML ID; `.click()` submits the action.
- `expect(...).toContainText(...)` is the **oracle**: it checks the visible error message, not merely that the button clicked.
- The second assertion verifies the **side effect did not happen**: the cart remains `(0)`. Without it, a site could show an error but still add the invalid quantity.
- Playwright waits for eligible assertions; it does not mean any timeout is a confirmed product defect.

**How to improve maintainability:** centralize repeated product URLs and selectors in a helper or Page Object when the project grows. Stable `#id` and role-based locators are generally preferable to fragile visual positions. Our existing tests primarily use locators directly in small independent specs; there is no claim they already implement a full Page Object Model.

## 3. Why the exact-total assertion matters

In `e2e/update-quantity.spec.ts`, three MacBooks are added, then the quantity rises to four. Checking only that *the displayed total changed* is weak: the UI might change from `$5,400` to `$5,500`, which is still wrong. With the documented seeded **unit price $1,800**, the exact correct total for four identical products is **$7,200**. The improved test checks both the quantity and the exact monetary value. This relies on the price being stable; update fixtures if the catalog changes, not the expected value just to make a failing test green.

## 4. API CRUD and negative responses

- **Create:** `POST /repos/{owner}/{repo}/issues` should return `201` and a new issue number.
- **Read:** `GET .../issues/{number}` should return `200` and the expected issue data.
- **Update:** `PATCH .../issues/{number}` should return `200` and the changed title/body.
- **Delete:** the suite deletes a temporary **comment** and expects `204`, then verifies `404` when requesting it again. This is the real deletion example; closing an issue is *not* the same as deleting an issue.
- **Negative tests:** invalid authorization yields `401`, nonexistent resource `404`, invalid or missing required input usually `422` in this resource API.

**Why use a temporary repository?** CRUD mutates external state. Keep it in an authorized disposable repository with Issues enabled, isolate test data and clean up after each test. The token stays in `GITHUB_TOKEN` (an environment variable), never in source code or screenshots.

## 5. Unit tests, mocks, coverage

A **unit test** directly calls a small piece of business logic and asserts its result, ideally without a live DB or HTTP network. A **mock/fake** stands in for an external collaborator so the test can control inputs and behavior. A **boundary value** tests near a meaningful cut-off (for example age just below/at/above a minimum). An **error case** tests how invalid input is rejected.

Previously reported PHPUnit result for the *separate original web project*: **25 tests, 61 assertions, 82.28% line coverage**. Coverage is the proportion of executable lines visited while tests ran; it does **not** prove logical correctness, branch coverage or that every requirement is satisfied. In particular, 82.28% line coverage is not "82.28% of bugs caught." The separate copied `unit-tests/` directory in this SQA ZIP is not a substitute for the linked tests of the original project.

## 6. How you actually find and report bugs

- **Reproduce in a known state.** Empty cart? Logged out? Exactly which product and quantities? Browser version?
- **State an oracle.** Which rule says expected behavior should be X? Product minimum 2 and total = quantity × unit price are clear examples. Search whitespace or case normalization might need a requirement or usability analysis first.
- **Change one thing at a time.** Example: `MacBook` vs `macbook`, with identical browser/session and store state.
- **Repeat in a new session and a second browser** when practical. This separates deterministic product defects from flaky timing and stale state.
- **Capture evidence:** actual screen, relevant saved response/trace, reproduction time and links to test case. Use `BUG-TEMPLATE.md`, with severity, priority, steps, expected and actual, and reproduction count.

If a Playwright test fails once, classify it as a **candidate to investigate**, not automatically a bug. Earlier sorting automation failures were caused by synchronization; new checks with proper waiting passed. There are **0 confirmed reproducible nopCommerce product defects** in the existing record. Do not invent five for grading.

## 7. Oral-defense questions (brief answers to understand)

1. **What is SUT?** The System Under Test: locally running nopCommerce 4.90.8, seeded PostgreSQL database.
2. **Why 15 regression tests?** Risk-based selection; they cover essential browsing, cart, validation and account state.
3. **Which four negative cases are in the fifteen?** TC-MAN-05 (below minimum), 06 (nonexistent product), 07 (empty search), 08 (zero quantity).
4. **Why 20 Playwright results if there are 10 test cases?** Ten scenarios are run in two browsers; two executions per scenario.
5. **Why check the cart count *and* the error message?** The message alone doesn't prove an invalid product wasn't added; separate assertions verify both outcomes.
6. **Does 82.28% line coverage mean 82.28% code correctness?** No. It measures executed lines, not how many possible defects are caught.
7. **Why can API tests fail while nopCommerce works?** They target a *separate GitHub REST API*, requiring network, valid permissions and a disposable private repository.
8. **Why are zero bug reports acceptable?** Defects must be real and repeatable. The rubric permits fewer than five if exploration is well explained; fake defects violate scientific reporting.
9. **What did you learn from the sorting issue?** Wait for async UI state; differentiate an automation synchronization mistake from a product bug.
10. **What remains for reproducing from scratch?** A sanitized Compose/Dockerfile and seed/setup instructions are missing from the current test repo; this limits portability and should be fixed before submission.

## 8. Hands-on exercise to prepare for defense

Open the code for TC-AUTO-04, **predict** what will happen if you change `.fill('1')` to `.fill('2')` while keeping the same error assertion. Run the single test on your local SUT. It should fail *for the correct reason* (quantity 2 is valid; the below-minimum message should not appear). **Undo the temporary edit afterward.** This is how you prove you understand test oracles rather than simply showing a PASS screenshot.
