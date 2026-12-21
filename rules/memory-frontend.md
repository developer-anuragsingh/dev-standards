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

## Mistakes to Avoid
- **Optimistic remount wiping form inputs**: Keep React `key` props on dialogs/forms stable across optimistic state updates so in-progress user inputs are not reset.
- **Stale auth/role HTML caching**: Disable HTML caching on dynamic/authenticated routes and surface the exact failing step in multi-step client flows.
