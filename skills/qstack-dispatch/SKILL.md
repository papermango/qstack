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
2. Use the exact model ID from that resource. Do not invent shortened names.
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
5. If the environment's subagent tool accepts a model parameter, pass the exact
   model ID from `assets/model-selection.md`.
6. If it does not accept a model parameter, put the desired model ID in the
   prompt and stop if the environment cannot honor it.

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

Use the phase overrides in `assets/model-selection.md` first. When no override
exists, use the stage policy:

- **Vision:** main agent, no subagent.
- **Design:** main agent when sufficiently small; otherwise dispatch a design
  subagent and a fresh review subagent.
- **Build:** main agent orchestrates and dispatches build subagents for
  mechanical or parallel work.
- **Review:** fresh review subagent, unless the build was small enough for the
  build subagent to review its own work.
- **Deploy:** main agent, no subagent.
- **EGM switch:** when design is not small, ask the user whether they want EGM
  applied to the design doc. If they opt in, run the design through the
  available EGM plugin or skill.

## Parallel dispatch

- Give parallel subagents disjoint write scopes.
- Name exact input and output paths.
- Do not let two subagents edit the same file.
- Integrate returned artifacts locally after workers finish.

## Guardrails

- Do not dispatch work and then redo it in the main thread.
- Do not omit the output path.
- Do not guess model IDs; read `assets/model-selection.md`.
- If subagents are unavailable, run the work inline and clearly report that the
  desired model override could not be applied.
