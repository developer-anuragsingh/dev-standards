---
trigger: model_decision
description: Git workflow, branching, commit hygiene, and release safety rules across projects.
---

# Git & Workflow Memory

## Adopted Practices
- Make small, atomic commits with clear imperative messages describing *why* the change was made.
- Run lint, typecheck, and targeted tests before committing or opening a PR.
- Never commit `.env*`, service-account keys, tokens, or local build artifacts.
- Never run destructive Git commands (`push --force`, `reset --hard`, `clean -fd`) on shared branches without explicit confirmation.

## Mistakes to Avoid
- *(Add project-learned Git/CI/deployment mistakes and their fixes here.)*
