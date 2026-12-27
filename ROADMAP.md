# Roadmap

Intentional future direction and completed milestones for `kiskaadee/skills`.

## Current Direction

Maintain a minimal, high-signal 18-skill ecosystem with deterministic verification (`tests/fixtures/`), dual-harness installation (`Antigravity` and `OpenCode`), and strict separation between `delivery` automation and `learning` mode.

## Near Term

- **Regression suite alignment**: Update `test_gitea_to_github_archive_precedes_mirror_sync` in [test_skills_behavioral_contracts.py](tests/fixtures/test_skills_behavioral_contracts.py) to match the `3982bed` removal of the Gitea pull-mirror swap (`push_mirrors/{remote_name}`).

## Medium Term

- **`diagnose` post-mortem suggestion**: Prompt for a regression test and pipeline guard after resolving escaped defects (deferred from [github-delivery-ecosystem-design.md](docs/designs/github-delivery-ecosystem-design.md)).
- **Deterministic state-machine helpers**: Extract additional deterministic preflight/routing scripts where LLM tool-call guesswork adds latency or drift (per [delivery-pragma.md](docs/knowledge/delivery-pragma.md)).

## Future / Exploratory

- **Automated `release` skill**: Deferred until a project completes its first manual release workflow so the skill encodes observed steps rather than speculation.

## Completed

- **2026-12-27 (`f79d535`)**: Added `repo-guide` manual-only skill (`/repo-guide`) for reverse-engineering existing repositories into private, evidence-grounded learning curricula; registered in `install.sh` and `tests/fixtures/`.
- **2026-12-16 (`4190a64`)**: Added installed CLI toolkit table and non-interactive subshell boundary to `profile/AGENTS.md`.
- **2026-12-14 (`86967b5`)**: Dual-harness `install.sh` binding skills, `profile/AGENTS.md`, and `profile/learning-contract.md` to both Antigravity and OpenCode (`--harness`).
- **2026-12-10 (`3982bed`)**: Simplified `gitea-to-github` by dropping the Gitea pull-mirror swap in favor of GitHub parity verification and explicit-confirmation archive/delete.
- **2026-11-30 (`b560290`, `98a38ff`)**: Added `implement` Plan & Seam Approval Gate and `code-review` GraphQL `resolveReviewThread` ownership.
- **2026-11-29 (`4410ed4`, `1a82cb8`)**: Added `/bro` plain-language re-explanation skill and `docs/knowledge/delivery-pragma.md`.
- **2026-11-26 (`5881541`)**: Implemented `gitea-to-github` migration skill and session-start Gitea-origin check.
- **2026-11-25 (`65ce3bd`–`b51c7d0`)**: Migrated core delivery loop from Gitea to GitHub Projects v2 (`projects`, `implement`, `code-review`, `verify`), retired legacy Gitea delivery skills, and added `build_review.py`.
- **2026-10-31 (`80127b6`)**: Consolidated skills ecosystem (`<= 80`-line cap, `git-manager`, `document`, `reconcile-docs`).
