# Isolated nopCommerce 4.90.8 / PostgreSQL 16 reviewer environment

**Observed on 2026-11-28 (tester-provided output):** nopCommerce 4.90.8 was built from the official source in Docker, PostgreSQL 16 reached healthy state, and the independent shop on `http://localhost:8082/` successfully rendered its storefront and sample products (*Build your own computer*, *Apple MacBook Pro*, *HTC smartphone*). The original existing SUT on `http://localhost:8081/` was separately confirmed HTTP 200. This is evidence of **one successful locally completed installation**, NOT evidence that an independent second person has already verified a clean-volume automated deployment.

## Isolation and prerequisites

- Official nopCommerce `release-4.90.8` source: https://github.com/nopSolutions/nopCommerce/releases/tag/release-4.90.8, extracted so its root contains `Dockerfile` and `src/`. It is not redistributed with this test repo.
- Docker Desktop + Docker Compose, a functioning outbound connection for .NET / NuGet when building from source, and Windows PowerShell.
- This optional reviewer setup uses Compose project `sqa-review-4908`, web port `127.0.0.1:8082`, a database container accessible only on the Compose internal network, and **separate named volumes**. Do not run `docker compose down -v`, `docker volume prune`, or remove containers/volumes belonging to either store.
- The unrelated/previously tested 8081 store stays separate; do not execute the seed-dependent automated suite against 8082 without verifying assumptions.

## First-time setup on a NEW machine / NEW empty volume

From the SQA repo root:

```powershell
.\scripts\prepare-review-environment.ps1
# SourcePath can be supplied if the release was extracted elsewhere.
docker compose --env-file .\deployment\.env -f .\deployment\compose.review.yml config --quiet
docker compose --env-file .\deployment\.env -f .\deployment\compose.review.yml up -d --build
```

`prepare-review-environment.ps1` generates `deployment/.env` containing a random PostgreSQL password. **Never commit or paste that password.** If `.env` already exists the script preserves it. If the source path differs, run `prepare-review-environment.ps1 -SourcePath 'D:\path\to\nopCommerce-release-4.90.8'` before building.

When the official Postgres Docker entrypoint initializes an **empty volume**, `postgres-init/01-citext.sql` is run in the configured `POSTGRES_DB`, adding the `citext` extension required by nopCommerce migrations. This mount was added *after* the successful manual installation. **On 2026-11-28 a separate user-executed, isolated PostgreSQL 16 first-initialization test passed against a new disposable volume using the same `01-citext.sql`**, including a case-insensitive comparison assertion. See [`docs/POSTGRES-FRESH-INIT-VERIFICATION.md`](../docs/POSTGRES-FRESH-INIT-VERIFICATION.md). This is **not** an end-to-end verification of a new nopCommerce app build or full Compose start-up on a clean machine. On an existing volume the official Postgres entrypoint **does not rerun init scripts**; the mount neither initializes nor repairs an existing database.

Open `http://localhost:8082/install` if first-run installation is offered. Choose PostgreSQL, server `nopcommerce_database`, port `5432`, database and user values from `deployment/.env`, SQL password from the same ignored file, and **Create sample data**. Leave "Create database if it doesn't exist" unchecked if the database is already initialized by the container. Do not copy credentials to screenshots or issue reports.

A command that copies the database password locally (does **not** print it):

```powershell
$entry = Get-Content .\deployment\.env | Where-Object { $_ -match '^POSTGRES_PASSWORD=' } | Select-Object -First 1
if (-not $entry) { throw 'Missing POSTGRES_PASSWORD' }
$entry.Substring('POSTGRES_PASSWORD='.Length) | Set-Clipboard
Remove-Variable entry
# Paste with Ctrl+V in SQL Password, then: Set-Clipboard -Value ''
```

## The actual successful installation of 2026-11-28

During the first attempted installation against `nopcommerce_sqa_review`, migrations failed with PostgreSQL error `42704` (`type "citext" does not exist`). The tester explicitly installed `citext` in that database. A later installation attempt reached 132 tables but did not finish (`Reading as 'System.Object' is not supported for fields having DataTypeName '-'`). This original partial database was **retained**, not removed.

A **new separate database** `nopcommerce_sqa_review_fresh` was then created *inside the same isolated review PostgreSQL container* and `citext` was enabled **before** installing. After a temporary `ERR_EMPTY_RESPONSE`/application restart, the browser successfully displayed a complete nopCommerce storefront with seeded sample catalog on `http://localhost:8082/`. The current *local successful database name* is thus `nopcommerce_sqa_review_fresh`, while a **brand-new reviewer installation** uses whatever `POSTGRES_DB` is configured in their `.env` (default generated by our preparation script: `nopcommerce_sqa_review`). Do **not** change the existing tester's `.env` just to match the manually created `..._fresh` database; its current named volume contains both databases and the installed app configuration determines which one is used.

The original source-build Dockerfile / Alpine dependencies and remote NuGet resolution may vary with time and network, so image build repeatability is not guaranteed. The init SQL was verified on a fresh disposable PostgreSQL volume, but the full Compose/source build and app installation are **not** claimed to have been independently reproduced on another machine.

## Verify / audit

```powershell
.\scripts\audit-docker-and-submission.ps1
```

This read-only environment check (other than running tests and writing its own audit summary) tests HTTP responses, confirms sample products on 8082, validates the Compose template, queries the separate PostgreSQL DB for `citext`, product and migration counts, checks that `deployment/.env` remains ignored, reruns available static audits, TypeScript and **20 Playwright UI assertions on the original port 8081**, and runs PHPUnit if available in the previous project. API tests need an authorized personal token; they are **skipped and recorded** unless explicitly requested with `-RunApi` and the required environment variables are set. The script does **not** build, install, reset, restart, or remove any container/volume, nor push to GitHub.

Test records (e.g., existing evidence under `docs/manual-retest/`) remain evidence of their own dates and environments; they do not automatically apply to this new 8082 installation. In particular TC-MAN-07's existing screenshot cannot independently prove the homepage-stays-open assertion. See `docs/DOCKER-REVIEW-2026-11-28.md`.

## Security and restrictions

`deployment/.env` and `.env.*` are excluded by `.gitignore`; `.env.example` is intentionally safe to commit. The mounted application `App_Data` volume and PostgreSQL volume are local and not tracked. Avoid printing `appsettings.json`, DB passwords, application secrets, GitHub PATs or arbitrary logs into a public repository. Do not treat this localhost configuration as production-hardened. Review the inherited official source Dockerfile before using it in production.
