---
name: qstack-design
description: Turn an approved QStack vision into a technical design document that specifies exactly what will be built. Use after vision is scoped or when review feedback requires a technical change.
---

# QStack Design

Turn `docs/vision.md` into `docs/design.md`. The design should make the next
build pass predictable and remove ambiguity that would cause rework.

## Run location

- If the design is sufficiently small, the main agent writes it inline.
- If the design is not small, first ask the user whether they want to apply EGM
  to the design doc. Then use `qstack-dispatch` to launch:
  - a design subagent running `opencode-go/gpt-6-luna`;
  - a fresh review subagent using the review subagent model.
- If the user opts into EGM, run `docs/design.md` through the available EGM
  plugin or skill before asking for approval. If EGM is not available, say so
  and continue with the normal QStack review.

If you are already inside the dispatched design subagent, continue below.

## Outcomes

Use the outline in [artifacts](../../assets/artifacts.md). The design should
specify:

- the implementation strategy and, when needed, a recommended tech stack;
- the architecture and component boundaries;
- the data model or persisted state;
- public interfaces, routes, or commands;
- the file and component layout;
- exact build, run, and test commands;
- implementation steps in the order they should be built.

Read [references/stack-and-strategy.md](references/stack-and-strategy.md) when
choosing the strategy or stack. Follow its KISS guidance: prefer well-known
packages from package managers over rolling your own implementation.

## Process

1. Read `docs/vision.md`.
2. Inspect the existing repo enough to make concrete file and command choices.
3. Write the design to `docs/design.md`, not as a chat dump.
4. When a decision has more than one reasonable answer, present the tradeoffs
   briefly and let the human choose. Decide obvious mechanical details yourself.
5. Ask the human to approve the design before handing off to `qstack-build`.

## Routing

- Design is concrete and approved -> `qstack-build`.
- A decision reveals a scope gap -> return to `qstack-vision`.
- Small review correction -> update the relevant section and continue to
  `qstack-build`.

Keep the design as short as it can be while still answering the build-phase
questions.
