---
name: qstack
description: Run QStack's compressed vision - design - build - review - deploy loop for side projects, experiments, and small tools. Use to start a new build or decide how to continue an existing one.
---

# QStack

QStack is a low-ceremony build loop for side projects and experiments. It
intentionally skips user stories and formal QA, but keeps enough scope and
verification that the work stays understandable and maintainable.

Read the shared guidance before starting:

- [principles](../../assets/principles.md)
- [artifacts](../../assets/artifacts.md)
- [git-workflow](../../assets/git-workflow.md)
- [ai-usage](../../assets/ai-usage.md)
- [model-selection](../../assets/model-selection.md)
- [qstack-dispatch](../qstack-dispatch/SKILL.md)
- [unslop](../unslop/SKILL.md)

## Loop

```text
vision -> design -> build -> review -> deploy
```

- `qstack-vision`: clarify intent, desire, a short solution summary, boundaries,
  and non-goals.
- `qstack-design`: write the technical design document.
- `qstack-build`: implement the design in small, tested increments.
- `qstack-review`: run automated checks, make it run, and ask the human for
  direction; once satisfied, document the finished build for maintainers.
- `qstack-deploy`: merge or hand off the project.

## Feature docs

QStack works against the repository selected for the task and creates
`agent-docs/` in that repository's root. Each feature gets a stable kebab-case
subfolder, for example `agent-docs/dark-mode/`. Keep that feature's `vision.md`,
`design.md`, `build.md` when present, and `review-notes.md` in the same
subfolder across the initial build, enhancements, and bugfixes.

When the codebase has no native documentation system, the feature subfolder
also gets a short `build.md` next to `design.md`.

If the feature slug or target repository is unclear, ask the human before
creating documentation. Do not invent a different docs convention.

For an enhancement or bugfix, look for the existing feature subfolder before
creating a new one. Ask only if the docs do not make its feature ownership
clear.

## Stage dispatch

- **Vision:** run in the main agent. Do not dispatch a subagent.
- **Design:** follow the run-location and pre-approval review policy in
  [qstack-design](../qstack-design/SKILL.md).
- **Build:** follow the delegation and orchestration policy in
  [qstack-build](../qstack-build/SKILL.md).
- **Review:** run in the main agent. Do not dispatch a subagent.
- **Deploy:** run in the main agent. Do not dispatch a subagent.

## Gates

- Vision gate: the human must explicitly approve the scoped vision before any
  design work starts.
- Design gate: the human must explicitly approve the completed design before
  any build or implementation work starts, including dispatched build work.
- Treat ambiguous responses as not approved. Ask for a clear approval or for
  changes.
- Approval of one gate does not approve the next.
- Editing `vision.md` after vision approval invalidates that approval. Block
  design and build until the human gives fresh explicit approval of
  `vision.md`, and `design.md` is updated or confirmed and gets fresh explicit
  human design approval.
- Editing `design.md` after design approval invalidates that approval. Block
  build until the human gives fresh explicit approval of `design.md`. Routing
  to `qstack-design` without editing `design.md` keeps existing design
  approval valid.

## Routing

Route feedback by which approved artifact must change, not by change size.
For mixed feedback, apply the highest matching branch first:

1. **`vision.md` must change.** Intent, desire, target user, solution direction,
   first runnable slice, boundaries, non-goals, or definition of done changes.
   Route to `qstack-vision` to update `vision.md` and get explicit human
   approval. Then route to `qstack-design` to update or confirm `design.md` and
   get fresh explicit human design approval. Then route to `qstack-build`.
2. **Only `design.md` must change.** Stack or dependencies, architecture, data
   model, public interfaces, routes, commands, file layout, build, run, lint,
   or test commands, or implementation steps change while `vision.md` stays
   unchanged. Route to `qstack-design` to update `design.md` and get fresh
   explicit human design approval, then to `qstack-build`.
3. **Neither document changes.** Code or tests must change to match approved
   documents, or approved build steps remain. Route directly to `qstack-build`
   under existing design approval.

- satisfied with the result -> generate short maintenance docs, then
  `qstack-deploy`.

Start with `qstack-vision` for a new idea. Invoke individual phase skills when
only that phase needs attention.

## Working rules

- Follow [git-workflow](../../assets/git-workflow.md). QStack requires an
  existing Git repository and stops before creating feature artifacts if the
  target is not one. Never run `git init`. Establish or reuse the feature branch
  before creating feature artifacts, and keep branch and worktree cleanup
  scoped to resources QStack created.
- Keep artifacts in the paths defined by
  [artifacts](../../assets/artifacts.md).
- Respect the vision and design gates and get explicit human approval before
  leaving review for deploy.
- After build and review, document the finished implementation using the
  codebase's native documentation system when available, or `build.md` when
  none applies.
- Apply [unslop](../unslop/SKILL.md) to all QStack docs and inline comments.
- Do not add process the current project does not need.
- Prefer small diffs and simple code over completeness for its own sake.
