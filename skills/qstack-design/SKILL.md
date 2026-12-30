---
name: qstack-design
description: Turn an explicitly approved QStack vision into a technical design document that specifies exactly what will be built. Use only after the vision gate passes or when review feedback requires a technical change.
---

# QStack Design

Turn the feature's approved `vision.md` into its `design.md`. The design should
make the next build pass predictable and remove ambiguity that would cause
rework.

## Run location

- If the design is sufficiently small, the main agent writes it inline.
- If the design is not small, first ask the user whether they want to apply EGM
  to the design doc. Then use `qstack-dispatch` to launch:
  - a design subagent using the current provider's phase-specific model from
    [model-selection](../../assets/model-selection.md);
  - a fresh review subagent using the review subagent model.
- If the user opts into EGM, run the feature's `design.md` through the
  available EGM plugin or skill before asking for approval. If EGM is not
  available, say so and continue with the normal QStack review.

If you are already inside the dispatched design subagent, continue below.

Apply [unslop](../unslop/SKILL.md) to `design.md` and later design updates.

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

1. Read the feature's `agent-docs/<feature-slug>/vision.md`.
2. Inspect the existing repo enough to make concrete file and command choices.
3. Write the design to the feature's `agent-docs/<feature-slug>/design.md`,
   not as a chat dump.
4. When a decision has more than one reasonable answer, present the tradeoffs
   briefly and let the human choose. Decide obvious mechanical details yourself.
5. Ask the human to approve the design before handing off to `qstack-build`.

## Design gate

Treat design approval as a hard gate. Once the design is complete, ask the
human to explicitly approve the design or request changes. Do not route to
`qstack-build`, dispatch build subagents, or write implementation code until
the human gives a clear approval.

## Routing

- Design is concrete and explicitly approved -> `qstack-build`.
- A decision reveals a scope gap -> return to `qstack-vision`.
- Small review correction -> update the relevant section and ask for explicit
  design approval before continuing to `qstack-build`.

Keep the design as short as it can be while still answering the build-phase
questions.
