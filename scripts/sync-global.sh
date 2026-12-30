#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET_RULES_DIR="${HOME}/.gemini/config/rules"
TARGET_SKILLS_DIR="${HOME}/.gemini/config/skills"

mkdir -p "${TARGET_RULES_DIR}" "${TARGET_SKILLS_DIR}"

backup_own() {
  local src="$1" dest="$2" backup_dir="${HOME}/.gemini/config/backup"
  if [ -e "${dest}" ] && [ ! -L "${dest}" ] && ! diff -rq "${src}" "${dest}" > /dev/null 2>&1; then
    mkdir -p "${backup_dir}"
    mv "${dest}" "${backup_dir}/$(basename "${dest}").$(date +%Y%m%d%H%M%S)"
    echo "Backed up existing ${dest} to ${backup_dir}"
  elif [ -e "${dest}" ] && [ ! -L "${dest}" ]; then
    # Identical real copy: remove it, or ln would create a link inside the directory.
    rm -rf "${dest:?}"
  fi
}

for rule in "${REPO_DIR}/rules/"*.md; do
  name="$(basename "${rule}")"
  backup_own "${rule}" "${TARGET_RULES_DIR}/${name}"
  ln -sfn "${rule}" "${TARGET_RULES_DIR}/${name}"
  echo "Linked rule ${name} -> ${TARGET_RULES_DIR}/${name}"
done

if [ -d "${REPO_DIR}/skills" ]; then
  for skill_dir in "${REPO_DIR}/skills/"*/; do
    [ -d "${skill_dir}" ] || continue
    skill_name="$(basename "${skill_dir}")"
    backup_own "${skill_dir%/}" "${TARGET_SKILLS_DIR}/${skill_name}"
    ln -sfn "${skill_dir%/}" "${TARGET_SKILLS_DIR}/${skill_name}"
    echo "Linked skill ${skill_name} -> ${TARGET_SKILLS_DIR}/${skill_name}"
  done
fi

echo "Global rules and skills synced from ${REPO_DIR}."
echo "Add to your shell profile:  export DEV_STANDARDS_DIR=\"${REPO_DIR}\""
