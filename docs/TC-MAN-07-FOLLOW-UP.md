# TC-MAN-07 — focused manual follow-up (completed 2026-11-28)

**Reason:** The 2026-11-10 screenshot `manual-retest/evidence/TC-MAN-07_20261110.png` shows the correct alert but a Search page in the background. The expected step "homepage remains open" needs new evidence. The older screenshot is retained unchanged. A **new, separately dated** follow-up and two images were subsequently supplied; see the completion note below.

1. In a new normal or private browser session, open exactly `http://localhost:8081/` and confirm that the homepage is displayed (not `/search`). Record the date/time and browser version.
2. Leave the header search input **empty**. Click Search exactly once.
3. Capture the resulting dialog containing `Please enter some search keyword` with the homepage visible behind it.
4. Dismiss the dialog, confirm the address remains `http://localhost:8081/`, and capture a **second screenshot** of the same homepage and URL.
5. Record the actual result in a new file under `docs/manual-retest/` such as `TC-MAN-07-FOLLOW-UP-YYYYMMDD.md` with the two screenshot paths and a verdict PASS or FAIL. Do not overwrite the historical CSV or change the 2026-11-10 screenshot.
6. If the page moves to `/search`, mark the specific homepage-state expectation as FAIL and investigate whether the test started on the homepage or had stale browser state; do not force the result to PASS.

**Separate automated corroboration:** `e2e/empty-search.spec.ts` already checks the expected alert and that `page` remains at `http://localhost:8081/`; its passing run is automated evidence, **not** a replacement for the manual step above.

## Completion and evidence — 2026-11-28

**Outcome: Supplemental PASS.** The tester supplied a screenshot of the blank-search dialog over the actual homepage and a separate screenshot showing the homepage after dismissing the dialog. Evidence/report: [2026-11-28 follow-up](manual-retest/TC-MAN-07-FOLLOW-UP-20261128.md). Historical 2026-11-10 evidence was **not** altered. The browser address bar is partially cropped, so the assertion of the exact URL relies on the locally executed automated test rather than the images alone.
