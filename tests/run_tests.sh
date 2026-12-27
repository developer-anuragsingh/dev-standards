#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PASS_COUNT=0
FAIL_COUNT=0

TMP_ROOT="$(mktemp -d)"
trap 'rm -rf "${TMP_ROOT}"' EXIT

pass() {
  PASS_COUNT=$((PASS_COUNT + 1))
  echo "PASS: $1"
}

fail() {
  FAIL_COUNT=$((FAIL_COUNT + 1))
  echo "FAIL: $1" >&2
}

assert_file() {
  if [ -f "$1" ]; then
    pass "file exists: ${1#"${TMP_ROOT}"/}"
  else
    fail "missing file: $1"
  fi
}

assert_contains() {
  local file="$1"
  local pattern="$2"
  local label="$3"
  if grep -qF -e "${pattern}" "${file}"; then
    pass "${label}"
  else
    fail "${label} (expected '${pattern}' in ${file})"
  fi
}

echo "=== 1. Test init-project.sh on fresh repo ==="
FRESH_DIR="${TMP_ROOT}/fresh-project"
mkdir -p "${FRESH_DIR}"
git -C "${FRESH_DIR}" init -q

bash "${REPO_DIR}/scripts/init-project.sh" "${FRESH_DIR}" > /dev/null

assert_file "${FRESH_DIR}/AGENTS.md"
assert_file "${FRESH_DIR}/CLAUDE.md"
assert_file "${FRESH_DIR}/.gitignore"
assert_file "${FRESH_DIR}/docs/DESIGN_SYSTEM.md"
assert_file "${FRESH_DIR}/docs/ARCHITECTURE.md"
assert_file "${FRESH_DIR}/docs/DECISIONS.md"
assert_file "${FRESH_DIR}/specs/_TEMPLATE.md"
assert_file "${FRESH_DIR}/CHANGELOG.md"
assert_file "${FRESH_DIR}/ROADMAP.md"
assert_file "${FRESH_DIR}/README.md"
assert_file "${FRESH_DIR}/.agents/rules/memory-core.md"
assert_file "${FRESH_DIR}/.githooks/commit-msg"
assert_file "${FRESH_DIR}/.githooks/pre-commit"
assert_file "${FRESH_DIR}/.githooks/pre-push"
assert_file "${FRESH_DIR}/.github/workflows/release-please.yml"
assert_file "${FRESH_DIR}/.github/workflows/docs-sync.yml"
assert_file "${FRESH_DIR}/.github/workflows/delete-merged-branch.yml"
assert_file "${FRESH_DIR}/.github/workflows/pr-lint.yml"
assert_file "${FRESH_DIR}/.github/pull_request_template.md"
assert_file "${FRESH_DIR}/.github/dependabot.yml"
assert_file "${FRESH_DIR}/release-please-config.json"
assert_file "${FRESH_DIR}/.release-please-manifest.json"
assert_file "${FRESH_DIR}/scripts/sync-docs.sh"

if [ -e "${FRESH_DIR}/e2e/a11y.spec.ts" ]; then
  fail "e2e/a11y.spec.ts should not be created for non-web projects without --web or package.json"
else
  pass "e2e/a11y.spec.ts skipped for non-web project"
fi

WEB_DIR="${TMP_ROOT}/web-project"
mkdir -p "${WEB_DIR}"
git -C "${WEB_DIR}" init -q
echo '{"name":"web-app"}' > "${WEB_DIR}/package.json"
bash "${REPO_DIR}/scripts/init-project.sh" "${WEB_DIR}" > /dev/null
assert_file "${WEB_DIR}/e2e/a11y.spec.ts"

if [ -e "${FRESH_DIR}/ui-references" ]; then
  fail "ui-references must never be copied to fresh target project"
else
  pass "ui-references excluded from fresh target project"
fi

HOOKS_PATH="$(git -C "${FRESH_DIR}" config core.hooksPath || true)"
if [ "${HOOKS_PATH}" = ".githooks" ]; then
  pass "git core.hooksPath configured to .githooks"
else
  fail "git core.hooksPath expected .githooks, got '${HOOKS_PATH}'"
fi

assert_contains "${FRESH_DIR}/README.md" "Current version: \`v0.1.0\`" "README AUTO:VERSION populated"
assert_contains "${FRESH_DIR}/README.md" "CHANGELOG.md" "README AUTO:STRUCTURE populated"

echo "=== 2. Test init-project.sh on existing project (preserve + upgrade) ==="
EXIST_DIR="${TMP_ROOT}/existing-project"
mkdir -p "${EXIST_DIR}"
git -C "${EXIST_DIR}" init -q
echo "# My Custom App" > "${EXIST_DIR}/README.md"
echo "# History" > "${EXIST_DIR}/CHANGELOG.md"
echo "# Plans" > "${EXIST_DIR}/ROADMAP.md"
mkdir -p "${EXIST_DIR}/docs" "${EXIST_DIR}/specs"
echo "# Custom Arch" > "${EXIST_DIR}/docs/ARCHITECTURE.md"
echo "# Custom Spec" > "${EXIST_DIR}/specs/_TEMPLATE.md"

bash "${REPO_DIR}/scripts/init-project.sh" "${EXIST_DIR}" > /dev/null

assert_contains "${EXIST_DIR}/docs/ARCHITECTURE.md" "# Custom Arch" "existing docs/ARCHITECTURE.md preserved"
assert_contains "${EXIST_DIR}/specs/_TEMPLATE.md" "# Custom Spec" "existing specs/_TEMPLATE.md preserved"
assert_file "${EXIST_DIR}/docs/DESIGN_SYSTEM.md"
assert_file "${EXIST_DIR}/docs/DECISIONS.md"

assert_contains "${EXIST_DIR}/README.md" "# My Custom App" "existing README content preserved"
assert_contains "${EXIST_DIR}/README.md" "<!-- AUTO:VERSION:START -->" "existing README upgraded with AUTO:VERSION"
assert_contains "${EXIST_DIR}/README.md" "<!-- AUTO:STRUCTURE:START -->" "existing README upgraded with AUTO:STRUCTURE"
assert_contains "${EXIST_DIR}/CHANGELOG.md" "# History" "existing CHANGELOG content preserved"
assert_contains "${EXIST_DIR}/CHANGELOG.md" "## [Unreleased]" "existing CHANGELOG upgraded with [Unreleased]"
assert_contains "${EXIST_DIR}/ROADMAP.md" "# Plans" "existing ROADMAP content preserved"
assert_contains "${EXIST_DIR}/ROADMAP.md" "- [ ]" "existing ROADMAP upgraded with checklist"
assert_file "${EXIST_DIR}/.github/workflows/delete-merged-branch.yml"
assert_file "${EXIST_DIR}/.github/workflows/pr-lint.yml"
assert_file "${EXIST_DIR}/.github/pull_request_template.md"
assert_file "${EXIST_DIR}/.github/dependabot.yml"
assert_contains "${EXIST_DIR}/release-please-config.json" "changelog-sections" "existing project receives optimized release-please-config.json"
assert_contains "${EXIST_DIR}/.github/workflows/release-please.yml" "paths-ignore" "existing project receives optimized release-please.yml"

if [ -e "${EXIST_DIR}/ui-references" ]; then
  fail "ui-references must never be copied to existing target project"
else
  pass "ui-references excluded from existing target project"
fi

if grep -rn "ui-references" "${REPO_DIR}/templates/" "${REPO_DIR}/rules/" "${REPO_DIR}/skills/" >/dev/null 2>&1; then
  if grep -rn "ui-references" "${REPO_DIR}/templates/" "${REPO_DIR}/rules/" >/dev/null 2>&1; then
    fail "templates/ and rules/ must not reference ui-references"
  else
    pass "templates/ and rules/ contain no ui-references references"
  fi
else
  pass "templates/, rules/, and skills/ contain no ui-references references"
fi

echo "=== 3. Test .githooks/commit-msg (Conventional Commits) ==="
MSG_FILE="${TMP_ROOT}/COMMIT_EDITMSG"

echo "added login feature" > "${MSG_FILE}"
if bash "${REPO_DIR}/.githooks/commit-msg" "${MSG_FILE}" 2>/dev/null; then
  fail "commit-msg should reject non-conventional commit"
else
  pass "commit-msg rejects non-conventional commit"
fi

echo "feat(auth): add login feature" > "${MSG_FILE}"
if bash "${REPO_DIR}/.githooks/commit-msg" "${MSG_FILE}"; then
  pass "commit-msg accepts feat(auth): ..."
else
  fail "commit-msg should accept feat(auth): ..."
fi

echo "fix!: breaking bugfix" > "${MSG_FILE}"
if bash "${REPO_DIR}/.githooks/commit-msg" "${MSG_FILE}"; then
  pass "commit-msg accepts fix!: ..."
else
  fail "commit-msg should accept fix!: ..."
fi

echo "Merge pull request #12 from user/feat" > "${MSG_FILE}"
if bash "${REPO_DIR}/.githooks/commit-msg" "${MSG_FILE}"; then
  pass "commit-msg accepts Merge commit"
else
  fail "commit-msg should accept Merge commit"
fi

echo "=== 4. Test .githooks/pre-commit (doc reminder) ==="
cd "${FRESH_DIR}"
echo "console.log(1);" > app.js
git add app.js
PRE_OUT="$(bash "${FRESH_DIR}/.githooks/pre-commit" 2>&1)"
if echo "${PRE_OUT}" | grep -qF "WARNING:"; then
  pass "pre-commit warns when code changes without docs"
else
  fail "pre-commit should warn when code changes without docs"
fi

git add README.md
PRE_OUT_WITH_DOC="$(bash "${FRESH_DIR}/.githooks/pre-commit" 2>&1)"
if echo "${PRE_OUT_WITH_DOC}" | grep -qF "WARNING:"; then
  fail "pre-commit should not warn when README.md is staged"
else
  pass "pre-commit stays quiet when README.md is staged"
fi

git reset -q README.md
git add docs/ARCHITECTURE.md
PRE_OUT_WITH_ARCH="$(bash "${FRESH_DIR}/.githooks/pre-commit" 2>&1)"
if echo "${PRE_OUT_WITH_ARCH}" | grep -qF "WARNING:"; then
  fail "pre-commit should not warn when docs/ARCHITECTURE.md is staged"
else
  pass "pre-commit stays quiet when docs/ARCHITECTURE.md is staged"
fi

echo "SECRET=123" > "${FRESH_DIR}/.env"
git add -f "${FRESH_DIR}/.env"
if bash "${FRESH_DIR}/.githooks/pre-commit" 2>/dev/null; then
  fail "pre-commit should block staged .env file"
else
  pass "pre-commit blocks staged .env file"
fi
git reset -q "${FRESH_DIR}/.env"
rm -f "${FRESH_DIR}/.env"

echo "EXAMPLE=123" > "${FRESH_DIR}/.env.example"
git add "${FRESH_DIR}/.env.example"
if bash "${FRESH_DIR}/.githooks/pre-commit" >/dev/null 2>&1; then
  pass "pre-commit allows .env.example"
else
  fail "pre-commit should allow .env.example"
fi
git reset -q "${FRESH_DIR}/.env.example"

printf -- "-----BEGIN %s PRIVATE KEY-----\nMIIEowIBAAKCAQEA\n-----END %s PRIVATE KEY-----\n" "RSA" "RSA" > "${FRESH_DIR}/leak.txt"
git add "${FRESH_DIR}/leak.txt"
if bash "${FRESH_DIR}/.githooks/pre-commit" 2>/dev/null; then
  fail "pre-commit should block staged private key"
else
  pass "pre-commit blocks staged private key"
fi
git reset -q "${FRESH_DIR}/leak.txt"
rm -f "${FRESH_DIR}/leak.txt"

echo "=== 5. Test .githooks/pre-push (PR-only main branch) ==="
if printf "refs/heads/main 1111 refs/heads/main 0000\n" | bash "${REPO_DIR}/.githooks/pre-push" 2>/dev/null; then
  fail "pre-push should block direct push to main"
else
  pass "pre-push blocks direct push to main"
fi

if printf "refs/heads/master 1111 refs/heads/master 0000\n" | bash "${REPO_DIR}/.githooks/pre-push" 2>/dev/null; then
  fail "pre-push should block direct push to master"
else
  pass "pre-push blocks direct push to master"
fi

if printf "refs/heads/feat/test 1111 refs/heads/feat/test 0000\n" | bash "${REPO_DIR}/.githooks/pre-push"; then
  pass "pre-push allows push to feature branch"
else
  fail "pre-push should allow push to feature branch"
fi

if printf "refs/heads/main 1111 refs/heads/main 0000\n" | ALLOW_DIRECT_PUSH=1 bash "${REPO_DIR}/.githooks/pre-push"; then
  pass "pre-push allows direct push when ALLOW_DIRECT_PUSH=1"
else
  fail "pre-push should allow direct push when ALLOW_DIRECT_PUSH=1"
fi

echo "=== 6. Test scripts/sync-docs.sh (version + roadmap checkbox) ==="
echo '{"." : "1.2.3"}' > "${FRESH_DIR}/.release-please-manifest.json"
cat > "${FRESH_DIR}/ROADMAP.md" <<'EOF'
# Roadmap
- [ ] Implement auth #42
- [ ] Add billing #99
EOF

bash "${FRESH_DIR}/scripts/sync-docs.sh" --repo-dir "${FRESH_DIR}" --close-issue 42

assert_contains "${FRESH_DIR}/README.md" "Current version: \`v1.2.3\`" "sync-docs updates README version"
assert_contains "${FRESH_DIR}/ROADMAP.md" "- [x] Implement auth #42" "sync-docs checks off closed issue #42"
assert_contains "${FRESH_DIR}/ROADMAP.md" "- [ ] Add billing #99" "sync-docs leaves open issue #99 unchecked"

echo "=== 7. Test ui-references Master UI/UX Catalog & sync ==="
cd "${REPO_DIR}"
bash "${REPO_DIR}/scripts/sync-docs.sh" --repo-dir "${REPO_DIR}"

python3 - <<'PYEOF'
import json
from collections import Counter
from pathlib import Path

data = json.loads(Path("ui-references/catalog.json").read_text(encoding="utf-8"))
refs = {r["id"] for r in data["references"]}
comps = data["components"]
assert len(comps) >= 15, "Expected at least 15 component variants from Master UI Rules v1.3"
cats = Counter(c["category"] for c in comps)
assert cats["Toggle & Switch"] >= 4, "Expected multiple Toggle & Switch variants under one category"
assert cats["Button & Action"] >= 3, "Expected multiple Button & Action variants under one category"
assert cats["Navigation & Tabs"] >= 3, "Expected multiple Navigation & Tabs variants under one category"
assert cats["Table & Data"] >= 2, "Expected multiple Table & Data variants under one category"
assert cats["Layout & Visual Polish"] >= 2, "Expected multiple Layout & Visual Polish variants under one category"
for c in comps:
    assert c["referenceId"] in refs, f"Missing referenceId {c['referenceId']}"
    assert c["tags"], f"Missing tags on {c['id']}"
    assert c["previewHtml"], f"Missing previewHtml on {c['id']}"
    assert c["aiPrompt"], f"Missing aiPrompt on {c['id']}"
print("PASS: ui-references/catalog.json schema, grouping, tags, and references valid")
PYEOF

assert_file "${REPO_DIR}/ui-references/catalog.js"
assert_file "${REPO_DIR}/ui-references/README.md"
assert_file "${REPO_DIR}/ui-references/index.html"
assert_contains "${REPO_DIR}/ui-references/README.md" "## Toggle & Switch" "ui-references README groups Toggle & Switch category"
assert_contains "${REPO_DIR}/ui-references/README.md" "## Button & Action" "ui-references README groups Button & Action category"
assert_contains "${REPO_DIR}/ui-references/README.md" "## References" "ui-references README includes numbered References"
assert_contains "${REPO_DIR}/ui-references/index.html" "sandbox" "index.html isolates previews with sandboxed iframe"
assert_contains "${REPO_DIR}/ui-references/index.html" "srcdoc" "index.html renders exact HTML/CSS/JS via srcdoc"
assert_contains "${REPO_DIR}/ui-references/index.html" "Copy Prompt" "index.html includes AI Prompt copy button"

echo "=== 8. Test AGENTS.md line limit & script syntax ==="
AGENTS_LINES="$(wc -l < "${REPO_DIR}/AGENTS.md" | tr -d ' ')"
if [ "${AGENTS_LINES}" -le 150 ]; then
  pass "AGENTS.md is ${AGENTS_LINES} lines (<= 150)"
else
  fail "AGENTS.md exceeds 150 lines (${AGENTS_LINES})"
fi

if bash -n "${REPO_DIR}"/scripts/*.sh "${REPO_DIR}"/.githooks/* "${REPO_DIR}"/tests/run_tests.sh; then
  pass "bash -n syntax check passed for all shell scripts and hooks"
else
  fail "bash -n syntax check failed"
fi

if python3 -m py_compile "${REPO_DIR}/scripts/mine_transcripts.py"; then
  pass "python3 py_compile passed for scripts/mine_transcripts.py"
else
  fail "python3 py_compile failed for scripts/mine_transcripts.py"
fi

echo ""
echo "Summary: ${PASS_COUNT} passed, ${FAIL_COUNT} failed"
if [ "${FAIL_COUNT}" -gt 0 ]; then
  exit 1
fi
