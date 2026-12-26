# Implementation Strategy and Tech Stack

Use this guidance when `qstack-design` needs to recommend an implementation
strategy and, if needed, a tech stack.

## Guiding principle

KISS. If the project allows it, prefer well-known packages from well-known
package managers (`pip`, `cargo`, `npm`, `pnpm`, `yarn`, `go get`, etc.) over
rolling your own version of the same thing.

Use a package when:

- it solves a non-trivial part of the problem;
- it is maintained and has a reasonable install path;
- its API fits the project without forcing a large architecture;
- for smaller utilities, it is reasonably easy to replace later.

Foundational packages such as `numpy` and `pandas` should always be used when
they fit, even when rebuilding them would be impossible. Do not gate those
choices on whether they could be replaced.

Do not pull in a package just because it exists. Each dependency is a maintenance
and upgrade cost.

## Implementation strategy

Start with the simplest strategy that can ship the first runnable slice:

1. **Walking skeleton first.** Stand up the smallest end-to-end path before
   filling in details.
2. **Vertical slices over horizontal layers.** Build one user-visible slice
   through the stack, then add the next slice.
3. **Grow the architecture.** Start with a single process or simple service.
   Split modules, services, queues, or databases only when the project needs
   them.
4. **Use boring defaults.** Pick standard project layouts, standard libraries,
   and standard deployment shapes unless the vision says otherwise.
5. **Defer optimization and scale concerns.** Make it correct and runnable
   first; optimize only where the current design shows a real bottleneck.

## Tech stack selection

Choose the stack for the project shape, not from familiarity alone. Prefer the
smallest stack that fits the vision and the human's run/deploy environment.

| Project shape | Common stack | Good package-manager starting points |
| --- | --- | --- |
| Small CLI or script | Python, Node.js/TypeScript, Go, or Rust | `click`, `typer`, `argparse`; `commander`; `cobra`; `clap` |
| Local web app | Next.js/Remix/React, Flask/FastAPI, Express/Fastify, Rails, or Laravel | framework CLI, `sqlite`, `sqlalchemy`, `prisma`, `drizzle`, `auth` library |
| API or service | FastAPI, Express/Fastify, Go `net/http`/`chi`, or Rails | `uvicorn`, `pydantic`, `zod`, `pg`, `gorm`, `sqlx` |
| Data analysis or ML experiment | Python | `pandas`, `polars`, `numpy`, `scikit-learn`, `streamlit`, `gradio` |
| Automation or bot | Python or Node.js/TypeScript | provider SDKs, `requests`, `httpx`, `cron` or platform scheduler |
| Mobile or desktop | Swift/Kotlin, Flutter, Tauri, or Electron | framework/package manager defaults |

When a stack is not obvious:

- match the language and tooling already present in the repo;
- prefer the stack the human can run and deploy most easily;
- keep the number of languages and package managers low;
- record the exact package-manager command and lockfile in the feature's
  `design.md`.

## Package selection checklist

Before adding a dependency:

- [ ] Is it installable from the project's existing package manager?
- [ ] Does it solve a real part of the problem rather than a hypothetical need?
- [ ] Is it actively maintained enough for a short-lived side project?
- [ ] Does it avoid pulling in a large framework the project does not need?
- [ ] Would writing a small amount of code be simpler and easier to maintain?

## Non-goals

Do not:

- invent a custom framework, ORM, auth system, crypto, or data format when a
  standard package exists;
- introduce microservices, queues, or complex infrastructure before the design
  requires them;
- add a database, cache, or background worker just because a bigger project
  would have one;
- optimize for scale before the project has demonstrated a scale problem;
- create a multi-package monorepo for a project that can live in one package.

## Output

In the feature's `design.md`, the design should state:

- the recommended implementation strategy;
- the recommended stack and why it fits this project;
- the specific package-manager command and key dependencies;
- any place where the KISS rule is intentionally not followed and why.
