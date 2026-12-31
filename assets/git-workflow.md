# Git Workflow

QStack uses short-lived branches to keep feature work and parallel agent work
isolated without adding a heavyweight Git process.

## Repository setup

- QStack requires an existing Git repository. Verify with
  `git rev-parse --show-toplevel` before creating feature artifacts. If the
  target is not in a Git repository, stop and tell the user. Never run
  `git init`, and do not fetch, push, stash, reset, or alter remote
  configuration.
- Follow the repository's documented branch and merge conventions. Use its
  configured default/base branch; do not assume `main` if the repo says
  otherwise.
- At the start of a QStack feature loop, inspect the repository root, current
  branch, and worktree status. Once the feature slug is known, create a
  short-lived feature branch before writing its `agent-docs/` artifacts:
  `feat/<slug>` for a feature, `fix/<slug>` for a bugfix, or the repo's
  equivalent convention.
- If already on the active branch for this feature, continue there. If the
  worktree is dirty before a branch switch/create, the intended base is
  unclear, or the proposed branch already exists elsewhere, stop and ask how
  to proceed. Never stash, overwrite, reset, or switch away from user work to
  resolve ambiguity.
- Record which branches and worktrees QStack creates. Never remove a branch or
  worktree that predated this QStack run unless the user explicitly asks.

## Task branches and worktrees

- Give every build subagent task its own Git worktree and short-lived branch
  based on the active feature branch, such as `task/<feature-slug>-<task-slug>`.
  Create all worktrees in one batch from the same feature branch commit. Do not
  check out the feature branch in more than one worktree.
- Only main agent integrates task results. Workers never merge into the feature
  or base branch and never delete branches or worktrees.
- Wait for final completion reports from every worker in a batch before merging
  any of its branches. Never merge or clean a worktree or branch for a worker
  that is still running.
- Merge task branches one at a time in a fixed order. For each branch before
  merging:
  1. Check Git status and changed file paths. Confirm every change is inside the
     task's assigned write scope. When commits are needed for integration,
     commit only the task's scoped changes on the task branch, never unrelated
     work or commits directly to the base branch.
  2. Main agent runs the test and lint commands from `design.md` inside the task
     worktree. Merge only when both pass. Main fixes non-design failures on the
     task branch within its write set and reruns them, and routes fixes that
     change `design.md` to `qstack-design`.
  3. Merge that branch into the feature branch using the repository's merge
     conventions.
- After all task branches in the batch merge, main agent runs the test and lint
  commands from `design.md` and runs or builds the app on the integrated feature
  branch. Main fixes non-design failures and reruns those checks; route fixes
  that change `design.md` to `qstack-design`.
- Remove a task worktree and branch only after the task is integrated and clean
  and its branch is merged. Use normal safe deletion. Do not force-remove a
  worktree or force-delete a branch.
- Keep task branches and worktrees unmerged whenever a task is cancelled, has
  leftover uncommitted work, fails checks or integration, or conflicts.
  Follow `qstack-build` Routing for reported `design.md` change blockers;
  otherwise preserve and ask the human rather than discarding anything. Never
  clean work belonging to another running agent.
- Git worktrees are required for all build subagent tasks. If worktree creation
  fails, stop and explain the failure before merging or running more subagent
  writes. Do not move writers into a shared checkout unless the user explicitly
  asks for that arrangement.

## Handoff and cleanup

- Keep the feature branch through build and review. Deploy remains behind
  QStack's human approval gate and follows the repository's handoff policy
  (for example, merge directly or open a PR).
- After an approved merge into the target branch, remove a QStack-created
  feature worktree/branch only when it is clean and safely merged. Return the
  checkout to the target branch as needed. Preserve pre-existing branches,
  remote branches, and any branch/worktree with unmerged or uncommitted work.
- Never use force deletion to make the repository look clean. Report anything
  that could not be safely removed.

