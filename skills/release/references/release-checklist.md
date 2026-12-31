# Release Checklist

Reference for `release`. Stack-agnostic audit, release-notes generation, tagging, publishing, and milestone closeout recipes.

## 1. Phase A: Read-Only Release Audit

Discover what actually exists in the repository before proposing edits. Never assume a specific language, package manager, or packaging format.

| Area | What to inspect | Typical examples |
| :--- | :--- | :--- |
| Manifests & lockfiles | Version fields and resolved package entries | `Cargo.toml`/`Cargo.lock`, `pyproject.toml`/`uv.lock`, `package.json`/`package-lock.json`, `flake.nix`, module/chart definitions |
| Hardcoded version literals | Stale versions embedded in source, headers, CLI output, or templates | `User-Agent` strings, `--version` constants, example configs |
| Packaging metadata | Repository URL, description, license, homepage, entrypoints | Package manifest metadata, Nix `meta` attributes |
| Private-path & secret leaks | Machine-local links, home paths, tokens | `file:///`, absolute user home directories, stray credentials |
| Doc freshness | `README.md`, `ARCHITECTURE.md`, `ROADMAP.md` alignment with merged PRs | Completed features still marked planned, stale counts or links |
| Changelog | Update only if the repository already maintains one | `CHANGELOG.md` (do not invent one unasked) |
| Milestone readiness | Open issues/PRs blocking the target release | `gh api "repos/{owner}/{repo}/milestones?state=open"` |

### Finding Classification & Routing
- **Already aligned**: zero prep edits needed; move directly to Phase B.
- **Pure version/metadata bumps**: version strings, lockfile sync, packaging metadata, and private-path link fixes eligible for `chore/release-vX.Y.Z`.
- **Code defects**: behavioral bugs or hardcoded runtime values requiring logic or test changes (for example, extracting a constant from manifest metadata). Stop and surface for `/implement` rather than silently patching application logic.
- **Doc lag**: canonical documentation behind merged PRs. Surface for `/reconcile-docs` before cutting the release.

## 2. Phase A: Prep Branch & Draft PR (Only When Needed)

After the user approves the Phase A audit table:
1. Branch from synced `main`: `git switch -c chore/release-vX.Y.Z`.
2. Apply only the approved version, metadata, and lockfile updates.
3. Run the repository's native build, check, and test commands (plus a stale-version / private-path grep).
4. Commit cleanly per [commits.md](../../git-manager/references/commits.md) (domain subject, `why`-focused bullets, `Refs:` trailer when applicable).
5. Push and open a Draft PR (`gh pr create --draft --title "chore(release): prepare vX.Y.Z" ...`).
6. Stop and hand off to `/code-review` (then `/verify` to merge onto `main`). Resume `/release vX.Y.Z` at Phase B once merged.

## 3. Phase B: Pre-Cut Verification

Run every check before presenting the irreversible Phase B gate:

```bash
# Clean, synced main
git status --short
git branch --show-current
git fetch --prune origin
target_sha=$(git rev-parse HEAD)

# Tag must not already exist locally or on origin
git tag -l vX.Y.Z
git ls-remote --tags origin refs/tags/vX.Y.Z

# CI status on exact target SHA
gh run list --branch main --commit "$target_sha"
```

Halt if the working tree is dirty, `HEAD` is not on `main` matching `origin/main`, the tag already exists, or required CI checks are red or pending.

## 4. Release Notes Draft

Derive release notes from merged PRs and commits since the previous tag (omit the range start if this is the first tag):

```bash
prev_tag=$(git describe --tags --abbrev=0 2>/dev/null || echo "")
if [ -n "$prev_tag" ]; then
  git log "${prev_tag}..HEAD" --merges --oneline
  git log "${prev_tag}..HEAD" --no-merges --oneline
else
  git log --merges --oneline
fi
```

Also inspect merged PRs via `gh pr list --state merged --limit 50 --json number,title,mergedAt`. Group notes clearly (highlights, changes, fixes, docs/infra) and include compare/PR links where helpful.

## 5. Phase B: Publish & Verify (After Explicit Approval Only)

Write the approved notes to a temporary file outside the repo (for example via `mktemp`):

```bash
# 1. Create and push annotated tag on verified target SHA
git tag -a vX.Y.Z "$target_sha" -m "Release vX.Y.Z"
git push origin vX.Y.Z

# 2. Publish GitHub Release
gh release create vX.Y.Z --title "vX.Y.Z" --notes-file "$notes_file"

# 3. Verify published Release URL and tag
gh release view vX.Y.Z --json url,tagName,targetCommitish
```

Remove the temporary notes file after verification.

### Optional Milestone Closeout
Only if the user explicitly approved closing the milestone (resolve `{n}` dynamically from `gh api "repos/{owner}/{repo}/milestones?state=open"`):

```bash
gh api -X PATCH "repos/{owner}/{repo}/milestones/{n}" -f state=closed
```
