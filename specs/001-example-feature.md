# Spec: 001 — Project Bootstrap & AI-First Docs Sync

## What to build
- `scripts/init-project.sh <project-dir>` copies `.agents/rules/`, `.githooks/`, `.github/workflows/`, `scripts/sync-docs.sh`, and starter templates (`AGENTS.md`, `docs/`, `specs/_TEMPLATE.md`, `README.md`, `CHANGELOG.md`, `ROADMAP.md`, `e2e/a11y.spec.ts`) into new or existing repositories.
- Preserve existing `AGENTS.md`, `README.md`, `CHANGELOG.md`, `ROADMAP.md`, `docs/*`, and `specs/*` files without overwriting user content.
- Configure `git config core.hooksPath .githooks` when `.git` exists and run `scripts/sync-docs.sh` to populate `README.md` `AUTO` markers.

## What NOT to build
- Do not overwrite existing project documentation or source code files.
- Do not install npm/pip packages or require external runtime dependencies.

## Design reference
- N/A (CLI / repository automation feature).

## Data & API
- Input: `<path-to-project>` CLI argument.
- Output: Standard files created/upgraded in `<path-to-project>` and verified via `tests/run_tests.sh`.

## Done when
- [x] `scripts/init-project.sh` bootstraps fresh repositories with all rules, hooks, workflows, `AGENTS.md`, `docs/`, and `specs/_TEMPLATE.md`
- [x] `scripts/init-project.sh` preserves existing `README.md`, `CHANGELOG.md`, `ROADMAP.md`, `docs/`, and `specs/` content on existing repositories
- [x] `bash tests/run_tests.sh` passes all assertions
