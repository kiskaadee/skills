# History Editing

Rules for rewriting or combining history. Read before any of these operations.

## Squash
- Do it to collapse noise (checkpoint or fixup commits) into one coherent change.
- Don't squash a meaningful sequence (foundation, feature, tests, docs) into one giant commit.

## Rebase
- Fine on local unshared branches (`!= main`/`master`) to keep history linear and tidy before final review.
- Never rebase a branch others may have pulled, or force-push any remote branch (`git push --force` or `git push --force-with-lease`), without explicit OK.
- On conflicts: stop immediately. Inspect `git status --short` and conflicting hunks. Never guess resolution. Offer `git rebase --abort` to return cleanly to prior state if resolution is uncertain.

## Rework Commits (Append Standalone by Default)
- **Standalone commits (default)**: During PR rework, append clean standalone domain-named commits per [commits.md](commits.md) (`why`-focused bullets, `Refs: #<pr> (CR-XX)` trailers) so historical context is preserved, commit messages remain faithful to their diffs, and PR review threads stay anchored.
- **Squash / `--autosquash` (opt-in only)**: Only squash or autosquash when the user explicitly requests it. If the user requests squashing commits, rewrite the resulting commit message so it accurately describes the full combined diff.
- **Force-push gate**: Require an explicit `yes` before any force-push (`git push --force` or `git push --force-with-lease`) on any branch.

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
  `force-push` (including `--force-with-lease`).
- Never run a destructive command without telling me exactly what would be lost and getting an
  explicit yes.
