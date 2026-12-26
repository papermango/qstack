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

## ChatGPT provider

### Main agent

- **Model:** Sol or Astra, newest available version
- **Notes:** The main session the user started is the main agent, so they pick
  most of the time. If you get to pick, use Astra only when absolutely
  necessary.

### Build subagent

- **Model:** Luna (default), Terra (fallback)
- **Notes:** Lean Luna. Use Terra when the build task is longer or needs a bit
  more capability.

### Review subagent

- **Model:** Terra (default), Sol (escalation)
- **Notes:** Default to Terra for routine independent checks. Escalate to Sol
  only for architectural or risk-heavy review.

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
  - `opencode-go/glm-5.3`
  - `opencode-go/deepseek-v4-pro`
  - `opencode-go/gpt-6-luna`
- **Notes:** The main session the user started is the main agent, so they pick
  most of the time. The three IDs are listed in descending order of cost. If
  you get to pick, use the cheapest option above that fits the use case. Use
  DeepSeek v4 Pro only during its off-peak window; otherwise GLM-5.3 tends to
  be the better deal.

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
