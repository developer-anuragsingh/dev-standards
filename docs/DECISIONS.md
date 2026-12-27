# Architecture & Technical Decisions

Format: `- YYYY-MM-DD: Decision. Reason in one line.`

- 2026-04-01: Use zero-dependency Bash and Python stdlib scripts instead of Node/npm tooling. Keeps `dev-standards` portable across any machine or project stack without install steps. *(TODO: confirm reason)*
- 2026-04-01: Distribute global rules and skills via symlinks (`sync-global.sh`) and per-repo files via non-destructive copies (`init-project.sh`). Global updates propagate immediately while existing project customizations are never overwritten. *(TODO: confirm reason)*
- 2026-04-01: Isolate `ui-references/index.html` component previews inside sandboxed `<iframe>` (`srcdoc`) elements. Prevents preview scripts or styles from leaking into or breaking the catalog page. *(TODO: confirm reason)*
