---
name: qstack-build
description: Implement an explicitly approved QStack design in tested build slices. Use only after the design gate passes. Implement slices in build subagents by default, in parallel when at least two slices are independent and ready.
---

# QStack Build

Implement the feature's explicitly approved
`agent-docs/<feature-slug>/design.md` in its ordered build steps. Do not re-plan
the project in chat; keep the design as the source of truth.

Before building, confirm that the target is inside an existing Git repository
with `git rev-parse --show-toplevel`. If it is not, stop and tell the user that
QStack requires a Git repository. Never run `git init`.

Before building, verify that the human explicitly approved the design. If that
gate has not passed, stop and route to `qstack-design`.

## Orchestration

Main agent owns build orchestration, integration, merge and non-design check
fixes, and shared documentation. Build slices run in build subagents by default
on the configured build model.

Two build slices can run in parallel only when both conditions hold:

- Neither needs code, files, or generated output from the other. All inputs
  each slice needs already exist on the current feature branch.
- Main can name an exact write file set for each slice before dispatch, and the
  sets do not overlap. Include manifests, lockfiles, config files, and generated
  registries. Two slices that write the same file cannot run in parallel.

Group ready independent slices into parallel batches of two or more workers,
with one coherent build slice or a few tightly related steps per worker. Do not
split work into tiny per-file tasks just to add workers. When only one slice is
ready to build, dispatch one build subagent and let it finish before starting
the next slice. Give the whole build to one subagent only if the user explicitly
asks.

Main implements a slice inline instead of dispatching only when the user asks
main to build inline, or when all of these carve-out conditions hold:

- The slice edits exactly one file.
- Main already read that file in this session.
- The slice changes no public interfaces, routes, or commands, adds or changes
  no dependencies, and needs no edit to `design.md`.

For each batch, follow [git-workflow](../../assets/git-workflow.md) to create
one worktree and task branch per worker from the same current feature branch
commit. Set each worker's working directory to its worktree and give it the
exact write paths allowed inside that worktree.

Main already holds `vision.md` and `design.md` in context, so write the needed
excerpts directly into each worker's starting prompt. Include from `vision.md`
the relevant intent, boundaries, non-goals, and definition of done items for
the slice. Include from `design.md` the assigned steps, relevant architecture
and file layout details, data model or public interface contracts the slice
touches, and the exact focused test and lint commands. Tell workers not to read
`vision.md` or `design.md` and to report a blocker if the prompt lacks context.
Give workers self-contained task prompts, not build orchestration or git
integration instructions.

Workers write only assigned source and test files inside their worktrees. They
never edit `vision.md`, `design.md`, `review-notes.md`, or `README.md`, never
push, fetch, or pull, and never dispatch subagents, merge branches, or remove
worktrees or branches. Each worker runs
the focused test and lint commands from its prompt plus non-server build checks
for its slice, and finishes all assigned edits and checks before ending its
run.

Require each worker's final response to contain only:

- Changed file paths, as exact paths.
- Checks run and pass or fail for each command.
- Blockers, stated as none or with failing test names and key error lines.
- Out-of-scope ideas, stated as none or as one-sentence suggestions.

Do not ask workers for full diffs or raw test logs. List expected source and
test file paths as file outputs in the dispatch prompt and the fields above as
the response format. Main inspects Git status and failure output directly when
a check fails or a merge conflicts. Main waits for
final reports from every worker in the batch before integrating under
`git-workflow`. Never treat a subagent handle or partial message as completion.
Main does not implement delegated slices or edit worker worktrees while the
batch runs. After integration, main applies step 6 of the Increment loop on the
feature branch if shared docs need updates.

## Writing

- Apply [unslop](../unslop/SKILL.md) to inline comments and any documentation
  updated during build.
- Inline comments explain why code exists: external constraints, invariants,
  workarounds, and non-local side effects. Do not narrate what each line does.

## Increment loop

Main runs this loop only for slices built inline under Orchestration. Delegated
slices are implemented and checked in worker worktrees and verified on the
feature branch under `git-workflow`. For each inline implementation step:

1. Take the next uncompleted implementation step from `design.md`.
2. Implement it by editing only files in that step's scope and reusing existing
   abstractions before adding new ones.
3. Add tests under the Testing rules below for that step.
4. Run focused tests for the slice, then lint, then the full test command from
   `design.md`.
5. Run or build the app to confirm the slice still works.
6. Never edit `design.md` during build. Update `README.md` only on the feature
   branch when approved implementation changes what `README.md` documents.

## Testing

These rules apply to worker slices, inline slices, and review verification:

- Cover the behavior specified by the current `design.md` step.
- Cover each validation error, failure return or exception, and boundary case
  defined by that step's interface or input contract.
- For every bug fixed in build or review, add a regression test that fails
  without the fix and passes with it.
- Use the repo's existing test runner, fixtures, and helpers; do not build
  custom test infrastructure.

## AI efficiency

- Follow [ai-usage](../../assets/ai-usage.md) for context reuse and parallel
  hygiene. Build subagent model IDs come only from `model-selection` through
  `qstack-dispatch`. Build subagent dispatch follows Orchestration only.
- Give each delegated task exact input and write paths and a clear expected
  report.

## Routing

Do not build behavior outside approved `vision.md` and `design.md`. Route build
work as follows:

- Slice complete within approved `design.md` -> continue to next step or batch.
- All steps in `design.md` complete -> `qstack-review` for the integrated pass.
- User explicitly asks to review progress, run checks, or try the app ->
  `qstack-review` early.
- Completing an item requires changing `design.md` (dependencies, architecture,
  data model, public interfaces, routes, commands, file layout, build, run,
  lint, or test commands, or implementation steps) -> pause work on that item
  before building the deviation. Workers report it as a blocker in their final
  response and main pauses dependent items. Route to `qstack-design` to update
  `design.md` and get fresh explicit human design approval, then resume affected
  items. Independent items not affected by that decision may finish under
  existing approval.
- Proceeding correctly requires changing `vision.md` -> pause affected work
  and route to `qstack-vision` for vision update and explicit approval, then
  `qstack-design` for updated `design.md` and fresh design approval, then build.

For feature ideas outside approved `vision.md` and `design.md`:

1. Do not build them in this pass.
2. Main agent appends ideas it notices or workers report, each with its date,
   under a trailing `## Unapproved ideas` section in `review-notes.md`.
3. Never treat entries in `## Unapproved ideas` as human decisions, vision
   scope, or design approval. Build an idea only after the human approves it
   and the vision and design gates pass.
