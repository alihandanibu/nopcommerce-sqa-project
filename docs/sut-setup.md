# nopCommerce 4.90.8 test environment

**Tested local installation (2026-11):** nopCommerce 4.90.8, PostgreSQL 16, Windows 11, Docker Desktop/WSL2, exposed at `http://localhost:8081/`. Existing container names: `nopcommerce490_db`, `nopcommerce490_web`. This document distinguishes **restarting the tested environment** from **building a fresh reviewer environment**.

## A. Restart the original tested environment (verified by tester)

```powershell
docker start nopcommerce490_db
docker ps
# When database is running/ready:
docker start nopcommerce490_web
(Invoke-WebRequest 'http://localhost:8081/' -UseBasicParsing).StatusCode
```

Expected HTTP response: 200. No `docker compose down -v` — that removes database volumes. If Docker reports unknown container names, you are on a different computer and must use section B. Do not start with `docker run` if the existing database holds needed seeded data.

## B. Recreate the SUT on another machine (upstream release approach)

1. Install and start Docker Desktop (or a compatible Docker Engine and Compose plugin).
2. Download the **4.90.8 source release** from [nopCommerce official release-4.90.8](https://github.com/nopSolutions/nopCommerce/releases/tag/release-4.90.8). Do not use the changing `develop`/`latest` branch: catalog behavior or defaults might differ.
3. In the extracted source, locate its Dockerfile and PostgreSQL Compose setup. The professor's Appendix A uses `postgresql-docker-compose.yml`. Check the files in your selected official source release; the customized file from the original tester's computer was named `postgresql-sqa-compose.yml` and **is not bundled** in this repo because its secrets have not been sanitized.
4. Configure Docker Compose to expose the **web** port as `8081:80`, use PostgreSQL **16**, and give the web container a reachable database service name. Keep actual database password out of this SQA Git repository; store it in an ignored environment file or a local secrets facility.
5. From the SUT source directory build/start the deployment using the actual Compose filename, e.g.:

```powershell
docker compose -f .\postgresql-docker-compose.yml build
docker compose -f .\postgresql-docker-compose.yml up -d
docker compose -f .\postgresql-docker-compose.yml ps
```

6. Open `http://localhost:8081/install` if the application starts in installation mode. Select PostgreSQL, enter the correct database host/service, port 5432 and credentials from *your local Compose configuration*, and enable **Create sample data**. Store the admin password privately, never in the repository.
7. Verify the public storefront and the expected sample product (`/apple-macbook-pro`, ID 4, minimum quantity 2, unit price $1,800). If any seed/data difference exists, document it before interpreting failures and do not silently change expected results just to make tests pass.
8. Verify the checkout/cart workflows before executing Playwright. Run from the **SQA repo** root: `npm ci`, `npx playwright install chromium firefox`, `npm run test:ui`.

**Important reproducibility limitation:** A clean install following upstream defaults is not guaranteed to reproduce the original tester's modified seed and local Dockerfile/Compose precisely. This SQA ZIP does not include the actual sanitized Compose/Dockerfile or a database snapshot. The reviewer may need to adapt the official upstream deployment. To eliminate this limitation completely, add a tested, sanitized Compose + Dockerfile or an equivalent independently verified setup to the project. Do not claim that a fresh installation was validated until it actually has been.

## C. Separate requirements

- `api/github.spec.ts` uses GitHub's API rather than the SUT; the reviewer must supply their own private disposable GitHub repository and access token, see [README](../README.md#part-4a---github-rest-api).
- The graded PHP unit suite is in [the original web-programming project](https://github.com/alihandanibu/web-programming/tree/main/sqa-unit-tests); it does not depend on the nopCommerce Docker setup.
- Passwords, personal data, GitHub tokens and real database credentials must never be committed.

Official references: [nopCommerce 4.90.8 release](https://github.com/nopSolutions/nopCommerce/releases/tag/release-4.90.8), [nopCommerce Docker tutorial](https://github.com/nopSolutions/nopCommerce-Docs/blob/master/en/developer/tutorials/docker.md), instructor's Appendix A.
