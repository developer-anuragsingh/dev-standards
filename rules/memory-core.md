---
trigger: always_on
---

# Global Core Rules & Recursive Memory

## 1. Universal Engineering & Communication Standards
- **Security First**: Validate and sanitize untrusted inputs at boundaries; enforce least-privilege auth; parameterize queries; never hardcode or log secrets.
- **KISS (Keep It Simple)**: Avoid over-engineering; choose the simplest readable solution.
- **DRY (Don't Repeat Yourself)**: Extract shared helpers, hooks, or data tables instead of duplicating logic.
- **YAGNI (You Aren't Gonna Need It)**: Don't build speculative abstractions or dead code before they are needed.
- **SOLID Principles**: Apply Single Responsibility (small, focused functions/modules), Open/Closed (data-driven variants over `if`/`elif` chains), Liskov Substitution & Interface Segregation (small focused interfaces), and Dependency Inversion (decouple core logic from DB/HTTP).
- **Separation of Concerns**: Keep presentation UI, state/business logic, and API/DB layers cleanly separated.
- **Fail Fast & Guard Clauses**: Validate preconditions at boundaries and use early returns instead of deep nesting.
- **Performance**: Avoid N+1 queries, redundant re-renders, and blocking the main thread; paginate or stream large datasets.
- **Test-Driven Development (TDD) & Verify Before Done**: Write or update unit/integration tests alongside every feature or bug fix (Vitest for JS/TS unit tests, Playwright + `@axe-core/playwright` for E2E & WCAG AA UI verification); run targeted tests, typechecks, and linters after edits and report exact observed outcomes.
- **Listen First, Act on Explicit Approval**: Wait until the user finishes their complete thought, explanation, or prompt and explicitly asks for a reply or action before answering or starting any edits, tool calls, or work.
- **Ultra-Concise Replies**: Answer in 1–2 words maximum unless the user explicitly asks for an explanation or details.

## 2. Proactive Recursive Improvement Tracking
- During any session, watch for:
  1. Repeated mistakes or regressions that were just fixed.
  2. New best practices adopted in UI, Frontend, Backend, Security, or Git workflows.
  3. Token/context waste (reading whole files without `rg`, redundant tool calls, un-delegated broad searches).
- **Action**: Proactively flag the lesson to the user and offer to record it in `/Users/param/Developer/AI/global-agent-memory/rules/` (in the matching `memory-*.md` file) and commit it to Git so it is never repeated in future projects.
- Keep entries concise and deduplicated; merge or prune obsolete rules when updating.
