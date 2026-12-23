---
trigger: model_decision
description: "Enforce TDD reproduction, root-cause analysis, and verification whenever a user reports an error or bug."
---

# TDD Bug-Resolution Protocol

Whenever a user reports an error, regression, or unexpected behavior, follow this strict loop. Do not edit application code to "fix" the issue until Phase 1 and Phase 2 are complete.

## 1. Model & Investigation Routing
- Select the strongest available reasoning/debugging capability for root-cause analysis (RCA).
- If a dedicated subagent, CLI, or MCP delegation tool is configured for deep debugging, delegate the RCA pass there; otherwise, explicitly state the RCA findings and recommend switching the active session model/thinking level before proceeding.

## 2. Autonomous Reproduction (Red)
- Reproduce the failure independently using automated commands—never ask the user to manually re-run steps or paste extra logs first.
- Add targeted, temporary or structured console/server logging only as needed to capture state transitions, inputs, and stack traces.
- Write or update a failing automated test (unit, integration, or E2E/browser flow) that mirrors the user's steps and fails on the current bug.
- Record the exact failing output as the baseline.

## 3. Root-Cause Analysis (RCA)
- Isolate the exact trigger, state invariant violated, and blast radius before proposing changes.
- Produce a concise RCA note containing:
  - **Root cause:** exact file/function/condition
  - **Contributing factors:** race conditions, missing validation, env/config drift
  - **Fix scope:** minimal files to touch

## 4. Minimal Fix (Green)
- Implement the smallest, cleanest fix that addresses the RCA without unrelated refactors.
- Clean up noisy temporary debug logs unless they belong in permanent observability.

## 5. Verification & Regression Gate
- Re-run the exact reproduction test, automated suite, and user-flow check to confirm the failure is resolved.
- Run adjacent tests/typechecks/lints to ensure no regressions.
- Report the final status with: reproduction command, before/after test results, RCA summary, and modified files.
