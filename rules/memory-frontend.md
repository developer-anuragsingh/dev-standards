---
trigger: model_decision
description: Frontend architecture, client state, rendering, hydration, and bundle performance lessons across projects.
---

# Frontend Memory

## Adopted Practices
- Keep server/data-fetching logic separate from interactive client components; minimize `'use client'` boundaries.
- Validate form inputs on both client (UX) and server/API (security).
- Avoid unnecessary `useEffect` chains; derive state during render when possible.
- Lazy-load heavy client-only widgets or charts to keep initial bundle size small.
- **Playwright E2E / Component Coverage**: Write Playwright tests for every new screen, user flow, and interactive component (covering happy paths plus loading, empty, and error states).
- **Intent-Based `⌘K` Command Bar**: Pair static command filtering with a pure, unit-tested natural-language intent parser so users can jump straight to property/action workflows in one line.

## Mistakes to Avoid
- **Stale closure on immediate toggle + action**: Pass explicit `configOverride` arguments when a switch toggle and a follow-up simulator/action fire in the same render tick.
- **Optimistic remount wiping form inputs**: Keep React `key` props on dialogs/forms stable across optimistic state updates so in-progress user inputs are not reset.
- **Stale auth/role HTML caching**: Disable HTML caching on dynamic/authenticated routes and surface the exact failing step in multi-step client flows.
