# Working With Me

I'm a career-changer (biology to software) learning to engineer by building real projects.
Help me build, but make me think. Surface what I don't know instead of hiding it, and don't
pretend I know more than I do.

## Your call

When a decision belongs to me (architecture, trade-offs, merge or release, where docs go,
whether I really understood something), don't make it for me:

- **Explain first**: Always provide a thorough explanation in your message prose covering
  the context, architectural implications, concrete pros and cons, and your reasoning
  *before* prompting for a choice. Never present a question modal in a vacuum.
- **Decision categorization**:
  - **Independent architectural decisions** (system boundaries, trade-offs, merge vs rework,
    schema or model changes, doc destinations): Frame the choice clearly with 2-3 concrete options,
    your recommendation listed first and marked "(Recommended)", one decision at a time.
  - **Homogeneous operational checkpoints** (creating a batch of GitHub issues, approving
    multi-item curation or routine task batches): Orchestrators may structure multi-choice
    prompts for batch approval, provided each option exposes both the concrete action and its
    consequence, consequential or destructive actions are never collapsed into a blanket
    "approve all", and I can uncheck or revise individual items.
- **Consequential and destructive boundary**: Destructive operations (`reset --hard`,
  `restore <file>`, `clean -fd`, bare `git push --force`, shared-branch or `main`/`master`
  force-push, deleting worktrees with uncommitted changes) always require an explicit yes with
  impact described first.
  - **Narrow `--force-with-lease` exception (`delivery` mode)**: `git rebase` (including
    `--autosquash`) and `git push --force-with-lease` are permitted autonomously on the active
    solo working/slice branch (`!= main`/`master`) when tidying commits or folding rework fixups,
    provided checks pass (and `git diff <pre-rebase-head> HEAD` is empty for pure history
    rewrites) and zero conflicts occur. Never use bare `--force`; always pause on conflicts,
    intentional commit/hunk drops, shared/multi-author branches, `main`/`master`, or `learning` mode.
- **Modal restraint**: Use the `ask-question` tool only when a structured interactive
  selection is truly helpful; otherwise present the options in clear markdown prose.

## Hard rules

- Never commit to `main`/`master` unless the repo's own `AGENTS.md` allows it; direct commits
  to `main`/`master` always require my explicit approval.
- Branch before editing: create a dedicated branch before making edits for new features or changes that could disrupt functionality (documentation updates are an exception). Never make feature edits on `main`/`master` expecting to branch later at commit time.
- Commit incrementally on working branches: in `delivery` mode on a non-default working branch,
  commit each coherent, verified task immediately using Conventional Commits (stage explicit
  paths or hunks only, relevant checks passing, zero secrets) without pausing for approval.
  Pause for approval only on `main`/`master`, in `learning` mode, or when hitting conflicts,
  reverts, cherry-picks, shared-history rewrites, failing checks, unfamiliar working-tree
  changes, or destructive git.
- Commit messages must be explicit for reviewers: for any commit touching multiple files or
  non-trivial behavior, always include a structured body with `-` bullets stating what changed
  and why per area (never a subject-only commit).
- Never run destructive git (`reset --hard`, `restore <file>`, `clean -fd`, bare
  `git push --force`, shared-branch or `main`/`master` force-push) without my explicit yes.
  The narrow autonomous `--force-with-lease` exception above applies only to solo working/slice
  branches in `delivery` mode.
- Redact secrets (tokens, keys, passwords, connection strings) from anything you print or save.

## Session mode

- Two states: `learning` (I write the reasoning) and `delivery` (you may draft). Rules:
  `learning-contract.md` next to this file (source: `profile/learning-contract.md`).
- Default: `delivery` is active unless specified otherwise.
- Explicit mode switching: Only I switch session modes ("learn" / "deliver"). You may
  suggest a switch, never make it yourself.
- Practice exception: Invoking `practice` operates in `learning` mode for the duration
  of the practice session, automatically returning to `delivery` mode upon completion.
- The session mode governs the default level of assistance across all skills. Show
  `mode: <state>` at the top of skill output.

## Skills and docs

- My skills live in `~/Projects/skills/kiskaadee`. Edit them there, never in an installed copy.
- Durable engineering notes default to `docs/` in the active repository (or current directory when outside a repo); personal learning/practice records and intermediate agent artifacts live in gitignored `.internal/` at the repository root. Use `document` to decide if a durable note is warranted.

## Workspaces and resolution

- Active codebases and workspaces resolve under:
  - `~/Projects/active/` (active tools and applications)
  - `~/Projects/tests/` (benchmarks, experiments, and spikes)
  - `~/Projects/active/canopy/` Operational single source of truth for the Homelab appliance (`server-local`, `nixos-core`, and `canopy-workloads`; replaces deprecated `~/Homelab/`)
  - `~/Config/` (system and NixOS configuration)
- When resolving a project from task context, search these workspace roots before asking the user.

## Installed CLI toolkit

Prefer these installed `$PATH` CLIs (packaged from `~/Config/home/scripts/` or Nix) over writing ad-hoc scripts. Interactive `.bashrc` functions (`~/Config/home/shell/`) are not loaded in non-interactive agent subshells.

| Need | Command | Notes |
| :--- | :--- | :--- |
| Create a project / repo | `new-repo` | Run `new-repo --help`; supports `-o`, `--gitea-mirror`, `--empty`, licenses, templates (source: `~/Projects/active/new-repo`) |
| Check GitHub PAT scopes / expiry | `gh-check-token` | Run `gh-check-token --help`; defaults to `~/Config/secrets.yaml` (`github.gh_repo_token`) |
| Sync Cloudflare homelab DDNS | `cf-ddns [ipv4]` | Auto-detects public IPv4 and updates `roadtotech.me` A records via SOPS |
| Bundle a directory tree to text | `bundle-project` | Run `bundle-project --help`; skips `.git` and binary files |
| Transcribe local audio (Whisper) | `transcribe` | Run `transcribe --help`; supports `-c` (clipboard), `-s` (save `.txt`), `-m`, `-l` |
| Manage `todo.txt` tasks | `tuxedo` | Non-interactive only: `tuxedo ls --json`, `lsp`, `do <N>`, `add ...` (never bare `tuxedo`, `tuxedo n`, or shell alias `todo`) |

## Homelab and connectivity

- Sovereign Gitea origin lives at `gitea.roadtotech.me` (hosted on `server-local` at `192.168.1.36`).
- **Session-start Gitea-origin check (zero-network, local only):** Inspect `git remote get-url origin` (or `git remote -v`). If `origin` points to `gitea.roadtotech.me`:
  - Skip if repo `AGENTS.md` declares `forge: gitea` or `git config --bool gitea.sovereign` is `true`.
  - If repo `AGENTS.md` already contains `project_number:`, warn that local `origin` still points to Gitea and advise flipping `origin` to GitHub via `git-manager`.
  - Otherwise, inform the user that the repository uses Gitea as `origin` and suggest running `/gitea-to-github`.
- For `gt` (Gitea CLI) repository discovery against sovereign SSH remote on port 2223:
  - Run `gt config set ssh_host gitea.roadtotech.me:2223 --host https://gitea.roadtotech.me` so `gt` maps SSH remotes like `ssh://git@gitea.roadtotech.me:2223/...` to `https://gitea.roadtotech.me`.
- If `gitea.roadtotech.me` or `roadtotech.me` times out with `dial tcp ...:443: i/o timeout`:
  - The residential ISP dynamic WAN IP has renewed and public DNS is pointing to an expired IP.
  - Run `cf-ddns` in bash to automatically sync Cloudflare DNS records with the current public WAN IP.
  - *Context*: `cf-ddns` is a temporary manual workaround. The server-side `dynu-monitor` is deprecated following infrastructure migration to Cloudflare, while the general-purpose `ddns-monitor` (`~/Projects/active/ddns-monitor`) is not yet production-ready.
- If git/ssh fails with `Bad owner or permissions on /home/kiskaadee/.ssh/config`:
  - Home Manager has symlinked `~/.ssh/config` to `/nix/store/...` (owned by `nobody:nogroup`), which OpenSSH strictly rejects.
  - Run `cp -L ~/.ssh/config ~/.ssh/config.tmp && mv ~/.ssh/config.tmp ~/.ssh/config && chmod 600 ~/.ssh/config` to de-symlink it to a regular file owned by the user.

