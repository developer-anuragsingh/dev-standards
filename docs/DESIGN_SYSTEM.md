# Design System (`ui-references/index.html`)

Tokens extracted directly from `ui-references/index.html`.

## Colors
- Background (`--bg`): `#f8fafc`
- Surface (`--surface`): `#ffffff`
- Foreground (`--fg`): `#0f172a`
- Muted (`--muted`): `#475569`
- Border (`--border`): `#e2e8f0`
- Accent (`--accent`): `#2563eb`
- Accent soft (`--accent-soft`): `#eff6ff`

## Typography
- Font family: `system-ui, -apple-system, sans-serif`
- Heading (`h1`): `1.5rem` (`24px`)
- Subtitle: `0.95rem`
- Card title: `1.05rem`
- Body line-height: `1.5`
- Meta / ref link: `0.82rem`
- Label: `0.8rem`, `font-weight: 700`, `text-transform: uppercase`
- Tag button: `0.78rem`

## Spacing & Border Radius
- Page max-width: `1120px`, container padding: `20px`
- Controls / card padding: `16px`, gap: `14px` (controls), `16px` (grid), `10px` (card)
- Input / details padding: `8px 12px`
- Border radius: `6px` (`.ref-link`, `.tag-btn`), `8px` (`input[type="search"]`, `select`, `details.inspector`), `12px` (`.controls`, `.card`), `999px` (`.pill`)

## Component Rules
- **Button / Pill (`.pill`)**: `padding: 5px 12px`, `border: 1px solid var(--border)`, `border-radius: 999px`, `outline: 2px solid var(--accent)` with `outline-offset: 2px` on `:focus-visible`.
- **Card (`.card`)**: `background: var(--surface)`, `border: 1px solid var(--border)`, `border-radius: 12px`, `padding: 16px`, flex column with `gap: 10px`.
- **Input (`input[type="search"]`, `select`)**: `padding: 8px 12px`, `border: 1px solid var(--border)`, `border-radius: 8px`.

## Mandatory States
- Every list or catalog view must explicitly handle:
  - **Loading** state *(TODO: confirm if async loading is added; currently static `catalog.js`)*
  - **Empty** state (when search/tag filters match 0 components)
  - **Error** state (safe fallback if catalog data fails to load)
