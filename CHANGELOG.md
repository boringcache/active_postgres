# Changelog

All notable changes to Active Postgres will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project follows [Semantic Versioning](https://semver.org/).

## Unreleased

## 0.9.11 - 2026-12-03

### Security

- Require Net::SSH 8.1.2 or newer for SSH connections.

## 0.9.10 - 2026-11-15

### Fixed

- Remove deprecated `stop-auto` from generated pgBackRest configuration. Keep `start-fast` and the existing backup schedules and retention.
- Update the development lockfile to patched Rails, Rack, XML parser and HTML sanitizer releases.

## 0.9.9 - 2026-10-02

### Fixed

- Install and enable cron for pgBackRest backup and PostgreSQL log-archive schedules, and fail setup if the scheduler is not active.

## 0.9.8 - 2026-10-02

### Fixed

- Support explicit node IDs so repmgr identities survive primary changes and standby reordering.
- Reject duplicate or invalid node IDs before deployment.

## 0.9.7 - 2026-09-01

### Added

- Support strict operator SSH through declared jump hosts.
- Allow a standby to override repmgr failover and priority policy.
- Allow a standby to be seeded from the latest valid pgBackRest backup.
- Make deployment-flow `--dry-run` stop before confirmation or mutation.
- Fail standby setup before mutation when required credentials do not resolve.
- Scope standby rollback to the requested host and keep existing cluster nodes intact.
- Preserve pgBackRest recovery options as one shell-safe argument during remote restore.
- Preserve the complete pgBackRest command as the single `bash -lc` command string.
- Run component rollback in local Ruby context instead of an SSHKit backend scope.
- Explicitly stop SysV-backed repmgrd before disabling it on manual-failover standbys.
- Support opt-in bundled block backups for large, frequently changed PostgreSQL relations.
- Support independent full, differential, and incremental pgBackRest schedules.

## 0.9.6 - 2026-08-20

### Changed

- Require Ruby 4.0 or newer and Rails 8.1 or newer for Rails integration.
- Align runtime and development dependencies with the maintained toolchain.
- Add blocking test, lint, dependency-audit, and package-build CI checks.
- Add automated Bundler and GitHub Actions dependency updates.
- Document network, credential, failover, and recovery responsibilities.

## 0.9.5

- Current published release. See the repository history for changes included in
  earlier releases.
