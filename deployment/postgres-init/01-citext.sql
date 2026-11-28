-- Executed by the postgres:16 entrypoint once, only on first creation of a NEW DB volume.
-- nopCommerce / FluentMigrator creates citext fields (e.g. MigrationVersionInfo.Description).
-- The extension is created inside POSTGRES_DB, not globally across all databases.
CREATE EXTENSION IF NOT EXISTS citext WITH SCHEMA public;
