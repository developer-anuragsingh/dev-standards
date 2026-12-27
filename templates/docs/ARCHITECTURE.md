# Architecture

> Soft limit: Keep this file <= 200 lines. Reflect actual folders and patterns only.

## Data Flow
`Page / UI -> Service / Client -> API / Backend -> Store / State -> Page / UI` *(TODO: confirm for this project)*

## Folder Responsibilities
- `<pages / routes>`: `<TODO: confirm>`
- `<components>`: `<TODO: confirm>`
- `<services / api>`: `<TODO: confirm>`
- `<store / state>`: `<TODO: confirm>`
- `<utils / lib>`: `<TODO: confirm>`

## State, API & Routing
- **State management**: `<TODO: confirm where client/server state lives>`
- **API calls**: `<TODO: confirm where network/DB calls live>`
- **Routing**: `<TODO: confirm router library and route structure>`

## Data Model / API Shapes
- `<TODO: confirm DB tables/entities if backend exists, or core API response shapes if frontend-only>`

## Security Rules
- Validate and sanitize all untrusted inputs at API/form boundaries.
- Enforce authentication and least-privilege authorization on every protected route/action.
- Store auth tokens in `HttpOnly` secure cookies or platform-secure storage; never expose secrets in client bundles or logs.
- Parameterize all database queries and safely encode rendered output.
