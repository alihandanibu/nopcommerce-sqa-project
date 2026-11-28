# IT 3006 — Software Quality Assurance Assignment

**Student:** Ali Handan
**University:** International Burch University
**SUT:** nopCommerce 4.90.8 (local Docker + PostgreSQL 16, seeded sample catalog)
**Local URL:** `http://localhost:8081/`
**Scope:** Functional testing only.

## What is tested

The project tests a nopCommerce storefront through 15 manual regression cases, 10 Playwright UI tests (5 smoke and 5 regression, each in Chromium and Firefox), exploratory testing, 10 GitHub REST API tests (assignment-permitted substitute for an unavailable SUT API), and PHP unit tests in a previous project.

| Assignment | Deliverable | Evidence/current status |
|---|---|---|
| Part 1 — strategy and regression | [Test strategy](docs/test-strategy.md), [15-case regression suite](docs/regression-suite.md) | All 15 cases individually justified |
| Part 2 — manual | [15 Markdown cases](docs/manual-test-cases/), [dated execution log](docs/manual-retest/execution-log.csv), [15 screenshots](docs/manual-retest/evidence/), [4 negative cases](docs/negative-test-cases/) | 15 tester-recorded PASS on 2026-11-10; see limitation below |
| Part 3 — browser automation | [`e2e/`](e2e/), [`playwright.config.ts`](playwright.config.ts) | 5 `@smoke` + 5 `@regression`; 20/20 PASS in the tester's 2026-11-28 local execution log |
| Part 4a — API | [`api/github.spec.ts`](api/github.spec.ts) | 10 Playwright API cases (10/10 PASS in the tester's 2026-11-28 execution log); negative tests and a CRUD comment flow |
| Part 4b — unit | [Original web-programming unit tests](https://github.com/alihandanibu/web-programming/tree/main/sqa-unit-tests) | 25 tests, 61 assertions; 82.28% line coverage previously recorded |
| Part 5 — defects/exploration | [Exploration summary](docs/defect-reports/defect-summary.md), [evidence](bugs/evidence/), [manual BH-06 to BH-10 log](bugs/targeted-exploration-log.csv) | 0 confirmed reproducible product defects; investigations documented instead of inventing reports |

**Latest tester-provided live results (28 November 2026):** 20/20 Playwright browser executions, 10/10 authenticated GitHub API tests, and 25/25 original-project PHPUnit tests passed; `git diff --check` later exited 0. These are confirmed by the tester's terminal output, **not re-executed in this ZIP review**. The PHPUnit coverage percentage below was measured earlier, not on this later run. See [validation provenance and remaining steps](docs/FINAL-SUBMISSION-REVIEW-2026-11-28.md). Passing assertions do not prove the SUT is defect-free.

## Prerequisites and SUT setup

Windows 11 / PowerShell, Docker Desktop/WSL2, Node.js/npm, Git and Playwright browsers were used for the original run. PHP/Composer/Xdebug are needed for the **separate** PHP unit suite; an authorized GitHub token and a private disposable GitHub test repository are needed for the API suite.

1. Deploy nopCommerce 4.90.8 with PostgreSQL 16 and sample products following [the SUT setup instructions](docs/sut-setup.md). This repository does **not** contain nopCommerce's original release source or the private local Dockerfile/Compose used during the original run; see the precise reproducibility limitation in that guide.
2. Confirm `http://localhost:8081/` loads. The tested sample product `/apple-macbook-pro` has product ID `4`, minimum quantity `2`, price `$1,800.00`; test assertions depend on this catalog state. A clean different seed/configuration can require documenting and adjusting those assumptions.
3. In the SQA repo root, install dependencies and browsers:

```powershell
npm ci
npx playwright install chromium firefox
```

## Part 3 — UI and evidence commands

```powershell
npm run test:ui           # all 10 scenarios × Chromium/Firefox
npm run test:smoke        # 5 smoke scenarios, both browsers
npm run test:regression   # 5 regression scenarios, both browsers
npx playwright show-report
npm run audit:strict      # historical evidence structure only
npm run audit:final       # manual case/image & test count verification only
npm run audit:submission  # additional evidence link and configuration checks
```

The UI suite runs serially to avoid contention seen in parallel runs. `playwright.config.ts` configures two browsers, HTML report, screenshots and traces on failure. Every Playwright test runs with an isolated browser context by default. [Regression-to-automation mapping](docs/regression-suite.md#3-automation-traceability).

The main UI suite validates the seeded nopCommerce catalog. It is not the same thing as a fresh, empty installation. **Offline audits do not run browser or PHP tests.**

## Part 4a — GitHub REST API

The nopCommerce instance used here does not expose a usable REST API for the required CRUD exercise. The assignment allows using GitHub REST instead. The `api/github.spec.ts` suite uses a **private, disposable repository with Issues enabled**. It includes GET 200/404, invalid authorization 401, missing title 422, create/read/update operations and **comment CRUD** including a real DELETE 204 and subsequent GET 404.

Set the environment variables in the current PowerShell process (do not commit tokens, passwords or a filled `.env`):

```powershell
$env:GITHUB_OWNER = 'YOUR_GITHUB_USERNAME'
$env:GITHUB_REPO  = 'YOUR_PRIVATE_DISPOSABLE_REPOSITORY'
$env:GITHUB_TOKEN = gh auth token   # requires an authenticated GitHub CLI with sufficient access
npm run test:api
Remove-Item Env:GITHUB_TOKEN, Env:GITHUB_OWNER, Env:GITHUB_REPO -ErrorAction SilentlyContinue
```

The default test target can be overridden via `GITHUB_OWNER` / `GITHUB_REPO`. The token needs issue/comment permissions. Automated tests create and close GitHub issues in the test repository; they do not test nopCommerce's API. `.env.example` documents variable names but is not automatically loaded.

## Part 4b — PHP unit tests

The graded unit tests are in the **original previous project**:

- [Source project](https://github.com/alihandanibu/web-programming)
- [PHPUnit tests](https://github.com/alihandanibu/web-programming/blob/main/sqa-unit-tests/tests/UserServiceTest.php)
- [Measured coverage and limitations](https://github.com/alihandanibu/web-programming/blob/main/sqa-unit-tests/COVERAGE.md)

Historical result: **25 passed, 61 assertions, 82.28% line coverage (130/158) and 42.86% method coverage (3/7)** using PHPUnit 9.6.38 / PHP 8.0 / Xdebug. To rerun:

```powershell
git clone https://github.com/alihandanibu/web-programming.git
cd web-programming/sqa-unit-tests
composer install
php vendor/phpunit/phpunit/phpunit tests/UserServiceTest.php
```

Line coverage indicates executed lines, not that all behaviors, branches or requirements are correct. Keep production credentials out of tests.

## Part 2 and Part 5 — evidence / limits

- [Manual test cases](docs/manual-test-cases/TC-MAN-01.md) link their 2026-11-10 re-execution CSV records and PNGs. Historical earlier PASS claims are kept separate because their original dates were not recorded.
- **TC-MAN-07:** the original 2026-11-10 screenshot shows the alert with a Search page in the background. A separate [2026-11-28 manual follow-up](docs/manual-retest/TC-MAN-07-FOLLOW-UP-20261128.md) now includes screenshots of the alert over the homepage and of the homepage after dismissal. Original evidence was retained unchanged.
- [Explore phase 1](bugs/exploration-20261103-192630.md): 18 PASS + 2 OBSERVED (10 cases × 2 browsers). [Phase 2 final](bugs/exploration-phase2-20261105-162926.md): 18 PASS + 2 OBSERVED. The old sorting alerts were investigated and did not establish product bugs.
- [BH-06 through BH-10](bugs/targeted-exploration-log.csv): five manual PASS results from 2026-11-19 with linked PNGs. [BH plan](bugs/targeted-exploration-plan.md) includes additional **unexecuted** scenarios. [Defect summary](docs/defect-reports/defect-summary.md) explains why no confirmed BUG-XX files were fabricated.

## Contributing and verification

This is individual coursework. Changes should have a documented test rationale; keep test cases and expected outcomes in sync with implementation. Before submitting, run UI and API/unit tests in their respective environments, check evidence links, and review screenshot privacy. For a real failure, reproduce it, record expected versus actual results, severity/priority and evidence using [`bugs/BUG-TEMPLATE.md`](bugs/BUG-TEMPLATE.md). Do not classify flaky automation as a product defect without reproducing it.

[Submission checklist](docs/SUBMISSION-CHECKLIST.md) lists the final checks and remaining limitations. Submit the **GitHub repository link** via e-learning by **2027-01-12 23:59** and grant repository access to `asinanovic` and `samirazeba` when needed. A 10-minute oral defense may be requested; the assignment does not require a separate video.

## Docker installation and verification - 2026-11-28

- [Isolated Docker setup](deployment/README.md)
- [Installation and verification record](docs/DOCKER-REVIEW-2026-11-28.md)
- [Latest local audit](docs/LOCAL-AUDIT-2026-11-28.md)

## Submission verification

- [Grader evidence index](docs/GRADER-EVIDENCE-INDEX.md)
- [Latest local results, evidence limitations and outstanding checks](docs/FINAL-SUBMISSION-REVIEW-2026-11-28.md)
- [Screenshot redaction and privacy notes](docs/EVIDENCE-PRIVACY-2026-11-28.md)
- [Focused TC-MAN-07 recheck instructions](docs/TC-MAN-07-FOLLOW-UP.md)

## Final supplemental evidence — 2026-11-28

- [TC-MAN-07 two-screenshot manual follow-up](docs/manual-retest/TC-MAN-07-FOLLOW-UP-20261128.md)
- [Isolated PostgreSQL new-volume `citext` initialization verification](docs/POSTGRES-FRESH-INIT-VERIFICATION.md)

These are tester-supplied records. The database check validates the init SQL in isolation, **not** full nopCommerce app rebuild reproducibility; GitHub publication and e-learning submission must be confirmed separately.
