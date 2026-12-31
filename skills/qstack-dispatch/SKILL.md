---
name: qstack-dispatch
description: Dispatch a scoped QStack subagent with the correct model from the model-selection resource. Use when a QStack phase policy or explicit user request selects a subagent, such as parallel build items or a requested design drafting subagent.
---

# QStack Dispatch

Use this skill when a QStack phase's own policy calls for a subagent or when the
user explicitly asks for one.

For build subagent tasks, follow [git-workflow](../../assets/git-workflow.md):
give each writing subagent its own worktree and task branch based on the active
feature branch. Pass its exact write scope and inline context excerpts under
`qstack-build`. Main agent owns integration and safe cleanup after every worker
in a batch finishes; workers never merge into the feature or base branch
themselves.

## Before dispatching

1. Read [model-selection](../../assets/model-selection.md) and choose the role
   and provider from the phase policy.
2. Resolve exact model IDs through model-selection's Availability policy and
   its session live-model check rule. Resolve once per batch and pass that ID
   to workers in the batch. If one worker's dispatch fails model availability,
   re-resolve only for that worker under the same policy. Explain any
   substitution and use the exact ID returned by the environment. Never invent
   an ID.
3. Give the subagent a bounded task:
   - the exact skill or prompt to run;
   - the working directory;
   - the inputs as exact file paths or inline excerpts of relevant sections;
   - the exact output path and expected format;
   - the files or directories it may write;
   - the `unslop` skill requirement when the subagent writes docs or inline
     comments.
4. Dispatch with the subagent tool available in the current environment.
   Use the environment's native mechanism; for example:
   - Codex: the subagent/spawn-agent tool;
   - ChatGPT Work: the subagent or Agent tool;
   - OpenCode Go: its subagent or task mechanism.
5. If the environment's subagent tool accepts a model parameter, pass the
   resolved exact model ID. For a blank selection, omit the override so the
   subagent inherits the session model.
6. If the tool cannot select a model, use it without asking only when the
   selection is blank or the inherited session model ID exactly equals the
   resolved exact model ID. Otherwise, stop, explain the model mismatch, and
   ask the user whether to continue on the inherited model or handle the task
   another way. A model name in the prompt does not enforce model selection.
7. If subagents are unavailable, stop and explain the limitation. Ask for
   explicit confirmation before continuing inline with the session model.
   Do not start the delegated work until the user confirms.

## Dispatch prompt

Include only what the worker needs for one bounded task:

```text
Run <skill-or-task> in <working-directory>.

Inputs:
- <exact paths or inline excerpts>

Outputs:
- <path and expected format>

Write scope:
- <allowed files or directories>

Model override, if supported:
- <exact model id>
```

## Phase defaults

Resolve model IDs from `assets/model-selection.md`. Use the stage policy below
for subagent dispatch defaults:

- **Vision:** main agent, no subagent.
- **Design:** follow [qstack-design](../qstack-design/SKILL.md) for run location
  and pre-approval review.
- **Build:** follow [qstack-build](../qstack-build/SKILL.md) for delegation and
  orchestration.
- **Review:** main agent, no subagent.
- **Deploy:** main agent, no subagent.

## Parallel dispatch

- Give parallel subagents disjoint write scopes.
- Give exact input paths or inline excerpts, and exact output paths.
- Do not let two subagents edit the same file.
- Integrate task branches locally after every worker in the batch finishes,
  following `git-workflow` and the phase skill's policy.

## Guardrails

- Do not dispatch work and then redo it in the main thread.
- Do not omit the output path.
- Resolve model IDs using `assets/model-selection.md` and the session's
  verified live-model check (re-check on availability failure or user request).
- Do not bypass unavailable subagents by running inline without the user's
  explicit confirmation. Preserve the task scope and existing approval gates
  if the user approves inline work.
