#!/usr/bin/env bash
set -euo pipefail

# Deterministic (zero-AI) doc-sync script for README.md and ROADMAP.md.
# Usage:
#   scripts/sync-docs.sh [--repo-dir DIR] [--close-issue NUM]...

REPO_DIR="$(pwd)"
CLOSE_ISSUES=()

while [ "$#" -gt 0 ]; do
  case "$1" in
    --repo-dir)
      REPO_DIR="$2"
      shift 2
      ;;
    --close-issue)
      CLOSE_ISSUES+=("$2")
      shift 2
      ;;
    *)
      echo "Unknown argument: $1" >&2
      exit 1
      ;;
  esac
done

cd "${REPO_DIR}"

# 1. Determine current version from .release-please-manifest.json if present
VERSION="0.0.0"
if [ -f ".release-please-manifest.json" ]; then
  PARSED_VER="$(grep -oE '"[0-9]+\.[0-9]+\.[0-9]+(-[a-zA-Z0-9.]+)?"' .release-please-manifest.json | head -n 1 | tr -d '"' || true)"
  if [ -n "${PARSED_VER}" ]; then
    VERSION="${PARSED_VER}"
  fi
fi

# 2. Build deterministic directory listing (top-level + 1 level deep, excluding .git/node_modules)
build_structure_block() {
  echo '```text'
  find . -maxdepth 2 \
    -not -path '*/.git*' \
    -not -path '*/node_modules*' \
    -not -path '*/.venv*' \
    -not -path '.' \
    | sed 's|^\./||' \
    | sort
  echo '```'
}

# Replace content between <!-- AUTO:TAG:START --> and <!-- AUTO:TAG:END -->
replace_auto_block() {
  local file="$1"
  local tag="$2"
  local content="$3"
  local start_marker="<!-- AUTO:${tag}:START -->"
  local end_marker="<!-- AUTO:${tag}:END -->"

  if ! grep -qF "${start_marker}" "${file}" || ! grep -qF "${end_marker}" "${file}"; then
    return 0
  fi

  local tmp_file repl_file
  tmp_file="$(mktemp)"
  repl_file="$(mktemp)"
  printf '%s\n' "${content}" > "${repl_file}"
  awk -v start="${start_marker}" -v end="${end_marker}" -v rfile="${repl_file}" '
    $0 == start {
      print
      while ((getline line < rfile) > 0) print line
      close(rfile)
      in_block = 1
      next
    }
    $0 == end {
      in_block = 0
      print
      next
    }
    !in_block { print }
  ' "${file}" > "${tmp_file}"
  rm -f "${repl_file}"
  mv "${tmp_file}" "${file}"
}

if [ -f "README.md" ]; then
  replace_auto_block "README.md" "VERSION" "Current version: \`v${VERSION}\` ([CHANGELOG.md](./CHANGELOG.md))"
  STRUCT_CONTENT="$(build_structure_block)"
  replace_auto_block "README.md" "STRUCTURE" "${STRUCT_CONTENT}"
fi

# 3. Mark ROADMAP.md checkboxes done for any closed issue numbers (#123)
if [ -f "ROADMAP.md" ] && [ "${#CLOSE_ISSUES[@]}" -gt 0 ]; then
  for issue_num in "${CLOSE_ISSUES[@]}"; do
    tmp_rm="$(mktemp)"
    awk -v num="#${issue_num}" '
      /^- \[ \]/ && index($0, num) > 0 {
        sub(/^- \[ \]/, "- [x]")
      }
      { print }
    ' "ROADMAP.md" > "${tmp_rm}"
    mv "${tmp_rm}" "ROADMAP.md"
  done
fi
