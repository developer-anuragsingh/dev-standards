# Dev Standards

A portable, Git-backed engineering and AI-agent standards template (`dev-standards`) across multiple projects and tech stacks.

## Version & Changelog
<!-- AUTO:VERSION:START -->
Current version: `v0.1.0` ([CHANGELOG.md](./CHANGELOG.md))
<!-- AUTO:VERSION:END -->

## Roadmap
See [ROADMAP.md](./ROADMAP.md) for current milestones and progress.

## Architecture (3 Layers)

1. **Core Rules (`rules/memory-core.md`, `always_on`)**: Stack-agnostic security, code quality, performance, verification, and proactive recursive-improvement tracking.
2. **Domain & Stack Modules (`rules/memory-*.md`, `model_decision`)**: Loaded on-demand only when relevant (`ui`, `frontend`, `backend`, `git`). Add `stack-<name>.md` files as you adopt new tech stacks.
3. **Project Overrides (`<project>/AGENTS.md` or `.agents/rules/`)**: Keep only project-specific commands, stack details, and overrides here—never duplicate generic rules per project.

## Standard Workflow Skill

- `skills/project-workflow/SKILL.md`: Step-by-step project lifecycle (`Bootstrap` → `Plan` → `Implement & Test` → `Verify` → `Retrospective & Sync`).

## Setup on a Machine (Global Sync)

```bash
./scripts/sync-global.sh
git config core.hooksPath .githooks
```

Symlinks `rules/*.md` into `~/.gemini/config/rules/`, `skills/*` into `~/.gemini/config/skills/`, and activates local Git hooks.

## Share with a New Project / Team

```bash
./scripts/init-project.sh /path/to/new-project
```

Copies shared rules, starter `AGENTS.md`, `CHANGELOG.md`, `ROADMAP.md`, `README.md` (upgrading existing docs to include auto-sync markers without overwriting user content), `.githooks/`, `.github/workflows/`, and `release-please` config.

## Automation & Git Policy

- **Conventional Commits**: Enforced locally by `.githooks/commit-msg` (`feat:`, `fix:`, `docs:`, etc.).
- **PR-Only Main Branch**: Direct pushes to `main`/`master` are blocked locally by `.githooks/pre-push`; all changes go through Pull Requests.
- **Automated Changelog**: `release-please` (`release-type: simple`) opens Release PRs on `main` and updates `CHANGELOG.md` + version tags on merge.
- **Zero-Token Doc Sync**: `.github/workflows/docs-sync.yml` runs `scripts/sync-docs.sh` on `main` merges and closed issues/PRs to update `README.md` markers and `ROADMAP.md` checkboxes.
- **Auto-Delete Merged Branches**: `.github/workflows/delete-merged-branch.yml` automatically deletes same-repo head branches when a Pull Request is merged.
- **PR Lint, Template & Dependabot**: `.github/workflows/pr-lint.yml` validates Conventional Commit PR titles, `.github/pull_request_template.md` standardizes PR checklists, and `.github/dependabot.yml` keeps GitHub Actions updated weekly.

## Testing

```bash
bash tests/run_tests.sh
```

## Master UI/UX Reference Catalog

- Interactive viewer: open [`ui-references/index.html`](./ui-references/index.html) directly in a browser (zero server needed).
- Markdown master list: [`ui-references/README.md`](./ui-references/README.md) (auto-synced from [`ui-references/catalog.json`](./ui-references/catalog.json) via `scripts/sync-docs.sh`).

## Project Structure
<!-- AUTO:STRUCTURE:START -->
```text
.DS_Store
.release-please-manifest.json
AGENTS.md
CHANGELOG.md
CLAUDE.md
README.md
ROADMAP.md
docs
docs/ARCHITECTURE.md
docs/DECISIONS.md
docs/DESIGN_SYSTEM.md
release-please-config.json
reports
reports/idle_digest.md
reports/session_signals_index.json
rules
rules/memory-backend.md
rules/memory-core.md
rules/memory-frontend.md
rules/memory-git.md
rules/memory-ui.md
rules/tdd-bug-resolution.md
scripts
scripts/init-project.sh
scripts/mine_transcripts.py
scripts/sync-docs.sh
scripts/sync-global.sh
skills
skills/project-workflow
skills/transcript-miner
specs
specs/001-example-feature.md
specs/_TEMPLATE.md
templates
templates/AGENTS.md
templates/CHANGELOG.md
templates/CLAUDE.md
templates/README.md
templates/ROADMAP.md
templates/a11y.spec.ts
templates/docs
templates/specs
tests
tests/run_tests.sh
ui-references
ui-references/README.md
ui-references/catalog.js
ui-references/catalog.json
ui-references/index.html
```
<!-- AUTO:STRUCTURE:END -->
