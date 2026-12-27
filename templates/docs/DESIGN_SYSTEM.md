# Design System

> Soft limit: Keep this file <= 150 lines. Numbers and exact tokens only; no subjective adjectives.

## Colors
- Background (`--bg`): `#f8fafc` *(TODO: confirm)*
- Surface (`--surface`): `#ffffff` *(TODO: confirm)*
- Foreground (`--fg`): `#0f172a` *(TODO: confirm)*
- Muted text (`--muted`): `#475569` *(TODO: confirm)*
- Border (`--border`): `#e2e8f0` *(TODO: confirm)*
- Primary accent (`--accent`): `#2563eb` *(TODO: confirm)*

## Typography
- Font family: `system-ui, -apple-system, sans-serif` *(TODO: confirm)*
- Heading (`h1`): `24px` (`1.5rem`), line-height `1.25` *(TODO: confirm)*
- Body: `16px` (`1rem`), line-height `1.5` *(TODO: confirm)*
- Small / meta: `13px` (`0.8125rem`) *(TODO: confirm)*

## Spacing & Border Radius
- Spacing scale: `4px`, `8px`, `12px`, `16px`, `20px`, `24px` *(TODO: confirm)*
- Border radius: `6px` (tags/badges), `8px` (inputs/buttons), `12px` (cards/panels), `999px` (pills) *(TODO: confirm)*

## Component Rules
- **Button**: `padding: 8px 12px`, `border-radius: 8px`, visible `2px` focus outline (`outline-offset: 2px`). *(TODO: confirm)*
- **Card**: `padding: 16px`, `border: 1px solid var(--border)`, `border-radius: 12px`. *(TODO: confirm)*
- **Input**: `padding: 8px 12px`, `border: 1px solid var(--border)`, `border-radius: 8px`. *(TODO: confirm)*

## Mandatory States
- Every list, table, or async screen must explicitly implement:
  - **Loading** state (skeleton or spinner, no layout shift)
  - **Empty** state (clear message + primary action if applicable)
  - **Error** state (user-safe message + retry action)
