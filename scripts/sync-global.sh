#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET_RULES_DIR="${HOME}/.gemini/config/rules"
TARGET_SKILLS_DIR="${HOME}/.gemini/config/skills"

mkdir -p "${TARGET_RULES_DIR}" "${TARGET_SKILLS_DIR}"

for rule in "${REPO_DIR}/rules/"*.md; do
  name="$(basename "${rule}")"
  ln -sfn "${rule}" "${TARGET_RULES_DIR}/${name}"
  echo "Linked rule ${name} -> ${TARGET_RULES_DIR}/${name}"
done

if [ -d "${REPO_DIR}/skills" ]; then
  for skill_dir in "${REPO_DIR}/skills/"*/; do
    [ -d "${skill_dir}" ] || continue
    skill_name="$(basename "${skill_dir}")"
    ln -sfn "${skill_dir%/}" "${TARGET_SKILLS_DIR}/${skill_name}"
    echo "Linked skill ${skill_name} -> ${TARGET_SKILLS_DIR}/${skill_name}"
  done
fi

echo "Global rules and skills synced from ${REPO_DIR}."
