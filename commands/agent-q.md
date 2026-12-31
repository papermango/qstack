---
description: Kick off the QStack compressed SDLC from a task or idea.
argument-hint: [task or idea]
---

# /agent-q

Start the QStack lifecycle from the user's task or idea and carry it through
vision, design, build, review, and deploy.

## Arguments

The user invoked this command with: $ARGUMENTS

## Workflow

1. Load the `qstack` skill and apply its stage dispatch policy.
2. Treat `$ARGUMENTS` as the seed task or idea. Target repo is the current Git
   repo root unless the user named a different repository path (ask once before
   writing if that named target is invalid or ambiguous). Choose the feature
   slug and subfolder using `qstack`'s Feature docs rules.
3. Run `qstack-vision` in the main agent and write the feature's
   `agent-docs/<feature-slug>/vision.md`.
4. Wait for the human's explicit approval of the vision. Do not start design
   until they approve it.
5. Run `qstack-design` and follow its run-location and pre-approval review
   policy to write the feature's `agent-docs/<feature-slug>/design.md`.
6. Wait for the human's explicit approval of the design. Do not dispatch or
   perform any build work until they approve it.
7. Run `qstack-build` using its build orchestration policy.
8. Run `qstack-review` to open or update the PR into the parent branch, run
   automated checks, make the app runnable, and get explicit human review
   approval for handoff.
9. Only after review approval, finish maintenance docs and review notes under
   `qstack-review`'s Maintenance docs rules (`build.md` plus updates to any
   affected existing native doc comments), pass post-doc checks, and commit and
   push the final PR head. Apply `unslop` to generated docs and inline comments.
10. Run `qstack-deploy` in the main agent with the PR number and approved head
    SHA. It verifies PR checks and `MERGEABLE` state, gets explicit human close
    approval, merges the exact approved head with `gh pr merge` and
    `--match-head-commit` (`--squash` default per `git-workflow`), verifies
    `MERGED`, and safely syncs local parent and cleans local and remote
    feature branches.

## Guardrails

- Do not skip the vision gate before design, the design gate before build,
  review approval before docs and final push, or the explicit close approval
  before merging the PR. Vague feedback or praise is never approval.
- Never push directly to the parent branch or bypass PR checks (`--admin`) or
  queue unapproved auto-merge (`--auto`).
- Produce only QStack's four feature artifacts (`vision.md`, `design.md`,
  `review-notes.md`, and `build.md` after review approval); edit only affected
  sections and add no extra report or notes files unless the user asks.
- Keep `vision.md` and `design.md` aligned through their approval gates. Never
  edit `design.md` to match unapproved code. Update maintenance docs after
  review approval and keep `README.md` current for approved changes.
- Apply the `unslop` skill to all QStack docs and inline code comments.
- Follow `assets/model-selection.md` for every dispatched subagent model.

## Examples

```text
/agent-q build me a navbar for my website
/agent-q make a small CLI that renames files safely
/agent-q experiment with a local audio transcription web app
```
