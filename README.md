# Agent Memory (Global & Shareable Rules)

A portable, Git-backed memory system for Antigravity across multiple projects and tech stacks.

## Architecture (3 Layers)

1. **Core Rules (`rules/memory-core.md`, `always_on`)**: Stack-agnostic security, code quality, performance, verification, and proactive recursive-improvement tracking.
2. **Domain & Stack Modules (`rules/memory-*.md`, `model_decision`)**: Loaded on-demand only when relevant (`ui`, `frontend`, `backend`, `git`). Add `stack-<name>.md` files as you adopt new tech stacks.
3. **Project Overrides (`<project>/AGENTS.md` or `.agents/rules/`)**: Project-specific conventions always take highest priority.

## Setup on a Machine (Global Sync)

```bash
./scripts/sync-global.sh
```

This symlinks `rules/*.md` into `~/.gemini/config/rules/` so every project on your machine shares the same updated memory automatically.

## Share with a New Project / Team

```bash
./scripts/init-project.sh /path/to/new-project
```

Copies the rules into `<project>/.agents/rules/` and creates a starter `AGENTS.md` if one does not exist.
