---
trigger: model_decision
description: Git workflow, branching, commit hygiene, and release safety rules across projects.
---

# Git & Workflow Memory

## Adopted Practices
- Make small, atomic commits using **Conventional Commits** (`feat:`, `fix:`, `docs:`, `chore:`, `test:`, `refactor:`, `ci:`) so `release-please` can auto-generate `CHANGELOG.md`.
- **PR-Only Main Branch**: Never push commits directly to `main` or `master` (blocked by `.githooks/pre-push`). Always push to a feature branch and merge via Pull Request.
- **PR Title & Template Hygiene**: PR titles must follow Conventional Commits (enforced by `.github/workflows/pr-lint.yml`) and use `.github/pull_request_template.md` (`Closes #<issue>` for automated roadmap sync).
- **Auto-Delete Merged PR Branches**: Every project includes `.github/workflows/delete-merged-branch.yml` so merged PR head branches are automatically deleted on close.
- **Automated Dependency & CI Hygiene**: Keep `.github/dependabot.yml` enabled for `github-actions` updates, and set `concurrency` + `timeout-minutes` on CI workflows.
- **Standard Project Docs**: Every project must maintain `README.md` (with `<!-- AUTO:VERSION -->` and `<!-- AUTO:STRUCTURE -->` markers), `ROADMAP.md` (checkboxes), and `CHANGELOG.md`, kept in sync via `.github/workflows/release-please.yml` and `.github/workflows/docs-sync.yml`.
- Run lint, typecheck, and targeted tests before committing or opening a PR.
- Gate production deployments in CI with automated E2E/smoke tests (e.g., Playwright smoke tests before Hosting deploy).
- Never commit `.env*`, service-account keys, tokens, or local build artifacts.
- Never run destructive Git commands (`push --force`, `reset --hard`, `clean -fd`) on shared branches without explicit confirmation.

## Mistakes to Avoid
- **Deploying without automated smoke checks**: Always keep CI smoke/E2E tests as a required pre-deploy step so broken builds never reach hosting.
- **Dirty-tree rebase & branch conflicts**: Verify repo root (`git -C`), `git status` (commit/stash unstaged files before `git pull --rebase`), and remote sync before pushing; avoid duplicate branches.
- **Unnecessary CI runs & tracking churn**: Gate CI/pre-push checks so docs-only (`.md`/`.log`) changes skip heavy test suites, and batch `CHANGELOG.md`/roadmap updates once at feature completion.
