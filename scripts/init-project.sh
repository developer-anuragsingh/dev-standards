#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Usage: $0 <path-to-project>"
  exit 1
fi

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROJECT_DIR="$1"
RULES_DEST="${PROJECT_DIR}/.agents/rules"

mkdir -p "${RULES_DEST}"
cp "${REPO_DIR}/rules/"*.md "${RULES_DEST}/"

if [ ! -f "${PROJECT_DIR}/AGENTS.md" ]; then
  cp "${REPO_DIR}/templates/AGENTS.md" "${PROJECT_DIR}/AGENTS.md"
  echo "Created starter ${PROJECT_DIR}/AGENTS.md"
fi

if [ ! -f "${PROJECT_DIR}/e2e/a11y.spec.ts" ]; then
  mkdir -p "${PROJECT_DIR}/e2e"
  cp "${REPO_DIR}/templates/a11y.spec.ts" "${PROJECT_DIR}/e2e/a11y.spec.ts"
  echo "Created starter ${PROJECT_DIR}/e2e/a11y.spec.ts (install with: npm i -D @axe-core/playwright @playwright/test)"
fi

echo "Shared rules copied to ${RULES_DEST}"
