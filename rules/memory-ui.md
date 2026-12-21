---
trigger: model_decision
description: UI/UX, accessibility, layout, styling, and component design lessons across projects.
---

# UI & UX Memory

## Adopted Practices
- Use semantic HTML elements (`<button>`, `<nav>`, `<main>`, `<dialog>`) and keyboard-accessible controls.
- Maintain WCAG AA contrast and visible focus indicators.
- Implement explicit **loading**, **empty**, and **error** states (plus offline/retry where applicable) and wrap async views in error boundaries.
- Prevent Cumulative Layout Shift (CLS) by reserving dimensions for images, skeletons, and dynamic banners.
- Use design tokens / theme variables instead of hardcoded colors or magic spacing values.

## Mistakes to Avoid
- **Base UI `DropdownMenuLabel` crash**: Always wrap `DropdownMenuLabel` inside `DropdownMenuGroup` when using Base UI / shadcn primitives.
- **Focus-ring clipping in scrollable dialogs**: Add inner horizontal/vertical padding inside `overflow-y-auto` dialog bodies so `ring-*` focus indicators are never clipped.
- **SVG SSR hydration mismatches**: Round computed SVG geometry coordinates to fixed precision so server and client renders match identically.
