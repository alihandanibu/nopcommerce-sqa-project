# TC-MAN-14

**Latest separately dated manual execution:** 2026-11-10 — **PASS (tester-recorded)** — [Screenshot](../manual-retest/evidence/TC-MAN-14_20261110.png); [full re-execution log](../manual-retest/execution-log.csv). Historical execution date appears below and remains unknown.

**Title:** Register a new customer account
**Type:** Positive / Regression
**Priority:** High

## Precondition
nopCommerce is running at http://localhost:8081/
User is not logged in.
A new email address is available for testing.

## Test Steps
1. Open the homepage.
2. Click Register.
3. Enter valid first and last name.
4. Enter a new email address.
5. Enter a valid password.
6. Confirm the password.
7. Click Register.
8. Verify the registration result.

## Expected Result
Registration is completed successfully.
A registration confirmation message is displayed.
No validation errors are displayed.

**Actual Result:**
A new customer account was successfully registered using valid test data.
Registration confirmation was displayed without validation errors.

**Status:** PASSED

**Execution Date:** Not recorded
**Bug ID:** N/A (no defect recorded)

## Step-level Expected Results

| Step | Expected observable result |
|---|---|
| 1 | Homepage opens |
| 2 | Registration form opens |
| 3 | Valid names are entered |
| 4 | Unique valid email is entered |
| 5 | Valid password is entered |
| 6 | Confirmation matches password |
| 7 | Form is submitted |
| 8 | Registration success is displayed without errors |

Note: these expected outcomes are documented acceptance criteria, not newly claimed execution evidence. Existing execution dates remain unverified.

## Separate manual re-execution (2026-11-10)

This is a **new, separately recorded manual run**; the historical execution date above remains unknown. The status below is the tester's recorded observation, not an automated verification.

| Field | Recorded value |
|---|---|
| Run date | 2026-11-10 |
| Run time | 02:41:48 Central European Standard Time |
| Environment | Windows 11; Chrome 156; local nopCommerce 4.90.8 |
| Tester-recorded status | **PASS** |
| Actual observed behavior | New user registration was completed successfully. The application displayed "Your registration completed". |
| Linked defect | N/A |
| Screenshot | [View evidence](../manual-retest/evidence/TC-MAN-14_20261110.png) |
| Full log | [Execution CSV](../manual-retest/execution-log.csv) |
