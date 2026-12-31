# Changelog

## 2.0.0

QStack v2.0 closes features through GitHub pull requests, removes review and
diff-audit subagent loops, and replaces size and difficulty gates with explicit
user requests and approved-artifact state.

- Breaking prerequisite changes. QStack now requires an existing Git repository
  with a configured GitHub pull request remote and an installed, authenticated
  `gh` CLI (`gh auth status`). It never runs `git init` and stops at preflight
  before creating feature branches or artifacts when prerequisites fail.
- Feature branches are cut from a recorded parent branch and pushed to the
  feature remote at fixed sync points. Workers never push, and QStack never
  pushes directly to a parent branch or force-pushes.
- Review opens or updates the feature PR into the parent branch and runs in the
  main agent as automated checks plus local app visibility and human feedback.
  Code and diff review and review subagents are removed, along with all formal
  QA branching.
- Review approval is explicit and precedes maintenance docs and the final
  feature push. Every feature writes `build.md` and updates existing native
  doc comments whose documented contract changed.
- Deploy closes the PR by merging it on GitHub after one explicit close
  approval of the exact head commit. It uses `--match-head-commit`, verifies
  `state` is `MERGED` before fast-forwarding local parent with
  `git pull --ff-only`, and cleans local resources safely. Squash merge
  (`--squash`) is the recommended default, with local `-D` deletion allowed
  only when the local branch tip equals the verified merged PR `headRefOid`.
- Design runs inline in the main agent by default. A design drafting subagent
  runs only on explicit user request. Pre-approval review has two modes, human
  review alone (default) or EGM plus human review (explicit user request only,
  never auto-prompted). Design review subagents are removed.
- Build slices run in build subagents on configured build models by default,
  in parallel only for independent ready slices with disjoint write sets and
  one worker sequentially when only one slice is ready. Main builds inline only
  on explicit user request or a narrow one-file already-read carve-out.
- Build workers receive inline excerpts from `vision.md` and `design.md` in
  self-contained prompts rather than reading whole files, return compact
  reports, and use one worktree and task branch per task with named test and
  lint checks before merge and after batch integration.
- Feedback routes by which approved document must change (`vision.md`,
  `design.md`, or neither). Editing an approved document invalidates its
  approval, and build never rewrites `design.md` to match unapproved code.
  Unapproved feature ideas are kept in a separate `Unapproved ideas` section
  of `review-notes.md`.
- Model IDs come only from `model-selection.md`. The main session model is
  inherited without self-escalation, user-named models override defaults after
  live ID verification, build off-peak selection uses exact UTC windows, live
  model lists are cached per session unless availability fails, and subagent
  tools without model overrides require blank selection or exact session ID
  match (otherwise user confirmation).
- Design tradeoffs are batched at the Design gate except vision-changing or
  external preference questions. Repo, slug, and folder ownership rules are
  file-based, single-phase invocation and resume follow approved artifact
  state, shared assets and skills load on explicit events, local app runs
  follow concrete attempt and fallback rules, and tests cover design step
  behavior, interface error and boundary cases, and regression tests for bugs
  fixed. The bundled `unslop` writing rules are unchanged.

## 1.0.0

QStack's first stable release focuses on building side projects, experiments,
and small tools with agent skills.

- Short vision and design artifacts with explicit human approval gates.
- Feature branches and isolated task worktrees for parallel implementation.
- Provider-aware model routing with configured fallbacks and confirmed newer
  versions in the same model family when configured models are unavailable.
- Explicit confirmation before continuing inline when subagents are unavailable.
- Automated checks and human feedback during review, followed by maintenance
  docs using the codebase's conventions and the bundled Unslop writing skill.
- Local review runs and existing previews, with explicit approval required
  before publishing a preview or deploying to production.
- OpenCode installation through Bash, with updates that preserve local edits,
  local-only commits, and modified command files and reject unexpected origins.

Repository automation, CI setup, and full lifecycle orchestration remain
outside the tool's scope.
