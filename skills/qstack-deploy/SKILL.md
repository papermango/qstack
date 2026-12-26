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

1. Read `README.md` and the feature's `agent-docs/<feature-slug>/design.md`
   for any project-specific deploy steps.
2. Determine the actual handoff. For most small projects this is merging the
   feature branch into the target feature or main branch.
3. Run any project-specific checks that must pass before the handoff.
4. Produce exact commands for the human or perform the safe, requested steps.

## Branch and merge guidance

- Prefer a short-lived feature branch with a clear name.
- Merge when review is satisfied and the automated checks pass.
- If the project has no branching convention, default to the current feature
  branch into `main`.
- Do not create CI/CD, environments, or release automation the project does not
  need.

## Routing

- A failure here is usually a build or review problem, not a new deploy
  framework. Route back to `qstack-review` with the specific failure.

Keep the deploy record in the feature's `review-notes.md` when the human wants
a note of how the project was handed off.
