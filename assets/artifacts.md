# QStack Artifacts

Keep process overhead low with a small set of persistent Markdown files.
Prefer updating these files over pasting large drafts into chat.

## Default files

| File | Purpose | Owner phase |
| --- | --- | --- |
| `docs/vision.md` | Scoped idea, non-goals, and definition of done. | vision |
| `docs/design.md` | Technical design: what will be built and how. | design |
| `docs/review-notes.md` | Human feedback and review decisions. | review |
| `README.md` | How to install, run, test, and deploy the project. | build/review/deploy |

Use these defaults unless the project already has an established convention.
When a project uses different paths, record those paths in `docs/vision.md` and
use them consistently for the rest of the loop.

## Update rules

- Treat the canonical files as small and stable. Edit only the parts that
  changed rather than rewriting whole files.
- Keep headings stable where possible. Stable text is friendlier to prompt
  caches than regenerated documents.
- Append review notes instead of replacing them. Let the history of direction
  changes remain visible.
- After an implementation changes the plan, update `docs/design.md` and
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
