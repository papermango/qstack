---
name: qstack-review
description: Run automated checks, a human feedback loop, and short maintenance documentation for a QStack build, and get the app running so the human can see it. Use after a build increment or whenever direction is needed.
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

1. Run the app locally when possible, or use an existing preview the human
   can access. Otherwise, hand the human exact commands to run it locally.
   Get explicit human approval before publishing a preview or deploying to
   production. Review satisfaction alone does not authorize either action.
2. Summarize what changed, what is still rough, and what decision the human can
   make next.
3. Ask for direction, not for a formal QA pass.
4. Append feedback and decisions to the feature's
   `agent-docs/<feature-slug>/review-notes.md`.

## Maintenance docs

Once build and review are complete, document the finished implementation for
future agents and the people maintaining the code before routing to deploy.
Apply [unslop](../unslop/SKILL.md) to maintenance docs, review notes, and inline
comments.

1. Follow the codebase's existing documentation conventions. If it uses a
   system such as Javadoc, docstrings, JSDoc, rustdoc, or Go doc comments,
   update those comments in the relevant source files.
2. If the codebase has no applicable documentation system, write a short
   `agent-docs/<feature-slug>/build.md` next to `design.md`.
3. Focus on what a maintainer cannot quickly infer from the code: entry
   points, non-obvious decisions and invariants, gotchas, and extension
   points. Do not duplicate `design.md`, `README.md`, or obvious code.

## Routing

- Small technical correction -> `qstack-design`; after explicit design
  approval, continue to `qstack-build`.
- Scope or product-direction change -> `qstack-vision`.
- Satisfied and ready to ship -> complete maintenance docs, then
  `qstack-deploy`.
- More build work remains without a design change -> `qstack-build`.

## Guardrails

- Do not require design sign-off on every micro-change. The vision and design
  gates are meaningful boundaries, as is review satisfaction before deploy.
- When a problem is visible only in the running app, prefer showing it over
  describing it.
- Keep review notes actionable and dated so later loops can find prior
  decisions.
- Keep maintenance docs short and consistent with the codebase's existing
  documentation style.
