# Global Agent Memory

A portable, Git-backed memory system (`global-agent-memory`) for Antigravity across multiple projects and tech stacks.

## Architecture (3 Layers)

1. **Core Rules (`rules/memory-core.md`, `always_on`)**: Stack-agnostic security, code quality, performance, verification, and proactive recursive-improvement tracking.
2. **Domain & Stack Modules (`rules/memory-*.md`, `model_decision`)**: Loaded on-demand only when relevant (`ui`, `frontend`, `backend`, `git`). Add `stack-<name>.md` files as you adopt new tech stacks.
3. **Project Overrides (`<project>/AGENTS.md` or `.agents/rules/`)**: Keep only project-specific commands, stack details, and overrides here—never duplicate generic rules per project.

## Standard Workflow Skill

- `skills/project-workflow/SKILL.md`: Step-by-step project lifecycle (`Bootstrap` → `Plan` → `Implement & Test` → `Verify` → `Retrospective & Sync`).

## Setup on a Machine (Global Sync)

```bash
./scripts/sync-global.sh
```

Symlinks `rules/*.md` into `~/.gemini/config/rules/` and `skills/*` into `~/.gemini/config/skills/`.

## Share with a New Project / Team

```bash
./scripts/init-project.sh /path/to/new-project
```

Copies the rules into `<project>/.agents/rules/` and creates a starter `AGENTS.md` if one does not exist.
