# Architecture

## Data Flow
- **Project Bootstrap**: `rules/ + templates/ + .githooks/ + .github/ -> scripts/init-project.sh -> target repo (.agents/rules/, docs/, specs/, .githooks/, .github/)`
- **Global Sync**: `rules/ + skills/ -> scripts/sync-global.sh -> ~/.gemini/config/{rules,skills}/` (symlinks)
- **Doc & Catalog Sync**: `ui-references/catalog.json + .release-please-manifest.json + ROADMAP.md -> scripts/sync-docs.sh -> ui-references/{catalog.js,README.md} + README.md`

## Folder Responsibilities
- `rules/`: Shared engineering, security, UI, git, and TDD rules.
- `skills/`: Agent skill definitions (`SKILL.md`).
- `templates/`: Project starter files (`AGENTS.md`, `docs/`, `specs/`, `README.md`, `CHANGELOG.md`, `ROADMAP.md`, `a11y.spec.ts`).
- `scripts/`: CLI automation (`init-project.sh`, `sync-docs.sh`, `sync-global.sh`, `mine_transcripts.py`).
- `.githooks/`: Local Git hooks (`commit-msg`, `pre-commit`, `pre-push`).
- `.github/`: PR lint, release-please, docs-sync, and branch-cleanup workflows.
- `ui-references/`: Static Master UI/UX catalog (`catalog.json`, `catalog.js`, `index.html`, `README.md`).
- `tests/`: Integration tests (`run_tests.sh`) using isolated `mktemp -d` workspaces.

## State, Storage & Routing
- **State**: File-based only (Markdown, JSON, shell scripts); no database or backend server.
- **UI Catalog**: Static `ui-references/index.html` reading `catalog.js` (no build step or router).

## Security Rules
- Never log, commit, or sync project secrets, `.env` files, or API tokens into `rules/` or `reports/`.
- Sandbox untrusted HTML previews in `ui-references/index.html` using `<iframe sandbox srcdoc="...">`.
- Quote shell variables in all `.sh` scripts and use `set -euo pipefail` to prevent unsafe interpolation.

`init-project.sh` keeps existing shared rules, hooks and workflows; `--force` overwrites them and switches `core.hooksPath` to `.githooks`.
