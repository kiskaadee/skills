# History Editing

Rules for rewriting or combining history. Read before any of these operations.

## Squash
- Do it to collapse noise (checkpoint or fixup commits) into one coherent change.
- Don't squash a meaningful sequence (foundation, feature, tests, docs) into one giant commit.

## Rebase
- Fine on local or solo working/slice branches (`!= main`/`master`) to keep history linear and tidy before final review.
- Never rebase or force-push `main`/`master` or a branch others may have pulled without my explicit OK.
- On conflicts: stop immediately. Inspect `git status --short` and conflicting hunks. Never guess resolution. Offer `git rebase --abort` to return cleanly to prior state if resolution is uncertain.

## Fixup and Autosquash (Rework Cleanup)
- **Same-branch defect or omission (`--fixup`)**: When a review finding fixes a bug, leak, naming mistake, or missing test introduced by an earlier commit on the same PR branch, commit it with `git commit --fixup=<target-sha>` and fold via `GIT_SEQUENCE_EDITOR=: git rebase -i --autosquash <merge-base>` so `main` never records a broken intermediate commit.
- **Distinct logical step (standalone commit)**: When a finding is a self-contained refactor, removal of pre-existing dead code from `main`, or new test infrastructure, keep it as its own domain-named commit per [commits.md](commits.md).
- **Timing**: Finish all history cleanup and push *before* final `code-review`, because `verify` enforces exact `head_sha` provenance against `cr-review-meta`.
- **Autonomous `--force-with-lease` boundary (`delivery` mode)**: Permitted on the active solo working/slice branch (`!= main`/`master`) when zero conflicts occur, relevant checks pass, and (for pure splitting, rewording, or autosquashing) `git diff <pre-rebase-head> HEAD` is empty. Always pause for explicit `yes` on bare `--force`, `main`/`master`, shared/multi-author branches, conflicts, intentional commit/hunk drops, or `learning` mode.

## Cherry-pick
1. Inspect the source commit and what it depends on, and confirm approval with the user per `profile/AGENTS.md` before executing.
2. Confirm the target working tree is clean.
3. Cherry-pick, inspect the resulting diff, run validation.
4. On conflicts or hidden dependencies: stop and report. Offer `git cherry-pick --abort`.

## Revert
- Confirm target SHA, blast radius, and user approval per `profile/AGENTS.md` before running `git revert`.
- Run validation after creating the revert commit; on conflicts, stop and offer `git revert --abort`.

## Merge
- Follow the repo's integration policy (merge commit vs fast-forward vs rebase).
- Keep merge commits when the branch shape tells a useful story (long-running feature work).
- On conflicts: stop and report. Offer `git merge --abort` before attempting resolution.

## Reset and restore
- **Safe** (keeps file contents): `git restore --staged <file>`, `git reset --soft <ref>`.
- **Destructive** (discards work): `git restore <file>`, `git reset --hard`, `git clean -fd`,
  bare `git push --force`, shared-branch or `main`/`master` force-push.
- Never run a destructive command without telling me exactly what would be lost and getting an
  explicit yes. (For solo working/slice branch `--force-with-lease` cleanup in `delivery` mode,
  see **Fixup and Autosquash** above.)
