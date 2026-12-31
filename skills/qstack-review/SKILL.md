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
a fix requires editing `design.md`, stop that implementation work and route to
`qstack-design` for update and fresh explicit human design approval before
building it. If feedback changes `vision.md`, route to `qstack-vision` first
and complete the vision and design approval gates in `qstack` before building.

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

After recording human feedback and decisions in `review-notes.md`, route by
which approved document must change. For mixed feedback, handle the highest
matching branch first:

1. **`vision.md` must change.** Route to `qstack-vision` to update `vision.md`
   and get explicit human approval, then to `qstack-design` to update or confirm
   `design.md` and get fresh explicit human design approval, then to
   `qstack-build`.
2. **Only `design.md` must change.** Route to `qstack-design` to update
   `design.md` and get fresh explicit human design approval, then to
   `qstack-build`.
3. **Neither document changes.** Code or tests must change to match approved
   documents, or approved build steps remain. Route directly to `qstack-build`
   under existing design approval without requiring design sign-off.

- Satisfied and ready to ship -> complete maintenance docs, then
  `qstack-deploy`.

## Guardrails

- Require design sign-off when `design.md` changes, not for build-only fixes
  that leave `design.md` unchanged. Vision and design gates remain hard
  boundaries.
- Review satisfaction before deploy remains a boundary.
- When a problem is visible only in the running app, prefer showing it over
  describing it.
- Keep review notes actionable and dated so later loops can find prior
  decisions.
- Keep maintenance docs short and consistent with the codebase's existing
  documentation style.
