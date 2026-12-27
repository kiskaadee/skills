---
name: repo-guide
description: >-
  Reverse-engineers an existing software repository into a private, evidence-grounded
  learning curriculum with exercises, active-recall questions, and separate answer keys.
  Use when explicitly invoked with /repo-guide to build or update a codebase textbook.
disable-model-invocation: true
---

# Repo Guide

Transform an existing repository into a private, progressively structured engineering curriculum that lets the owner explain, trace, debug, modify, and extend the system independently.

## Use when
- `/repo-guide [output-dir]`: starting a new curriculum (defaults to `.internal/`).
- `/repo-guide next` or `/repo-guide <chapter>`: authoring or reviewing the next chapter after the plan is approved.
- Not for canonical public docs (`reconcile-docs`), single-session notes (`document`), or live Socratic tutoring (`practice`).

## Steps
1. **Verify privacy and output boundary.** Inspect `.gitignore`, tracked files, and existing contents of the output directory (default `.internal/`). Preserve existing files. If existing curriculum files are tracked, stop and explain the privacy implications (do not modify or untrack them automatically). If the directory is not ignored, propose the minimal `.gitignore` change and wait for approval. Do not create any curriculum files until the boundary is verified.
2. **Investigate (Stage 1, read-only).** Record git revision provenance per [references/provenance-and-quality.md](references/provenance-and-quality.md). Explore bottom-up across the 5 layers in [references/investigation.md](references/investigation.md). Separate verified facts from documented intent, plans, inferences, and unknowns. Do not write any files during reconnaissance.
3. **Propose curriculum (checkpoint).** Present the component map, proposed directory layout and curriculum structure, reading order, prerequisites, first chapter, and initial knowledge gaps. **Stop here and wait for explicit approval** of the structure and sequence before creating the index, glossary, or any chapter.
4. **Bootstrap index and glossary.** After approval, create `<out>/README.md` and `<out>/glossary.md` using [resources/curriculum-index.md](resources/curriculum-index.md) and [resources/glossary-entry.md](resources/glossary-entry.md).
5. **Author incrementally (Stage 2).** Write one chapter at a time following `Investigate -> Explain -> Connect -> Recall -> Apply -> Evaluate` per [references/pedagogy.md](references/pedagogy.md). Use [resources/chapter.md](resources/chapter.md) and put answers only in a separate [resources/answer-key.md](resources/answer-key.md). Update the index and glossary as concepts land.
6. **Verify and report.** Check source traceability, provenance metadata, link integrity, and completeness against [references/provenance-and-quality.md](references/provenance-and-quality.md). Report what was investigated, written, still incomplete, unresolved questions, and which chapter to study next.

Never modify project source code, tests, public documentation, dependencies, or git history. Never equate file count with understanding.

## Your call
- **Parameters**: output directory (default `.internal/`), output language, target depth, and whether to add a `.gitignore` entry if missing.
- **Curriculum approval**: approve or revise the proposed chapter structure and sequence before Stage 2 starts (step 3).
- **Pacing and drift**: choose which chapter to write next, and whether to revisit chapters marked `needs-review` after repository changes.

## Done when
- **Plan approved (initial pass)**: privacy boundary is verified, the user has explicitly approved the proposed curriculum structure and sequence, and `<out>/README.md` and `<out>/glossary.md` exist with accurate revision provenance. (This does not mean the curriculum itself is complete.)
- **Chapter pass**: the requested chapter and its separate answer key pass [references/provenance-and-quality.md](references/provenance-and-quality.md), link cleanly from the index and glossary, and unresolved questions are recorded.

## Hands off to
- `practice`: to run interactive recall or Socratic tutoring on a finished chapter (`Suggested Next Step: /practice <topic>`).
- `document`: when investigation surfaces a durable engineering insight worth saving in `docs/` (`Suggested Next Step: /document`).
- `reconcile-docs`: when code contradicts public documentation (`Suggested Next Step: /reconcile-docs`).
- `git-manager`: when a minimal `.gitignore` update needs committing (`Suggested Next Step: /git-manager`). Never commit private curriculum files.
- Emit one outcome-matched `Suggested Next Step:` on standalone turns only when an actual next action exists (not as boilerplate); suppress when delegated per [skeleton](../build-skill/references/skeleton.md).
