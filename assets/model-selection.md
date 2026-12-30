# QStack Model Selection

Use this resource when deciding which model to run for a main agent or a
subagent. Keep only the sections for the provider available in the current
environment.

## How to use

- Pick the provider that is available in the current session.
- Route work by role, not just by phase:
  - **Main agent:** vision, architectural design, cross-cutting review, and
    user-facing tradeoffs.
  - **Build subagent:** mechanical implementation, focused tests, lint fixes,
    file discovery, boilerplate, and simple refactors.
  - **Review subagent:** an independent pass over a design or diff when fresh
    context is useful.
- Prefer smaller or faster models for build subagents.
- A blank selection means "inherit the current model." Fill in an explicit
  model only when the default is not the right choice.
- For review, weigh the cost-savings benefit of a fresh review subagent against
  relying on the cache history of a build or main agent. Use a review subagent
  when the item is complex, needs independent testing or verification, or a
  refactor is in play.

## Availability and version upgrades

- Check the current environment's live model list before dispatching. The IDs
  below are configured preferences, not a complete or permanent availability
  list. Use exact IDs returned by the environment; never invent an ID.
- Try the configured model first, then its listed fallbacks in order. Apply
  the role, provider, task, and time-window conditions before choosing a
  fallback. A risk-heavy escalation remains conditional on the task.
- If none of the eligible listed models is available, look for newer versions
  in the same provider and model family. Prefer the newest available version
  of the first eligible family in the configured order. Preserve the variant
  or tier, such as Luna, Sol, Astra, Terra, Pro, or Flash.
- A version upgrade can cross a major version. For example, if a configured
  GPT-5.6 Luna and its eligible fallbacks are missing, use GPT-6 Luna or the
  newest available Luna successor confirmed by the live model list.
- Explain any fallback or version upgrade, including the requested model,
  selected model, and reason. Do not rewrite these preferences automatically.
- If availability cannot be checked, a successor is ambiguous, or no eligible
  model or newer version exists, stop and explain what is missing. Ask the
  user to choose how to proceed rather than silently choosing another family.
- A blank selection still means inherit the session model. Do not replace it
  with a newer version.

## ChatGPT provider

### Main agent

- **Model:**
- **Notes:** Inherit the current session model. When explicitly choosing a
  model, prefer `gpt-6.2-sol`; use `gpt-6.3-astra` only for especially difficult
  architecture or cross-cutting decisions.

### Phase-specific subagent overrides

- `qstack-design` subagent: use `gpt-6.2-sol` when the design is too large for
  the main agent to write inline. Escalate to `gpt-6.3-astra` only for complex
  design.
- `qstack-design` review agent: use the review subagent default unless the user
  opts into an EGM review when prompted.

### Build subagent

- **Model:** `gpt-6-luna` (default), `gpt-6.1-terra` (fallback)
- **Notes:** Lean `gpt-6-luna`. Use `gpt-6.1-terra` when the build task is
  longer or needs a bit more capability.

### Review subagent

- **Model:** `gpt-6.1-terra` (default), `gpt-6.2-sol` (escalation)
- **Notes:** Default to `gpt-6.1-terra` for routine independent checks.
  Escalate to `gpt-6.2-sol` only for architectural or risk-heavy review.

## OpenCode Go provider

Use the full `opencode-go/...` IDs below when spawning an OpenCode Go agent.
Do not invent shortened model names.

### Available model IDs

The following IDs were returned by `opencode models`:

```text
opencode-go/beam-contributor
opencode-go/claude-haiku-5-5
opencode-go/deepseek-v4-pro
opencode-go/deepseek-v4.1-flash
opencode-go/deepseek-v4.1-flash-fast
opencode-go/gemini-4-argon
opencode-go/glm-5.3
opencode-go/glm-5.3-fast
opencode-go/glm-5.3-flash
opencode-go/glm-5.4
opencode-go/gpt-5.6-luna
opencode-go/gpt-6-luna
opencode-go/grok-4.7
opencode-go/hy4
opencode-go/hy4-flash
opencode-go/iceman-contributor-free
opencode-go/kimi-k3
opencode-go/kimi-k3.1-pro
opencode-go/kimi-k3.1-pro-fast
opencode-go/kimi-k3.2-flash
opencode-go/longcat-2.5
opencode-go/mimo-v2.6-flash
opencode-go/mimo-v2.6-pro
opencode-go/minimax-m3
opencode-go/minimax-m3.1-flash
opencode-go/minimax-m4
opencode-go/muse-ember-1.1
opencode-go/qwen3.7-plus
opencode-go/qwen3.8-flash
opencode-go/qwen3.8-max
opencode-go/qwen4-max
opencode-go/step-5
opencode-go/subq-savant-1.4
opencode-go/subq-savant-1.5
```

### Main agent

- **Model:**
  - `opencode-go/minimax-m4`
  - `opencode-go/glm-5.3`
  - `opencode-go/gpt-6-luna`
- **Notes:** The main session the user started is the main agent, so they pick
  most of the time. The three IDs are ranked from top choice to fallback. If
  you get to pick, use the highest-ranked option that fits the use case.

### Phase-specific subagent overrides

- `qstack-design` subagent: dispatch with `opencode-go/gpt-6-luna` only when
  the design is too large for the main agent to write inline.
- `qstack-design` review agent: use the review subagent default unless the user
  opts into an EGM review when prompted.

### Build subagent

- **Model:**
  - Default: `opencode-go/muse-ember-1.1`
  - Off-peak: `opencode-go/deepseek-v4.1-flash`
- **Notes:** Prefer the cheapest model that fits the task. DeepSeek off-peak
  hours are 0100-0400 and 0600-1000 UTC on weekdays.

### Review subagent

- **Model:**
  - Default: `opencode-go/glm-5.3-flash`
  - Comparable-priced candidate: `opencode-go/subq-savant-1.5`
  - High-cost escalation: `opencode-go/gpt-6-luna`
- **Notes:** Default to GLM-5.3 Flash for routine independent review. SubQ
  Savant 1.5 is close to GLM-5.3 Flash in price, so use it when it is a better
  fit for the review task. Escalate to GPT-6 Luna only when a high-stakes
  review justifies the extra cost.
