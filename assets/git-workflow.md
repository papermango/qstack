# Git Workflow

QStack uses a short-lived feature branch from a parent branch, pushes that
feature branch to its remote to keep local and remote in sync, and merges back
into the parent branch through a pull request.

## Prerequisites and repository setup

- QStack requires an existing Git repository with a configured GitHub remote
  that supports pull requests and the `gh` CLI. Before creating branches or
  feature artifacts, verify:
  - `git rev-parse --show-toplevel` succeeds;
  - `git remote` lists a remote;
  - `command -v gh` finds `gh`;
  - `gh auth status` succeeds.
- If any check fails, stop and tell the user which prerequisite is missing.
  Never run `git init`, add or change remotes, or authenticate for the user.
  Never run `git stash` or `git reset`.
- Choose the remote in this order: user-named remote, configured push default,
  `origin` when present, the sole remote when only one exists, otherwise ask the
  human. Record that exact remote name for the loop. Use its GitHub repo for
  `gh` commands when more than one remote exists.
- Never force-push (`-f`, `--force`, or `--force-with-lease`). Never push
  directly to the parent or default branch, and never delete the remote
  parent branch. Parent branches change on the remote only through merged
  pull requests and locally through `git pull --ff-only` after merge is
  confirmed.
- Follow documented branch and merge conventions. Do not assume `main` if the
  repo says otherwise.
- At loop start, inspect repo root, current branch, and worktree status.
  Record the intended parent branch: repo's documented parent or default
  branch, user-named parent, or configured default branch; ask if unclear.
  Once feature slug is known, create `feat/<slug>`, `fix/<slug>`, or repo
  equivalent feature branch from that parent branch before writing
  `agent-docs/`. Keep the exact parent branch name for the PR base.
- If already on the active feature branch for this feature, continue there.
  If worktree is dirty before a branch switch or create, parent branch is
  unclear, or proposed branch is checked out in another worktree, stop and ask.
  Never overwrite or switch away from user work to resolve ambiguity.
- Record which branches and worktrees QStack creates. Never remove a branch or
  worktree that predated this QStack run unless the user explicitly asks.

## Committing and pushing the feature branch

- Only main agent pushes the feature branch. Workers never push, fetch, pull,
  merge other branches, or delete branches or worktrees.
- Stage only explicit task or feature paths. Never use `git add .` or
  `git add -A`. Commit approved feature and QStack artifact changes using the
  repo's commit conventions. Leave unrelated user changes out; if they overlap
  staged files so they cannot be separated safely, stop and ask the human.
- Commit and push the feature branch to the recorded remote at these sync
  points after required local checks pass:
  - after vision approval and after design approval;
  - after each integrated build batch (after local integration checks pass);
  - after review-driven changes before presenting the updated PR to review;
  - after final maintenance docs and review notes updates before PR close.
- Use `git push -u <remote> <feature-branch>` on first push and
  `git push <remote> <feature-branch>` after upstream is set. Push only
  `<feature-branch>`.
- If a push fails or is rejected as non-fast-forward, stop and report the exact
  error. Do not fetch, rebase, pull, or force-push automatically to force it
  through.

## Task branches and worktrees

- Before a build subagent batch, commit current approved feature changes so
  the feature branch HEAD is clean and known. Give every build subagent task
  its own Git worktree and short-lived branch based on that commit, such as
  `task/<feature-slug>-<task-slug>`. Do not check out the feature branch in
  more than one worktree.
- Wait for final completion reports from every worker in a batch before
  merging any of its branches. Never merge or clean a worktree or branch for a
  worker that is still running.
- Merge task branches one at a time in a fixed order. For each branch before
  merging:
  1. Check Git status and changed file paths. Confirm every change is inside
     the task's assigned write scope. Commit only the task's scoped changes on
     the task branch when commits are needed for integration, never unrelated
     work or commits directly to the base branch.
  2. Main agent runs lint, then the full test command from `design.md` inside
     the task worktree. Merge only when both pass. Main fixes non-design
     failures on the task branch within its write set and reruns them, and
     routes fixes that change `design.md` to `qstack-design`.
  3. Merge that branch into the feature branch using the repository's merge
     conventions in main's clean feature checkout.
- After all task branches in the batch merge, main runs lint, then the full
  test command from `design.md` and runs or builds the app on the feature branch.
  Main fixes non-design failures and reruns those checks; route fixes that
  change `design.md` to `qstack-design`. Once checks pass, main updates
  `README.md` under step 6 of `qstack-build`'s Increment loop if needed, then
  commits and pushes the integrated feature branch under the sync rules above.
- Remove a task worktree and branch only after it is integrated and clean and
  its branch is merged. Use normal safe deletion. Never force-remove a
  worktree or force-delete a branch.
- Keep branches and worktrees unmerged on cancellation, leftover uncommitted
  work, failed checks or integration, or conflicts. Follow `qstack-build`
  Routing for reported `design.md` change blockers; otherwise preserve and
  ask the human rather than discarding anything. Never clean work belonging
  to another running agent.
- Git worktrees are required for all build subagent tasks. If worktree
  creation fails, stop and explain before running more subagent writes. Do
  not move writers into a shared checkout unless the user explicitly asks.

## Pull request helper

Main agent uses this procedure to open or find the feature PR into the
recorded parent branch:

1. Confirm feature changes are committed and pushed under the sync rules.
2. Run `gh pr list` with `--state open`, `--head <feature-branch>`, and
   `--json number,url,baseRefName,headRefName` (add `--repo` for the recorded
   remote when needed).
3. If exactly one open PR exists for that head branch, reuse it. If its
   `baseRefName` differs from the recorded parent branch, stop and ask the
   human rather than opening a second PR or changing base silently.
4. If none exists, run `gh pr create --base <parent-branch> --head <feature-branch>`
   with a concise title and short body summarizing changes and test results,
   using `--repo` when needed. Give the human the PR URL.

## PR merge method

QStack recommends and defaults to squash merges (`--squash`) so each feature
lands on the parent branch as one clean commit. Use this precedence:

1. An explicit method requested by the human for this PR.
2. A documented repository merge policy that requires another method.
3. `--squash` as default.

Confirm the method is allowed with
`gh repo view --json mergeCommitAllowed,squashMergeAllowed,rebaseMergeAllowed`.
If `--squash` is disabled on the repo and no override was given, ask the human
which allowed method to use. Always state the chosen method in close approval.

## Post-merge local sync and cleanup

Run this only after `gh pr view` confirms the PR `state` is `MERGED`:

1. Do not write or edit repo files after PR close. Review notes and
   maintenance docs were already committed and pushed before close.
2. Remove separate QStack-created linked worktrees with normal non-force
   `git worktree remove` only when clean. Never remove the primary working
   directory and never pass `--force`.
3. Check `git status` in main checkout. If it has uncommitted changes, stop
   and report them rather than stashing, resetting, or discarding. Switch
   clean main checkout to the recorded parent branch. If parent branch is
   checked out in another worktree, stop and report instead of checking it
   out twice.
4. Run `git pull --ff-only <remote> <parent-branch>`. If pull fails or is not a
   fast-forward, stop and report; never reset or force merge.
5. Delete the local feature branch only when it is not checked out in any
   worktree, in this order:
   - Try normal `git branch -d <feature-branch>` first.
   - Squash and rebase merges change commit SHAs on parent, so `-d` can refuse
     even when the PR is merged. Allow `git branch -D <feature-branch>` only
     when both proofs pass: `gh pr view <number> --json state,headRefOid`
     shows `state` `MERGED`, and `headRefOid` equals
     `git rev-parse refs/heads/<feature-branch>` (no local-only commits exist
     beyond the exact merged PR head).
   - If branch is checked out anywhere or those proofs do not pass, preserve
     the branch and report it. Never use `-D` for any other case.
6. Report final local branch, any preserved branches or worktrees, and the PR
   merge result to the human in chat. Do not commit to or push the parent branch.
