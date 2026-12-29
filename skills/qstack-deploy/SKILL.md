---
name: qstack-deploy
description: Deploy or hand off a finished QStack project with light, project-specific branch and merge guidance. Use after review is satisfied.
---

# QStack Deploy

Deployment varies too much between projects for a heavyweight playbook. Keep
this phase small and specific.

## Run in the main agent

Deploy is main-agent work. Do not dispatch a subagent.

## Process

1. Follow [git-workflow](../../assets/git-workflow.md) and inspect the current
   branch and worktree status.
2. Read `README.md`, the feature's `agent-docs/<feature-slug>/design.md`, and
   its `build.md` when present for project-specific deploy steps and determine
   the target branch/handoff.
3. Confirm the maintenance documentation is current: use the codebase's native
   documentation system when available, otherwise verify `build.md` exists
   next to `design.md`.
4. Run any project-specific checks that must pass before the handoff.
5. After the human approves deploy, follow the repository's merge/handoff
   convention. Clean up only QStack-created branches and worktrees that are
   clean and safely merged; preserve anything ambiguous or unmerged.
6. Produce exact commands for the human when the handoff cannot safely be
   performed by QStack.

Apply [unslop](../unslop/SKILL.md) to any documentation or handoff notes you
update during deploy.

## Branch and merge guidance

- Use the short-lived feature branch established for the QStack loop.
- Merge only after the human deploy gate is approved and automated checks pass.
- If the project has no branching convention, use its configured default
  branch as the target.
- Do not create CI/CD, environments, or release automation the project does not
  need.

## Routing

- A failure here is usually a build or review problem, not a new deploy
  framework. Route back to `qstack-review` with the specific failure.
- Missing or stale maintenance documentation -> `qstack-review`.

Keep the deploy record in the feature's `review-notes.md` when the human wants
a note of how the project was handed off.
