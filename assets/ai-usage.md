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

Main model:

- vision and scope decisions;
- architectural design;
- review verification;
- user-facing direction and tradeoffs.

Tasks suited to a smaller model when a phase policy delegates them:

- boilerplate and repetitive edits;
- focused unit tests;
- lint fixes;
- file discovery;
- simple refactors;
- README and command updates.

Phase skills decide whether delegation happens at all. Follow `qstack-build`'s
Orchestration policy for build subagents.

For provider-specific model choices, read
[model-selection.md](model-selection.md). If a selection is blank, inherit the
current model rather than guessing.

When delegating in parallel:

- give disjoint write scopes;
- name exact input and output paths;
- state the expected output shape;
- forbid overlapping or duplicative work;
- integrate results locally after workers finish.

## Verification ordering

1. Run the narrowest relevant test first.
2. Run the focused test file for the current increment.
3. Run lint.
4. Run the full test command when the increment is complete.

Do not ask for exhaustive coverage. Ask for tests that protect the behavior the
current increment actually implements.

## Context budgeting

- Keep `SKILL.md` instructions short.
- Put detailed phase-specific material in the skill or shared resource that is
  relevant at that moment.
- Do not load every reference at once. Read [artifacts.md](artifacts.md) when
  starting a phase, and [principles.md](principles.md) when routing the loop.
