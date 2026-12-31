# QStack Model Selection

Use this resource to resolve exact model IDs for spawned subagents, and to
choose a main model only when the user explicitly asks to choose one. Read and
apply only the provider section available in the current environment.

## How to use

- Phase skills decide whether a subagent runs. Use this file alone to map a
  spawned role to exact model IDs. Do not select models by task adjectives,
  guessed difficulty, or "fit".
- A blank selection means inherit the current session model. Never replace a
  blank selection with a default model or version upgrade.
- An explicit model named by the user overrides role defaults and schedules
  once matched to an exact ID in the verified live model list. If the user's
  name is missing or matches multiple IDs in the live list, ask the user.
- Otherwise use the provider's phase-specific subagent override for
  `qstack-design` subagent or Build subagent section for build subagents.

## Availability and version upgrades

- Check the environment's live model list once when model resolution first
  needs it in this session and reuse those verified IDs across batches.
  Re-check the live list only when a dispatch fails model availability or the
  user asks to refresh. Configured IDs are preferences, not permanent
  availability. Use exact IDs returned by the environment; never invent IDs.
- For a configured role default, try that default first, then its listed
  availability fallbacks in order. Apply only exact time-window conditions
  (such as stated UTC hours) when listed for a role.
- If the user explicitly named a model that is unavailable in the verified
  live list, do not substitute a fallback silently. Explain and ask whether
  to use an available fallback or another model.
- If none of the eligible configured defaults or availability fallbacks is
  available, look for newer versions in the same provider and model family.
  Prefer the newest available version of the first eligible family in the
  configured order. Preserve the variant or tier, such as Luna, Sol, Astra,
  Terra, Pro, or Flash.
- A version upgrade can cross a major version. For example, if a configured
  GPT-5.6 Luna and its eligible fallbacks are missing, use GPT-6 Luna or the
  newest available Luna successor confirmed by the live model list.
- Explain any fallback or version upgrade, including requested model,
  selected model, and reason. Do not rewrite this preference file
  automatically.
- If availability cannot be checked or no eligible model or newer version
  exists, stop and explain what is missing and ask the user how to proceed.
  Also stop and ask when a successor is ambiguous: no single newest version
  exists for the chosen family and preserved tier because two or more live IDs
  tie at the newest version, or the variant/tier suffix cannot be matched to
  a single successor ID. Never silently pick one of those tied or ambiguous
  IDs.
- A blank selection still means inherit the session model. Never version
  upgrade a blank selection.

## ChatGPT provider

### Main agent

- **Model:**
- **Notes:** Blank means inherit the current session model throughout QStack.
  Never self-escalate the main model or spawn a subagent to act as main model.
  Only when the user explicitly asks to choose a main model, prefer
  `gpt-6.2-sol` from the live list unless the user names a different model.
  Use `gpt-6.3-astra` only when the user explicitly names it.

### Phase-specific subagent overrides

- `qstack-design` subagent: use `gpt-6.2-sol` whenever a `qstack-design`
  subagent is dispatched, unless the user explicitly requests a different
  model from the live list.

### Build subagent

- **Model:** `gpt-6-luna` (default), `gpt-6.1-terra` (availability fallback)
- **Notes:** Use `gpt-6-luna` for every build subagent unless the user
  explicitly names another model in the live list. Use `gpt-6.1-terra` only
  when `gpt-6-luna` is unavailable under the Availability policy.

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
- **Notes:** Blank means inherit the current session model throughout QStack.
  Never replace a blank main model with the candidates below automatically.
  Only when the user explicitly asks to choose a main model, try these ranked
  candidates in order from the live list and use the first available one
  unless the user named a specific model: `opencode-go/minimax-m4` first,
  `opencode-go/glm-5.3` second, `opencode-go/gpt-6-luna` third.

### Phase-specific subagent overrides

- `qstack-design` subagent: use `opencode-go/gpt-6-luna` whenever a
  `qstack-design` subagent is dispatched, unless the user explicitly requests
  a different model from the live list.

### Build subagent

- **Model:**
  - Default: `opencode-go/muse-ember-1.1`
  - Off-peak: `opencode-go/deepseek-v4.1-flash`
- **Notes:** Unless the user explicitly names another model in the live list,
  select by current UTC clock only: use Off-peak model during 0100-0400 UTC
  and 0600-1000 UTC Monday through Friday by UTC date (start inclusive, end
  exclusive), and Default model at all other times. Never choose between them
  by task content, size, or fit. If the clock-selected model is unavailable
  in the live list, try the other listed build model before family successor
  upgrades.
