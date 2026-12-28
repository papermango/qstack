# Git Workflow

QStack uses short-lived branches to keep feature work and parallel agent work
isolated without adding a heavyweight Git process.

## Repository setup

- Apply this workflow only when the target is already a Git repository. Do not
  initialize Git, fetch, push, stash, reset, or alter remote configuration.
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

## Parallel tasks

- Give every isolated parallel task its own Git worktree and short-lived branch
  based on the active feature branch, for example
  `task/<feature-slug>-<task-slug>`. Do not check out the feature branch in
  multiple worktrees.
- Only the main agent integrates task results. Review the task diff and run
  relevant checks before merging it into the feature branch. Keep each task's
  changes scoped to its assigned files. Use the repository's normal commit and
  merge conventions; when Git commits are needed for branch integration,
  commit only the reviewed task changes on that task branch, never unrelated
  work or directly to the base branch.
- Do not remove a task worktree or branch until the task has finished and its
  changes are integrated successfully. Then remove the clean worktree and
  delete the local task branch with a normal safe deletion. Do not force-remove
  a worktree or force-delete an unmerged branch.
- If a task is cancelled, has uncommitted work, fails integration, or cannot be
  safely cleaned up, preserve it and ask the human rather than discarding
  changes. Do not clean up work belonging to another agent that is still
  running.
- If the environment cannot provide isolated Git worktrees, serialize the
  tasks or ask before using a shared checkout; do not pretend separate agents
  are isolated when they share one worktree.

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

