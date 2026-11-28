# Oral defense (up to 10 minutes) and optional demonstration guide

**Status:** The assignment describes a possible 10-minute oral defense/demo, not a mandatory video upload. This document is a preparation guide, not a recording.

Suggested narration outline (Bosnian is fine unless lecturer explicitly requires English):

1. **Introduction (30–45 s):** Explain nopCommerce as SUT; project scope and risk-based strategy.
2. **Structure (45 s):** Open `README.md`, `docs/test-strategy.md`, `docs/regression-suite.md` and show the 15 test cases.
3. **Manual test (1–2 min):** Execute a previously documented scenario in the actual browser; record actual time and observed behavior in `docs/manual-retest/execution-log.csv`, with sanitized screenshot. Do not claim all 15 re-run unless they were.
4. **Playwright UI (1–2 min):** Open `e2e/homepage.spec.ts` and `e2e/update-quantity.spec.ts`. Show `npm run test:ui` result in two browsers and explain `expect` and `baseURL`.
5. **API (1 min):** Explain `api/github.spec.ts`: GET/POST/PATCH/DELETE on a disposable GitHub test repository, authenticated by `GITHUB_TOKEN`. Only run when a legitimate private token is present; never show the token onscreen.
6. **PHPUnit (1 min):** Open `web-programming/sqa-unit-tests/tests/UserServiceTest.php` in the *separate* repository. Explain fake dependencies, 25 historical passes, 82.28% observed line coverage, and what coverage does not mean.
7. **Bug exploration (1 min):** Open `bugs/exploration-log.md` and final phase 2 report with screenshots. Explain 0 confirmed product defects, sorting synchronization false alarms, and observation-only cases.
8. **Limitations (30 s):** Original manual dates unknown but a separate dated 2026-11-10 re-execution with 15 screenshots exists; full nopCommerce source/Compose not contained in repo; reports are not proof of complete correctness.

Before recording: close personal tabs; redact account details, emails, tokens, passwords, notifications. Verify microphone and screen capture, replay it and check readability. Save video locally as e.g. `IT3006_demo_actual_YYYYMMDD.mp4`. No video has been generated or verified by this review.

**Defense question to practice:** Why might a test PASS while a defect exists? Answer: assertions cover only selected observable behavior; e.g. checking a cart total merely changes does not prove its exact value, so the revised TC-AUTO-08 checks the known seeded total for four units.
