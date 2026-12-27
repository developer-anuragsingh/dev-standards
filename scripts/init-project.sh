#!/usr/bin/env bash
set -euo pipefail

WEB_MODE=0
PROJECT_DIR=""

for arg in "$@"; do
  case "${arg}" in
    --web)
      WEB_MODE=1
      ;;
    *)
      if [ -z "${PROJECT_DIR}" ]; then
        PROJECT_DIR="${arg}"
      else
        echo "Usage: $0 [--web] <path-to-project>"
        exit 1
      fi
      ;;
  esac
done

if [ -z "${PROJECT_DIR}" ]; then
  echo "Usage: $0 [--web] <path-to-project>"
  exit 1
fi

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RULES_DEST="${PROJECT_DIR}/.agents/rules"

mkdir -p "${RULES_DEST}" "${PROJECT_DIR}/.githooks" "${PROJECT_DIR}/.github/workflows" "${PROJECT_DIR}/scripts" "${PROJECT_DIR}/docs" "${PROJECT_DIR}/specs"
cp "${REPO_DIR}/rules/"*.md "${RULES_DEST}/"

if [ ! -f "${PROJECT_DIR}/AGENTS.md" ]; then
  cp "${REPO_DIR}/templates/AGENTS.md" "${PROJECT_DIR}/AGENTS.md"
  echo "Created starter ${PROJECT_DIR}/AGENTS.md"
fi

if [ ! -f "${PROJECT_DIR}/CLAUDE.md" ]; then
  cp "${REPO_DIR}/templates/CLAUDE.md" "${PROJECT_DIR}/CLAUDE.md"
  echo "Created starter ${PROJECT_DIR}/CLAUDE.md"
fi

if [ ! -f "${PROJECT_DIR}/.gitignore" ]; then
  cp "${REPO_DIR}/templates/.gitignore" "${PROJECT_DIR}/.gitignore"
  echo "Created starter ${PROJECT_DIR}/.gitignore"
elif ! grep -qE '(^|/)\.env($|\s)' "${PROJECT_DIR}/.gitignore"; then
  printf '\n# Environment & Secrets\n.env\n.env.*\n!.env.example\n' >> "${PROJECT_DIR}/.gitignore"
  echo "Updated ${PROJECT_DIR}/.gitignore with .env rules"
fi

for doc in DESIGN_SYSTEM.md ARCHITECTURE.md DECISIONS.md; do
  if [ ! -f "${PROJECT_DIR}/docs/${doc}" ]; then
    cp "${REPO_DIR}/templates/docs/${doc}" "${PROJECT_DIR}/docs/${doc}"
    echo "Created starter ${PROJECT_DIR}/docs/${doc}"
  fi
done

if [ ! -f "${PROJECT_DIR}/specs/_TEMPLATE.md" ]; then
  cp "${REPO_DIR}/templates/specs/_TEMPLATE.md" "${PROJECT_DIR}/specs/_TEMPLATE.md"
  echo "Created starter ${PROJECT_DIR}/specs/_TEMPLATE.md"
fi

if [ "${WEB_MODE}" -eq 1 ] || [ -f "${PROJECT_DIR}/package.json" ]; then
  if [ ! -f "${PROJECT_DIR}/e2e/a11y.spec.ts" ]; then
    mkdir -p "${PROJECT_DIR}/e2e"
    cp "${REPO_DIR}/templates/a11y.spec.ts" "${PROJECT_DIR}/e2e/a11y.spec.ts"
    echo "Created starter ${PROJECT_DIR}/e2e/a11y.spec.ts (install with: npm i -D @axe-core/playwright @playwright/test)"
  fi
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
