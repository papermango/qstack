# Changelog

## 1.0.0

QStack's first stable release focuses on building side projects, experiments,
and small tools with agent skills.

- Short vision and design artifacts with explicit human approval gates.
- Feature branches and isolated task worktrees for parallel implementation.
- Provider-aware model routing with configured fallbacks and confirmed newer
  versions in the same model family when configured models are unavailable.
- Explicit confirmation before continuing inline when subagents are unavailable.
- Automated checks and human feedback during review, followed by maintenance
  docs using the codebase's conventions and the bundled Unslop writing skill.
- Local review runs and existing previews, with explicit approval required
  before publishing a preview or deploying to production.
- OpenCode installation through Bash, with updates that preserve local edits,
  local-only commits, and modified command files and reject unexpected origins.

Repository automation, CI setup, and full lifecycle orchestration remain
outside the tool's scope.
