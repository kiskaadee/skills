# Provenance, Maintenance, and Quality Checks

A curriculum describes a specific revision of a repository, not permanent truth. Track provenance so stale chapters can be reviewed selectively instead of regenerating everything.

## Suggested Output Layout

Adapt the layout to match the actual architecture. Never create empty directories or chapters just to fill a template.

```text
<output-dir>/
├── README.md              # Central index, roadmap, and repo revision metadata
├── glossary.md            # Evolving central glossary
└── curriculum/
    ├── foundations/
    ├── implementation/
    ├── architecture/
    ├── execution-flows/
    ├── cross-cutting/
    └── appendices/        # Optional: unresolved questions, investigation notes
```

## Central Index (`<out>/README.md`)

Use [../resources/curriculum-index.md](../resources/curriculum-index.md). Include:
- Project overview and curriculum structure.
- Recommended reading order, chapter descriptions, learning objectives, and prerequisites.
- Links to all generated chapters, answer keys, and glossary.
- Current exploration status, uncovered topics, and known knowledge gaps.
- Suggested active-recall revisit progression.
- Repository revision metadata: git commit SHA, current branch, git tag (only if one exists; distinguish tags from package versions), repository/package version (if defined), date of the pass, and working-tree state (clean or dirty).

## Document-Level Provenance and Status

Every substantial chapter carries lightweight provenance metadata (commit SHA, version if defined, date last investigated, status, clean/dirty note, relevant source files/symbols, ADRs, and tests).

If the working tree was dirty during investigation, record where practical:
- Relevant modified and untracked paths.
- Whether staged and unstaged changes exist.
- Whether the investigation considered those changes.

Never imply that a dirty working tree is fully represented by its commit SHA.

Use only these explicit statuses:
- `current`: investigated against the recorded revision with verified source evidence.
- `needs-review`: potentially affected by later repository changes.
- `in-progress`: investigation or authoring is incomplete.
- `blocked`: cannot be completed because required evidence is unavailable.

Never mark a chapter `current` merely because it was recently edited. When the repository changes, inspect which source paths changed and mark only dependent chapters `needs-review`.

## Central Glossary (`<out>/glossary.md`)

Maintain one evolving glossary covering general CS concepts, architecture terms, language/runtime concepts, persistence, networking, security, testing, and project-specific terms or abbreviations. Use [../resources/glossary-entry.md](../resources/glossary-entry.md). Do not turn the glossary into a dictionary of every technical word encountered: include only terms that matter to understanding the repository or that the learner will encounter repeatedly. Every entry includes term, concise definition, context in this repository, and links to chapters and source locations.

## Verification Checklist

Run before finishing any chapter or curriculum phase:

- [ ] Output stays inside the configured output directory (only a minimal `.gitignore` edit allowed outside it).
- [ ] Existing files in the output directory were preserved.
- [ ] Every behavioral claim is backed by inspected source code, or explicitly labeled (`Documented`, `Planned`, `Inferred`, `Unknown`).
- [ ] Discrepancies between code and docs are surfaced, not smoothed over.
- [ ] Unresolved questions are logged rather than guessed away.
- [ ] Unfamiliar terms are defined before use and added to `glossary.md`.
- [ ] Code excerpts match the real source, or are marked as pseudocode/illustrative.
- [ ] References combine paths and symbols (not line numbers alone).
- [ ] Chapter covers the relevant parts of the 11-part checklist in `pedagogy.md` (combining or omitting only genuinely irrelevant sections), with questions separated from the companion answer key.
- [ ] Provenance header accurately reflects commit SHA, branch/version, date, clean/dirty state, and status.
- [ ] Relative links between index, chapters, answer keys, and glossary resolve cleanly.
- [ ] Output is platform-independent (no study-app exports or proprietary import formats).

## End-of-Phase Report

Close each development phase with a concise report covering:
1. What was investigated.
2. What was written or updated.
3. What remains incomplete.
4. What uncertainties or discrepancies remain.
5. Which chapters should be studied next (and any ready handoff to `/practice`, `/document`, or `/reconcile-docs`).
