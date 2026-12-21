---
trigger: model_decision
description: Backend, API routes, authentication, authorization, database queries, and security lessons across projects.
---

# Backend & Security Memory

## Adopted Practices
- Enforce authentication and ownership/role authorization on every mutating or sensitive read endpoint—never trust client-supplied IDs or roles alone.
- Validate request payloads with a strict schema at the API boundary before touching the database.
- Use parameterized queries/ORM bindings; never interpolate user input into queries or shell commands.
- Design mutations to be idempotent where retries can happen (e.g., billing, webhooks, exports).
- Return safe, structured error responses without leaking stack traces or internal secrets.

## Mistakes to Avoid
- *(Add project-learned backend/security bugs and their fixes here.)*
