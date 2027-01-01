# Roadmap

Intentional future direction and completed milestones for `kiskaadee/skills`.

## Current Direction

Maintain a minimal, high-signal 20-skill ecosystem with deterministic verification (`tests/fixtures/`), dual-harness installation (`Antigravity` and `OpenCode`), and strict separation between `delivery` automation and `learning` mode.

## Near Term

- None currently queued.

## Medium Term

- **`diagnose` post-mortem suggestion**: Prompt for a regression test and pipeline guard after resolving escaped defects (deferred from [github-delivery-ecosystem-design.md](docs/designs/github-delivery-ecosystem-design.md)).
- **Deterministic state-machine helpers**: Extract additional deterministic preflight/routing scripts where LLM tool-call guesswork adds latency or drift (per [delivery-pragma.md](docs/knowledge/delivery-pragma.md)).

## Future / Exploratory

- None currently queued.

## Completed

- **2027-01-01 (`c7bd685`)**: Added manual-only `/hamlet` adversarial option-vs-do-nothing review skill (`skills/hamlet/SKILL.md`, 42 lines) and registered it in `install.sh` and `tests/fixtures/` (`49/49` passing).
- **2027-01-01 (`b41f346`)**: Switched repository license from Unlicense to MIT (`Copyright (c) 2026-2027 kiskaadee`), removed duplicate `UNLICENSE.md`, and updated `README.md`.
- **2027-01-01 (`f6f13f2`)**: Standardized `.internal/worktrees/<branch>` (banning non-hidden `trees/`), switched `verify` post-merge sync to `git fetch --prune origin`, and added linked-worktree merge closeout.
- **2027-01-01 (`7bcf3bb`)**: Defaulted GitHub issue/PR metadata in `projects` and `implement` (`--assignee "@me"`, `--type`, existing domain labels, native `--blocked-by`/`--parent`, opt-in-only Issue Fields).
- **2026-12-31 (`4bfbf18`)**: Added manual-only `/release` two-phase GitHub release skill (`skills/release/`) and registered it in `install.sh` and `tests/fixtures/` (`47/47` passing).
- **2026-12-30 (`07f2a1f`, PR #4 / Issue #2)**: Aligned stale `gitea-to-github` parity and `profile/AGENTS.md` session-check assertions in `test_skills_behavioral_contracts.py` (`46/46` passing in `run_regression.sh`).
- **2026-12-30 (`8a96a87`, PR #3 / Issue #1)**: Linked `commits.md` directly in `implement/SKILL.md`, decoupled worker boundaries from commit/`--fixup` boundaries, forbade direct git branching/committing inside `reconcile-docs`, and added post-merge `--prune` sync in `verify`.
- **2026-12-28 (`a9bd5a9`)**: Enforced clean step-by-step commit history (`commits.md` contrastive example, `--fixup`/`--autosquash` rework cleanup, narrowed autonomous `--force-with-lease` in `profile/AGENTS.md`, and `--merge` default PR closeout in `verify`).
- **2026-12-27 (`f79d535`)**: Added `repo-guide` manual-only skill (`/repo-guide`) for reverse-engineering existing repositories into private, evidence-grounded learning curricula; registered in `install.sh` and `tests/fixtures/`.
- **2026-12-16 (`4190a64`)**: Added installed CLI toolkit table and non-interactive subshell boundary to `profile/AGENTS.md`.
- **2026-12-14 (`86967b5`)**: Dual-harness `install.sh` binding skills, `profile/AGENTS.md`, and `profile/learning-contract.md` to both Antigravity and OpenCode (`--harness`).
- **2026-12-10 (`3982bed`)**: Simplified `gitea-to-github` by dropping the Gitea pull-mirror swap in favor of GitHub parity verification and explicit-confirmation archive/delete.
- **2026-11-30 (`b560290`, `98a38ff`)**: Added `implement` Plan & Seam Approval Gate and `code-review` GraphQL `resolveReviewThread` ownership.
- **2026-11-29 (`4410ed4`, `1a82cb8`)**: Added `/bro` plain-language re-explanation skill and `docs/knowledge/delivery-pragma.md`.
- **2026-11-26 (`5881541`)**: Implemented `gitea-to-github` migration skill and session-start Gitea-origin check.
- **2026-11-25 (`65ce3bd`–`b51c7d0`)**: Migrated core delivery loop from Gitea to GitHub Projects v2 (`projects`, `implement`, `code-review`, `verify`), retired legacy Gitea delivery skills, and added `build_review.py`.
- **2026-10-31 (`80127b6`)**: Consolidated skills ecosystem (`<= 80`-line cap, `git-manager`, `document`, `reconcile-docs`).
