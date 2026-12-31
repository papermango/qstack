---
name: qstack-review
description: Run automated checks, get the app running, and collect human direction, then write short maintenance documentation. Use after all QStack build steps complete or when the user explicitly asks to review progress, run checks, or try the app.
---

# QStack Review

Review verifies a build through automated checks and human direction. It does
not perform code or diff review, and it never dispatches a review subagent. It
is not formal QA unless the project genuinely needs formal QA.

## Run in the main agent

Review runs in the main agent. The main agent runs automated checks, gets the
app running for the human, talks to the human, updates `review-notes.md`, and
writes maintenance docs. Do not dispatch subagents from review, and do not ask
build subagents to review their own work or each other's work.

## Automated side

Review checks the behavior built so far in the current build pass, across all
increments built so far. After all build steps complete, this is the whole
feature pass.

1. Run the focused tests, then the full test command.
2. Run lint.
3. Check that coverage is reasonably comprehensive for the behavior built so
   far in this pass.

Fix failures in the main agent only when the fix does not change `design.md`.
The approved architecture, data model, public interfaces, routes, commands,
file layout, and implementation steps must stay accurate without edits. Do not
make checks pass by deleting or weakening tests, skipping checks, or lowering
coverage or lint thresholds.

After each fix, rerun the failed check, then repeat steps 1 through 3 above. If
a fix requires editing `design.md`, stop and route to `qstack-design`. Continue
implementation only after explicit design approval. Route scope or
product-direction changes to `qstack-vision`.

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

After collecting human direction, route as follows:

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
