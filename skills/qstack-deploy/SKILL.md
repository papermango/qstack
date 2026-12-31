---
name: qstack-deploy
description: Close an approved QStack pull request by merging it into its parent branch and sync local parent state. Use after qstack-review finishes review approval, maintenance docs, and final push, or when the user asks to close or merge a PR.
---

# QStack Deploy

Deploy closes the feature's pull request into its parent branch. It does not
merge feature branches locally into the parent branch and does not run
production deployment commands.

## Run in the main agent

Deploy is main-agent work. Do not dispatch a subagent. Use `gh` CLI and follow
[git-workflow](../../assets/git-workflow.md).

## Verify PR before asking close approval

1. Get the PR number and review-approved final head commit SHA passed from
   `qstack-review`. If invoked without them, find the open PR for the feature
   branch into the recorded parent branch under the Pull request helper in
   `git-workflow`; you will get an exact head SHA to approve below.
2. Confirm maintenance docs are current under Maintenance docs in
   `qstack-review`: `build.md` exists next to `design.md` and is current, and
   affected existing native doc comments are updated. If missing or stale,
   update those docs in main on the feature branch without changing executable
   code or test logic, run lint then the full test command from `design.md`,
   commit explicit doc paths, and push under `git-workflow`. Use the new pushed
   HEAD commit SHA as the head to approve. Never edit files on feature branch
   after step 2.
3. Read live PR state with
   `gh pr view <number> --json number,url,state,baseRefName,headRefName,headRefOid,mergeable`
   and check runs with `gh pr checks <number>` (add `--repo` when needed):

   - `state` must be `OPEN`.
   - `baseRefName` must equal the recorded parent branch and `headRefName` must
     equal the feature branch.
   - `headRefOid` must equal the final pushed SHA from review (or new SHA pushed
     in step 2). If the PR has commits pushed after review approval by anyone
     else, stop and route to `qstack-review` for fresh review approval of the
     new head. Never merge an unapproved head.
   - Check CI with `gh pr checks <number> --json name,bucket`. If the repo has
     no PR checks configured (empty list or `gh` reports no checks), local
     test and lint results stand. Otherwise every reported check bucket must
     be `pass` or `skipping`. Never merge on `fail`, `pending`, or `cancel`
     buckets and never bypass checks.
   - `mergeable` must be `MERGEABLE` exactly. If it is `UNKNOWN` or conflicting
     (`CONFLICTING`), report the PR merge state and stop without merging.
     Human can run `qstack-deploy` again once checks and GitHub mergeability
     settle.

## Close approval and merge

1. Pick the merge method from the PR merge method section in `git-workflow`:
   explicit human choice first, documented repo merge policy second, and
   `--squash` by default so parent branch keeps one commit per feature. Verify
   allowed-method flags with `gh repo view`. If `--squash` is disabled and
   nothing overrode the default, ask the human which allowed method to use.
2. Ask one explicit close approval naming all of these:
   - PR number and URL;
   - exact `headRefOid` commit SHA;
   - target parent branch (`baseRefName`);
   - merge flag (`--merge`, `--squash`, or `--rebase`) plus `--match-head-commit`
     with the approved SHA;
   - remote feature branch deletion after verified merge via
     `git push <remote> --delete <feature-branch>` (never the parent branch);
   - local checkout of parent branch, `git pull --ff-only`, and safe local
     branch/worktree cleanup;
   - any post-merge CI or release effect of merging into the parent branch
     documented in repo workflows or `README.md` (QStack itself runs no
     production deploy command).

   Only an unambiguous explicit approval of that close plan passes. Vague
   praise or silence does not.
3. On approval run
   `gh pr merge <number> <merge-flag> --match-head-commit <approved-sha>` (add
   `--repo` when needed). Never pass `--auto` or `--admin`. Omit
   `--delete-branch` so `gh` never deletes local branches or switches local
   checkout on its own.
4. Verify with `gh pr view <number> --json state,mergeCommit` that `state` is
   `MERGED` and read `mergeCommit.oid`. If state is still `OPEN` (for example
   auto-merge got queued by a merge queue) or merge failed, stop and report
   exact state and error. Do not pull parent or delete branches as if merged.

## Post-merge local sync and cleanup

1. After `MERGED` is verified, follow Post-merge local sync and cleanup in
   `git-workflow`: clean linked QStack worktrees, clean checkout of the
   recorded parent branch, `git pull --ff-only <remote> <parent-branch>`, and
   branch deletion under `git-workflow` (`-d` first; `-D` only with verified
   PR `MERGED` state and exact `headRefOid` match).
2. Delete only the remote feature branch with
   `git push <remote> --delete <feature-branch>`. Never run it on the parent or
   default branch. If GitHub already auto-deleted it or this command fails,
   report remote branch status without rolling back the confirmed PR merge.
3. Report PR URL, merge commit SHA, final local branch, and any preserved local
   branches, worktrees, or remote branch to the human in chat. Make no commits
   and push nothing to the parent branch.

## Guardrails

- Never push directly to the parent branch. Remote parent updates happen only
  by merging the PR on GitHub.
- Do not create or modify CI/CD workflows, environments, or release config
  during deploy unless listed in approved `design.md` steps.
