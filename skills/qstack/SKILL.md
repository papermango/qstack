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
- `qstack-review`: open or update PR into parent branch, run automated checks,
  make it run, and get explicit human review approval; then write maintenance
  docs and push the final PR commit.
- `qstack-deploy`: close (merge) the approved PR into parent branch after
  explicit close approval, then sync local parent and clean up safely.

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
- Review approval gate: passing review for handoff requires explicit human
  approval of the reviewed build. Treat vague praise or ambiguous replies as
  not approved. Code or test edits after review approval invalidate it and
  require fresh checks and fresh review approval. Review approval alone never
  merges the PR; only `qstack-deploy`'s explicit close approval merges it.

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
4. **Explicit review approval for handoff.** Human explicitly approves the
   reviewed build. Update maintenance docs and review notes, pass post-doc
   test and lint, and push the final feature commit, then route to
   `qstack-deploy` with the PR number, URL, and approved HEAD commit SHA.

Start with `qstack-vision` for a new idea. Invoke individual phase skills when
only that phase needs attention.

## Working rules

- Follow [git-workflow](../../assets/git-workflow.md). QStack requires an
  existing Git repository with a PR-capable GitHub remote and an installed,
  authenticated `gh` CLI; run its preflight checks before feature artifacts.
  Never run `git init`, force-push, or push directly to the parent branch.
  Establish or reuse the feature branch from its parent branch before feature
  artifacts, push feature commits at sync points, and keep cleanup scoped to
  QStack-created resources.
- Keep artifacts in the paths defined by
  [artifacts](../../assets/artifacts.md).
- Respect vision, design, and review approval gates. Review approval never
  merges the PR. Only `qstack-deploy`'s explicit close approval merges the
  approved PR head via `gh pr merge`, after PR checks pass.
- Write or update maintenance documentation after explicit review approval,
  pass post-doc test and lint, and push before PR close, using the codebase's
  native documentation system when available, or `build.md` when none applies.
- Apply [unslop](../unslop/SKILL.md) to all QStack docs and inline comments.
- Do not add process the current project does not need.
- Prefer small diffs and simple code over completeness for its own sake.
