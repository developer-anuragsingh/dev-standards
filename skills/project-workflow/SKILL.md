---
name: project-workflow
description: Standard step-by-step project execution and recursive improvement workflow across any tech stack. Use when starting a new project, implementing features, or capturing lessons after bug fixes.
---

# Project Execution & Recursive Improvement Workflow

Follow these steps in order for every project:

1. **Bootstrap & Sync (Start of Project)**
   - Ensure global rules are synced (`~/Developer/AI/agent-memory/scripts/sync-global.sh`), or run `init-project.sh <project-path>` if sharing rules in-repo with a team.
   - Maintain a concise `AGENTS.md` at the project root with **only** project-specific details: tech stack, `lint` / `typecheck` / `test` / `build` commands, and local overrides.

2. **Plan & Boundary Check (Before Coding)**
   - Identify which domains apply (`ui`, `frontend`, `backend`, `git`) so the matching `memory-*.md` rules are followed.
   - Verify auth/authorization, input validation, and data-isolation boundaries before writing code.

3. **Implement & Test (During Coding)**
   - Build in small, single-purpose units; avoid duplicating logic.
   - Add or update unit, integration, or security-rules tests alongside the implementation.

4. **Verify (Before Claiming Done)**
   - Run targeted `typecheck`, `lint`, `test`, and `build` after the final edit.
   - For UI changes, verify layout, console/network, and states (loading, empty, error) via E2E or browser tools.

5. **Retrospective & Sync (After Fixes or New Patterns)**
   - Whenever a non-trivial bug is fixed or a better pattern is adopted, generalize the lesson (without project secrets) into `/Users/param/Developer/AI/agent-memory/rules/memory-*.md`.
   - Deduplicate existing bullets, then commit and push to `global-agent-memory` so future projects inherit it automatically.
