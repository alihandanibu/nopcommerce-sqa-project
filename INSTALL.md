# Installation and test execution

This repository holds the **SQA tests**, not the nopCommerce application source. First provide a running, sample-data-enabled nopCommerce 4.90.8 storefront at `http://localhost:8081/` using [the SUT guide](docs/sut-setup.md). The instructor's Appendix A also describes the Docker/PostgreSQL installation approach.

## Local test harness (Windows PowerShell)

```powershell
cd <path-to-nopcommerce-sqa-project>
npm ci
npx playwright install chromium firefox
npm run audit:strict
npm run audit:final
npm run audit:submission
npm run test:ui
npm run test:smoke
npm run test:regression
```

The UI runner starts 10 tests across Chromium and Firefox; reports are generated in `playwright-report/`. A passed offline audit checks files and references only — it **does not** test the running storefront. Playwright browser execution requires the storefront to be live.

## GitHub API testing

See [README — API tests](README.md#part-4a---github-rest-api) and `.env.example`. Use your own **private, disposable repository** with Issues enabled, an authorized token supplied by environment variable, and run `npm run test:api`. These tests create/close issues and create/delete comments.

## PHP unit testing

The graded PHP unit tests live in the separately linked [`web-programming/sqa-unit-tests`](https://github.com/alihandanibu/web-programming/tree/main/sqa-unit-tests) repository; follow its PHPUnit/Composer instructions. No other local PHP test copy is needed for grading this project.

Do not commit `.env`, credentials, tokens, full database dumps, `node_modules`, or personal browser data.
