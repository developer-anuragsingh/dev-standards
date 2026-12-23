---
trigger: model_decision
description: UI/UX, accessibility, layout, styling, and component design lessons across projects.
---

# UI & UX Memory

## Adopted Practices
- Use semantic HTML elements (`<button>`, `<nav>`, `<main>`, `<dialog>`) and keyboard-accessible controls.
- Maintain WCAG AA contrast and visible focus indicators.
- **Automated `@axe-core/playwright` WCAG 2.1 AA Gate**: Install `@axe-core/playwright` + `@playwright/test` (`test:a11y` script) and verify light/dark mode, desktop/mobile viewports, keyboard Tab reachability, and dialog focus traps.
- **Master UI Rules v1.3 Contracts**:
  - Use one icon library and uniform stroke weight across the app.
  - Use single-rim borders (`inset 0 0 0 1px`) instead of double-stroke `border` + `shadow`, with 6–8% opacity hairline dividers.
  - Enforce concentric border radii (`R_inner = max(6px, R_outer - padding)`).
  - Cap table row inline actions to `<= 3` + `...` overflow menu (destructive actions at the bottom in red).
  - Use hold-to-confirm (`HoldToConfirmButton`) for destructive actions, `role="progressbar"` live progress indicators for multi-step operations, and keep `Sign Out` as a standalone target rather than buried in a hover flyout.
- Implement explicit **loading**, **empty**, and **error** states (plus offline/retry where applicable) and wrap async views in error boundaries.
- Prevent Cumulative Layout Shift (CLS) by reserving dimensions for images, skeletons, and dynamic banners.
- Use design tokens / theme variables instead of hardcoded colors or magic spacing values.

## Mistakes to Avoid
- **Axe + `requestAnimationFrame` opacity false positives**: Enable `reducedMotion: "reduce"` and wait for effective ancestor `opacity >= 0.99` before `AxeBuilder.analyze()`, because Framer Motion fades are invisible to `document.getAnimations()`.
- **Base UI `DropdownMenuLabel` crash**: Always wrap `DropdownMenuLabel` inside `DropdownMenuGroup` when using Base UI / shadcn primitives.
- **Focus-ring clipping in scrollable dialogs**: Add inner horizontal/vertical padding inside `overflow-y-auto` dialog bodies so `ring-*` focus indicators are never clipped.
- **SVG SSR hydration mismatches**: Round computed SVG geometry coordinates to fixed precision so server and client renders match identically.
- **Pre-flight UI regressions**: Implement live `input`/`blur` validation (not just on submit), confirmation dialogs on all delete/destructive actions, semantic theme tokens across every page/modal (never static colors), human labels instead of raw values, `textContent` over `innerHTML` for dynamic text, and verify modal fit/scroll at 100% zoom.
