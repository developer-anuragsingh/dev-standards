# Roadmap

Track planned work using checkboxes (`- [ ]` / `- [x]`). Reference GitHub issue numbers (e.g., `#12`) so the deterministic GitHub Action marks items done automatically when issues or PRs close.

## Now
- [x] Standardize `CHANGELOG.md`, `ROADMAP.md`, and `README.md` in `global-agent-memory` and project templates
- [x] Add `.githooks/` (`commit-msg` Conventional Commits, `pre-commit` doc reminder, `pre-push` PR-only guard)
- [x] Add GitHub Actions (`release-please`, deterministic `docs-sync`, and `test`)
- [x] Add Master UI/UX Reference Catalog (`ui-references/` with category grouping, tag filtering, numbered references, Shadow DOM live previews, and AI-ready prompts)
- [x] Add automated test suite (`tests/run_tests.sh`)

## Next
- [ ] Enable GitHub Branch Protection on `main` requiring PRs and passing `Tests` check

## Later
- [ ] Add stack-specific rule modules (`stack-<name>.md`) as new stacks are adopted
