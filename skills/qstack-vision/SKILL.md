---
name: qstack-vision
description: Clarify the intent, desire, and boundaries for a feature before any design or build work. Use to start a QStack loop or when review feedback changes the goal significantly.
---

# QStack Vision

Produce a short, scoped vision document. Do not write user stories, personas,
or acceptance-test matrices.

## Run in the main agent

Vision is main-agent work. Do not dispatch a subagent.

Apply [unslop](../unslop/SKILL.md) to `vision.md` and later vision updates.

## Outcomes

Write the feature's `agent-docs/<feature-slug>/vision.md` using the outline in
[artifacts](../../assets/artifacts.md). At minimum, the document should
answer:

- What is being built and why?
- Who or what is it for?
- What solution will meet the intent and desire? Summarize it in a few sentences
  under `Solution summary`, before `First runnable slice`.
- What does the first runnable slice do?
- What is explicitly out of scope?
- How do we know it is done?
- What are the main risks or unknowns?

## Process

1. Ask only the scoping questions needed to remove ambiguity.
2. Draft the vision in the artifact file, not as a long chat message.
3. State the boundaries and non-goals clearly enough that later review can use
   them as a decision rule.
4. Ask the human to confirm the vision before handing off to
   `qstack-design`.

## Vision gate

Treat vision approval as a hard gate. Ask the human to explicitly approve the
scoped vision or request changes. Do not start `qstack-design`, write design
artifacts, or dispatch a design subagent until the human gives a clear
approval.

## Routing

- Approved and scoped -> `qstack-design`.
- Still ambiguous -> ask the human what to exclude or defer, then update the
  vision.
- Review feedback changed the goal -> replace or amend the feature's
  `vision.md`, then route to `qstack-design`. Do not update design or build
  until the revised vision is approved.

Keep the vision short. A one-page document is usually the right target.
