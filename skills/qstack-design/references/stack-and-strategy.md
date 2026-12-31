# Implementation Strategy and Tech Stack

Use this guidance when `qstack-design` needs to recommend an implementation
strategy and, if needed, a tech stack.

## Guiding principle

KISS. If the project allows it, prefer well-known packages from well-known
package managers (`pip`, `cargo`, `npm`, `pnpm`, `yarn`, `go get`, etc.) over
rolling your own version of the same thing.

Use a package when:

- it replaces protocol, format, or algorithm code you would otherwise write and
  test yourself;
- it is maintained (not archived or deprecated in its registry or repo) and
  installs with the project's package manager;
- its API works with the chosen architecture without adding extra services or
  layers;
- for single-purpose helpers, a thin wrapper can swap it out later without
  changing callers.

Foundational data and ML packages such as `numpy` and `pandas` are standard for
array, dataframe, and tensor work. Use them for that domain work instead of
rebuilding the algorithms, and do not reject them for being hard to replace.

Add a package for capabilities in the design steps, not for hypothetical future
features. Each dependency is a maintenance and upgrade cost.

## Implementation strategy

Start with a strategy that ships the first runnable slice from `vision.md`:

1. **Walking skeleton first.** Stand up one end-to-end path before filling in
   details.
2. **Vertical slices over horizontal layers.** Build one user-visible slice
   through the stack, then add the next slice.
3. **Grow the architecture.** Start with one process or one service. Split
   modules, services, queues, or databases only when an approved `vision.md` or
   `design.md` requirement calls for them.
4. **Use ecosystem defaults.** Pick default project layouts for the framework,
   standard libraries, and standard deployment shapes unless `vision.md` says
   otherwise.
5. **Defer optimization and scale concerns.** Make it correct and runnable
   first; optimize only where a measurement shows a bottleneck against a target
   stated in `vision.md` or `design.md`.

## Tech stack selection

Choose the stack for the project shape and `vision.md`, not familiarity alone.
When two stacks meet the same vision and run environment, prefer the one with
fewer frameworks and package managers.

| Project shape | Common stack | Good package-manager starting points |
| --- | --- | --- |
| CLI or script | Python, Node.js/TypeScript, Go, or Rust | `click`, `typer`, `argparse`; `commander`; `cobra`; `clap` |
| Local web app | Next.js/Remix/React, Flask/FastAPI, Express/Fastify, Rails, or Laravel | framework CLI, `sqlite`, `sqlalchemy`, `prisma`, `drizzle`, `auth` library |
| API or service | FastAPI, Express/Fastify, Go `net/http`/`chi`, or Rails | `uvicorn`, `pydantic`, `zod`, `pg`, `gorm`, `sqlx` |
| Data analysis or ML experiment | Python | `pandas`, `polars`, `numpy`, `scikit-learn`, `streamlit`, `gradio` |
| Automation or bot | Python or Node.js/TypeScript | provider SDKs, `requests`, `httpx`, `cron` or platform scheduler |
| Mobile or desktop | Swift/Kotlin, Flutter, Tauri, or Electron | framework/package manager defaults |

When `vision.md` and the repo do not already fix the stack:

- match the language and tooling already present in the repo;
- prefer the stack with fewer documented install and setup steps on the human's
  run and deploy environment;
- use one language and one package manager unless the repo or vision already
  uses more;
- record the exact package-manager command and lockfile in the feature's
  `design.md`.

## Package selection checklist

Before adding a dependency:

- [ ] Is it installable from the project's existing package manager?
- [ ] Does a step in approved `design.md` use what this package provides?
- [ ] Is it free of deprecation or archived status in its registry or repo?
- [ ] Does it avoid adding framework layers or services no `design.md` step uses?
- [ ] Would a direct standard-library call do the same job without a dependency?

## Non-goals

Do not:

- invent a custom framework, ORM, auth system, or data format when an
  established package exists, and never hand-roll cryptographic or
  password-hashing algorithms;
- introduce microservices, queues, or infrastructure not required by an
  approved `vision.md` or `design.md` step;
- add a database, cache, or background worker unless an approved `design.md`
  step uses it;
- optimize for scale before a measurement misses a scale target stated in
  `vision.md` or `design.md`;
- create a multi-package monorepo when `vision.md` has no separate package
  release boundaries.

## Output

In the feature's `design.md`, the design should state:

- the recommended implementation strategy;
- the recommended stack and why it fits this project;
- the specific package-manager command and key dependencies;
- any place where the KISS rule is intentionally not followed and why.
