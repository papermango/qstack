---
name: qstack
description: Run QStack's compressed vision - design - build - review - deploy loop for side projects, experiments, and small tools. Use to start a new build or decide how to continue an existing one.
---

# QStack

QStack is a low-ceremony build loop for side projects and experiments. It uses
short scoped visions instead of user stories and keeps scope and verification
clear enough that the work stays understandable and maintainable.

## Shared guidance

Asset files are Markdown files read with file tools. Skill files load as full
`SKILL.md` bodies when invoked through the environment's skill mechanism (or
read only when no skill mechanism exists). Skill links do not auto-load files
until invoked or read, and a skill body never loads partially.

Read these asset files once at QStack start before creating branches or feature
files, and re-read only if a file changes on disk:

- [principles](../../assets/principles.md)
- [artifacts](../../assets/artifacts.md)
- [git-workflow](../../assets/git-workflow.md)

Read these remaining asset files on the stated event only, once per session
unless the file changes on disk:

- [ai-usage](../../assets/ai-usage.md): immediately before the first
  `qstack-build` slice starts; apply through build and review.
- [model-selection](../../assets/model-selection.md): only when resolving an
  exact model ID for a subagent or a user-requested model choice (apply only
  the current provider's section).
- [stack-and-strategy](../qstack-design/references/stack-and-strategy.md):
  while `qstack-design` writes or updates implementation strategy and tech
  stack sections.

Invoke these skills at these events only. Each loads the full `SKILL.md` once;
do not invoke or read a loaded skill again unless its file changes on disk:

- `qstack-dispatch`: immediately before dispatching a subagent (invoke via the
  skill mechanism when available, otherwise read `../qstack-dispatch/SKILL.md`).
- `unslop`: before the first write or edit of a QStack doc or code comment in
  the session, then apply to all later docs and comments.

## Loop

```text
vision -> design -> build -> review -> deploy
```

- `qstack-vision`: clarify intent, desire, a solution summary paragraph,
  boundaries, and non-goals.
- `qstack-design`: write the technical design document.
- `qstack-build`: implement approved design steps in tested build slices.
- `qstack-review`: open or update PR into parent branch, run automated checks,
  make it run, and get explicit human review approval; then write maintenance
  docs and push the final PR commit.
- `qstack-deploy`: close (merge) the approved PR into parent branch after
  explicit close approval, then sync local parent and clean up safely.

## Feature docs

Target repo is the current working directory's Git root unless the user
explicitly named a different repository path. If a user-named target is
missing, is not a Git repository, or multiple targets are ambiguous, ask once
before creating files or branches.

Create `agent-docs/` in that repository's root with one feature subfolder per
feature named by a stable kebab-case `<slug>`. Keep `vision.md`, `design.md`,
and `review-notes.md` in that folder, and write `build.md` next to `design.md`
after review approval, carrying them across initial build, enhancements, and
bugfixes. Do not invent a different docs convention.

Choose `<slug>` and its folder in this order:

1. Use a slug the user gave, or the single existing `agent-docs/<slug>/` folder
   whose `vision.md` matches the feature the user explicitly named to enhance
   or fix.
2. Otherwise propose a kebab-case slug from the feature name. When
   `agent-docs/<slug>/` does not exist, use it for a new folder without a
   separate pre-question. Include the slug and `agent-docs/<slug>/` path in the
   Vision gate prompt so the human approves it together with `vision.md`.
3. If that proposed folder already exists for a different feature, or it is
   unclear whether its `vision.md` is the same feature, stop and ask the human
   for the existing slug to reuse or a new slug. Never overwrite another
   feature's docs or pick a near-duplicate slug silently.

Create or reuse the feature branch with `<slug>` before writing feature
artifacts under `git-workflow`. Before the first vision commit and push, if
the human requests a different slug at the Vision gate, rename the local
branch with `git branch -m <new-branch>` and move the `agent-docs` folder
together to the new slug (feature sync pushes happen only after vision
approval). After first push or on an
existing branch, ask before changing slugs or moving folders.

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

If the user explicitly names or asks for a single phase, invoke that phase
skill; it enforces its own upstream approval gates and routes upstream if they
are not met.

Otherwise start a new idea at `qstack-vision`. For an existing feature folder,
resume at the first unsatisfied stage in this order:

1. No approved `vision.md` -> `qstack-vision` (present or update existing
   `vision.md` draft rather than regenerating it blindly).
2. Approved `vision.md` and no approved `design.md` -> `qstack-design`.
3. Approved `design.md` and approved build steps incomplete -> `qstack-build`.
4. Build steps complete (or user asks for review) with no current review
   approval -> `qstack-review`.
5. Review approved and final commit pushed -> `qstack-deploy`.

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
- After explicit review approval, follow Maintenance docs in `qstack-review`
  (write `build.md` for every feature and update affected existing native doc
  comments), pass post-doc lint and full tests, and push before PR close.
- Apply [unslop](../unslop/SKILL.md) to all QStack docs and inline comments.
- Do not add phases, approval gates, or artifact types beyond those defined by
  QStack skills unless the user asks.
- Reuse existing repo patterns and stay within approved `design.md` steps. Add
  no wrapper, abstraction, or config option those steps do not require.
