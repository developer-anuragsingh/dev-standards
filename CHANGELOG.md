# Changelog

All notable changes to `dev-standards` will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.1](https://github.com/developer-anuragsingh/dev-standards/compare/v0.1.0...v0.1.1) (2026-12-30)


### Features

* add AI-first docs system, pre-commit secret guard, and CI checks ([#9](https://github.com/developer-anuragsingh/dev-standards/issues/9)) ([d202f4f](https://github.com/developer-anuragsingh/dev-standards/commit/d202f4f2b29ed45eeb4198c5be3f9287aceabd9b))
* add property-billing-saas lessons and project-workflow skill ([f709ea0](https://github.com/developer-anuragsingh/dev-standards/commit/f709ea08f3af420e73a0da2c836e722b7c38e554))
* add standard docs, hooks, workflows, UI catalog, and tests ([#1](https://github.com/developer-anuragsingh/dev-standards/issues/1)) ([65a14d3](https://github.com/developer-anuragsingh/dev-standards/commit/65a14d306adc7e610fceda2bfe1aaeae580a2293))
* **frontend:** require Playwright coverage for screens, flows, and components ([ab39964](https://github.com/developer-anuragsingh/dev-standards/commit/ab39964de03a496b34600945cedf18b002c2184f))
* harden secret scanning, init-project safety, CI workflows, and portability ([#10](https://github.com/developer-anuragsingh/dev-standards/issues/10)) ([c00183c](https://github.com/developer-anuragsingh/dev-standards/commit/c00183c6dfe09187f14fc5b2047fedcf4bb20dfb))
* initialize shareable multi-project agent memory rules ([e0e63fb](https://github.com/developer-anuragsingh/dev-standards/commit/e0e63fbd56c1ec50cf8a1c3a377737b65fc755a9))
* **rules:** add TDD bug-resolution protocol ([afe569a](https://github.com/developer-anuragsingh/dev-standards/commit/afe569a6a176ce287fb9a26fd181e4d60b0b6050))
* **ui,a11y:** add Master UI Rules v1.3 contracts, intent bar, and @axe-core/playwright starter template ([93e8346](https://github.com/developer-anuragsingh/dev-standards/commit/93e834640832638ce61b6628c680b482be03597c))
* **ui:** update Master UI catalog with Rules v1.3 and iframe auto-resize ([#2](https://github.com/developer-anuragsingh/dev-standards/issues/2)) ([ca05fb5](https://github.com/developer-anuragsingh/dev-standards/commit/ca05fb5209b4948e11d350c92248ab1114fb8436))


### Documentation

* auto-sync README and ROADMAP [skip ci] ([b05861d](https://github.com/developer-anuragsingh/dev-standards/commit/b05861dc733d151a2d23ae6e69b5b2b831c08374))
* auto-sync README and ROADMAP [skip ci] ([4461723](https://github.com/developer-anuragsingh/dev-standards/commit/446172379cad279bfa9b5a48ec7d51f959e6351b))
* auto-sync README and ROADMAP [skip ci] ([584bc71](https://github.com/developer-anuragsingh/dev-standards/commit/584bc718522152ca57d1e4ccc2ee51a460b73e6b))
* auto-sync README and ROADMAP [skip ci] ([4fb82b0](https://github.com/developer-anuragsingh/dev-standards/commit/4fb82b069cee0e89cd654ff3008c403c9036c37e))
* auto-sync README and ROADMAP [skip ci] ([01ab0ae](https://github.com/developer-anuragsingh/dev-standards/commit/01ab0ae11c5b90038ed48f0fd048729f0f264b6e))
* auto-sync README and ROADMAP [skip ci] ([01d814d](https://github.com/developer-anuragsingh/dev-standards/commit/01d814df777ea4e88ab64ad15711d2946fb0de09))
* **rules:** add Project Bootstrap Check entry point to memory-core ([#8](https://github.com/developer-anuragsingh/dev-standards/issues/8)) ([543703a](https://github.com/developer-anuragsingh/dev-standards/commit/543703a9d96e13870677066fa4372235e6514684))
* **rules:** incorporate universal engineering & communication standards ([b73e82d](https://github.com/developer-anuragsingh/dev-standards/commit/b73e82d5d16c23c142abdd9d03b23f4aaa51466b))


### CI/CD

* add PR title lint, PR template, dependabot, and workflow concurrency ([#6](https://github.com/developer-anuragsingh/dev-standards/issues/6)) ([f2256fd](https://github.com/developer-anuragsingh/dev-standards/commit/f2256fd01c5ab384e393a9232beace0ecdeeaab0))
* auto-delete head branch after PR merge ([#4](https://github.com/developer-anuragsingh/dev-standards/issues/4)) ([d63718d](https://github.com/developer-anuragsingh/dev-standards/commit/d63718dfb8705efc11d746e80f8cf89e38619cf5))
* optimize release-please config, paths-ignore, and project sync ([#5](https://github.com/developer-anuragsingh/dev-standards/issues/5)) ([15a1eea](https://github.com/developer-anuragsingh/dev-standards/commit/15a1eea213c8104e34fa0a77931e608a74c7163a))

## [Unreleased]

### Added
- Standard `CHANGELOG.md`, `ROADMAP.md`, and `README.md` templates with deterministic auto-sync markers.
- Local `.githooks/` (`commit-msg` Conventional Commits enforcement, `pre-commit` doc-update reminder, `pre-push` PR-only guard blocking direct pushes to `main`/`master`).
- GitHub Actions workflows for `release-please` (`release-type: simple`), deterministic `docs-sync`, and automated `test` execution.
- `scripts/sync-docs.sh` for zero-token deterministic updates to `README.md`, `ROADMAP.md`, and `ui-references/`.
- Master UI/UX Reference Catalog (`ui-references/catalog.json`, interactive `ui-references/index.html` with Shadow DOM live previews & AI-ready prompts, and auto-synced `ui-references/README.md`).
- Automated test suite in `tests/run_tests.sh`.

### Changed
- Updated `scripts/init-project.sh` to scaffold and upgrade docs, hooks, and workflows in new or existing projects.
- Updated `rules/memory-git.md`, `rules/memory-core.md`, and `skills/project-workflow/SKILL.md` with PR-only workflow, doc standards, and corrected repo paths.
