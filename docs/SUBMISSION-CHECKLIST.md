# IT 3006 submission checklist — review as of 2026-11-23

The deadline in the supplied assignment is **2027-01-12 23:59**. Submit the **GitHub repository URL** in Moodle/e-learning. Do **not** describe this document as an execution log.

## Completed in the supplied ZIP

- [x] `docs/test-strategy.md` with functional scope, risks, tools, data, entry/exit criteria.
- [x] `docs/regression-suite.md` with 15 prioritized scenarios and a reason for each.
- [x] 15 manual `.md` test cases with actions and expected results; four are negative (TC-MAN-05/06/07/08).
- [x] New 2026-11-10 execution log: 15 tester-recorded PASS values and 15 PNG screenshots.
- [x] 10 E2E files with five `@smoke` and five `@regression`, Chromium and Firefox, HTML reporter, trace/screenshots on failure.
- [x] 10 Playwright GitHub REST API test declarations; negative cases, status/body checks and full comment CRUD.
- [x] Separate [previous web project's PHPUnit tests](https://github.com/alihandanibu/web-programming/tree/main/sqa-unit-tests) and coverage commentary.
- [x] Detailed exploratory investigation, 0 confirmed product bugs, and reasons why observations were not filed as defects.
- [x] BH-06..BH-10 reported with dated observations and linked screenshots.
- [x] `.env.example` added to the review copy with **variable names only**, no credential.

## Still to verify on your actual computer before submission

- [ ] Run `npm ci` and `npx playwright install chromium firefox` from a clean clone.
- [ ] Run `npm run audit:strict`, `npm run audit:final`, `npm run audit:submission` and `npx tsc --noEmit` and retain terminal outputs.
- [ ] Run `npm run test:ui`, `npm run test:smoke` and `npm run test:regression` against running nopCommerce and save the HTML report.
- [ ] Run GitHub API tests with an **authorized private disposable repository**; confirm `10/10` and do not expose/commit token.
- [ ] Independently rerun original PHP PHPUnit suite and, if measuring coverage, check Xdebug is enabled; preserve summary.
- [x] Rechecked **TC-MAN-07** homepage-state with two tester-supplied screenshots on 2026-11-28; see [separate follow-up](manual-retest/TC-MAN-07-FOLLOW-UP-20261128.md). Original 2026-11-10 CSV and screenshot unchanged.
- [ ] Obtain and independently test a **sanitized Docker Compose/Dockerfile or equivalent fresh-install recipe**. Original source/config not bundled; this is the biggest reproducibility gap.
- [ ] Review every public evidence screenshot/log for private addresses, account details, browser password popups, tokens and secrets; redact/crop only where needed and note redactions. Keep originals locally.
- [ ] Verify all Markdown evidence links and run `git diff --check` / `git status`.
- [ ] Commit and push reviewed changes to your existing GitHub repository; inspect the final GitHub page and links.
- [ ] Make sure lecturer `asinanovic` and lab assistant `samirazeba` have access (if repo is private, invite them; for public repo verify they can view it).
- [ ] Submit the exact repository URL through e-learning before the deadline and retain a confirmation screenshot.
- [ ] Practice a 10-minute demo explaining negative cases, Playwright `test`/`page`/`expect`, isolation, API create→read→update→delete, unit coverage and why there are no invented BUG reports.

**No score guarantee.** In particular, Part 5 may receive fewer points if the lecturer expects more discovered reproducible defects, and unverified SUT portability can affect grading of tests. The checklist makes these limitations explicit rather than silently asserting completion.
