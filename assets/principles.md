# QStack Principles

QStack is for side projects, experiments, and small tools. The goal is a
compressed SDLC that keeps work understandable and maintainable without the
ceremony of a production engineering process.

## The loop

```text
vision -> design -> build -> review -> deploy
```

- **Vision** clarifies intent, desire, and boundaries.
- **Design** turns that vision into a technical design.
- **Build** implements the design in small, testable increments.
- **Review** runs automated checks and asks the human for direction.
- **Deploy** is a light, project-specific handoff.

After review:

- A small or technical correction goes to design.
- A real scope or product-direction change goes to vision.
- A satisfying result goes to deploy.

## Scope, not user stories

Do not invent user stories, personas, epics, or acceptance-test matrices.
Instead, produce a short vision that records:

- what is being built and why;
- who or what it is for;
- the first runnable slice;
- explicit non-goals and boundaries;
- a definition of done;
- the main risks or unknowns.

The point is a defined and scoped idea, not a requirements document.

## Design before build

The design phase should make the next coding pass boring and predictable. A
good design describes architecture, data, interfaces, files, commands, and
implementation steps. It does not need to be long; it needs to remove ambiguity
where ambiguity would cause rework.

## Review

Review has two sides:

1. **Automated.** Unit tests and linting. Tests do not need to be exhaustive,
   but they should cover the important behavior and edge cases of the current
   increment.
2. **Human.** The user provides feedback and steers vision or design. This is
   not formal QA. Formal QA is used only when the project genuinely needs it.

Review must make the work visible:

- run the app or service when possible;
- otherwise provide exact commands for the human to run it;
- prefer localhost, live servers, or a preview URL.

## Deploy

Deploy guidance stays light and project-specific. Most small projects finish by
merging a feature branch into a feature or main branch. Do not generalize a
deployment playbook that the project does not need.

## Code volume and maintainability

- Prefer the smallest implementation that satisfies the design.
- Use boring, obvious patterns before clever ones.
- Keep each increment easy to delete, replace, or update.
- Update the design only when the implementation actually changed the plan.

## AI efficiency

Read [ai-usage.md](ai-usage.md) before a long build or review session.
