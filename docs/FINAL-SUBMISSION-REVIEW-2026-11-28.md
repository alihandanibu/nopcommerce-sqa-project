# Final submission evidence review — 28 November 2026

## What was actually inspected

This report is based on the user's uploaded `IT3006-nopCommerce-REVIEW-20261128-154804.zip` (310 ZIP entries, including directory entries), the associated tester-supplied Windows PowerShell transcripts, and a source/evidence inspection performed for this review. It is not a new execution of the locally hosted nopCommerce SUT.

## Source and execution findings

| Scope | Source/evidence finding | Actual execution provenance |
|---|---|---|
| Strategy + regression | Strategy, 15 individually documented cases and prioritization | Reviewed inside ZIP |
| Manual | 15 dated tester-recorded PASS entries, 15 PNG screenshots, four negative cases inside the 15; four additional negative case files | 2026-11-10 manual CSV; user-recorded, not independently rerun |
| Playwright | Exactly five `@smoke` and five `@regression` tests, Chromium and Firefox | Tester PowerShell log on 2026-11-28: 20/20 PASS |
| GitHub REST API | 10 test declarations, GET/POST/PATCH/DELETE and negatives, including full comment CRUD | Tester PowerShell log on 2026-11-28: 10/10 PASS on an authorized private test repo |
| PHPUnit | Graded unit tests of the **previous** `web-programming` project, not this ZIP's adapted historical copy | Tester PowerShell log on 2026-11-28: 25/25 PASS, 61 assertions in earlier log; earlier coverage 82.28% lines, 42.86% methods |
| Git whitespace | One extra empty line at README end removed locally | Tester confirmed `git diff --check` exit code 0 after fix |
| Bugs | Extensive exploratory evidence; 0 confirmed reproducible nopCommerce product bugs | Investigation log, not invented BUG reports |

## Review findings requiring action

1. **TC-MAN-07 follow-up completed on 2026-11-28.** The original screenshot showed the Search page and did not prove homepage persistence. A **new separate** tester-supplied alert screenshot and post-dismissal screenshot show the homepage; they are documented in [`manual-retest/TC-MAN-07-FOLLOW-UP-20261128.md`](manual-retest/TC-MAN-07-FOLLOW-UP-20261128.md). The original 2026-11-10 records remain unaltered. Exact URL text is partially cropped in the new screenshots, and automated URL assertions are separate evidence.
2. **Reproducibility of a fresh nopCommerce deployment is not fully proven.** The isolated reviewer Compose references `NOPCOMMERCE_SOURCE_DIR` and a `Dockerfile` in an external source checkout. The original Dockerfile/SUT source and live DB state are not in this test repository. The PostgreSQL init mount was added after the successful manually assisted installation. **On 2026-11-28, the tester executed an isolated fresh-volume PostgreSQL 16 test of the same SQL script and verified functional `citext` semantics**; see [`POSTGRES-FRESH-INIT-VERIFICATION.md`](POSTGRES-FRESH-INIT-VERIFICATION.md). This verifies the DB init step only, not the end-to-end nopCommerce/Docker Compose source build on a clean machine.
3. **Remote publication is pending.** The uploaded ZIP is a local review package, not evidence of a Git commit/push or Moodle acceptance. Compare changes against the existing `alihandanibu/nopcommerce-sqa-project` remote, scan the staged patch and screenshots, then commit and push. Keep the existing `.git` history.
4. **GitHub API tests need grader credentials and permissions** for a separate private disposable test repository; the GitHub token must not be committed. A grader can use their own authorized private disposable repository.
5. **PHP coverage provenance:** 82.28% line coverage was previously measured with Xdebug, but the latest PHPUnit rerun did not load Xdebug. Do not claim the November 28 run newly measured coverage.

## Structural review performed on this ZIP

- Counted 15 manual-test Markdown cases, 15 dated PNG files, 4 negative-test Markdown cases, 10 E2E source specs, 10 GitHub REST API test declarations.
- Inspected manual screenshot thumbnails and individually checked selected screenshots for TC-MAN-07, TC-MAN-14, TC-MAN-15, BH-08.
- Checked 459 local Markdown links in the source ZIP; one invalid relative link was found only in the archival `docs/README-original.md` and corrected in this reviewed copy.
- Ran a limited **static textual** scan for standard GitHub token, private-key, AWS access-key and Google API-key patterns; none were found. This is not a guarantee that all possible secrets or personal information were absent.
- Redacted the browser password-manager suggestion and a synthetic account email in BH-08 evidence for a public-facing copy; redaction is documented separately.

## What 'ready' means

The code and tester-run results are strong, but full-score readiness cannot be certified without reviewing publication privacy, final Git content, TC-MAN-07 follow-up and reproducibility. Do not backdate results, fabricate defects or describe offline file checks as live execution.

## Subsequent evidence update — 2026-11-28

- **TC-MAN-07:** two screenshots of the homepage before and after dismissing the expected alert were user-supplied; [new follow-up](manual-retest/TC-MAN-07-FOLLOW-UP-20261128.md). This supplements (does not overwrite) the earlier record.
- **PostgreSQL:** isolated disposable `postgres:16` container with the project's `01-citext.sql` init mount returned PASS; [user-executed proof](POSTGRES-FRESH-INIT-VERIFICATION.md). This does not claim full nopCommerce clean-install reproduction.
- **Publication:** these new evidence files are in a prepared local patch; uploading, Git staging/committing/pushing and Moodle submission are separate, not yet verified.
