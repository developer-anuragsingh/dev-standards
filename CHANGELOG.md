# Changelog

All notable changes to `global-agent-memory` will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Standard `CHANGELOG.md`, `ROADMAP.md`, and `README.md` templates with deterministic auto-sync markers.
- Local `.githooks/` (`commit-msg` Conventional Commits enforcement, `pre-commit` doc-update reminder, `pre-push` PR-only guard blocking direct pushes to `main`/`master`).
- GitHub Actions workflows for `release-please` (`release-type: simple`), deterministic `docs-sync`, and automated `test` execution.
- `scripts/sync-docs.sh` for zero-token deterministic updates to `README.md`, `ROADMAP.md`, and `ui-references/`.
- Master UI/UX Reference Catalog (`ui-references/catalog.json`, interactive `ui-references/index.html` with Shadow DOM live previews & AI-ready prompts, and auto-synced `ui-references/README.md`).
- Automated test suite in `tests/run_tests.sh`.

### Changed
- Updated `scripts/init-project.sh` to scaffold and upgrade docs, hooks, and workflows in new or existing projects.
- Updated `rules/memory-git.md`, `rules/memory-core.md`, and `skills/project-workflow/SKILL.md` with PR-only workflow, doc standards, and corrected repo paths.
