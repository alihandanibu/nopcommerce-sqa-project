# BH-08 - Login validation (exploratory test)

- SUT: nopCommerce 4.90.8 (http://localhost:8081/)
- Execution date: 2026-11-19 (time not recorded)
- Browser: Google Chrome (exact version not recorded)
- Tested account: Test Student (email and password intentionally omitted)
- Verdict: **PASS**, based on tester-reported execution and screenshots
- Confirmed defect: **None**

## Steps and results

1. Open the login page while logged out.
2. Submit the existing test account with an intentionally incorrect password.
   - Expected: login rejected; an error is shown.
   - Observed: the login page displayed an unsuccessful login / incorrect credentials message.
   - Evidence: [invalid login](evidence/BH-08-invalid-login_20261119.png).
3. Submit correct credentials.
   - Expected: authentication succeeds; account functions are available.
   - Observed: tester reported a successful login, and the Customer info page was accessible in the authenticated session.
   - Evidence: [authenticated Customer info](evidence/BH-08-valid-login_20261119.png).

## Evidence limitations

The screenshots confirm the error state and the authenticated account page, but do not independently capture every click and input. The invalid-login image includes a browser password-manager popover; retaking it with the popover dismissed would provide clearer evidence. No real password is stored in this report.
