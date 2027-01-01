# Architecture

Canonical present-state technical model of `kiskaadee/skills`. Describes only what exists in the repository today.

## System Overview

`kiskaadee/skills` is a collection of 20 single-purpose, harness-agnostic agent skills (`<= 80` lines per `SKILL.md`), a global agent profile (`profile/AGENTS.md` and `profile/learning-contract.md`), a dual-harness installer (`install.sh`), and a deterministic behavioral regression suite (`tests/fixtures/`).

Skills are authored in Markdown following `skills/build-skill/references/skeleton.md`, with deep templates, checklists, and helper scripts isolated in per-skill `references/` and `scripts/` subdirectories so base context overhead stays low.

## Architectural Principles

- **One authoritative owner per rule**: Global policies (session mode, git sovereignty, workspace roots, homelab connectivity) live in `profile/AGENTS.md`; skill-local contracts live in one owning `SKILL.md` without cross-skill duplication.
- **Strict context budget**: Every `skills/*/SKILL.md` is capped at `<= 80` lines; detailed schemas, GraphQL/REST recipes, and language checklists live in `references/`.
- **Human-gated state transitions ("Your call")**: Every skill pauses at irreversible or architectural boundaries (design approval, Plan & Seam Approval Gate, PR merge, Gitea archive/delete) rather than making unilateral decisions.
- **Session mode separation**: `delivery` is the default mode; `learning` mode (and `practice` sessions) enforces user-authored reasoning and code under `profile/learning-contract.md`.
- **Portability**: Portable skills contain zero user-specific home directory paths, zero secrets, and zero hardcoded instance URLs.

## Components & Responsibilities

### 1. Portable Skills (`skills/`)

| Group | Skills | Responsibility |
| :--- | :--- | :--- |
| **GitHub Delivery Loop** | `projects`, `implement`, `code-review`, `verify`, `release` | End-to-end delivery over GitHub Issues, Milestones, and the 5-column Projects v2 board (`Backlog -> Ready -> Work in Progress -> Review -> Completed`), plus manual-only versioned tag/GitHub Release publishing and milestone closeout. |
| **Engineering & Learning** | `practice`, `diagnose`, `git-manager`, `tdd`, `bro`, `hamlet` | Socratic/lab practice, evidence-first RCA, branch/worktree/commit hygiene, red-green & suite-hardening TDD, plain-language re-explanation, and adversarial pre-commitment option-vs-do-nothing review. |
| **Knowledge & Docs** | `document`, `reconcile-docs`, `repo-guide` | Single-session knowledge classification (`docs/` vs `.internal/`), repository-wide doc reconciliation against code, git history, and read-only GitHub state, and private codebase learning curricula (`.internal/`). |
| **Forge Migration & Ad-hoc Gitea** | `gitea-to-github`, `gt-usage` | On-demand Gitea-to-GitHub repo/CI/issue migration and standalone `gt` CLI operations outside the core delivery loop. |
| **Meta & Nix Tooling** | `build-skill`, `derive-skill`, `inspect-flake-update`, `nix-devshell` | Skill authoring/dogfooding, external skill evaluation, Nix `flake.lock` inspection, and Nix `devShell` authoring/troubleshooting. |

### 2. Global Profile (`profile/`)

- `profile/AGENTS.md`: Always-loaded user-global agent instructions defining `Your call` decision framing, git safety rules, session mode (`delivery` default, `learning` override), workspace roots, installed CLI toolkit table (with non-interactive subshell boundary), and zero-network session-start Gitea-origin detection.
- `profile/learning-contract.md`: Pedagogical invariants governing `learning` mode and `practice` (write rule, diagnostic feedback, assistance tracking).

### 3. Dual-Harness Installer (`install.sh`)

- Installs all 20 active portable skills, `profile/AGENTS.md`, `profile/learning-contract.md`, and optional `profile/agents/*.md` personas.
- Targets both Antigravity (`~/.gemini/config`) and OpenCode (`~/.config/opencode`) by default, or a single harness via `--harness all|antigravity|opencode` or `--target DIR`.
- Supports `--mode link|copy`, backs up retired skills (`OBSOLETE_SKILLS`) and `anne-droid.md`, prunes repo-scoped dangling symlinks, and provides `check` for installation health verification.

### 4. Behavioral Regression Suite (`tests/fixtures/`)

- `run_regression.sh`: Orchestrates `install.sh check` across both harnesses, `unittest` discovery, and script checks.
- `test_skills_behavioral_contracts.py`: Enforces `<= 80`-line caps, valid relative markdown links, path/secret portability, dual-harness `install.sh` CLI contracts, and per-skill behavioral invariants.
- `test_build_review.py`: Tests `skills/code-review/scripts/build_review.py` monotonic `CR-XX` numbering, diff-hunk line anchoring, 3-cycle rework cap, and `cr-review-meta` stamping.

## Data Flow & Lifecycle

```mermaid
flowchart LR
    PROJ["projects<br/>Milestones, Issues & Board"] --> IMPL["implement<br/>Preflight, Seam Gate, Workers, Draft PR"]
    IMPL --> CR["code-review<br/>4-Axis Audit, build_review.py, CR-XX"]
    CR -->|needs_rework| IMPL
    CR -->|verdict=ready| VER["verify<br/>Runtime QA, CI, Promote, Merge"]
    VER -->|Contract Drift| REC["reconcile-docs<br/>Canonical Docs Sync"]
    VER -->|Milestone Done / Empty Ready| PROJ
```

- **Branch-scoped implementation state**: `implement` stores resume checkpoints in plain `todo.txt` format under `$(git rev-parse --git-common-dir)/implement-state/<branch_slug>.txt` (deleted upon Draft PR creation).
- **Review metadata state**: `code-review` embeds `<!-- cr-review-meta: max_id=NN head_sha=<sha> verdict=ready|needs_rework -->` in PR review bodies and resolves fixed `CR-XX` threads via GraphQL `resolveReviewThread`.

## Boundaries

- **Skill vs. Profile**: Repo-local `AGENTS.md` governs authoring rules in `kiskaadee/skills`; `profile/AGENTS.md` governs global agent behavior across repositories.
- **GitHub vs. Gitea**: The 4-skill delivery loop (`projects`, `implement`, `code-review`, `verify`) and `reconcile-docs` read path use `gh` exclusively. `gt-usage` and `gitea-to-github` are isolated from the delivery loop.
- **Canonical Docs vs. Ephemeral State**: Durable engineering docs live in `docs/`; personal learning logs and scratch design notes live in gitignored `.internal/`.

## Dependencies

- **Required**: `git`, `bash`, `python3` (for `build_review.py` and behavioral tests).
- **Optional (by skill)**: `gh` CLI (`repo` and `project` scopes) for GitHub delivery and `reconcile-docs`; `gt` CLI and `new-repo` for `gt-usage` and `gitea-to-github`; `nix` for `inspect-flake-update` and `nix-devshell`.

## Architectural Constraints

- Every `skills/*/SKILL.md` must stay `<= 80` lines and conform to `skills/build-skill/references/skeleton.md`.
- Public repository: zero user-specific home directory paths, zero secrets, and zero em-dashes in skill files.
- `implement` subagent CLI calls must wrap commands with `setsid timeout -k 10 <N>s <cmd> < /dev/null` to prevent interactive hangs.

## Decision Log Index

- [0001-session-mode-and-learning-contract.md](docs/decisions/0001-session-mode-and-learning-contract.md): Profile-level `Session mode` (`delivery` default, `practice`-scoped `learning`) and shared learning contract.
- [github-delivery-ecosystem-design.md](docs/designs/github-delivery-ecosystem-design.md): Implemented specification for the 4-skill GitHub delivery loop and retirement of legacy Gitea delivery skills.
- [gitea-to-github-design.md](docs/designs/gitea-to-github-design.md): Implemented specification for on-demand Gitea-to-GitHub repository, CI, and issue migration.
