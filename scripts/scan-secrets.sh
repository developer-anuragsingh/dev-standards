#!/usr/bin/env bash
# Block env files and known secret formats. Default: staged files. --all: every tracked file (CI).
# Paths listed in .secretscanignore (one glob per line) are skipped.
set -euo pipefail

SCAN_ALL=0
case "${1:-}" in
  --all) SCAN_ALL=1 ;;
  "") ;;
  *) echo "Usage: $0 [--all]" >&2; exit 2 ;;
esac

SECRET_PATTERN='-----BEGIN [A-Z ]*PRIVATE KEY( BLOCK)?-----|AIza[0-9A-Za-z_-]{35}'
SECRET_PATTERN+='|(^|[^A-Za-z0-9])sk-([0-9A-Za-z]{20,}|(ant|proj|svcacct|admin|or-v1)-[A-Za-z0-9_-]{20,})'
SECRET_PATTERN+='|(sk|rk)_live_[0-9A-Za-z]{20,}|gh[opur]_[0-9A-Za-z]{36}|ghs_[A-Za-z0-9._-]{36,}'
SECRET_PATTERN+='|github_pat_[A-Za-z0-9_]{22,}|glpat-[0-9A-Za-z_-]{20,}|(AKIA|ASIA)[0-9A-Z]{16}'
SECRET_PATTERN+='|xox[abprs]-[0-9A-Za-z-]{10,}|xapp-[0-9A-Za-z-]{20,}|hooks\.slack\.com/services/T[A-Z0-9]+/B[A-Z0-9]+/[A-Za-z0-9]{20,}'
SECRET_PATTERN+='|SG\.[A-Za-z0-9_-]{22}\.[A-Za-z0-9_-]{43}|npm_[0-9A-Za-z]{36}|GOCSPX-[0-9A-Za-z_-]{20,}'

# Any git failure must fail the scan, never pass it.
TOP="$(git rev-parse --show-toplevel)"
cd "${TOP}"

LIST="$(mktemp)"
HITS="$(mktemp)"
trap 'rm -f "${LIST}" "${HITS}"' EXIT

if [ "${SCAN_ALL}" -eq 1 ]; then
  git ls-files -z > "${LIST}"
else
  git diff --cached --name-only -z --no-renames --diff-filter=ACMT > "${LIST}"
fi

ignored() {
  local glob
  [ -f .secretscanignore ] || return 1
  while IFS= read -r glob || [ -n "${glob}" ]; do
    glob="${glob%$'\r'}"
    case "${glob}" in ""|\#*) continue ;; esac
    # shellcheck disable=SC2254
    case "$1" in ${glob}) return 0 ;; esac
  done < .secretscanignore
  return 1
}

FOUND=0
FILES=()

search() {
  [ "${#FILES[@]}" -gt 0 ] || return 0
  local status=0
  git --literal-pathspecs grep --cached -a -l -z -E -e "${SECRET_PATTERN}" -- "${FILES[@]}" >> "${HITS}" || status=$?
  if [ "${status}" -gt 1 ]; then
    echo "ERROR: git grep failed; secret scan is incomplete." >&2
    exit 2
  fi
  FILES=()
}

while IFS= read -r -d '' file; do
  ignored "${file}" && continue
  case "${file##*/}" in
    .env.example|.env.sample|.env.template) ;;
    .env|.env.*)
      echo "ERROR: Environment file '${file}' must not be committed." >&2
      FOUND=1
      ;;
  esac
  FILES+=("${file}")
  if [ "${#FILES[@]}" -ge 200 ]; then
    search
  fi
done < "${LIST}"
search

while IFS= read -r -d '' file; do
  echo "ERROR: Potential secret or private key detected in file '${file}'." >&2
  FOUND=1
done < "${HITS}"

exit "${FOUND}"
