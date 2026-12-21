#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET_DIR="${HOME}/.gemini/config/rules"

mkdir -p "${TARGET_DIR}"

for rule in "${REPO_DIR}/rules/"*.md; do
  name="$(basename "${rule}")"
  ln -sfn "${rule}" "${TARGET_DIR}/${name}"
  echo "Linked ${name} -> ${TARGET_DIR}/${name}"
done

echo "Global rules synced from ${REPO_DIR}/rules."
