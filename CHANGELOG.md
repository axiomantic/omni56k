# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed
- Updated Polyform template from `v0.8.1` to `v0.9.0` (Renovate-only dependency automation with `rangeStrategy: "update-lockfile"`, grouped Nimble/Actions/dev rules, `.github/workflows/renovate-verify.yml`, and removal of `.github/dependabot.yml` / `.github/workflows/dependabot-verify.yml`).
- Updated Polyform template from `v0.2.2` to `v0.8.1` (bounded Nim test runner with `just test-fast` and portable timeout fallback, cross-workspace `ccache` + `-ffile-prefix-map` support in `config.nims` and `.envrc`, project-scoped `nimcache/` isolation, Nimony 3.0 CI compatibility check, branch protection ruleset/script, and re-armable onboarding tooling).

### Added
- Initial project scaffolding via Polyform.
