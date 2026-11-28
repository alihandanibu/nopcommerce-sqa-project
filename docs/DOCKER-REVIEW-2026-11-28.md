# IT 3006 — Docker environment verification (28 November 2026)

## Scope and evidence provenance

This document summarizes **actual tester-provided terminal/browser observations from 2026-11-28**, and separates them from changes introduced after that verification. It is a reproducibility note, not an invented test execution log.

### Configurations

| Deployment | Purpose | URL | Database | Status as last observed |
|---|---|---|---|---|
| Original SUT | Baseline for the Playwright suite and recorded manual testing | `http://localhost:8081/` | Existing separate PostgreSQL 16 database | HTTP 200 verified 2026-11-28; existing UI suite previously 20/20 on 2026-11-23 |
| Isolated reviewer copy | Fresh installation / independent demonstration | `http://localhost:8082/` | `nopcommerce_sqa_review_fresh` within review Docker PostgreSQL 16 | Sample-data storefront rendered 2026-11-28 |

Separate Compose project: `sqa-review-4908`. The new store is bound to loopback only (`127.0.0.1:8082`). PostgreSQL is not exposed as an externally bound host port. Original port 8081 containers `nopcommerce490_web` and `nopcommerce490_db` were not intentionally modified by the review setup.

### Observed installation history / decisions

1. Docker image for nopCommerce 4.90.8 was built and started from official release source. Separate PostgreSQL 16 became healthy; initial requests redirected to `/install`.
2. First install failed with SQLSTATE `42704`, `type "citext" does not exist`, while creating `MigrationVersionInfo.Description`.
3. The tester successfully executed `CREATE EXTENSION IF NOT EXISTS citext WITH SCHEMA public;` in `nopcommerce_sqa_review` and confirmed `citext` in `pg_extension`.
4. A later installation failed (`Reading as 'System.Object' is not supported for fields having DataTypeName '-'`). Post-failure inspection revealed **132 tables** in the original review database; it was left intact rather than dropped wholesale.
5. A **different new database**, `nopcommerce_sqa_review_fresh`, was created in the same isolated PostgreSQL instance, with `citext` enabled before attempting setup; the user subsequently reported the successful complete sample-data storefront after a transient `ERR_EMPTY_RESPONSE` and restart.
6. The displayed storefront included categories Computers, Electronics, Apparel, Digital downloads, Books, Jewelry, Gift Cards; sample products such as *Build your own computer*, *Apple MacBook Pro*, *HTC smartphone*, and *$25 Virtual Gift Card*.

### Reproduction improvement and independently observed DB init follow-up

The Compose file now mounts `deployment/postgres-init/01-citext.sql` as `/docker-entrypoint-initdb.d/01-citext.sql` to ensure the **configured** new database has `citext` on its initial creation. It runs only when the PostgreSQL data volume is new/empty; existing volumes are not modified by changing the Compose YAML. This change was authored after the successful manual local install. A **user-run isolated PostgreSQL 16 container on a disposable empty volume** later verified the init SQL enables `citext` and performs case-insensitive comparisons (`2026-11-28`; see [verification report](POSTGRES-FRESH-INIT-VERIFICATION.md)). A full source/Dockerfile/Compose/application installation has **not** been independently reproduced end to end on another clean machine.

The user's existing `.env` selects `POSTGRES_DB=nopcommerce_sqa_review` and contains an ignored random password. It does not automatically switch the installed app over from the successfully used `..._fresh` database. This distinction matters for database verification commands and prevents accidental edits of an already working install.

### Acceptance checks / remaining evidence

- [x] Separate port `8082` store rendered, with multiple seeded products and categories (browser observation supplied by tester on 2026-11-28).
- [x] Original port `8081` responded HTTP 200 on the same date (terminal observation supplied by tester).
- [x] `citext` activated in the original review database; independently check the **successful `..._fresh` database** using the audit script.
- [x] **PostgreSQL init SQL** on a fresh disposable PostgreSQL 16 volume verified locally (standalone container, not full Compose): [result](POSTGRES-FRESH-INIT-VERIFICATION.md).
- [ ] Full nopCommerce Dockerfile + Compose + app installation reproduced on a brand-new machine/volume; not claimed.
- [ ] New local audit script executed after applying this patch; record actual outcomes in `docs/LOCAL-AUDIT-2026-11-28.md` (automatically generated).
- [x] Supplemental manual `TC-MAN-07` screenshot evidence of homepage preservation supplied on 2026-11-28: [follow-up](manual-retest/TC-MAN-07-FOLLOW-UP-20261128.md). Earlier CSV/screenshot unchanged.
- [ ] Actual local changes committed and pushed to GitHub; previous remote README was stale when checked.
- [ ] Any extra confirmed nopCommerce defects documented from observed evidence; passing exploratory scenarios must not be relabeled as defects.

### Other deliverables

The existing five-part assignment includes test strategy and 15 regression cases, 15 separately recorded manual cases with at least four negative cases, 10 Playwright UI tests in two browsers, GitHub REST API tests, and PHPUnit tests from the previous web-programming project. Historical outcomes from 2026-11-23 included 20/20 UI, 10/10 API, and 25/25 PHPUnit (61 assertions, 82.28% line coverage). Those are **historical user-observed test results** and must not be represented as new reruns until verified. See the generated audit report for the actual newer execution statuses.

**Security:** Never commit `deployment/.env`, local app settings containing secrets, API tokens, unfiltered terminal logs, or browser password-manager screenshots. Don't run volume pruning/reset commands to address unrelated errors.
