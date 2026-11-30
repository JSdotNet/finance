# 1. Decide and Specify

```meta
rating: trial
type: stage
```

Choosing the next piece of work and writing down what must be true before anything is built: Backlog
plans, devbook chapters, the change lane, and their review.

## Backlog Plan Entries

```meta
rating: adopted
type: workflow
stage: [decide, specify]
feeds: [".devbook/ai/02-code-verify.md#devbook-changes-through-flow-spec: one entry per worktree", ".devbook/ai/02-code-verify.md#code-changes-through-flow-code: one entry per worktree"]
evidence: recorded
depends-on: [".devbook/tech/tooling.md#backlog-app", ".devbook/tech/tooling.md#backlog-tools-plugin"]
date: 2026-12-01
```

Work is planned in the Backlog app as a plan of numbered entries. Each entry runs in its own
session and worktree, off a `plan/<slug>` branch, and lands as a draft pull request into that
branch. The plan branch then merges into `main` as one pull request.

- **Used for** — every plan the maintainer has run here, from the first stack update to the
  `app-defaults` rollout.
- **Adopted by** — the maintainer, for four plans: `devbook-rollout` (#13), `finance-setup`
  (#21), `routine-consolidation` (#32), and `app-defaults-rollout` (#37 and #40). An
  unattended `execute-plan` run carried every entry. `backlog-tools:run-plan-item` is the path
  for one entry pasted by hand; no pull request here records that path.
- **Evidence** — the four plans above, each merged into `main` through its `plan/` branch.
- **Limits** — an unattended entry stops at every gate, so its draft pull request stands in for
  Personal Validation. The Backlog delivery surface refused its token on #36 and #39, so those
  runs have no surface record.

## OpenSpec Change Lane

```meta
rating: candidate
type: workflow
stage: [specify]
substage: [specify/change]
feeds: [".devbook/ai/02-code-verify.md#code-changes-through-flow-code: the approved change's steps"]
evidence: none
depends-on: [".devbook/tech/tooling.md#openspec-cli", ".devbook/tech/tooling.md#devbook-plugins"]
date: 2026-10-21
```

```mermaid
flowchart LR
  propose["proposal"] --> approve["approval"] --> steps["step runs"] --> archive["archive"]
  scope["flow-code scope"] -.->|after| replan["status --replan"]
```

A change to the devbook is proposed as an OpenSpec change under `openspec/changes/`, drafted
against the `devbook` schema, and merged into the chapters by `devbook-openspec:archive`.
`flow-code`'s scope runs `devbook-openspec:spec`, then the required `devbook-openspec:status
--replan` chore. The tracker binding is `devbook-openspec:tracker`, and no grill step is bound.

- **Used for** — nothing yet. The `finance-change-lane` entry of `finance-setup` wired it on
  2026-10-21.
- **Adopted by** — nobody. `openspec/changes/` holds only an empty `archive/`.
- **Evidence** — none yet. The plan entries run through `flow-code` so far took the built-in
  scope, because a plan entry is not an OpenSpec change (#31).
- **Moves up when** — one arc42 decision has been proposed, approved, and archived through the
  lane.
- **Limits** — OpenSpec's anonymous usage statistics are off on the maintainer's machine, a
  setting kept in the personal devbook overlay rather than here.

## Design Artifacts as Token Source

```meta
rating: trial
type: workflow
stage: [specify]
related: [".devbook/design/README.md#provenance", ".devbook/ai/01-decide-specify.md#backlog-plan-entries"]
evidence: recorded
date: 2026-10-21
```

The product's screens are sketched with Claude as a design artifact, a canvas of HTML boards
with their own inline CSS. `flow-spec` then carries that CSS into `design/` as named tokens. It
maps every board value onto a token and lists the mapping.

- **Used for** — the Finance App Design, eleven boards drawn on 2026-10-08, turned into tokens
  by the `finance-tokens` entry of the `finance-setup` plan on 2026-10-21 (#22). On 2026-11-05
  the design became leading, and `design/` took the boards' own palette (#26).
- **Adopted by** — the maintainer, for this one design so far.
- **Evidence** — #22 and #26.
- **Moves up when** — a screen built on the tokens has been reviewed against its board.
- **Limits** — the artifact link could not be read from the account the plan ran under, so
  the run read a local copy of the artifact's files. A board's inline CSS is a sketch, not a
  token set, and an off-scale value is mapped rather than copied.

## Chapter Review in Backlog

```meta
rating: trial
type: practice
stage: [specify]
substage: [specify/review]
evidence: partial
depends-on: [".devbook/tech/tooling.md#backlog-app", ".devbook/tech/tooling.md#backlog-tools-plugin"]
related: [".devbook/ai/02-code-verify.md#devbook-changes-through-flow-spec"]
date: 2026-12-01
```

The maintainer reads a chapter in the Backlog devbook viewer and leaves remarks there as
notes. `backlog-tools:handle-remarks` replies to each note in Backlog and resolves it; a chapter
fix an answer needs goes through `flow-spec`. An agent's `devbook:chapter-review` posts its
objections as notes in the same store.

- **Used for** — the arc42 and design chapters. Their review was the trial plan's fifth step.
- **Adopted by** — the maintainer, on the arc42 decision records so far. Eight remarks on the
  test-stack and package-management records were answered by #39, each thread with a reply.
- **Evidence** — partial. The `finance-ai-review` entry ran the review over arc42 and design on
  2026-10-21 (#23). Its 146 notes were written as annotation fences, which migration 038 removed
  from the chapters in #24, when review notes left the chapter for Backlog's store. No run of
  `handle-remarks` is on record, and no chapter has been approved.
- **Moves up when** — a round of viewer remarks has been resolved by `handle-remarks` and the
  chapters approved.
- **Limits** — the trial plan names `chapter-review-queue` and `chapter-approve`. Neither is
  installed here, because `devbook-collaboration` has left the stack.
