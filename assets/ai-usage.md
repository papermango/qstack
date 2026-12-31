# QStack AI Usage

Follow each phase skill's dispatch policy for when subagents are allowed. The
goal is lower cost, better cache hits, and less rework.

## Cache discipline

- Keep canonical artifacts small, stable, and in fixed paths.
- Edit documents incrementally instead of regenerating them.
- Preserve heading order and wording that does not need to change.
- Pass file paths and short excerpts instead of re-pasting whole files.
- Reuse repository context already in the session; do not re-discover the repo
  for every task.
- Avoid changing unrelated files in the same edit, which expands diffs and
  weakens cache reuse.

## Model and subagent routing

Phase skills decide whether a subagent runs and what task it gets. Resolve
exact model IDs only through [model-selection.md](model-selection.md); do not
choose models here by task type or adjectives. If a selection is blank, inherit
current session model rather than guessing.

When delegating in parallel:

- give disjoint write scopes;
- name exact input and output paths;
- state the expected output shape;
- forbid overlapping or duplicative work;
- integrate results locally after workers finish.

## Verification ordering

Use this order for build and review checks:

1. Run focused tests for the current change.
2. Run lint.
3. Run the full test command from `design.md` at slice or batch completion and
   in review.

Do not ask for exhaustive coverage. Ask for tests that protect the behavior the
current increment actually implements.

## Context budgeting

- Keep `SKILL.md` instructions short.
- Put detailed phase-specific material in the skill or shared resource that is
  relevant at that moment.
- Follow the asset-read and skill-invocation triggers in `qstack`'s Shared
  guidance section. Do not re-invoke loaded skills or re-read loaded assets
  unless the file changes on disk.
