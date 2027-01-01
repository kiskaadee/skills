---
name: hamlet
description: >-
  Adversarial pre-commitment decision review that tests a proposed option against
  doing nothing (preserving the current system). Use when explicitly invoked with
  /hamlet after exploring options to verify whether implementing beats keeping
  the status quo. Not for post-code diff review (code-review), recording decided
  ADRs (document), or root-cause debugging (diagnose).
disable-model-invocation: true
---

# Hamlet

## Use when
- `/hamlet <option or idea>`: pressure-testing one proposed option against doing nothing before committing to build it.
- Not for post-code review (`code-review`), recording decided ADRs (`document`), or root-cause debugging (`diagnose`).

## Steps
Stay strictly read-only: never edit files, create branches or issues, or write ADRs.

1. **Verify the baseline in the repo (read-only).** Resolve the target option from `<option>` or the preceding discussion. When inside a repository, inspect the relevant code, config, and docs directly rather than trusting chat summaries of the current implementation.
2. **Assume status quo wins.** Adopt an adversarial posture: doing nothing is the default winner until the proposed option demonstrates concrete, observed value that outweighs permanent lifecycle cost.
3. **Evaluate across four fixed lenses.** Separate *observed facts* from *assumptions or estimates*; never fabricate numeric scores:
   - **Observed pain vs. hypothetical:** what doing nothing actually costs today (immediate, accumulating, or opportunity) vs. speculative future benefit.
   - **Permanent lifecycle cost:** what new maintenance, tests, docs, dependencies, config, or failure modes exist solely because we build this.
   - **Reversibility and smaller slice:** one-way vs. two-way door, and whether a smaller alternative captures most of the benefit.
   - **Evidence and uncertainty:** unverified assumptions or missing measurements that could flip the decision.
4. **Compare states side by side.** Emit a compact `Implement` vs. `Do nothing` table covering only dimensions that materially move this decision (no checkbox padding), followed by **Hidden costs**, **Unverified assumptions**, and **Decision sensitivity** (what observable evidence would change the verdict).
5. **Deliver one verdict and a revisit condition.** Choose exactly one of **`Implement`**, **`Do nothing`**, **`Defer pending evidence`**, or **`Reduce scope`** (naming the smaller slice), with concise reasoning and a falsifiable **Revisit condition**.

## Your call
- Decide whether to implement, keep the status quo, defer, or reduce scope.
- Decide whether the reasoning warrants a durable ADR or discussion record via `/document`.

## Done when
- The baseline is verified against repository evidence (when in a repo), the comparative table, four-lens findings, single verdict, and falsifiable `Revisit condition` are delivered with zero repository mutations.

## Hands off to
- `document`: when the decision and trade-offs warrant a durable ADR or discussion (`Suggested Next Step: /document`).
- `projects`: when the verdict is `Implement` or `Reduce scope` and work needs decomposition (`Suggested Next Step: /projects`).
- `diagnose`: when `Defer pending evidence` requires measuring or proving an unknown runtime bottleneck (`Suggested Next Step: /diagnose`).
- Emit one outcome-matched `Suggested Next Step:` on standalone turns only when an action exists; suppress when delegated per [skeleton.md](../build-skill/references/skeleton.md).
