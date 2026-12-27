#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Usage: $0 <path-to-project>"
  exit 1
fi

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROJECT_DIR="$1"
RULES_DEST="${PROJECT_DIR}/.agents/rules"

mkdir -p "${RULES_DEST}" "${PROJECT_DIR}/.githooks" "${PROJECT_DIR}/.github/workflows" "${PROJECT_DIR}/scripts"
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

# Standardize CHANGELOG.md
if [ ! -f "${PROJECT_DIR}/CHANGELOG.md" ]; then
  cp "${REPO_DIR}/templates/CHANGELOG.md" "${PROJECT_DIR}/CHANGELOG.md"
  echo "Created ${PROJECT_DIR}/CHANGELOG.md"
elif ! grep -qF "## [Unreleased]" "${PROJECT_DIR}/CHANGELOG.md"; then
  printf '\n## [Unreleased]\n' >> "${PROJECT_DIR}/CHANGELOG.md"
  echo "Updated ${PROJECT_DIR}/CHANGELOG.md with [Unreleased] section"
fi

# Standardize ROADMAP.md
if [ ! -f "${PROJECT_DIR}/ROADMAP.md" ]; then
  cp "${REPO_DIR}/templates/ROADMAP.md" "${PROJECT_DIR}/ROADMAP.md"
  echo "Created ${PROJECT_DIR}/ROADMAP.md"
elif ! grep -qE '^- \[[ x]\] ' "${PROJECT_DIR}/ROADMAP.md"; then
  cat >> "${PROJECT_DIR}/ROADMAP.md" <<'EOF'

## Now
- [ ] Align project milestones with automated roadmap tracking
EOF
  echo "Updated ${PROJECT_DIR}/ROADMAP.md with checklist tracking"
fi

# Standardize README.md (preserve existing content, ensure AUTO markers exist)
if [ ! -f "${PROJECT_DIR}/README.md" ]; then
  cp "${REPO_DIR}/templates/README.md" "${PROJECT_DIR}/README.md"
  echo "Created ${PROJECT_DIR}/README.md"
else
  if ! grep -qF "<!-- AUTO:VERSION:START -->" "${PROJECT_DIR}/README.md"; then
    cat >> "${PROJECT_DIR}/README.md" <<'EOF'

## Version & Changelog
<!-- AUTO:VERSION:START -->
Current version: `v0.1.0` ([CHANGELOG.md](./CHANGELOG.md))
<!-- AUTO:VERSION:END -->
EOF
    echo "Added AUTO:VERSION markers to ${PROJECT_DIR}/README.md"
  fi
  if ! grep -qF "<!-- AUTO:STRUCTURE:START -->" "${PROJECT_DIR}/README.md"; then
    cat >> "${PROJECT_DIR}/README.md" <<'EOF'

## Project Structure
<!-- AUTO:STRUCTURE:START -->
```text
.
```
<!-- AUTO:STRUCTURE:END -->
EOF
    echo "Added AUTO:STRUCTURE markers to ${PROJECT_DIR}/README.md"
  fi
fi

# Install local Git hooks (Conventional Commits, doc-sync reminder, PR-only push guard)
cp "${REPO_DIR}/.githooks/"* "${PROJECT_DIR}/.githooks/"
chmod +x "${PROJECT_DIR}/.githooks/"*
if [ -d "${PROJECT_DIR}/.git" ]; then
  git -C "${PROJECT_DIR}" config core.hooksPath .githooks || true
fi

# Install deterministic doc-sync script & GitHub Actions workflows
cp "${REPO_DIR}/scripts/sync-docs.sh" "${PROJECT_DIR}/scripts/sync-docs.sh"
chmod +x "${PROJECT_DIR}/scripts/sync-docs.sh"

cp "${REPO_DIR}/release-please-config.json" "${PROJECT_DIR}/release-please-config.json"
if [ ! -f "${PROJECT_DIR}/.release-please-manifest.json" ]; then
  cp "${REPO_DIR}/.release-please-manifest.json" "${PROJECT_DIR}/.release-please-manifest.json"
fi

cp "${REPO_DIR}/.github/workflows/release-please.yml" "${PROJECT_DIR}/.github/workflows/release-please.yml"
cp "${REPO_DIR}/.github/workflows/docs-sync.yml" "${PROJECT_DIR}/.github/workflows/docs-sync.yml"
cp "${REPO_DIR}/.github/workflows/delete-merged-branch.yml" "${PROJECT_DIR}/.github/workflows/delete-merged-branch.yml"
cp "${REPO_DIR}/.github/workflows/pr-lint.yml" "${PROJECT_DIR}/.github/workflows/pr-lint.yml"
cp "${REPO_DIR}/.github/pull_request_template.md" "${PROJECT_DIR}/.github/pull_request_template.md"
if [ ! -f "${PROJECT_DIR}/.github/dependabot.yml" ]; then
  cp "${REPO_DIR}/.github/dependabot.yml" "${PROJECT_DIR}/.github/dependabot.yml"
fi

# Populate README AUTO markers immediately
bash "${PROJECT_DIR}/scripts/sync-docs.sh" --repo-dir "${PROJECT_DIR}"

echo "Shared rules, docs, hooks, and workflows synced to ${PROJECT_DIR}"
