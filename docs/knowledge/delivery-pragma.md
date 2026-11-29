# Delivery Architecture Pragma

A non-binding design lens for extending delivery, automation, and verification workflows in `kiskaadee/skills`. These five principles optimize for reliable throughput when building or scaling automated engineering pipelines.

> **Scope Boundary (Delivery vs. Learning):** These principles apply to **delivery** and **verification** extensions (`projects`, `implement`, `code-review`, `verify`, helper scripts). **Learning** workflows (`practice` and `learning` mode in `profile/learning-contract.md`) intentionally invert parts of Principles 1 and 5 so the human writes the code, reads primary specs, and debugs failures directly.

---

## 1. Deterministic State Machine for Routing (Not LLM Guesswork)
- Never ask an LLM to burn tokens or guess *"what step comes next"* across multiple APIs when a deterministic script can compute the state.
- Query git, CI, PR state, review verdicts, and board columns in a single deterministic CLI/script (like `skills/code-review/scripts/build_review.py`), then route cleanly to the next worker.

## 2. Verification as the Real Bottleneck
- **Falsifiable specs up front:** No worker starts coding until inputs, outputs, invariants, and failure signals (`FAIL if ...`) are explicit.
- **Independent, adversarial gates:** Generation, static review, and black-box runtime QA run in isolated contexts (`implement` -> `code-review` -> `verify`) with zero self-grading.
- **Disposable code:** If a branch hits a 3-cycle rework cap, discard it, tighten the spec, and regenerate from a clean base rather than layering patch on patch.

## 3. Ephemeral, Reproducible Environments
- Run tasks in isolated containers or git worktrees with pinned dependencies (e.g., Nix) and zero shared mutable state.
- Enforce **single-writer ownership** on background automation (mirrors, cron jobs, CI runners): never allow two writers to push to the same branch.

## 4. Bounded Retries + Automatic Post-Mortems
- Enforce hard retry caps (2-turn deadlock breakers, 3-cycle rework limits) that halt and escalate to a human instead of looping.
- Every escaped defect or manual rescue produces two outputs before moving on: a regression test and a pipeline guard so that exact failure class cannot recur.

## 5. Human Attention Reserved Strictly for High-Leverage Calls
- Reserve human decisions in delivery workflows for three things: **what to build** (problem and trade-offs), **system boundaries** (data models, security, APIs), and **risk acceptance** (ship/no-ship). Automate everything mechanical in between.
