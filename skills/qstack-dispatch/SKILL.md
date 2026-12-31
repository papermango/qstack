---
name: qstack-dispatch
description: Dispatch a scoped QStack subagent with the correct model from the model-selection resource. Use when a QStack phase should run in a separate agent, such as design, or when delegating build and review work.
---

# QStack Dispatch

Use this skill whenever a QStack phase should run in a subagent instead of in
the main thread.

For isolated parallel work in a Git repository, follow
[git-workflow](../../assets/git-workflow.md): create a separate worktree and
task branch for each worker, based on the active feature branch. Pass the
worker's exact write scope and approved design inputs. The main agent owns
integration and safe cleanup after the worker finishes; never have workers
merge into the feature or base branch themselves.

## Before dispatching

1. Read [model-selection](../../assets/model-selection.md) and choose the role
   and provider.
2. Apply that resource's availability and version-upgrade policy. Check the
   live model list, try eligible configured fallbacks first, then resolve the
   newest available successor when needed. Explain any substitution and use
   the exact ID returned by the environment. Never invent an ID.
3. Give the subagent a bounded task:
   - the exact skill or prompt to run;
   - the working directory;
   - the input artifacts, such as the feature's `vision.md` or `design.md`;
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
6. If the tool cannot select a model, use it only when its inherited model
   satisfies the resolved selection or the selection is blank. A model name
   in the prompt does not enforce model selection. Otherwise, stop, explain
   the limitation, and ask the user how to proceed.
7. If subagents are unavailable, stop and explain the limitation. Ask for
   explicit confirmation before continuing inline with the session model.
   Do not start the delegated work until the user confirms.

## Dispatch prompt

Keep the prompt small and precise:

```text
Run <skill-or-task> in <working-directory>.

Inputs:
- <path>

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
- **Build:** main agent orchestrates and dispatches build subagents for
  mechanical or parallel work.
- **Review:** fresh review subagent, unless the build was small enough for the
  build subagent to review its own work.
- **Deploy:** main agent, no subagent.

## Parallel dispatch

- Give parallel subagents disjoint write scopes.
- Name exact input and output paths.
- Do not let two subagents edit the same file.
- Integrate returned artifacts locally after workers finish.

## Guardrails

- Do not dispatch work and then redo it in the main thread.
- Do not omit the output path.
- Resolve model IDs using `assets/model-selection.md` and the live model list.
- Do not bypass unavailable subagents by running inline without the user's
  explicit confirmation. Preserve the task scope and existing approval gates
  if the user approves inline work.
