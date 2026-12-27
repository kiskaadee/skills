# Pedagogical Principles

Stage 2 converts verified findings from [investigation.md](investigation.md) into learning material built for durable mental models, not reference dumps.

## Core Progression

Develop every chapter through this loop:

`Investigate -> Explain -> Connect -> Recall -> Apply -> Evaluate`

Prefer a smaller set of deeply researched, connected chapters over a large pile of shallow summaries.

## Concept-First Explanation Pattern

Introduce unfamiliar concepts, patterns, and terminology before relying on them. For each substantial topic:

1. Introduce the underlying problem.
2. Explain the fundamental concepts needed to understand it.
3. Explain the approach adopted by this repository.
4. Connect the approach to the actual implementation (files, symbols, schemas, tests).
5. Explain why this approach was chosen, where evidence exists.
6. Discuss relevant alternatives and trade-offs.
7. Identify limitations, failure modes, and invariants.
8. Connect the topic to other parts of the system.

Do not repeat full explanations across chapters. Cross-reference previously introduced concepts and maintain the central glossary.

## Diagrams, Excerpts, and Traceability

Use whichever visual or example clarifies the mental model best:
- ASCII or Mermaid diagrams (dependency graphs, sequence/data flows, state machines).
- Execution traces and state transition tables.
- Small, representative code excerpts copied faithfully from the source with file path and symbol references. Only simplify excerpts when explicitly labeled as pseudocode or illustrative.
- Concrete input/output examples.

Reference files, symbols, types, schemas, tests, configuration, and ADRs. Use line numbers as helpful hints, never as the sole navigation mechanism since lines shift.

## Modular and Platform-Independent Material

Keep every chapter self-contained and independent of any specific study app or export format:
- Use descriptive, hierarchical headings.
- Define technical terms clearly before use.
- Separate concepts, mechanisms, and design decisions.
- Write concise paragraphs focused on cause and effect.
- Do not generate flashcard exports, platform-specific imports, or tool-coupled formats.
- Avoid unexplained abbreviations, scattered dependencies needed to answer a question, and oversimplified trade-offs.

## Eleven-Part Chapter Structure (Completeness Checklist)

Use [../resources/chapter.md](../resources/chapter.md) as a completeness checklist, not a rigid form. Combine or omit sections when genuinely irrelevant (for example, in short foundational chapters), as long as the chapter still achieves its learning objectives without gaps:

1. **Learning objectives:** what the learner should be able to explain unaided.
2. **Prerequisites:** concepts and earlier chapters required.
3. **Conceptual foundations:** underlying engineering concepts.
4. **Project implementation:** how the concepts materialize in the repository.
5. **Implementation walkthrough:** modules, symbols, dependencies, and execution paths.
6. **Architecture and relationships:** how the subject connects to surrounding components.
7. **Design decisions and trade-offs:** why the approach exists and what alternatives imply.
8. **Failure modes and edge cases:** what breaks and how the system responds.
9. **Source references:** files, symbols, tests, schemas, configuration, and ADRs.
10. **Practical understanding exercises.**
11. **Active-recall and interview questions** (linked to a separate companion answer key).

## Practical Understanding Exercises

Move from guided investigation to independent reasoning. Do not require edits to the real repository; use hypothetical changes, trace exercises, or disposable examples. State what understanding each exercise tests.

Good exercise types:
- Trace a call across multiple components.
- Reconstruct a component's dependency graph.
- Explain a data structure and its invariants.
- Predict the impact of modifying an interface.
- Diagnose a hypothetical failure from the implementation.
- Identify which test should catch a given regression.
- Argue why an alternative architecture fits poorly or better.
- Propose a change and list every component affected.

## Active-Recall and Interview Questions

Write questions as an experienced engineer evaluating genuine understanding, not rote recall. Mix conceptual, implementation, architectural, debugging, failure-analysis, trade-off, counterfactual, and no-source tracing questions.

Use the five levels as organizational guidance, not a fixed quota. Include only questions that test meaningful understanding for the topic:
1. Foundational understanding.
2. Implementation comprehension.
3. Architectural reasoning.
4. Debugging and failure analysis.
5. Independent design and engineering judgment.

## Companion Answer-Key Rule

Never place answers immediately beside their questions. Put them in a separate companion file using [../resources/answer-key.md](../resources/answer-key.md). For each answer:
- Walk through the reasoning, not just the conclusion.
- Note what makes an answer technically complete.
- Highlight common misconceptions where relevant.
