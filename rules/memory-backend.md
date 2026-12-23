---
trigger: model_decision
description: Backend, API routes, authentication, authorization, database queries, and security lessons across projects.
---

# Backend & Security Memory

## Adopted Practices
- Enforce authentication and ownership/role authorization on every mutating or sensitive read endpoint—never trust client-supplied IDs or roles alone.
- Validate request payloads and nested object schemas at the API/rules boundary before writing to the database.
- Use parameterized queries/ORM bindings; never interpolate user input into queries or shell commands.
- Design mutations to be idempotent where retries can happen (e.g., billing, webhooks, exports), and chunk large batch imports.
- Return safe, structured error responses without leaking stack traces or internal secrets.
- Back security rules and auth guards with automated emulator/unit tests.

## Mistakes to Avoid
- **Overwriting immutable audit fields on merge/import**: Explicitly guard `createdAt` (and similar immutable metadata) during JSON merge or update operations.
- **Security rules expression-limit overflow**: Deduplicate auth/helper checks in rules (e.g., Firestore's 1,000-expression limit) and verify `Set.hasAny`/field-level checks with emulator tests.
- **Firestore rules / payload drift**: Whenever adding or modifying collections, nested fields, or array/payload limits, update `firestore.rules` alongside client/service writes and pass `npm run test:rules` with multi-item and boundary fixtures before shipping.
