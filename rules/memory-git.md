---
trigger: model_decision
description: Git workflow, branching, commit hygiene, and release safety rules across projects.
---

# Git & Workflow Memory

## Adopted Practices
- Make small, atomic commits with clear imperative messages describing *why* the change was made.
- Run lint, typecheck, and targeted tests before committing or opening a PR.
- Gate production deployments in CI with automated E2E/smoke tests (e.g., Playwright smoke tests before Hosting deploy).
- Never commit `.env*`, service-account keys, tokens, or local build artifacts.
- Never run destructive Git commands (`push --force`, `reset --hard`, `clean -fd`) on shared branches without explicit confirmation.

## Mistakes to Avoid
- **Deploying without automated smoke checks**: Always keep CI smoke/E2E tests as a required pre-deploy step so broken builds never reach hosting.
