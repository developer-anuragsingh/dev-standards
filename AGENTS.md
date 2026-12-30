# dev-standards Agent Guidelines

## Stack & Commands
- Stack: Bash (`init-project.sh`, `sync-docs.sh`, `sync-global.sh`, `scan-secrets.sh`, `run_tests.sh`), Python 3 (`mine_transcripts.py`), static HTML/CSS/JS (`ui-references/`), Markdown (`rules/`, `skills/`, `templates/`).
- Test: `bash tests/run_tests.sh`
- Sync docs & UI catalog: `bash scripts/sync-docs.sh --repo-dir .`
- Sync global rules & skills: `bash scripts/sync-global.sh`
- Mine session transcripts: `python3 scripts/mine_transcripts.py`

## Folder Map
- `rules/`: Global engineering, security, UI, git, and TDD rules synced to `~/.gemini/config/rules/` and target `.agents/rules/`.
- `skills/`: Reusable Antigravity skills (`project-workflow`, `transcript-miner`) synced to `~/.gemini/config/skills/`.
- `templates/`: Starter `AGENTS.md`, `docs/`, `specs/`, `README.md`, `CHANGELOG.md`, `ROADMAP.md`, and `a11y.spec.ts` copied to projects.
- `scripts/`: Automation scripts (`init-project.sh`, `sync-docs.sh`, `sync-global.sh`, `mine_transcripts.py`).
- `tests/`: Automated integration test suite (`run_tests.sh`).
- `ui-references/`: Master UI/UX catalog (`catalog.json`, `catalog.js`, `index.html`, `README.md`).
- `docs/`: Repository architecture, design system, and technical decisions.
- `specs/`: Feature specification template and example spec.

## Hard Rules
- Never overwrite existing `AGENTS.md`, `README.md`, `CHANGELOG.md`, `ROADMAP.md`, `docs/`, or `specs/` files in `scripts/init-project.sh` — only create missing files or append missing markers. Existing shared hooks and workflows are overwritten only with `--force`.
- Keep `rules/*.md` concise and free of project-specific secrets or local paths.
- Update `tests/run_tests.sh` whenever `init-project.sh`, `.githooks/`, or `sync-docs.sh` behavior changes.
- Do not duplicate rules from `rules/*.md` inside this file.

## Never Do
- Never commit `.env` or hardcode secrets, tokens, or personal credentials.
- Never introduce external runtime dependencies without explicit user approval.
- Never rewrite unrelated files outside the requested change.
- Never push directly to `main` or `master` (`.githooks/pre-push` enforces PR workflow).
- Never copy, sync, or push `ui-references/` to any other project (new or existing); `ui-references/` belongs exclusively to `dev-standards`.

## Definition of Done
- [ ] `bash tests/run_tests.sh` passes with 0 failures
- [ ] `bash scripts/sync-docs.sh --repo-dir .` runs cleanly when docs or `ui-references/` change
- [ ] Every checkbox in the active feature spec (`specs/<NNN>-*.md`) is checked

## Read When Needed
- [docs/DESIGN_SYSTEM.md](docs/DESIGN_SYSTEM.md) — Read before editing `ui-references/index.html` or UI catalog styles.
- [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) — Read before changing `init-project.sh`, `sync-docs.sh`, `sync-global.sh`, or `.githooks/`.
- [docs/DECISIONS.md](docs/DECISIONS.md) — Read before changing repo structure, zero-dependency tooling, or distribution mechanisms.
