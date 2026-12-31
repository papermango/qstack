---
name: qstack-design
description: Turn an explicitly approved QStack vision into a technical design document that specifies exactly what will be built. Use after the vision gate passes or when feedback requires design review or design.md changes before build.
---

# QStack Design

Turn the feature's approved `vision.md` into its `design.md`. The design should
make the next build pass predictable and remove ambiguity that would cause
rework.

## Run location

The main agent writes `design.md` inline by default. Design size, complexity,
and estimated document length do not change the run location.

Dispatch a `qstack-design` drafting subagent through `qstack-dispatch` only when
the user explicitly asks for a design drafting subagent. Use the `qstack-design`
subagent model from [model-selection](../../assets/model-selection.md). Give the
subagent `vision.md`, the exact `design.md` output path, permission to write only
`design.md`, and the `unslop` requirement.

Wait for the drafting subagent to finish and verify that `design.md` exists. Do
not edit `design.md` while the subagent is writing it. Inspect the returned draft
and resolve with the user any vision, external, or explicitly requested choice
questions the subagent returned before pre-approval review.

If you are inside the dispatched drafting subagent, follow Outcomes and steps 1
through 4 of Process to write `design.md`, with one exception: instead of asking
the human directly for any question listed in step 4 (vision-changing, external
preference, or user-requested option choices), return those questions and
options to the main agent in your final response. Decide other technical design
choices yourself and note alternatives briefly in `design.md`. Do not run EGM,
dispatch subagents, or ask for human approval. Main agent owns pre-approval
review and the design gate.

Apply [unslop](../unslop/SKILL.md) to `design.md` and later design updates.

## Pre-approval review

Pre-approval review has two modes. Never dispatch a design review subagent.

### Human review alone

Human review alone is the default mode. Do not run EGM and do not dispatch a
review subagent. Proceed to the Design gate when `design.md` and any user
decisions from Process are ready.

### EGM plus human review

Use this mode only when the user explicitly asks for EGM. Do not prompt the user
to opt in, and do not start EGM from design size, complexity, or perceived risk.
The user may request EGM before drafting or during pre-approval review before
design approval is given.

1. Confirm that the draft `design.md` is complete. Resolve open scope or product
   tradeoffs with the user first so EGM reviews a settled draft.
2. Check whether an EGM plugin or skill is available in the current environment.
   If none is available, or EGM fails to run, tell the user and ask them to
   choose either continuing with human review alone or pausing before the
   approval handoff until EGM is available. Follow their choice. Do not
   substitute another reviewer or `qstack-review` without explicit direction.
3. Invoke the available EGM plugin or skill and follow its instructions for
   reviewing `design.md`. Provide the approved `vision.md` as scope context as
   its interface allows.
4. Treat EGM output as review input, not approval. If EGM edits `design.md`,
   inspect the changes. If EGM returns recommendations, apply technical
   corrections consistent with `vision.md` and its non-goals, and keep product
   tradeoffs visible for the human. Route scope or goal changes to
   `qstack-vision` instead of folding them into `design.md` silently.
5. Summarize briefly for the human what EGM changed or left unresolved. Proceed
   to the Design gate.

If EGM runs after design approval or changes `design.md` after approval, require
fresh explicit design approval before build.

## Outcomes

Use the outline in [artifacts](../../assets/artifacts.md). The design should
specify:

- the implementation strategy and tech stack (state to keep the repo's existing
  stack when unchanged);
- the architecture and component boundaries;
- the data model or persisted state;
- public interfaces, routes, or commands;
- the file and component layout;
- exact build, run, lint, and test commands;
- implementation steps in the order they should be built.

Read [references/stack-and-strategy.md](references/stack-and-strategy.md) when
choosing the strategy or stack. Follow its keep-it-simple guidance: prefer
well-known packages from package managers over rolling your own
implementation.

## Process

1. Read the feature's `agent-docs/<feature-slug>/vision.md`.
2. Inspect the repo's package manifests and lockfiles, command sources
   (`README.md`, package scripts, task files, or CI config for run, build, test,
   and lint), and existing source and test files or directories touched by the
   planned layout and interfaces. Stop when every stack, file path, interface,
   and command choice is backed by a file or command found in the repo or
   marked as a new file to create.
3. Write the design to the feature's `agent-docs/<feature-slug>/design.md`,
   not as a chat dump.
4. Make technical design choices within approved `vision.md` and note
   alternatives or tradeoffs briefly in the relevant `design.md` sections so
   the human can judge them at the Design gate. Ask the human during design
   only when a choice requires changing a `vision.md` field (route to
   `qstack-vision`), depends on external facts or preferences only the human
   knows (accounts or credentials, paid services or budget, hosting or vendor
   constraints, or data policies not in the repo), or the human explicitly
   asked to choose between options.
5. Complete the selected mode in Pre-approval review, then ask the human to
   approve the design before handing off to `qstack-build`.

## Design gate

Treat design approval as a hard gate. Once the design is complete, ask the
human to explicitly approve the design or request changes. Do not route to
`qstack-build`, dispatch build subagents, or write implementation code until
the human gives a clear approval.

Any edit to `design.md` after human approval invalidates that approval until
the human explicitly approves the edited file.

## Routing

- Human explicitly approves `design.md` with no open human decisions ->
  `qstack-build`.
- Decision or feedback requires changing `vision.md` fields such as intent,
  scope, boundaries, non-goals, target user, first runnable slice, or definition
  of done -> do not edit `design.md` for that change. Return to `qstack-vision`
  for vision update and explicit approval, then return to `qstack-design` for
  updated `design.md` and fresh explicit design approval.
- Feedback requires editing `design.md` while `vision.md` stays unchanged ->
  update `design.md`, complete selected Pre-approval review mode, and get fresh
  explicit human design approval before routing to `qstack-build`.
- Inspection shows `design.md` needs no edit -> leave `design.md` unchanged.
  Existing design approval remains valid. Route to `qstack-build` if code or
  build steps still need work; otherwise return to `qstack-review` to continue
  human direction.

Cover each item in Outcomes above without repeating `vision.md` prose or pasting
full source files.
