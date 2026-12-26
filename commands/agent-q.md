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

1. Read `../skills/qstack/SKILL.md` and apply its stage dispatch policy.
2. Treat `$ARGUMENTS` as the seed task or idea. If the intended repo, target
   project, or output is unclear, ask only the questions needed to start.
3. Run `qstack-vision` in the main agent and write `docs/vision.md`. Ask the
   user to confirm the scoped idea before continuing.
4. Run `qstack-design` using the current dispatch policy:
   - small design: main agent writes it inline;
   - non-small design: ask whether to apply EGM, then dispatch the design
     subagent and fresh review subagent.
   Write `docs/design.md` and ask for approval before building.
5. Run `qstack-build` with the main agent orchestrating build subagents.
6. Run `qstack-review`, including automated checks, a runnable app or exact run
   commands, and human direction.
7. Run `qstack-deploy` in the main agent when review is satisfied.

## Guardrails

- Do not skip human approval before moving from vision to design or before
  leaving review for deploy.
- Use the smallest process that fits the request. A tiny change should not
  generate heavy artifacts.
- Keep `docs/vision.md`, `docs/design.md`, and `README.md` current as the loop
  progresses.
- Follow `assets/model-selection.md` for every dispatched subagent model.

## Examples

```text
/agent-q build me a navbar for my website
/agent-q make a small CLI that renames files safely
/agent-q experiment with a local audio transcription web app
```
