---
name: project-workflow
description: Standard step-by-step project execution and recursive improvement workflow across any tech stack. Use when starting a new project, implementing features, or capturing lessons after bug fixes.
---

# Project Execution & Recursive Improvement Workflow

Follow these steps in order for every project:

1. **Bootstrap & Sync (Start of Project)**
   - Ensure global rules are synced (`/Users/param/Developer/AI/dev-standards/scripts/sync-global.sh`), and run `/Users/param/Developer/AI/dev-standards/scripts/init-project.sh <project-path>` on every new or existing project to set up `.agents/rules/`, `AGENTS.md`, `docs/`, `specs/`, `CHANGELOG.md`, `ROADMAP.md`, `README.md`, `.githooks/`, and `.github/workflows/`.
   - Inspect the real project manifest (`package.json`, `pyproject.toml`, `Cargo.toml`, `pubspec.yaml`, or equivalent) and folder structure before filling `AGENTS.md` (<= 150 lines hard limit), `docs/DESIGN_SYSTEM.md` (<= 150 lines), `docs/ARCHITECTURE.md` (<= 200 lines), `docs/DECISIONS.md`, and an initial `specs/001-example-feature.md` (using `specs/_TEMPLATE.md` sections with `[x]` checked for a real existing feature).
   - Never overwrite existing `AGENTS.md`, `README.md`, `docs/`, or `specs/` files without asking; mark unknown values `TODO: confirm` instead of guessing, and avoid duplicating `.agents/rules/` inside `AGENTS.md`.
   - Never copy, sync, or push `ui-references/` to any target project (new or existing); `ui-references/` stays exclusively in `dev-standards`.
   - Include `build`, `lint`, `test`, and `typecheck` (when configured) plus spec checkboxes in the `AGENTS.md` Definition of Done.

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
   - Whenever a non-trivial bug is fixed or a better pattern is adopted, generalize the lesson (without project secrets) into `/Users/param/Developer/AI/dev-standards/rules/memory-*.md`.
   - Deduplicate existing bullets, then commit using Conventional Commits and push via a Pull Request to `dev-standards` so future projects inherit it automatically.
