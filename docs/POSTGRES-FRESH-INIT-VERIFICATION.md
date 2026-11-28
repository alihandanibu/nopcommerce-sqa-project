# PostgreSQL 16 fresh-volume `citext` initialization verification

**Execution date:** 2026-11-28 (tester-provided PowerShell output; exact local clock time not independently available).

**Result:** PASS — isolated, disposable PostgreSQL 16 initialization test.

**Method:** The tester ran `IT3006-Verify-Fresh-Postgres.ps1`. It launched a new temporary `postgres:16` container with an empty anonymous PostgreSQL data volume, no host port bindings and no network access, with this repository's `deployment/postgres-init/01-citext.sql` mounted under `/docker-entrypoint-initdb.d/`. The script asserted that the `citext` PostgreSQL extension existed and that case-insensitive `citext` comparison succeeded.

**Observed terminal lines:**

```text
[PASS] PostgreSQL 16 initialized a new DB with citext via repo SQL.
[CLEANUP] Temporary container stopped; its anonymous data volume removed by --rm.
```

**Isolation:** Existing nopCommerce Docker containers, persistent DB volumes and the original stores on ports 8081/8082 were not reset, modified or restarted by this test.

**Scope limit:** This confirms the **PostgreSQL init SQL on a new volume**, not a clean-machine nopCommerce Dockerfile build, NuGet restoration, complete Docker Compose deployment, sample-data installation or UI test against a new store. The original nopCommerce source and Dockerfile remain external to this SQA repository.

**Provenance:** A user-executed local test recorded in their supplied transcript, not an independent rerun by the reviewer.
