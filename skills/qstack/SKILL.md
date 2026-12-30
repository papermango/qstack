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
- **Design:** run in the main agent when the design is sufficiently small.
  Otherwise use `qstack-dispatch` to launch a design subagent and a fresh
  review subagent.
- **Build:** the main agent orchestrates. Dispatch build subagents for
  mechanical or parallel work.
- **Review:** run in a fresh review subagent unless the build was so small that
  the build subagent can review its own work.
- **Deploy:** run in the main agent. Do not dispatch a subagent.

When design is not small, ask the user whether they want to apply EGM to the
feature's design doc. If they opt in, run that `design.md` through the
available EGM plugin or skill before asking for approval. If EGM is not
available, say so and continue with the normal QStack review.

## Gates

- Vision gate: the human must explicitly approve the scoped vision before any
  design work starts.
- Design gate: the human must explicitly approve the completed design before
  any build or implementation work starts, including dispatched build work.
- Treat ambiguous responses as not approved. Ask for a clear approval or for
  changes.
- Approval of one gate does not approve the next. If review sends work back to
  vision or design, require the corresponding approval again before moving
  forward.

## Routing

From review, choose the smallest useful change:

- small or technical correction -> `qstack-design`;
- scope or product-direction change -> `qstack-vision`;
- satisfied with the result -> generate short maintenance docs, then
  `qstack-deploy`.

Start with `qstack-vision` for a new idea. Invoke individual phase skills when
only that phase needs attention.

## Working rules

- Apply [git-workflow](../../assets/git-workflow.md) automatically when the
  target repository is a Git repo: establish/reuse the feature branch before
  creating feature artifacts, and keep branch/worktree cleanup safe and scoped
  to resources QStack created.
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
