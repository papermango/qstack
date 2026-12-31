# QStack Artifacts

Keep process overhead low with a small set of persistent Markdown files.
Prefer updating these files over pasting large drafts into chat.

Follow [unslop](../skills/unslop/SKILL.md) when writing QStack documents or
inline code comments.

## Feature docs location

QStack creates `agent-docs/` in the root of the target Git repository and one
subfolder per feature. The feature slug is a short, lowercase, kebab-case name
such as `dark-mode` or `user-signup`. Use a user-given slug or a proposed slug
approved at the Vision gate, and keep that slug for later enhancements and
bugfixes to the same feature. If the human changes the slug before the first
vision push, rename branch and folder together under `qstack` rules.

For an enhancement or bugfix, first look for an existing `agent-docs/` folder
whose `vision.md` is the same feature (or that the user explicitly named).
Reuse its slug. If a proposed new slug folder already exists for a different
feature, or whether it is the same feature is unclear, ask the human before
writing any file. Never overwrite another feature's folder or choose a
different slug without asking.

For a feature slug of `<feature-slug>`, use:

```text
agent-docs/<feature-slug>/vision.md
agent-docs/<feature-slug>/design.md
agent-docs/<feature-slug>/build.md   # written after review approval
agent-docs/<feature-slug>/review-notes.md
```

## Artifact files

| File | Purpose | Owner phase |
| --- | --- | --- |
| `agent-docs/<feature-slug>/vision.md` | Scoped idea, non-goals, and definition of done. | vision |
| `agent-docs/<feature-slug>/design.md` | Technical design: what will be built and how. | design |
| `agent-docs/<feature-slug>/build.md` | Short maintainer notes written after review approval for every feature. | review |
| `agent-docs/<feature-slug>/review-notes.md` | Human feedback and decisions, plus a separate Unapproved ideas section. | build/review |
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
- Append human feedback and decisions in the main review notes section instead
  of replacing them. Keep agent-raised feature ideas in a separate
  `## Unapproved ideas` section with dates. Never treat those ideas as human
  decisions or approval to build.
- Never update `design.md` to match unapproved implementation changes. When a
  design change is needed, pause affected work and route to `qstack-design` for
  fresh explicit human design approval before building it.
- Update `README.md` on the feature branch only when approved implementation
  changes install, run, test, or deploy instructions in `README.md`.
- When a later approved change makes the maintenance documentation inaccurate,
  update the native code documentation or `build.md` in the same pass.

## Maintenance docs

After explicit human review approval, and before the final feature-branch push
that goes into PR close, write or update
`agent-docs/<feature-slug>/build.md` next to `design.md` for every feature.
Apply [unslop](../skills/unslop/SKILL.md) to this documentation and to any
updated code comments.

1. Write `build.md` with the Build outline below. Keep it focused on what a
   maintainer cannot quickly infer from the code:
   - the main entry points and how the modules fit together;
   - non-obvious decisions, constraints, and invariants;
   - gotchas and known limitations;
   - where to extend or change common behavior.
2. Also update an existing native doc comment (Javadoc, docstring, JSDoc,
   rustdoc, or Go doc comment) on a touched symbol whenever the approved
   change alters the signature, contract, or behavior that comment documents.
   Match the file's existing comment style. Do not write new comment
   scaffolding as a substitute for `build.md`.

Do not duplicate `design.md`, repeat `README.md` run instructions, or document
obvious code. Run post-doc checks as specified in Maintenance docs in
`qstack-review`.

## Vision outline

```markdown
# Vision

## Intent

## Desire or problem

## Solution summary

Describe the proposed solution in a few sentences and explain how it meets
the intent and desire.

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

## Build outline

Use this outline for every `build.md`:

```markdown
# Build notes

## Entry points

## Key decisions and invariants

## Gotchas and limitations

## Extension points
```

These outlines are starting points, not mandatory section lists. Keep each
document only as long as it is useful.

Keep `build.md` short. A concise page is usually enough.
