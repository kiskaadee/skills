# Git Worktrees

Reference for `git-manager`. Manage isolated working trees linked to the same underlying Git repository without cloning or stashing.

## Use Cases
- Working on a quick fix or spike without stashing or switching branches in your main working tree.
- Running parallel test suites or builds in separate checkouts.
- Evaluating a PR branch while keeping current development intact.

## Path Conventions
- Default in-repo path: `<repo>/.internal/worktrees/<branch>` (reuses the repo's gitignored `.internal/` directory; verify `.internal/` is in `.gitignore` before creating a worktree there).
- External sibling alternative: `../<repo>-<feature>` when opening a separate workspace window or avoiding ancestor-directory config/module inheritance (such as root `node_modules/`).
- Never nest a worktree inside a tracked source directory or a non-hidden top-level folder (such as `trees/`).

## Core Operations

### 1. Add Worktree
- For an existing branch:
  ```sh
  git worktree add .internal/worktrees/<branch> <branch>
  ```
- For a new branch off current base:
  ```sh
  git worktree add -b feat/<name> .internal/worktrees/feat/<name> <base-ref>
  ```

### 2. Inspect Worktrees
- List all active worktree paths and their checked-out branches/SHAs:
  ```sh
  git worktree list
  ```

### 3. Pinning / Locking
- Prevent accidental pruning when a worktree sits on removable or shared storage:
  ```sh
  git worktree lock <path> --reason "active long-running test build"
  git worktree unlock <path>
  ```

### 4. Safe Removal
- Confirm working-tree status inside the worktree first:
  ```sh
  git -C <path> status --short
  ```
- If clean, remove cleanly:
  ```sh
  git worktree remove <path>
  ```
- If dirty, **never run `git worktree remove --force`** without explicit confirmation from the human owner describing what uncommitted edits will be discarded.
- If a worktree directory was deleted manually, clean up administrative metadata:
  ```sh
  git worktree prune
  ```
