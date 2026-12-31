# QStack Principles

QStack is for side projects, experiments, and small tools. The goal is a
compressed SDLC that keeps work understandable and maintainable without the
ceremony of a production engineering process.

## The loop

```text
vision -> design -> build -> review -> deploy
```

- **Vision** clarifies intent, desire, and boundaries.
- **Design** turns the human-approved vision into a technical design. Vision
  and design are explicit human gates: approve vision before design starts,
  and approve design before build starts.
- **Build** implements the approved design in build slices on a feature branch.
- **Review** opens or updates the feature PR into its parent branch, runs
  automated checks, and gets human direction and explicit review approval.
- **Deploy** closes (merges) the approved PR into its parent branch after
  explicit close approval, then syncs local parent safely.

After review, route by which approved artifact must change:

- Feedback that changes intent, desire, scope, boundaries, non-goals, or other
  `vision.md` content goes to vision for update and explicit human approval,
  then to design for updated `design.md` and fresh explicit design approval
  before build.
- Feedback that changes only technical design content in `design.md` goes to
  design for a `design.md` update and fresh explicit design approval before
  build.
- Implementation work that leaves both `vision.md` and `design.md` unchanged
  goes back to build under existing design approval.
- Passing review for handoff requires explicit human review approval. Update
  maintenance docs, pass test and lint, and push the final feature commit, then
  enter deploy to get explicit PR close approval and merge the PR.

## Scope, not user stories

Do not invent user stories, personas, epics, or acceptance-test matrices.
Instead, write `vision.md` to record:

- what is being built and why;
- who or what it is for;
- one paragraph describing the solution and how it meets intent and desire,
  before the first runnable slice;
- the first runnable slice;
- explicit non-goals and boundaries;
- a definition of done;
- risks and unknowns.

Target one page for `vision.md`; never drop a required answer to fit length.
The point is a defined and scoped idea, not a requirements document.

## Feature docs

Create `agent-docs/` in the target repository and put each feature's `vision.md`,
`design.md`, `review-notes.md`, and `build.md` (written after review approval)
in one subfolder named with a stable feature slug. Reuse the same subfolder for
later enhancements and bugfixes to the same feature.

## Design before build

A good design specifies architecture, data, interfaces, files, commands, and
implementation steps concretely enough to implement without reopening approved
decisions, and covers every item in `qstack-design` Outcomes without repeating
`vision.md` prose.

Human design approval covers the current `design.md` text. Any edit to
`design.md` after approval requires fresh explicit human approval before build
continues. Never edit `design.md` mid-build to match unapproved code. When a
plan change is needed, pause affected work before building the deviation and
route to `qstack-design`.

## Review

Review has two sides:

1. **Automated.** Unit tests and linting under the Testing rules in
   `qstack-build` (design step behavior, interface error and boundary cases,
   and regression tests for fixed bugs).
2. **Human.** The user provides feedback, steers vision or design, and gives
   explicit review approval for handoff.

Review must make the work visible and reviewable under the local run rules in
`qstack-review`:

- run the app locally when the documented run command and local prerequisites
  exist, or run a documented CLI smoke command for non-server tools;
- give exact local run commands instead of a live run only after a failed local
  attempt or a named missing local prerequisite, stating the blocker;
- use localhost or an already running preview the human can access (publishing
  a new preview requires explicit human approval);
- give the human the feature PR URL opened or updated into the parent branch.

Feature branch pushes to the recorded remote are normal loop sync under
`git-workflow`. Never push directly to the parent branch or force-push.
Publishing a preview still requires explicit human approval. QStack deploy
closes the PR by merging it on GitHub; it does not run production deploy
commands.

## Writing style

Apply [unslop](../skills/unslop/SKILL.md) to every document QStack writes and
to inline code comments. This includes vision, design, build notes, review
notes, README updates, and comments in source files. Remove AI tells while
preserving meaning and matching the codebase's tone.

## Maintenance docs

After explicit human review approval, and before the final feature-branch push
that goes into PR close, write or update `agent-docs/<feature-slug>/build.md`
next to `design.md` for every feature under Maintenance docs in `qstack-review`.
Also update any existing native doc comments (Javadoc, docstrings, JSDoc,
rustdoc, or Go doc comments) on touched symbols whose documented signature,
contract, or behavior changed.

Cover only the four Build outline categories: entry points, decisions and
invariants, gotchas and limitations, and extension points. Do not repeat
`design.md` or `README.md` instructions.

## Deploy

Deploy closes (merges) the feature PR into its recorded parent branch after one
explicit human close approval naming the PR head commit, parent branch, and
merge method (`--squash` recommended default per `git-workflow`). After
verifying the PR is `MERGED` on the remote, fast-forward
local parent with `git pull --ff-only` and safely clean QStack's local branches
and worktrees. QStack deploy runs no production deployment commands and never
pushes directly to parent. Do not create or modify CI/CD workflows,
environments, or release config during deploy unless listed in approved
`design.md` steps.

## Code volume and maintainability

- Reuse existing repo patterns and dependencies before adding new ones.
- Keep changes inside steps approved in `design.md`; add no wrapper,
  abstraction, configuration option, or feature those steps do not require.

## AI efficiency

Apply [ai-usage.md](ai-usage.md) during build and review. Read it immediately
before the first `qstack-build` slice starts under `qstack`'s Shared guidance
rules.
