#!/usr/bin/env bash
set -euo pipefail

# Deterministic (zero-AI) doc-sync script for README.md and ROADMAP.md.
# Usage:
#   scripts/sync-docs.sh [--repo-dir DIR] [--close-issue NUM]...

REPO_DIR="$(pwd)"
CLOSE_ISSUES=()

while [ "$#" -gt 0 ]; do
  case "$1" in
    --repo-dir)
      REPO_DIR="$2"
      shift 2
      ;;
    --close-issue)
      CLOSE_ISSUES+=("$2")
      shift 2
      ;;
    *)
      echo "Unknown argument: $1" >&2
      exit 1
      ;;
  esac
done

cd "${REPO_DIR}"

# 1. Determine current version from .release-please-manifest.json if present
VERSION="0.0.0"
if [ -f ".release-please-manifest.json" ]; then
  PARSED_VER="$(grep -oE '"[0-9]+\.[0-9]+\.[0-9]+(-[a-zA-Z0-9.]+)?"' .release-please-manifest.json | head -n 1 | tr -d '"' || true)"
  if [ -n "${PARSED_VER}" ]; then
    VERSION="${PARSED_VER}"
  fi
fi

# 2. Build deterministic directory listing (top-level + 1 level deep, excluding .git/node_modules)
build_structure_block() {
  echo '```text'
  find . -maxdepth 2 \
    -not -path '*/.git*' \
    -not -path '*/node_modules*' \
    -not -path '*/.venv*' \
    -not -path '.' \
    | sed 's|^\./||' \
    | sort
  echo '```'
}

# Replace content between <!-- AUTO:TAG:START --> and <!-- AUTO:TAG:END -->
replace_auto_block() {
  local file="$1"
  local tag="$2"
  local content="$3"
  local start_marker="<!-- AUTO:${tag}:START -->"
  local end_marker="<!-- AUTO:${tag}:END -->"

  if ! grep -qF "${start_marker}" "${file}"; then
    return 0
  fi
  # Rewrite only one well-formed pair of exact marker lines; anything else could delete user content.
  if ! awk -v start="${start_marker}" -v end="${end_marker}" '
      $0 == start { s++; sl = NR }
      $0 == end { e++; el = NR }
      END { exit !(s == 1 && e == 1 && sl < el) }
    ' "${file}"; then
    echo "WARNING: ${file} has malformed AUTO:${tag} markers; left unchanged." >&2
    return 0
  fi

  local tmp_file repl_file
  tmp_file="$(mktemp)"
  repl_file="$(mktemp)"
  printf '%s\n' "${content}" > "${repl_file}"
  awk -v start="${start_marker}" -v end="${end_marker}" -v rfile="${repl_file}" '
    $0 == start {
      print
      while ((getline line < rfile) > 0) print line
      close(rfile)
      in_block = 1
      next
    }
    $0 == end {
      in_block = 0
      print
      next
    }
    !in_block { print }
  ' "${file}" > "${tmp_file}"
  rm -f "${repl_file}"
  mv "${tmp_file}" "${file}"
}

if [ -f "README.md" ]; then
  replace_auto_block "README.md" "VERSION" "Current version: \`v${VERSION}\` ([CHANGELOG.md](./CHANGELOG.md))"
  STRUCT_CONTENT="$(build_structure_block)"
  replace_auto_block "README.md" "STRUCTURE" "${STRUCT_CONTENT}"
fi

# 3. Mark ROADMAP.md checkboxes done for any closed issue numbers (#123)
if [ -f "ROADMAP.md" ] && [ "${#CLOSE_ISSUES[@]}" -gt 0 ]; then
  for issue_num in "${CLOSE_ISSUES[@]}"; do
    tmp_rm="$(mktemp)"
    awk -v num="#${issue_num}" '
      /^- \[ \]/ && $0 ~ (num "([^0-9]|$)") {
        sub(/^- \[ \]/, "- [x]")
      }
      { print }
    ' "ROADMAP.md" > "${tmp_rm}"
    mv "${tmp_rm}" "ROADMAP.md"
  done
fi

# 4. Sync ui-references/catalog.js and ui-references/README.md from ui-references/catalog.json
if [ -f "ui-references/catalog.json" ] && command -v python3 >/dev/null 2>&1; then
  python3 - <<'PYEOF'
import json
from collections import defaultdict
from pathlib import Path

catalog_path = Path("ui-references/catalog.json")
data = json.loads(catalog_path.read_text(encoding="utf-8"))
refs = {r["id"]: r for r in data.get("references", [])}
components = data.get("components", [])

# Write offline-ready catalog.js for file:// access
js_out = "// Auto-generated from ui-references/catalog.json by scripts/sync-docs.sh\n"
js_out += "window.__UI_CATALOG__ = " + json.dumps(data, ensure_ascii=False, indent=2) + ";\n"
Path("ui-references/catalog.js").write_text(js_out, encoding="utf-8")

# Group components by category
by_cat = defaultdict(list)
for c in components:
    by_cat[c["category"]].append(c)

lines = [
    "# Master UI/UX Reference List",
    "",
    "Interactive viewer: open [`ui-references/index.html`](./index.html) directly in any browser (no server required).",
    "",
]

for category in sorted(by_cat.keys()):
    lines.append(f"## {category}")
    lines.append("")
    lines.append("| Variant | Version | Tags | Ref | Summary |")
    lines.append("| --- | --- | --- | --- | --- |")
    for item in sorted(by_cat[category], key=lambda x: x["name"]):
        tags_str = " ".join(f"`#{t}`" for t in item.get("tags", []))
        ref_id = item.get("referenceId", "")
        ref_link = f"[[{ref_id}]](#ref-{ref_id})" if ref_id in refs else f"[{ref_id}]"
        lines.append(f"| {item['name']} | `v{item.get('version', '1.0.0')}` | {tags_str} | {ref_link} | {item.get('summary', '')} |")
    lines.append("")

lines.append("## References")
lines.append("")
for ref_id in sorted(refs.keys()):
    r = refs[ref_id]
    lines.append(f"<a id=\"ref-{ref_id}\"></a>**[{ref_id}]** {r['sourceDoc']} — [{r['title']}]({r['url']})")
    lines.append("")

Path("ui-references/README.md").write_text("\n".join(lines), encoding="utf-8")
PYEOF
fi
