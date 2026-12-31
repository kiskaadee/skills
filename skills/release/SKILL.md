---
name: release
description: >-
  Prepares and publishes versioned GitHub releases through a two-phase workflow:
  a read-only version, metadata, and hygiene audit with a PR-gated prep branch
  (Phase A), followed by a human-gated annotated git tag, GitHub Release, and
  optional milestone closeout on main (Phase B). Use when explicitly invoked
  with /release to ship a version. Not for doc reconciliation (reconcile-docs),
  code changes (implement), or PR QA (verify).
disable-model-invocation: true
---

# Release

## Use when
- `/release [vX.Y.Z]`: auditing release readiness, opening a prep PR if needed, or cutting a verified GitHub release.
- Not for canonical doc sync (`reconcile-docs`), non-trivial feature or bug fixes (`implement`), or PR verification (`verify`).

## Steps
1. **Verify repository and target version.** Confirm GitHub identity via `gh repo view --json url`, clean `main` synced with `origin/main` (`git fetch --prune origin`), previous tag (`git describe --tags --abbrev=0`, if any), and target SemVer (`vX.Y.Z`).
2. **Phase A: Read-only release audit.** Audit manifests, lockfiles, hardcoded version literals, packaging metadata, private-path leaks, doc freshness, and open milestone issues per [references/release-checklist.md](references/release-checklist.md). Classify findings into:
   - *Already aligned* (skip straight to Phase B).
   - *Pure version/metadata bumps* (eligible for a `chore/release-vX.Y.Z` prep branch).
   - *Code defects or doc lag* (stop and route to `/implement` or `/reconcile-docs`).
3. **Phase A checkpoint and prep PR (only if prep edits are needed).** Present the audit table and pause for approval. On approval, branch `chore/release-vX.Y.Z`, apply approved bumps, run repo checks/builds, commit per [commits.md](../git-manager/references/commits.md), push, open a Draft PR, and stop (`Suggested Next Step: /code-review`). Resume `/release vX.Y.Z` at Phase B after the prep PR merges.
4. **Phase B: Pre-cut verification and release notes.** Confirm `HEAD` is clean, synced `main`, tag `vX.Y.Z` does not exist locally or remotely, and remote CI on the target SHA is green. Draft release notes from merged PRs and commits since the previous tag.
5. **Phase B irreversible gate.** Present the exact release packet (target `main` SHA, tag `vX.Y.Z`, full release notes, and whether to close the linked GitHub Milestone). **Stop and wait for explicit approval** before tagging or publishing.
6. **Cut tag, publish Release, and close milestone.** On approval: create annotated tag (`git tag -a vX.Y.Z -m "Release vX.Y.Z"`), push tag (`git push origin vX.Y.Z`), publish via `gh release create vX.Y.Z --title "vX.Y.Z" --notes-file <file>`, optionally close the milestone via `gh api`, and verify via `gh release view vX.Y.Z`.

Never cut or push a tag, publish a GitHub Release, or close a milestone without explicit human approval. Never silently patch application logic inside a release-prep pass.

## Your call
- **Target version (`vX.Y.Z`)** and routing of any Phase A code defects or doc lag to `/implement` or `/reconcile-docs`.
- **Phase A approval**: approve proposed version, metadata, and lockfile bumps before branching `chore/release-vX.Y.Z`.
- **Phase B irreversible authorization**: approve target SHA, tag name, release notes, and milestone closeout before `git tag`, `git push <tag>`, or `gh release create`.

## Done when
- **Phase A (prep needed)**: `chore/release-vX.Y.Z` Draft PR is open with passing local checks and handed off to `/code-review`.
- **Phase B (published)**: Annotated tag `vX.Y.Z` exists on `origin`, `gh release view vX.Y.Z` confirms the published Release URL, and any approved milestone is closed.

## Hands off to
- `reconcile-docs`: canonical docs lag behind merged PRs (`Suggested Next Step: /reconcile-docs`).
- `implement`: audit found non-trivial code defects (`Suggested Next Step: /implement #<issue>`).
- `code-review`: Phase A release-prep Draft PR is ready for review (`Suggested Next Step: /code-review`).
- `projects`: post-release planning for the next milestone (`Suggested Next Step: /projects`).
- Emit one outcome-matched `Suggested Next Step:` on standalone turns only when an action exists; suppress when delegated per [skeleton.md](../build-skill/references/skeleton.md).
