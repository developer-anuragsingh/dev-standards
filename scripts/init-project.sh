#!/usr/bin/env bash
set -euo pipefail

WEB_MODE=0
FORCE=0
PROJECT_DIR=""

for arg in "$@"; do
  case "${arg}" in
    --web)
      WEB_MODE=1
      ;;
    --force)
      FORCE=1
      ;;
    -*)
      echo "Usage: $0 [--web] [--force] <path-to-project>"
      exit 1
      ;;
    *)
      if [ -z "${PROJECT_DIR}" ]; then
        PROJECT_DIR="${arg}"
      else
        echo "Usage: $0 [--web] [--force] <path-to-project>"
        exit 1
      fi
      ;;
  esac
done

if [ -z "${PROJECT_DIR}" ]; then
  echo "Usage: $0 [--web] [--force] <path-to-project>"
  exit 1
fi

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RULES_DEST="${PROJECT_DIR}/.agents/rules"

mkdir -p "${RULES_DEST}" "${PROJECT_DIR}/.githooks" "${PROJECT_DIR}/.github/workflows" "${PROJECT_DIR}/scripts" "${PROJECT_DIR}/docs" "${PROJECT_DIR}/specs"
KEPT=()

# Copy a shared file only when the destination is missing, unless --force is given.
install_file() {
  local src="$1" dest="$2"
  if [ -e "${dest}" ] && [ "${FORCE}" -ne 1 ]; then
    if ! cmp -s "${src}" "${dest}"; then
      KEPT+=("${dest}")
    fi
    return 0
  fi
  cp "${src}" "${dest}"
}

for rule in "${REPO_DIR}/rules/"*.md; do
  install_file "${rule}" "${RULES_DEST}/$(basename "${rule}")"
done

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
for hook in "${REPO_DIR}/.githooks/"*; do
  dest="${PROJECT_DIR}/.githooks/$(basename "${hook}")"
  if [ ! -e "${dest}" ] || [ "${FORCE}" -eq 1 ]; then
    install_file "${hook}" "${dest}"
    chmod +x "${dest}"
  else
    install_file "${hook}" "${dest}"
  fi
done
# .git is a file in worktrees and submodules, so test for existence, not for a directory.
if [ -e "${PROJECT_DIR}/.git" ]; then
  CURRENT_HOOKS="$(git -C "${PROJECT_DIR}" config core.hooksPath || true)"
  OWN_HOOKS="$(cd "${PROJECT_DIR}" && find "$(git rev-parse --git-common-dir)/hooks" \( -type f -o -type l \) ! -name '*.sample' 2>/dev/null || true)"
  if [ "${FORCE}" -eq 1 ] || { [ -z "${CURRENT_HOOKS}" ] && [ -z "${OWN_HOOKS}" ]; }; then
    if [ -n "${CURRENT_HOOKS}" ] && [ "${CURRENT_HOOKS}" != ".githooks" ]; then
      echo "Replacing core.hooksPath '${CURRENT_HOOKS}' with .githooks"
    fi
    if [ -n "${OWN_HOOKS}" ]; then
      echo "Hooks in .git/hooks are no longer run because core.hooksPath is now .githooks"
    fi
    git -C "${PROJECT_DIR}" config core.hooksPath .githooks || true
    if [ "$(git -C "${PROJECT_DIR}" config core.filemode || true)" = "false" ]; then
      echo "Note: after 'git add', run 'git update-index --chmod=+x .githooks/*' so Linux/macOS clones can run the hooks."
    fi
  elif [ "${CURRENT_HOOKS}" != ".githooks" ]; then
    echo "Kept existing Git hooks; .githooks is not active (use --force to switch)"
  fi
fi

# Install the secret scanner used by the pre-commit hook and CI
install_file "${REPO_DIR}/scripts/scan-secrets.sh" "${PROJECT_DIR}/scripts/scan-secrets.sh"

# Install deterministic doc-sync script & GitHub Actions workflows
if [ ! -e "${PROJECT_DIR}/scripts/sync-docs.sh" ] || [ "${FORCE}" -eq 1 ]; then
  install_file "${REPO_DIR}/scripts/sync-docs.sh" "${PROJECT_DIR}/scripts/sync-docs.sh"
  chmod +x "${PROJECT_DIR}/scripts/sync-docs.sh"
else
  install_file "${REPO_DIR}/scripts/sync-docs.sh" "${PROJECT_DIR}/scripts/sync-docs.sh"
fi

for shared in \
  release-please-config.json \
  .github/workflows/release-please.yml \
  .github/workflows/docs-sync.yml \
  .github/workflows/delete-merged-branch.yml \
  .github/workflows/pr-lint.yml \
  .github/workflows/secret-scan.yml \
  .github/pull_request_template.md; do
  install_file "${REPO_DIR}/${shared}" "${PROJECT_DIR}/${shared}"
done

if [ ! -f "${PROJECT_DIR}/.release-please-manifest.json" ]; then
  cp "${REPO_DIR}/templates/.release-please-manifest.json" "${PROJECT_DIR}/.release-please-manifest.json"
fi
if [ ! -f "${PROJECT_DIR}/.github/dependabot.yml" ]; then
  cp "${REPO_DIR}/.github/dependabot.yml" "${PROJECT_DIR}/.github/dependabot.yml"
fi

# Populate README AUTO markers immediately
bash "${REPO_DIR}/scripts/sync-docs.sh" --repo-dir "${PROJECT_DIR}"

if [ "${#KEPT[@]}" -gt 0 ]; then
  echo "Kept ${#KEPT[@]} existing file(s) that differ from dev-standards (use --force to overwrite):"
  printf '  %s\n' "${KEPT[@]}"
fi
if grep -qF 'BODY="${{ github.event.pull_request.body }}"' "${PROJECT_DIR}/.github/workflows/docs-sync.yml" 2>/dev/null; then
  echo "SECURITY WARNING: ${PROJECT_DIR}/.github/workflows/docs-sync.yml allows shell injection through the PR body." >&2
  echo "  Replace it with ${REPO_DIR}/.github/workflows/docs-sync.yml" >&2
fi

echo "Shared rules, docs, hooks, and workflows synced to ${PROJECT_DIR}"
