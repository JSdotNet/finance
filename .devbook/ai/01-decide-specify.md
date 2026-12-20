# 1. Decide and Specify

```meta
rating: trial
type: stage
```

Choosing the next piece of work and writing down what must be true before anything is built: Backlog
plans, devbook chapters, and their review.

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

## Domain Path

```meta
rating: candidate
type: practice
stage: [specify, code]
substage: [specify/drafting]
evidence: none
related: [".devbook/ai/02-code-verify.md#devbook-changes-through-flow-spec", ".devbook/ai/02-code-verify.md#code-changes-through-flow-code"]
date: 2026-12-15
```

A feature is written into `domain/` first, through `flow-spec`: the feature in `features.md`, its
rules as requirements and invariants. `flow-code` then builds it. my-site and lets-bbq work the
same way.

- **Used for** — nothing yet. `domain/finance/` holds the boundary, and no feature is agreed.
- **Adopted by** — nobody yet.
- **Evidence** — none.
- **Moves up when** — `flow-code` builds the first feature from its chapters.
- **Limits** — a chapter edit and its code are two pull requests, so `domain/` describes
  behaviour that is not built yet until the second one merges.

## OpenSpec Change Lane

```meta
rating: retired
type: workflow
stage: [specify]
substage: [specify/change]
evidence: none
date: 2026-12-15
```

A change to the devbook was to be proposed ahead of its code, agreed, and built step by step.
It would merge into the chapters when its last step landed. The lane was wired as OpenSpec on
2026-10-21 (#19) and moved to `devbook-changes` on 2026-12-07 (#47).

- **Used for** — nothing. No change was ever proposed through it.
- **Retired** — on 2026-12-15. All three trial repositories now keep features, requirements, and
  invariants in `domain/` and change chapters directly through `flow-spec`. A separate change
  folder had nothing left to carry.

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
- **Limits** — the artifact link could not be read from the account the plan ran under.
  The run read a local copy of the artifact's files instead. A board's inline CSS is a sketch, not a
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
  2026-10-21 (#23). Its 146 notes were written as annotation fences. Migration 038 removed those
  from the chapters in #24, when review notes left the chapter for Backlog's store. No run of
  `handle-remarks` is on record, and no chapter has been approved.
- **Moves up when** — a round of viewer remarks has been resolved by `handle-remarks` and the
  chapters approved.
- **Limits** — the trial plan names `chapter-review-queue` and `chapter-approve`. Neither is
  installed here, because `devbook-collaboration` has left the stack.
