# Project Agent Guidelines

> Hard limit: Keep this file <= 150 lines. Do not duplicate rules already defined in `.agents/rules/`.

## Stack & Commands
<!-- Inspect package.json, pyproject.toml, Cargo.toml, pubspec.yaml, or equivalent project manifest before filling. Omit commands that do not exist. -->
- Stack: `<TODO: confirm framework, language, styling, state, router, test runner>`
- Install: `<TODO: confirm>`
- Dev: `<TODO: confirm>`
- Build: `<TODO: confirm>`
- Test: `<TODO: confirm>`
- Lint: `<TODO: confirm>`
- Typecheck: `<TODO: confirm>`

## Folder Map
- `<src/>`: `<TODO: confirm main source directory>`
- `docs/`: Architecture, design system, and decision logs
- `specs/`: Feature specifications (`_TEMPLATE.md` and numbered specs)
- `.agents/rules/`: Shared engineering and security rules (synced from `dev-standards`)

## Hard Rules
- Inspect the project manifest and existing code before assuming any library, command, or pattern.
- Follow `.agents/rules/` for security, performance, and UI/UX standards; use this file only for project-specific rules.
- `<TODO: confirm project-specific boundary, e.g., API calls only from src/services, never fetch inside UI components>`

## Never Do
- Never commit `.env` or hardcode secrets, tokens, or credentials.
- Never install a new dependency without explicit user approval.
- Never rewrite or reformat unrelated files outside the task scope.
- Never guess commands, colors, or libraries not present in the codebase.

## Definition of Done
- [ ] Build passes (`<build command>`)
- [ ] Lint passes (`<lint command>`)
- [ ] Tests pass (`<test command>`)
- [ ] Typecheck passes (`<typecheck command>`, if configured)
- [ ] Every checkbox in the active feature spec (`specs/<NNN>-*.md`) is checked

## Read When Needed
- [docs/DESIGN_SYSTEM.md](docs/DESIGN_SYSTEM.md) — Read before building or modifying UI components, colors, typography, or layout.
- [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) — Read before adding routes, state, API calls, or data models.
- [docs/DECISIONS.md](docs/DECISIONS.md) — Read before changing stack choices or core architectural patterns.
