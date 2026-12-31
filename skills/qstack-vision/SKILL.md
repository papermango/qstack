---
name: qstack-vision
description: Clarify the intent, desire, and boundaries for a feature before any design or build work. Use to start a QStack loop or when feedback requires changing intent, scope, boundaries, non-goals, target users, or definition of done in vision.md.
---

# QStack Vision

Produce a scoped vision document that answers the outcome questions below.
Do not write user stories, personas, or acceptance-test matrices.

## Run in the main agent

Vision is main-agent work. Do not dispatch a subagent.

Apply [unslop](../unslop/SKILL.md) to `vision.md` and later vision updates.

## Outcomes

Write the feature's `agent-docs/<feature-slug>/vision.md` using the outline in
[artifacts](../../assets/artifacts.md). At minimum, the document should
answer:

- What is being built and why?
- Who or what is it for?
- What solution will meet the intent and desire? Summarize the approach and how
  it meets intent and desire in one paragraph under `Solution summary`, before
  `First runnable slice`.
- What does the first runnable slice do?
- What is explicitly out of scope?
- How do we know it is done?
- What are the risks and unknowns?

## Process

1. Ask only the scoping questions needed to remove ambiguity.
2. Write the full draft in the artifact file; chat carries a summary and
   approval questions.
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

- Human explicitly approves `vision.md` at the Vision gate -> `qstack-design`
  to write or update `design.md` and get fresh explicit design approval before
  `qstack-build`.
- Human requests vision changes or does not approve -> update `vision.md` as
  directed and return to the Vision gate. Do not start `qstack-design` or
  `qstack-build` before explicit approval.
- Review or build feedback requires editing `vision.md`, including changes to
  intent, desire, target user, solution direction, first runnable slice,
  boundaries, non-goals, or definition of done -> amend `vision.md` and return
  to the Vision gate. Do not edit `design.md` before vision approval.
- Review or build feedback leaves `vision.md` unchanged -> leave `vision.md`
  unedited and route by `design.md`. Route to `qstack-design` and get fresh
  design approval before build if `design.md` changes; otherwise route to
  `qstack-build` under existing design approval.

Target one page for `vision.md`; never omit required answers from Outcomes to
fit length.
