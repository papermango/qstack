# QStack AI Usage

Follow each phase skill's dispatch policy for when subagents are allowed. The
goal is lower cost, better cache hits, and less rework.

## Cache discipline

- Keep canonical artifacts in their fixed paths and edit only changed sections.
- Edit documents incrementally instead of regenerating them.
- Preserve heading order and wording that does not need to change.
- Pass exact file paths or relevant inline excerpts instead of re-pasting
  whole files.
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

Test coverage follows the Testing rules in `qstack-build`: design step
behavior, contract error and boundary cases, and regression tests for fixed
bugs.

## Context budgeting

- Keep phase procedures in `SKILL.md` and shared rules in linked assets rather
  than duplicating rules across files. Put detailed reference material in a
  linked reference and load it only on its trigger.
- Follow the asset-read and skill-invocation triggers in `qstack`'s Shared
  guidance section. Do not re-invoke loaded skills or re-read loaded assets
  unless the file changes on disk.
