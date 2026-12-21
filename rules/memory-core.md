---
trigger: always_on
---

# Global Core Rules & Recursive Memory

## 1. Universal Engineering Standards (Stack-Agnostic)
- **Security First**: Validate and sanitize untrusted inputs at boundaries; enforce least-privilege auth; parameterize queries; never hardcode or log secrets.
- **Clean Architecture**: Keep functions small and single-purpose with early returns; extract shared helpers instead of duplicating logic.
- **Performance**: Avoid N+1 queries, redundant re-renders, and blocking the main thread; paginate or stream large datasets.
- **Verify Before Done**: Run targeted tests, typechecks, and linters after edits and report exact observed outcomes.

## 2. Proactive Recursive Improvement Tracking
- During any session, watch for:
  1. Repeated mistakes or regressions that were just fixed.
  2. New best practices adopted in UI, Frontend, Backend, Security, or Git workflows.
  3. Token/context waste (reading whole files without `rg`, redundant tool calls, un-delegated broad searches).
- **Action**: Proactively flag the lesson to the user and offer to record it in `/Users/param/Developer/AI/agent-memory/rules/` (in the matching `memory-*.md` file) and commit it to Git so it is never repeated in future projects.
- Keep entries concise and deduplicated; merge or prune obsolete rules when updating.
