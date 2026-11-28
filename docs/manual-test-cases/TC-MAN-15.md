# TC-MAN-15

**Latest separately dated manual execution:** 2026-11-10 — **PASS (tester-recorded)** — [Screenshot](../manual-retest/evidence/TC-MAN-15_20261110.png); [full re-execution log](../manual-retest/execution-log.csv). Historical execution date appears below and remains unknown.

**Title:** Login with valid customer credentials
**Type:** Positive / Regression
**Priority:** High

## Precondition
nopCommerce is running at http://localhost:8081/
A registered customer account exists.
User is logged out.

## Test Steps
1. Open the homepage.
2. Click Log in.
3. Enter the registered customer email.
4. Enter the correct password.
5. Click Log in.
6. Verify that login is successful.
7. Verify that My account and Log out are visible.

## Expected Result
Customer logs in successfully.
My account and Log out links are displayed.
No authentication errors appear.

**Actual Result:** Customer successfully logged in using valid registered credentials. My account and Log out links were displayed without authentication errors.
**Status:** PASSED


**Execution Date:** Not recorded
**Bug ID:** N/A (no defect recorded)

## Step-level Expected Results

| Step | Expected observable result |
|---|---|
| 1 | Homepage opens |
| 2 | Login form opens |
| 3 | Registered email is entered |
| 4 | Correct password is entered |
| 5 | Login is submitted |
| 6 | User is authenticated |
| 7 | My account and Log out are visible |

Note: these expected outcomes are documented acceptance criteria, not newly claimed execution evidence. Existing execution dates remain unverified.

## Separate manual re-execution (2026-11-10)

This is a **new, separately recorded manual run**; the historical execution date above remains unknown. The status below is the tester's recorded observation, not an automated verification.

| Field | Recorded value |
|---|---|
| Run date | 2026-11-10 |
| Run time | 02:43:13 Central European Standard Time |
| Environment | Windows 11; Chrome 156; local nopCommerce 4.90.8 |
| Tester-recorded status | **PASS** |
| Actual observed behavior | The registered user logged out successfully and logged in again using valid credentials. My account and Log out links were displayed. |
| Linked defect | N/A |
| Screenshot | [View evidence](../manual-retest/evidence/TC-MAN-15_20261110.png) |
| Full log | [Execution CSV](../manual-retest/execution-log.csv) |
