---
name: qstack-build
description: Implement an explicitly approved QStack design in small, testable increments. Use only after the design gate passes, and prefer cache-friendly edits plus scoped delegation for mechanical work.
---

# QStack Build

Implement the feature's explicitly approved
`agent-docs/<feature-slug>/design.md` in small increments. Do not re-plan the
project in chat; keep the design as the source of truth.

Before building, verify that the human explicitly approved the design. If that
gate has not passed, stop and route to `qstack-design`.

## Orchestration

- The main agent owns build orchestration and integration.
- Dispatch build subagents for mechanical or parallel work using
  `qstack-dispatch`.
- Give each build subagent a disjoint write scope and exact input/output paths.
- Do not dispatch the whole build as one opaque subagent unless the scope is
  naturally isolated.
- Follow [git-workflow](../../assets/git-workflow.md): use a separate
  task-branch worktree for each isolated parallel task, integrate and verify
  its result on the feature branch, then remove the QStack-created task
  worktree and branch when safely merged. Do not force cleanup or remove
  resources belonging to another agent.

## Writing

- Apply [unslop](../unslop/SKILL.md) to inline comments and any documentation
  updated during build.
- Keep inline comments focused on non-obvious intent, constraints, and
  invariants instead of restating the code.

## Increment loop

For each implementation step:

1. Choose the smallest coherent slice from the design.
2. Implement it with the fewest files and abstractions needed.
3. Add focused unit tests for the behavior in that slice.
4. Run the narrowest test first, then lint.
5. Run or build the app to confirm the slice still works.
6. Update `README.md` and the feature's `design.md` only when the implementation changed
   a command, interface, or planned step.

## Testing

- Tests should be reasonably comprehensive for the current increment, not
  exhaustive.
- Cover the happy path and the important edge cases.
- Do not add test scaffolding that is larger than the code it protects.

## AI efficiency

- Follow [ai-usage](../../assets/ai-usage.md).
- Delegate boilerplate, file discovery, tests, lint fixes, and simple refactors
  to smaller models or scoped subagents.
- Give each delegated task exact paths, a bounded scope, and a clear expected
  output.
- Keep parallel workers on disjoint files.

## Routing

Build checks each slice in the Increment loop. Enter review for the integrated
pass after all steps complete, or earlier only on explicit user request:

- Increment complete -> continue to the next step.
- All steps in `design.md` complete -> `qstack-review`.
- Explicit user request to review progress, run checks, or try the app ->
  `qstack-review` early.
- Implementation reveals a flawed design -> stop and route to
  `qstack-design`.

Do not add unplanned features. If a useful idea appears, write it in
the feature's `review-notes.md` for review rather than building it silently.
