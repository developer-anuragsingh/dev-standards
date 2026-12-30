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
if grep -qF "WARNING:" <<< "${PRE_OUT}"; then
  pass "pre-commit warns when code changes without docs"
else
  fail "pre-commit should warn when code changes without docs"
fi

git add README.md
PRE_OUT_WITH_DOC="$(bash "${FRESH_DIR}/.githooks/pre-commit" 2>&1)"
if grep -qF "WARNING:" <<< "${PRE_OUT_WITH_DOC}"; then
  fail "pre-commit should not warn when README.md is staged"
else
  pass "pre-commit stays quiet when README.md is staged"
fi

git reset -q README.md
git add docs/ARCHITECTURE.md
PRE_OUT_WITH_ARCH="$(bash "${FRESH_DIR}/.githooks/pre-commit" 2>&1)"
if grep -qF "WARNING:" <<< "${PRE_OUT_WITH_ARCH}"; then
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

SYNTAX_OK=1
for script in "${REPO_DIR}"/scripts/*.sh "${REPO_DIR}"/.githooks/* "${REPO_DIR}"/tests/run_tests.sh; do
  bash -n "${script}" || SYNTAX_OK=0
done
if [ "${SYNTAX_OK}" -eq 1 ]; then
  pass "bash -n syntax check passed for all shell scripts and hooks"
else
  fail "bash -n syntax check failed"
fi

if python3 -m py_compile "${REPO_DIR}/scripts/mine_transcripts.py"; then
  pass "python3 py_compile passed for scripts/mine_transcripts.py"
else
  fail "python3 py_compile failed for scripts/mine_transcripts.py"
fi

echo "=== 9. Test init-project.sh keeps existing shared files ==="
KEEP_DIR="${TMP_ROOT}/keep-project"
mkdir -p "${KEEP_DIR}/.github/workflows" "${KEEP_DIR}/.githooks"
git -C "${KEEP_DIR}" init -q
git -C "${KEEP_DIR}" config core.hooksPath .husky
echo "# my workflow" > "${KEEP_DIR}/.github/workflows/pr-lint.yml"
echo "# my hook" > "${KEEP_DIR}/.githooks/pre-commit"
bash "${REPO_DIR}/scripts/init-project.sh" "${KEEP_DIR}" > /dev/null
assert_contains "${KEEP_DIR}/.github/workflows/pr-lint.yml" "# my workflow" "existing workflow preserved"
assert_contains "${KEEP_DIR}/.githooks/pre-commit" "# my hook" "existing hook preserved"
if [ "$(git -C "${KEEP_DIR}" config core.hooksPath)" = ".husky" ]; then
  pass "existing core.hooksPath preserved"
else
  fail "existing core.hooksPath was changed"
fi
bash "${REPO_DIR}/scripts/init-project.sh" --force "${KEEP_DIR}" > /dev/null
assert_contains "${KEEP_DIR}/.github/workflows/pr-lint.yml" "PR Title Lint" "--force overwrites workflow"

echo "=== 10. Test pre-commit secret patterns ==="
SECRET_DIR="${TMP_ROOT}/secret-project"
mkdir -p "${SECRET_DIR}"
git -C "${SECRET_DIR}" init -q
FILLER="abcdefghijklmnopqrstuvwxyz0123456789"
# Prefixes are split so this file does not trip the hook itself.
for token in "sk-""ant-${FILLER}" "sk-""proj-${FILLER}" "github_""pat_${FILLER}" "AK""IAABCDEFGHIJKLMNOP"; do
  echo "${token}" > "${SECRET_DIR}/config.txt"
  git -C "${SECRET_DIR}" add config.txt
  OUT="$(cd "${SECRET_DIR}" && bash "${REPO_DIR}/.githooks/pre-commit" 2>&1 || true)"
  if grep -qF "Potential secret" <<< "${OUT}"; then
    pass "pre-commit blocks secret prefix ${token:0:6}"
  else
    fail "pre-commit missed secret prefix ${token:0:6}"
  fi
done

echo "=== 11. Audit regressions ==="
HOOK_DIR="${TMP_ROOT}/hook-project"
mkdir -p "${HOOK_DIR}"
git -C "${HOOK_DIR}" init -q
git -C "${HOOK_DIR}" config user.email t@example.com
git -C "${HOOK_DIR}" config user.name t
is_blocked() {
  local out
  if out="$(cd "${HOOK_DIR}" && bash "${REPO_DIR}/.githooks/pre-commit" 2>&1)"; then
    return 1
  fi
  grep -qE 'Potential secret|Environment file' <<< "${out}"
}
hook_blocks() {
  if is_blocked; then
    pass "pre-commit blocks: $1"
  else
    fail "pre-commit missed: $1"
  fi
  git -C "${HOOK_DIR}" rm -r -q -f --cached . > /dev/null 2>&1 || true
}
TOKEN="gh""p_${FILLER}"
{ echo "${TOKEN}"; head -c 300000 /dev/zero | tr '\0' 'a' | fold -w 80; } > "${HOOK_DIR}/big.txt"
git -C "${HOOK_DIR}" add big.txt
hook_blocks "token at the top of a large file"
echo "${TOKEN}" > "${HOOK_DIR}/café notes.txt"
git -C "${HOOK_DIR}" add "café notes.txt"
hook_blocks "non-ASCII filename"
for token in "${TOKEN}" "gh""o_${FILLER}" "AS""IAABCDEFGHIJKLMNOP" "xox""b-${FILLER}" "glp""at-${FILLER}"; do
  echo "${token}" > "${HOOK_DIR}/token.txt"
  git -C "${HOOK_DIR}" add token.txt
  hook_blocks "prefix ${token:0:5}"
done
echo "SAFE=1" > "${HOOK_DIR}/settings.txt"
git -C "${HOOK_DIR}" add settings.txt
git -C "${HOOK_DIR}" commit -q -m "chore: seed"
git -C "${HOOK_DIR}" mv settings.txt .env
if is_blocked; then
  pass "pre-commit blocks rename to .env"
else
  fail "pre-commit missed rename to .env"
fi

SYNC_DIR="${TMP_ROOT}/sync-project"
mkdir -p "${SYNC_DIR}"
printf '%s\n' "<!-- AUTO:VERSION:START -->" "old" "<!-- AUTO:VERSION:END --> " "keep me" > "${SYNC_DIR}/README.md"
printf '%s\n' "- [ ] four (#4)" "- [ ] forty-two (#42)" > "${SYNC_DIR}/ROADMAP.md"
bash "${REPO_DIR}/scripts/sync-docs.sh" --repo-dir "${SYNC_DIR}" --close-issue 4 > /dev/null 2>&1
assert_contains "${SYNC_DIR}/README.md" "keep me" "malformed marker leaves README content"
assert_contains "${SYNC_DIR}/ROADMAP.md" "- [x] four (#4)" "issue 4 ticked"
assert_contains "${SYNC_DIR}/ROADMAP.md" "- [ ] forty-two (#42)" "issue 42 not ticked by issue 4"

OWN_DIR="${TMP_ROOT}/own-hooks-project"
mkdir -p "${OWN_DIR}/.github/workflows"
git -C "${OWN_DIR}" init -q
echo "# mine" > "${OWN_DIR}/.git/hooks/pre-commit"
echo "# mine" > "${OWN_DIR}/AGENTS.md"
echo 'BODY="${{ github.event.pull_request.body }}"' > "${OWN_DIR}/.github/workflows/docs-sync.yml"
OUT="$(bash "${REPO_DIR}/scripts/init-project.sh" "${OWN_DIR}" 2>&1)"
if [ -z "$(git -C "${OWN_DIR}" config core.hooksPath || true)" ]; then
  pass "own .git/hooks stay active"
else
  fail "own .git/hooks were disabled"
fi
case "${OUT}" in
  *"SECURITY WARNING"*) pass "old vulnerable docs-sync.yml reported" ;;
  *) fail "old vulnerable docs-sync.yml not reported" ;;
esac
bash "${REPO_DIR}/scripts/init-project.sh" --force "${OWN_DIR}" > /dev/null
assert_contains "${OWN_DIR}/AGENTS.md" "# mine" "--force keeps AGENTS.md"
assert_contains "${OWN_DIR}/.release-please-manifest.json" "0.1.0" "new project starts at 0.1.0"

if (cd "${TMP_ROOT}" && bash "${REPO_DIR}/scripts/init-project.sh" --froce > /dev/null 2>&1); then
  fail "unknown flag accepted"
else
  pass "unknown flag rejected"
fi

if [ -n "$(grep -rhE '\$\{\{[^}]*(\.body|\.title|head\.ref|head_ref|\.label)' "${REPO_DIR}/.github/workflows" | grep -vE '^[[:space:]]+[A-Z_]+: \$\{\{' || true)" ]; then
  fail "workflow interpolates free-text event data outside env:"
else
  pass "workflows pass free-text event data only through env:"
fi

echo "=== 12. CI secret scan and pinned actions ==="
assert_file "${FRESH_DIR}/.github/workflows/secret-scan.yml"
git -C "${HOOK_DIR}" rm -r -q -f --cached . > /dev/null 2>&1 || true
git -C "${HOOK_DIR}" reset -q
echo "${TOKEN}" > "${HOOK_DIR}/leak.txt"
git -C "${HOOK_DIR}" add leak.txt
git -C "${HOOK_DIR}" commit -q -m "chore: leak"
if (cd "${HOOK_DIR}" && bash "${REPO_DIR}/scripts/scan-secrets.sh" --all > /dev/null 2>&1); then
  fail "--all missed a committed secret"
else
  pass "--all finds a committed secret"
fi
if (cd "${REPO_DIR}" && bash scripts/scan-secrets.sh --all > /dev/null 2>&1); then
  pass "--all is clean on this repository"
else
  fail "--all reports a secret in this repository"
fi
if [ -n "$(grep -rhE '^[[:space:]]*(- )?uses:' "${REPO_DIR}/.github/workflows" | grep -vE '@[0-9a-f]{40}( |$)' || true)" ]; then
  fail "workflow action not pinned to a commit SHA"
else
  pass "workflow actions are pinned to commit SHAs"
fi

echo "=== 13. Second audit regressions ==="
SCAN="${REPO_DIR}/scripts/scan-secrets.sh"
assert_file "${FRESH_DIR}/scripts/scan-secrets.sh"
assert_contains "${REPO_DIR}/.github/workflows/secret-scan.yml" "run: bash scripts/scan-secrets.sh --all" "CI runs the scanner"
assert_contains "${REPO_DIR}/.github/workflows/delete-merged-branch.yml" 'refs/heads/${REF}' "branch name is encoded before delete"

mkdir -p "${TMP_ROOT}/not-a-repo"
if (cd "${TMP_ROOT}/not-a-repo" && GIT_CEILING_DIRECTORIES="${TMP_ROOT}" bash "${SCAN}" --all > /dev/null 2>&1); then
  fail "scan passed outside a git repository"
else
  pass "scan fails when git fails"
fi

git -C "${HOOK_DIR}" rm -r -q -f --cached . > /dev/null 2>&1 || true
echo "gh""s_12345_${FILLER:0:10}.${FILLER}.${FILLER}" > "${HOOK_DIR}/app.txt"
git -C "${HOOK_DIR}" add app.txt
hook_blocks "installation token with JWT body"
echo "/static/tas""k-0123456789abcdef0123456789.js" > "${HOOK_DIR}/asset.txt"
echo "x" > "${HOOK_DIR}/-n"
git -C "${HOOK_DIR}" add -- asset.txt -n
if (cd "${HOOK_DIR}" && bash "${SCAN}" > /dev/null 2>&1); then
  pass "no false positive on task- names or option-like filenames"
else
  fail "false positive on task- names or option-like filenames"
fi

mkdir -p "${HOOK_DIR}/sub"
echo "${TOKEN}" > "${HOOK_DIR}/root.txt"
git -C "${HOOK_DIR}" add root.txt
if (cd "${HOOK_DIR}/sub" && bash "${SCAN}" --all > /dev/null 2>&1); then
  fail "scan from a subdirectory missed a secret"
else
  pass "scan from a subdirectory covers the whole repository"
fi
git -C "${HOOK_DIR}" rm -r -q -f --cached . > /dev/null 2>&1 || true
git -C "${HOOK_DIR}" add root.txt
echo "root.txt" > "${HOOK_DIR}/.secretscanignore"
if (cd "${HOOK_DIR}" && bash "${SCAN}" > /dev/null 2>&1); then
  pass ".secretscanignore skips listed paths"
else
  fail ".secretscanignore not honoured"
fi
rm -f "${HOOK_DIR}/.secretscanignore"
git -C "${HOOK_DIR}" rm -r -q -f --cached . > /dev/null 2>&1 || true

LINK_BLOB="$(echo target | git -C "${HOOK_DIR}" hash-object -w --stdin)"
git -C "${HOOK_DIR}" update-index --add --cacheinfo "120000,${LINK_BLOB},link"
git -C "${HOOK_DIR}" commit -q -m "chore: link"
FILE_BLOB="$(echo "${TOKEN}" | git -C "${HOOK_DIR}" hash-object -w --stdin)"
git -C "${HOOK_DIR}" update-index --add --cacheinfo "100644,${FILE_BLOB},link"
hook_blocks "secret added by a type change"

FORCE_DIR="${TMP_ROOT}/force-project"
mkdir -p "${FORCE_DIR}/.githooks"
git -C "${FORCE_DIR}" init -q
git -C "${FORCE_DIR}" config core.hooksPath .husky
echo "# my hook" > "${FORCE_DIR}/.githooks/pre-commit"
OUT="$(bash "${REPO_DIR}/scripts/init-project.sh" "${FORCE_DIR}" 2>&1)"
if grep -qF "Kept 1 existing file" <<< "${OUT}"; then pass "kept files are listed"; else fail "kept files not listed"; fi
bash "${REPO_DIR}/scripts/init-project.sh" --force "${FORCE_DIR}" > /dev/null
assert_contains "${FORCE_DIR}/.githooks/pre-commit" "scan-secrets.sh" "--force updates the hook"
if [ "$(git -C "${FORCE_DIR}" config core.hooksPath)" = ".githooks" ]; then
  pass "--force switches core.hooksPath"
else
  fail "--force did not switch core.hooksPath"
fi

SYNC_HOME="${TMP_ROOT}/sync-home"
mkdir -p "${SYNC_HOME}/.gemini/config/rules"
echo "# own rule" > "${SYNC_HOME}/.gemini/config/rules/memory-core.md"
HOME="${SYNC_HOME}" bash "${REPO_DIR}/scripts/sync-global.sh" > /dev/null
HOME="${SYNC_HOME}" bash "${REPO_DIR}/scripts/sync-global.sh" > /dev/null
if grep -rqF "# own rule" "${SYNC_HOME}/.gemini/config/backup"; then
  pass "sync-global backs up an own rule"
else
  fail "sync-global lost an own rule"
fi
if [ -e "${SYNC_HOME}/.gemini/config/skills/project-workflow/project-workflow" ]; then
  fail "sync-global nested a skill inside itself"
else
  pass "sync-global is safe to run twice"
fi

if git -C "${REPO_DIR}" grep -qF "/Users/""param" -- . ; then
  fail "hardcoded personal path in tracked files"
else
  pass "no hardcoded personal paths"
fi

echo ""
echo "Summary: ${PASS_COUNT} passed, ${FAIL_COUNT} failed"
if [ "${FAIL_COUNT}" -gt 0 ]; then
  exit 1
fi
