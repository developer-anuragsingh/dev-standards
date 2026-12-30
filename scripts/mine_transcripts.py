#!/usr/bin/env python3
"""Incremental Antigravity transcript miner for recursive self-improvement.

Modes:
- --mode stop: Called by Antigravity Stop hook (reads stdin JSON, writes {} to stdout).
- --mode idle: Called hourly by LaunchAgent or manually; mines sessions idle >= 1h.
"""

import argparse
import glob
import json
import os
import re
import sys
import time
from collections import Counter
from datetime import datetime, timezone

BRAIN_DIR = os.path.expanduser("~/.gemini/antigravity/brain")
REPO_DIR = os.path.dirname(os.path.dirname(os.path.realpath(__file__)))
REPORTS_DIR = os.path.join(REPO_DIR, "reports")
INDEX_PATH = os.path.join(REPORTS_DIR, "session_signals_index.json")
DIGEST_PATH = os.path.join(REPORTS_DIR, "idle_digest.md")

USER_REQ_RE = re.compile(r"<USER_REQUEST>\s*(.*?)\s*</USER_REQUEST>", re.DOTALL)
EXIT_CODE_RE = re.compile(r"Command exited with code (\d+)")
IDLE_THRESHOLD_SEC = 3600


def extract_session(path: str) -> dict:
    sid = os.path.normpath(path).split(os.sep)[-4]
    user_inputs = []
    errors = []
    cmd_failures = []
    read_calls = Counter()
    edit_calls = Counter()
    total_steps = 0
    last_tool_calls = []

    with open(path, "r", encoding="utf-8", errors="replace") as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            try:
                d = json.loads(line)
            except Exception:
                continue
            total_steps += 1
            t = d.get("type")
            st = d.get("status")
            content = d.get("content") or ""

            if t == "USER_INPUT":
                m = USER_REQ_RE.search(content)
                txt = m.group(1).strip() if m else content[:300].strip()
                user_inputs.append(txt[:300])
            elif t == "PLANNER_RESPONSE":
                tcs = d.get("tool_calls") or []
                last_tool_calls = tcs
                for tc in tcs:
                    name = tc.get("name", "")
                    args = tc.get("args") or {}
                    if name == "read_file" and args.get("Path"):
                        read_calls[os.path.basename(args["Path"])] += 1
                    elif name == "edit_file" and args.get("Path"):
                        edit_calls[os.path.basename(args["Path"])] += 1
            elif t == "GENERIC":
                if st == "ERROR":
                    errors.append({
                        "step": d.get("step_index"),
                        "error": content[:250],
                    })
                else:
                    m = EXIT_CODE_RE.search(content)
                    if m and m.group(1) != "0":
                        cmd = ""
                        for tc in last_tool_calls:
                            if tc.get("name") == "run_command":
                                cmd = (tc.get("args") or {}).get("CommandLine", "")[:120]
                        cmd_failures.append({"code": m.group(1), "cmd": cmd})

    return {
        "session_id": sid,
        "mtime": os.path.getmtime(path),
        "total_steps": total_steps,
        "error_count": len(errors),
        "cmd_failure_count": len(cmd_failures),
        "repeated_reads_3plus": {k: v for k, v in read_calls.items() if v >= 3},
        "heavy_edits_4plus": {k: v for k, v in edit_calls.items() if v >= 4},
        "errors": errors[:5],
        "cmd_failures": cmd_failures[:5],
        "user_inputs_tail": user_inputs[-5:],
    }


def load_index() -> dict:
    if os.path.exists(INDEX_PATH):
        try:
            with open(INDEX_PATH, "r", encoding="utf-8") as f:
                return json.load(f)
        except Exception:
            pass
    return {}


def save_index(index: dict) -> None:
    os.makedirs(REPORTS_DIR, exist_ok=True)
    with open(INDEX_PATH, "w", encoding="utf-8") as f:
        json.dump(index, f, indent=2, ensure_ascii=False)


def write_digest(index: dict, updated_ids: list[str]) -> None:
    if not updated_ids:
        return
    os.makedirs(REPORTS_DIR, exist_ok=True)
    now_str = datetime.now(timezone.utc).strftime("%Y-%m-%d %H:%M UTC")
    flagged = [
        index[sid]
        for sid in updated_ids
        if index[sid]["error_count"] > 0
        or index[sid]["cmd_failure_count"] >= 2
        or index[sid]["repeated_reads_3plus"]
    ]
    lines = [
        f"# Idle & Session-End Mining Digest ({now_str})",
        "",
        f"- Newly mined sessions: {len(updated_ids)}",
        f"- Sessions with errors/churn signals: {len(flagged)}",
        "",
    ]
    for s in flagged[:15]:
        lines.append(
            f"- `{s['session_id']}`: steps={s['total_steps']}, "
            f"errors={s['error_count']}, cmd_failures={s['cmd_failure_count']}, "
            f"repeated_reads={list(s['repeated_reads_3plus'].keys())[:3]}"
        )
    with open(DIGEST_PATH, "w", encoding="utf-8") as f:
        f.write("\n".join(lines) + "\n")


def run_stop_mode() -> None:
    raw = sys.stdin.read().strip()
    payload = {}
    if raw:
        try:
            payload = json.loads(raw)
        except Exception:
            payload = {}

    tpath = payload.get("transcriptPath") or ""
    cid = payload.get("conversationId") or ""
    if (not tpath or not os.path.exists(tpath)) and cid:
        candidate = os.path.join(BRAIN_DIR, cid, ".system_generated", "logs", "transcript.jsonl")
        if os.path.exists(candidate):
            tpath = candidate

    if tpath and os.path.exists(tpath):
        index = load_index()
        mtime = os.path.getmtime(tpath)
        sid = os.path.normpath(tpath).split(os.sep)[-4]
        prev = index.get(sid)
        if not prev or mtime > prev.get("mtime", 0):
            index[sid] = extract_session(tpath)
            save_index(index)
            write_digest(index, [sid])

    print("{}")


def run_idle_mode(min_idle_sec: int) -> None:
    now = time.time()
    index = load_index()
    updated = []
    paths = sorted(glob.glob(f"{BRAIN_DIR}/*/.system_generated/logs/transcript.jsonl"))
    for p in paths:
        mtime = os.path.getmtime(p)
        if now - mtime < min_idle_sec:
            continue
        sid = os.path.normpath(p).split(os.sep)[-4]
        prev = index.get(sid)
        if not prev or mtime > prev.get("mtime", 0):
            index[sid] = extract_session(p)
            updated.append(sid)

    if updated:
        save_index(index)
        write_digest(index, updated)


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--mode", choices=["stop", "idle"], default="idle")
    parser.add_argument("--min-idle-sec", type=int, default=IDLE_THRESHOLD_SEC)
    args = parser.parse_args()

    if args.mode == "stop":
        run_stop_mode()
    else:
        run_idle_mode(args.min_idle_sec)


if __name__ == "__main__":
    main()
