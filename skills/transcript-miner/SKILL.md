---
name: transcript-miner
description: Mine Antigravity session transcripts for repeated errors, user corrections, and inefficiencies, then update deduplicated global-agent-memory rules.
---

# Transcript Miner & Recursive Self-Improvement Skill

Use this skill to audit Antigravity session transcripts (`~/.gemini/antigravity/brain/*/.system_generated/logs/transcript.jsonl`) and promote verified lessons into `/Users/param/Developer/AI/global-agent-memory/rules/`.

## Automated Triggers
1. **Session End / Turn Stop**: `~/.gemini/config/hooks.json` (`Stop` hook) runs `python3 /Users/param/Developer/AI/global-agent-memory/scripts/mine_transcripts.py --mode stop`.
2. **Idle >= 1 Hour**: macOS `LaunchAgent` (`com.param.antigravity-transcript-miner`) runs `--mode idle` every `3600s` to index sessions idle for >= 1 hour and write `/Users/param/Developer/AI/global-agent-memory/reports/idle_digest.md`.

## Manual Deep Audit Workflow
1. Run `python3 /Users/param/Developer/AI/global-agent-memory/scripts/mine_transcripts.py --mode idle --min-idle-sec 0` to refresh `reports/session_signals_index.json`.
2. Review `reports/idle_digest.md` and `reports/session_signals_index.json` (or fan out `run_workflow` with `flash` agents on large batches).
3. Deduplicate findings against `/Users/param/Developer/AI/global-agent-memory/rules/memory-*.md`.
4. Promote:
   - `1` occurrence: skip.
   - `2+` occurrences (universal): add 1–2 lines to `memory-core.md` (`always_on`).
   - `2+` occurrences (domain): add to `memory-backend.md`, `memory-frontend.md`, `memory-ui.md`, or `memory-git.md` (`model_decision`).
   - Repeated non-compliance: enforce via `hooks.json` or git/CI hooks.
5. Commit updates to `/Users/param/Developer/AI/global-agent-memory`.
