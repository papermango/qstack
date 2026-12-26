---
description: Kick off the QStack compressed SDLC from a task or idea.
argument-hint: [task or idea]
---

# /agent-q

Start the QStack lifecycle from the user's task or idea and carry it through
vision, design, build, review, and deploy.

## Arguments

The user invoked this command with: $ARGUMENTS

## Workflow

1. Load the `qstack` skill and apply its stage dispatch policy.
2. Treat `$ARGUMENTS` as the seed task or idea. If the intended repo, target
   project, or feature slug is unclear, ask only the questions needed to start.
3. Run `qstack-vision` in the main agent and write the feature's
   `agent-docs/<feature-slug>/vision.md`.
4. Wait for the human's explicit approval of the vision. Do not start design
   until they approve it.
5. Run `qstack-design` using the current dispatch policy:
   - small design: main agent writes it inline;
   - non-small design: ask whether to apply EGM, then dispatch the design
     subagent and fresh review subagent.
   Write the feature's `agent-docs/<feature-slug>/design.md`.
6. Wait for the human's explicit approval of the design. Do not dispatch or
   perform any build work until they approve it.
7. Run `qstack-build` with the main agent orchestrating build subagents.
8. Run `qstack-review`, including automated checks, a runnable app or exact run
   commands, and human direction.
9. Run `qstack-deploy` in the main agent when review is satisfied.

## Guardrails

- Do not skip the human vision gate before design or the human design gate
  before build. Do not skip the human feedback gate before leaving review for
  deploy.
- Use the smallest process that fits the request. A tiny change should not
  generate heavy artifacts.
- Keep the feature's `vision.md`, `design.md`, and the repository `README.md`
  current as the loop progresses.
- Follow `assets/model-selection.md` for every dispatched subagent model.

## Examples

```text
/agent-q build me a navbar for my website
/agent-q make a small CLI that renames files safely
/agent-q experiment with a local audio transcription web app
```
