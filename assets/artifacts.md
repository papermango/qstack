# QStack Artifacts

Keep process overhead low with a small set of persistent Markdown files.
Prefer updating these files over pasting large drafts into chat.

## Feature docs location

QStack creates `agent-docs/` in the root of the repository it is working in and
creates one subfolder per feature. The feature slug is a short, lowercase,
kebab-case name such as `dark-mode` or `user-signup`. Choose or confirm the
slug at the start of a loop, and keep the same slug for later enhancements and
bugfixes that belong to the same feature.

When starting from an enhancement or bugfix, first find the existing feature
subfolder. If its ownership is unclear, ask the human before creating a new
feature subfolder.

For a feature slug of `<feature-slug>`, use:

```text
agent-docs/<feature-slug>/vision.md
agent-docs/<feature-slug>/design.md
agent-docs/<feature-slug>/review-notes.md
```

## Default files

| File | Purpose | Owner phase |
| --- | --- | --- |
| `agent-docs/<feature-slug>/vision.md` | Scoped idea, non-goals, and definition of done. | vision |
| `agent-docs/<feature-slug>/design.md` | Technical design: what will be built and how. | design |
| `agent-docs/<feature-slug>/review-notes.md` | Human feedback and review decisions. | review |
| `README.md` | How to install, run, test, and deploy the project. | build/review/deploy |

All QStack documentation for a feature, including its initial build,
enhancements, bugfixes, and subsequent loop iterations, belongs in that
feature's `agent-docs` subfolder. Keep the project root `README.md` in the
repository root because it describes how to run the repository, not the history
of one feature.

## Update rules

- Treat the canonical files as small and stable. Edit only the parts that
  changed rather than rewriting whole files.
- Keep headings stable where possible. Stable text is friendlier to prompt
  caches than regenerated documents.
- Append review notes instead of replacing them. Let the history of direction
  changes remain visible.
- After an implementation changes the plan, update the feature's `design.md` and
  `README.md` in the same pass.

## Vision outline

```markdown
# Vision

## Intent

## Desire or problem

## First runnable slice

## Non-goals

## Definition of done

## Risks and unknowns
```

## Design outline

```markdown
# Design

## Context

## Implementation strategy

## Tech stack

## Architecture

## Data model

## Interfaces

## File and component layout

## Build, run, and test commands

## Implementation steps

## Risks and open questions
```

These outlines are starting points, not mandatory section lists. Keep the
document only as long as it is useful.
