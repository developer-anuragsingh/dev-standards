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

## Mistakes to Avoid
- *(Add project-learned frontend bugs—e.g. hydration mismatches, stale closures, N+1 fetches—and their fixes here.)*
