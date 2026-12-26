---
name: qstack-review
description: Run automated checks and a human feedback loop for a QStack build, and get the app running so the human can see it. Use after a build increment or whenever direction is needed.
---

# QStack Review

Review combines automated verification with human direction. It is not formal
QA unless the project genuinely needs formal QA.

## Run location

- Run review in a fresh review subagent using `qstack-dispatch` when independent
  context matters.
- If the build was so small that the build subagent can review its own work,
  the build subagent may run the automated side and return the summary to the
  main agent.
- The human side of review stays in the main agent.

## Automated side

1. Run the focused tests, then the full test command.
2. Run lint.
3. Fix failures in the smallest change possible.
4. Check that coverage is reasonably comprehensive for the behavior shipped in
   this increment.

## Human side

1. Run or deploy the app when possible. Otherwise, hand the human exact
   commands to run it locally.
2. Summarize what changed, what is still rough, and what decision the human can
   make next.
3. Ask for direction, not for a formal QA pass.
4. Append feedback and decisions to the feature's
   `agent-docs/<feature-slug>/review-notes.md`.

## Routing

- Small technical correction -> `qstack-design`; after explicit design
  approval, continue to `qstack-build`.
- Scope or product-direction change -> `qstack-vision`.
- Satisfied and ready to ship -> `qstack-deploy`.
- More build work remains without a design change -> `qstack-build`.

## Guardrails

- Do not require design sign-off on every micro-change. The vision and design
  gates are meaningful boundaries, as is review satisfaction before deploy.
- When a problem is visible only in the running app, prefer showing it over
  describing it.
- Keep review notes actionable and dated so later loops can find prior
  decisions.
