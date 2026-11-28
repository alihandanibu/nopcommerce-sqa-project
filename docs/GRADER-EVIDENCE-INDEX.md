# IT 3006 — Grader evidence index

**Application/SUT:** nopCommerce 4.90.8, PostgreSQL 16, original locally tested instance at `http://localhost:8081/`.

| Deliverable | Direct evidence | How to reproduce / interpret |
|---|---|---|
| Testing strategy | [`test-strategy.md`](test-strategy.md) | Risk-based scope, entry/exit, limitations |
| 15 regression cases | [`regression-suite.md`](regression-suite.md), [`manual-test-cases/`](manual-test-cases/) | Each case has preconditions, steps, expected outcomes, priority |
| Manual execution | [`manual-retest/execution-log.csv`](manual-retest/execution-log.csv), [`manual-retest/evidence/`](manual-retest/evidence/) | 15 tester-recorded PASS on 2026-11-10; a separate [2026-11-28 TC-MAN-07 follow-up](manual-retest/TC-MAN-07-FOLLOW-UP-20261128.md) provides the additional homepage-state evidence |
| Four negative examples | [`TC-MAN-05`](manual-test-cases/TC-MAN-05.md), [`06`](manual-test-cases/TC-MAN-06.md), [`07`](manual-test-cases/TC-MAN-07.md), [`08`](manual-test-cases/TC-MAN-08.md), plus [four additional tests](negative-test-cases/) | Distinguish expected validation failures from test failures |
| UI tests | [`../e2e/`](../e2e/), [`../playwright.config.ts`](../playwright.config.ts) | `npm ci`, `npx playwright install chromium firefox`, `npm run test:ui`; 20/20 passed in tester's 2026-11-28 local log |
| API tests | [`../api/github.spec.ts`](../api/github.spec.ts) | `npm run test:api` with authorized `GITHUB_OWNER`, `GITHUB_REPO`, `GITHUB_TOKEN`; 10/10 passed in tester's 2026-11-28 local log |
| Original previous-project PHP unit tests | [web-programming/sqa-unit-tests](https://github.com/alihandanibu/web-programming/tree/main/sqa-unit-tests), [coverage record](https://github.com/alihandanibu/web-programming/blob/main/sqa-unit-tests/COVERAGE.md) | 25 tests passed in 2026-11-28 tester log; 82.28% line coverage in earlier Xdebug measurement, not a new measurement |
| Exploratory testing and defects | [`defect-reports/defect-summary.md`](defect-reports/defect-summary.md), [`../bugs/evidence-index.md`](../bugs/evidence-index.md) | 0 verified product defects; unsuccessful exploratory hypotheses are documented, not misreported as BUGs |
| SUT setup | [`sut-setup.md`](sut-setup.md), [`../deployment/README.md`](../deployment/README.md) | Original 8081 setup, separate 8082 reviewer environment; [new PostgreSQL init script verified on a disposable empty volume](POSTGRES-FRESH-INIT-VERIFICATION.md). The full nopCommerce source Docker build remains external/unverified on a clean machine |
| Final audit | [`FINAL-SUBMISSION-REVIEW-2026-11-28.md`](FINAL-SUBMISSION-REVIEW-2026-11-28.md) | What was validated, what remains unresolved |

## Important reviewer notes

- **Tester-recorded** and **tester-executed** are not the same as independent retesting of the store by the report author.
- `npm run audit:strict`, `audit:final`, `audit:submission` are evidence **structure checks**; live UI/API/PHP tests use different commands.
- The archive has no `.git` metadata and cannot itself confirm which files have been pushed to GitHub.
- The separate unit-test original project is linked rather than duplicated as the graded artifact.
