# QStack

QStack is a build tool delivered as a plugin of agent skills for side projects,
experiments, and small tools. It keeps scope, code volume, and maintenance
manageable with scoped design documents, scoped implementation, and review.

It compresses a normal SDLC into a loop:

```text
vision -> design -> build -> review -> deploy
```

From review, build-only work that changes neither approved document loops back
to build under existing design approval. Changes to `design.md` go back to
design and need fresh explicit design approval before build. Changes to
`vision.md` go back to vision for explicit approval, then design update and
fresh explicit design approval before build.

## Principles

- **Scoped, not bureaucratic.** No user stories. Each idea gets a scoped vision
  that clarifies intent, desire, boundaries, non-goals, and a definition of
  done.
- **Human-gated design.** The vision must be approved before design starts, and
  the design must be approved before build starts. The design phase then turns
  the approved vision into a technical design that says exactly how the thing
  will be built. Editing an approved `vision.md` or `design.md` requires fresh
  explicit human approval before downstream work resumes.
- **Approved code volume.** Reuse existing repo patterns and implement only
  approved `design.md` steps, without unrequired abstractions or config
  options.
- **Review is automated plus human.** Unit tests and linting cover design step
  behavior, interface error and boundary cases, and regression tests for fixed
  bugs. The human side is feedback and direction on the running app and PR.
- **Make it run during review.** Run the app locally when local prerequisites
  exist (or a CLI smoke command), use an already running preview, or give exact
  commands with the concrete blocker after a failed attempt or missing local
  prerequisite. Publishing a new preview requires explicit human approval.
- **Maintainer docs.** After explicit human review approval, write `build.md`
  next to `design.md` and update any existing native doc comments affected by
  the change, then push them to the PR branch.
- **Plain writing.** Apply the `unslop` skill to all QStack docs and inline
  comments.
- **Deploy closes the PR.** After explicit close approval, QStack merges the PR
  into its parent branch on GitHub (`--squash` default for one clean commit
  per feature) and syncs and cleans local branches safely.

See [assets/principles.md](assets/principles.md) for the full operating
principles.

QStack requires an existing Git repository with a PR-capable GitHub remote and
an installed, authenticated `gh` CLI. It never runs `git init`. It works on a
feature branch cut from the parent branch, pushes the feature branch to its
remote at defined sync points, and opens a PR into the parent branch for review.
Each build subagent task gets its own worktree and task branch. After PR merge,
QStack fast-forwards local parent and safely cleans its merged resources. See
[assets/git-workflow.md](assets/git-workflow.md) for the policy.

## Layout

```text
qstack/
├── commands/
│   └── agent-q.md          # /agent-q lifecycle kickoff command
├── .codex-plugin/
│   └── plugin.json          # Codex plugin manifest
├── assets/
│   ├── ai-usage.md          # cache and delegation guidance
│   ├── artifacts.md         # artifact conventions and templates
│   ├── git-workflow.md      # feature/task branches and safe cleanup
│   ├── model-selection.md   # provider-specific main and subagent models
│   └── principles.md        # detailed loop principles
├── skills/
│   ├── qstack/              # entry point, loop router, and stage dispatch policy
│   ├── qstack-dispatch/     # scoped subagent dispatch and model routing
│   ├── qstack-vision/       # main-agent scoped intent and boundaries
│   ├── qstack-design/       # technical design document, inline or via subagent
│   ├── qstack-build/        # main orchestration plus build subagents
│   ├── qstack-review/       # automated checks plus human feedback
│   ├── qstack-deploy/       # main-agent project handoff
│   └── unslop/              # remove AI writing patterns from docs and comments
└── README.md
```

## Skills

| Skill | Use it to |
| --- | --- |
| `qstack` | Start or continue the compressed loop and apply the stage dispatch policy. |
| `qstack-dispatch` | Launch scoped subagents with the right model and write boundaries. |
| `qstack-vision` | Clarify intent, desire, and scope boundaries in the main agent. |
| `qstack-design` | Turn an explicitly approved vision into a technical design document inline or via subagents. |
| `qstack-build` | Implement approved designs through build subagents by default, coordinated by main. |
| `qstack-review` | Open or update PR, run checks, get app running, get review approval, and push final docs. |
| `qstack-deploy` | Get close approval, merge PR into parent branch, and sync local parent safely. |
| `unslop` | Remove AI writing patterns from all QStack docs and inline comments. |

## Artifacts

QStack uses a standard set of persistent Markdown artifacts organized by
feature:

- `agent-docs/<feature-slug>/vision.md` - scoped idea and boundaries.
- `agent-docs/<feature-slug>/design.md` - the technical design.
- `agent-docs/<feature-slug>/build.md` - maintainer notes written after review
  approval for every feature.
- `agent-docs/<feature-slug>/review-notes.md` - review feedback and decisions,
  appended over time, plus a separate `Unapproved ideas` section that grants
  no scope.
- `README.md` - how to run the project, kept current during build and review.

Each feature gets its own `agent-docs` subfolder in the repository QStack works
in. Later enhancements and bugfixes to that feature use the same subfolder.

After the human gives explicit review approval for handoff, QStack writes
`build.md` next to `design.md` and updates any existing native doc comments
whose documented signature, contract, or behavior changed, then pushes them
before PR close. The `unslop` skill applies to every generated document and
inline comment.

The exact templates and update rules are in
[assets/artifacts.md](assets/artifacts.md).

## Using the plugin

This repository is a Codex plugin root. The manifest lives at
`.codex-plugin/plugin.json` and points Codex at the `skills/` directory.

Install the plugin from the GitHub repository by registering it as a remote
plugin marketplace:

```bash
codex plugin marketplace add papermango/qstack --ref main
codex plugin add qstack@qstack
```

When the plugin is installed, start a new session and invoke `qstack` or one of
the phase skills directly. A typical first prompt is:

```text
Use qstack to start a small project for ...
```

Or kick off the whole lifecycle with the slash command:

```text
/agent-q build me a navbar for my website
```

Each phase can also be used on its own when the user explicitly asks for that
phase, and it still enforces its upstream approval gates. When continuing
QStack without naming a phase, QStack resumes at the first unsatisfied stage
from existing approved artifacts (vision, design, build, review, then deploy).

## Installing in OpenCode

Run this one-liner from your terminal:

```bash
curl -fsSL https://raw.githubusercontent.com/papermango/qstack/main/scripts/install-opencode.sh | bash
```

The script clones the repository as an OpenCode skills source so the shared
assets stay resolvable. If it is already installed, the script updates the
clone and refreshes the command. Updates require a clean clone on `main`, the
QStack origin, no local-only commits, and an unchanged installed command. If
these checks fail, the script stops so you can preserve or resolve local work.

To install manually instead, clone the repository into the OpenCode skills
directory:

```bash
git clone https://github.com/papermango/qstack.git \
  ~/.config/opencode/skills/qstack
```

To install the kickoff command, copy it into OpenCode's global command
directory:

```bash
mkdir -p ~/.config/opencode/commands
cp ~/.config/opencode/skills/qstack/commands/agent-q.md \
  ~/.config/opencode/commands/agent-q.md
```

Start a new OpenCode session and invoke the `qstack` skill or one of the phase
skills directly. You can mention the skill ID explicitly with `@qstack`. For the
full lifecycle, use:

```text
/agent-q build me a navbar for my website
```

For a single project instead of a global install, clone the repository next to
that project, copy the command into `.opencode/commands/`, and add the clone as
an explicit skills source. The `skills` config entry is not needed for the
global install:

```bash
git clone https://github.com/papermango/qstack.git ../qstack
mkdir -p .opencode/commands
cp ../qstack/commands/agent-q.md .opencode/commands/agent-q.md
```

```jsonc
{
  "$schema": "https://opencode.ai/config.json",
  "skills": ["../qstack"]
}
```

## Development

Validate the skill frontmatter after editing any `SKILL.md`. The examples below
assume the skill-creator skill is installed under the default Codex skills
directory:

```bash
VALIDATOR="${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-creator/scripts/quick_validate.py"

python3 "$VALIDATOR" skills/qstack
python3 "$VALIDATOR" skills/qstack-vision
python3 "$VALIDATOR" skills/qstack-design
python3 "$VALIDATOR" skills/qstack-build
python3 "$VALIDATOR" skills/qstack-review
python3 "$VALIDATOR" skills/qstack-deploy
python3 "$VALIDATOR" skills/qstack-dispatch
python3 "$VALIDATOR" skills/unslop
```

Keep shared principles and Git workflow in `assets/`, per-phase instructions in
each `skills/*/SKILL.md`, and reusable cross-phase skills such as `unslop` in
`skills/<name>/`. Add a reference or script only when a phase skill links to it
or calls it directly.

## Release

QStack provides a scoped build workflow with human vision and design
approvals, provider-aware model routing, automated checks, human feedback,
maintenance docs, and pull request review and close-out.

QStack syncs the feature branch with its remote and merges feature PRs into
their parent branch only after explicit human close approval. Creating CI
pipelines, managing repository environments, and production deploy commands
are outside its scope.

See [CHANGELOG.md](CHANGELOG.md) for the v2.0.0 release notes.

## License

[Apache-2.0](LICENSE)
