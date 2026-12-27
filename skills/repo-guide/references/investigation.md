# Investigation Methodology

Stage 1 builds an evidence-based model of the repository before writing any teaching material. Understanding a codebase and teaching it are different tasks: finish collecting facts here, then switch to [pedagogy.md](pedagogy.md).

## Configurable Parameters

Confirm defaults at the start of a new curriculum instead of assuming a specific stack or layout:

| Parameter | Default |
| :--- | :--- |
| Target repository | Current working repository |
| Output directory | `.internal/` |
| Output language | User's preferred language |
| Audience | Repository owner learning the codebase |
| Technical depth | Foundational through advanced |
| Exploration strategy | Bottom-up, then architectural reconstruction |
| Initial execution | Reconnaissance and curriculum proposal only |
| Assessments | Exercises, active recall, interview questions |
| Answer keys | Separate companion files |
| Source traceability | Required |
| Revision provenance | Required |

## Privacy and Git Boundary Check

Run this before creating any file:

1. Inspect `.gitignore` to see whether the output directory is ignored.
2. Check whether any files under the output directory are already tracked in git (for example, `git ls-files <out>`). An ignore rule does not hide already-tracked files. If existing curriculum files are tracked, stop and explain the privacy implications; do not modify or untrack them automatically.
3. Inspect existing contents of the output directory and preserve them even if they do not match the proposed layout.
4. Ensure generated material cannot accidentally enter public history. If the output directory is not ignored, propose the minimal `.gitignore` change and wait for approval. Do not create curriculum files until the boundary is verified.

That minimal `.gitignore` edit is the only permitted change outside the output directory. Reconnaissance itself must remain read-only and create no files.

## Five-Layer Bottom-Up Exploration

Adapt depth and naming to what actually exists in the repository. Skip layers or subtopics that do not apply rather than inventing content.

### Layer 1: Repository Foundations
- Directory structure and responsibilities.
- Languages, runtimes, and their roles.
- Build systems, package managers, dependencies, and developer tooling.
- Entry points and executable components.
- Configuration and environment management.
- Testing infrastructure.

### Layer 2: Fundamental Implementation Units
For each relevant module, function, class, type, or data structure, identify:
- Responsibility, inputs, and outputs.
- Dependencies and callers.
- Side effects and persistence interactions.
- Invariants it must preserve.
- Error-handling behavior.
- Why it exists (when evidenced).
- How it is tested.

### Layer 3: Architectural Components
Connect lower-level units into larger components:
- Component boundaries and separation of responsibilities.
- Dependency relationships and communication mechanisms.
- Data ownership and control flow.
- Persistence, security, and concurrency boundaries.
- Architectural patterns used, their motivations, trade-offs, and alternatives.

### Layer 4: System Behavior
Reconstruct real end-to-end execution paths discovered in the source (such as startup/shutdown, initialization, user or CLI flows, core domain lifecycles, state transitions, persistence, export, and failure paths). Trace how control and data cross component boundaries.

### Layer 5: Cross-Cutting Concerns
Cover only concerns that actually exist or matter to the current implementation: security/trust boundaries, auth, input validation, data integrity, transactions, error propagation, concurrency, testing strategy, observability, performance, packaging, and deployment. Clearly separate implemented behavior from planned work.

## Evidence Classification

Label claims explicitly whenever status could be ambiguous:

- **Implemented:** verified directly in the current source code.
- **Documented:** stated in existing project documentation.
- **Planned:** intended but not implemented.
- **Inferred:** reasonable interpretation supported by indirect evidence.
- **Unknown:** not established by available evidence.

Do not invent behavior, architectural rationale, or historical intent. If existing documentation or ADRs explain a decision, cite them; if nothing explains why, say so. When implementation and documentation disagree, report the discrepancy instead of silently picking one.

## Component Investigation Protocol

Never infer behavior from filenames, class names, docstrings, diagrams, or test names alone. For each substantial component:

1. Locate its implementation.
2. Identify public interfaces and important internal symbols.
3. Trace dependencies and callers.
4. Inspect its tests and assertions.
5. Identify relevant schemas, configuration, and ADRs.
6. Trace inputs, outputs, side effects, and error paths.
7. Compare implementation against existing documentation.
8. Record unresolved questions and evidence gaps.

## Inspecting Tests

Do not claim a behavior is verified just because a test exists. When inspecting tests, establish:
- Intended behavior protected by the test.
- Required setup and fixtures.
- Execution path exercised.
- What each key assertion actually protects, and which regressions it would catch.
- What the test does **not** establish.
- Test category (unit, integration, end-to-end, or other) and why.

Distinguish failures caused by the application from failures caused by missing environment dependencies or infrastructure.

## Unresolved Questions Record

Keep a lightweight log of significant unknowns instead of filling gaps with plausible guesses. Prioritize questions affecting architecture, security, data integrity, or core execution paths.

For each unresolved question, record:
- The question.
- Why it matters.
- What has already been investigated.
- Available evidence.
- What remains unknown.
- What would establish a definitive answer.
