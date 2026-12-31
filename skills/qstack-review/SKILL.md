---
name: qstack-review
description: Open or update the feature PR, run automated checks, get the app running, and get explicit human review approval plus maintenance docs and a final push. Use after all QStack build steps complete or when the user explicitly asks to review progress, run checks, or try the app.
---

# QStack Review

Review verifies a build through automated tests, lint, and human direction. It
does not perform code or diff review, and it never dispatches a review subagent.

## Run in the main agent

Review runs in the main agent. Main runs checks, syncs the feature branch and
PR through [git-workflow](../../assets/git-workflow.md), gets the app running,
talks to the human, updates `review-notes.md`, and writes maintenance docs. Do
not dispatch subagents from review, and do not ask build subagents to review
their own work or each other's work.

## Pull request and app visibility

When entering review:

1. Commit and push current approved feature changes to the remote feature
   branch under `git-workflow` sync rules.
2. Open or find the PR into the recorded parent branch using the Pull request
   helper in `git-workflow`. Never merge into the parent branch locally.

Keep the PR URL available to the human throughout review. Pushes to the
feature branch update that same PR.

## Automated side

Review checks the behavior built so far in the current build pass, across all
increments built so far. After all build steps complete, this is the whole
feature pass.

1. Run the focused tests for the changes under review.
2. Run lint.
3. Run the full test command from `design.md`.
4. Check tests against the Testing rules in `qstack-build` (step behavior,
   interface error and boundary cases, and regression tests for bugs fixed in
   this pass).

Fix failures in the main agent only when the fix does not change `design.md`.
The approved architecture, data model, public interfaces, routes, commands,
file layout, and implementation steps must stay accurate without edits. Do not
make checks pass by deleting or weakening tests, skipping checks, or lowering
coverage or lint thresholds.

After each fix, rerun the failed check, then repeat steps 1 through 4 above. If
a fix requires editing `design.md`, stop that implementation work and route to
`qstack-design` for update and fresh explicit human design approval before
building it. If feedback changes `vision.md`, route to `qstack-vision` first
and complete the vision and design approval gates in `qstack` before building.

Before presenting results to the human, commit and push any local check fixes
or notes updates so the remote PR matches the tested code.

## Human side

1. Make the work runnable for the human in this order:
   - Attempt local run when `design.md` or `README.md` gives a run command,
     required local runtimes and dependencies are installed, and startup
     needs no unavailable external secrets or remote publishing. For a
     server app, run on localhost or a free non-conflicting port, confirm the
     process stays up or responds, and give the human the URL or port. For a
     CLI or library without a server, run a documented smoke command from
     `design.md` (such as `--help` or an example invocation) and show its
     result and exact command.
   - Otherwise, use an existing preview only if it is already running and
     accessible to the human. Publishing a new preview requires explicit
     human approval. QStack deploy only closes the PR and runs no production
     deployment commands.
   - Hand the human exact local run commands instead of a live run only after
     an actual local attempt failed (report the error and command tried) or a
     concrete local prerequisite is missing (name the missing secret or env
     var, external service or database, runtime or SDK, or headless GUI block).
     State that blocker next to the commands.
2. Give the human the PR URL and summarize what changed, known limitations or
   remaining work, and what decision they can make next.
3. Ask for feedback or explicit review approval for handoff. Append dated
   human feedback and decisions to the main human decisions section of
   `review-notes.md` (and include them in the next feature commit and push).

## Review approval gate

Passing review for handoff requires an explicit human approval of the reviewed
build. Vague praise, `"looks good"`, or ambiguous feedback is not approval;
treat it as feedback to clarify.

Source or test edits after review approval invalidate that approval and
require fresh automated checks and a fresh explicit human approval. Follow
Maintenance docs below for the doc updates that happen right after approval.

## Maintenance docs

After explicit review approval, update maintenance documentation on the
feature branch for the approved implementation before routing to
`qstack-deploy`. Apply [unslop](../unslop/SKILL.md) to maintenance docs, review
notes, and inline comments.

1. Write or update `agent-docs/<feature-slug>/build.md` next to `design.md`
   using the Build outline in [artifacts](../../assets/artifacts.md) for every
   feature. Cover only its four sections (entry points, decisions and
   invariants, gotchas and limitations, extension points). Do not repeat
   `design.md` or `README.md` instructions.
2. Also update an existing native doc comment (Javadoc, docstring, JSDoc,
   rustdoc, or Go doc comment) on a touched symbol when the approved change
   alters the signature, contract, or behavior that comment documents. Match
   the file's existing comment style. Do not add comment scaffolding as a
   substitute for `build.md`.

Also record the dated review approval and PR number in the main human decisions
section of `review-notes.md`. After doc updates, run lint, then the full test
command from `design.md` on the feature branch. Maintenance doc-only edits (doc
files or doc comments, no executable logic or test changes) do not invalidate
review approval, but lint and full tests must pass. If fixing a failure changes
executable code or tests, review approval is invalidated; route the fix under
Routing and run `qstack-review` again.

Commit the explicit doc and `review-notes.md` paths and push to the feature
branch under `git-workflow`. Capture `git rev-parse HEAD` and pass that commit
SHA, the PR number, and the PR URL to `qstack-deploy`. Make no further file
edits in the repo after this push.

## Routing

For feedback that keeps review open, record it in `review-notes.md` and route by
which approved document must change. For mixed feedback, handle the highest
matching branch first:

1. **`vision.md` must change.** Route to `qstack-vision` to update `vision.md`
   and get explicit human approval, then to `qstack-design` to update or confirm
   `design.md` and get fresh explicit human design approval, then to
   `qstack-build`. Push updates before returning to review.
2. **Only `design.md` must change.** Route to `qstack-design` to update
   `design.md` and get fresh explicit human design approval, then to
   `qstack-build`. Push updates before returning to review.
3. **Neither document changes.** Code or tests must change to match approved
   documents, or approved build steps remain. Route directly to `qstack-build`
   under existing design approval without design sign-off. Push updates before
   returning to review.

When Maintenance docs completes and its push succeeds -> `qstack-deploy` with
the PR number, PR URL, and final pushed HEAD commit SHA.

## Guardrails

- Require design sign-off when `design.md` changes, not for build-only fixes
  that leave `design.md` unchanged. Vision and design gates remain hard
  boundaries.
- Review approval alone never merges the PR. Only `qstack-deploy`'s explicit
  PR close approval merges it.
- When a problem is visible only in the running app, prefer showing it over
  describing it.
- Keep review notes actionable and dated. Keep unapproved ideas in their
  separate section, never mixed with human decisions.
- Keep maintenance docs to the four Build outline sections and consistent with
  the repo's existing doc comment style.
