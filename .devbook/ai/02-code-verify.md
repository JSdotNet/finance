# 2. Code and Verify

```meta
rating: trial
type: stage
```

Carrying a change through a delivery flow to a pull request: the flows, the models they run on,
the procedures and QA they call, and the gate before anything is opened.

## Devbook Changes through flow-spec

```meta
rating: adopted
type: workflow
stage: [specify]
feeds: [".devbook/ai/02-code-verify.md#personal-validation-gate: the drafted chapters"]
evidence: recorded
depends-on: [".devbook/tech/tooling.md#devbook-plugins", ".devbook/tech/tooling.md#claude-code"]
date: 2026-12-01
```

Every change to a devbook folder runs `flow-spec`: scope, drafting, the repository's check,
review, and Personal Validation before a pull request. Both flows run `devbook:validate` before
`phase-update-base` and `devbook:update` after `phase-summary`.

- **Used for** — arc42 decision records, the design tokens, and this adoption record.
- **Adopted by** — the maintainer, by hand and through plan entries. #11, #17, #18, #22, #27,
  #36, and #39 each name `flow-spec` as their flow.
- **Evidence** — the pull requests above, all merged.
- **Limits** — no separate fresh-context reviewer ran on #36 or #39; each had one self-review
  against the folder rule.

## Code Changes through flow-code

```meta
rating: trial
type: workflow
stage: [code, verify]
feeds: [".devbook/ai/02-code-verify.md#personal-validation-gate: the verified change"]
evidence: partial
depends-on: [".devbook/tech/tooling.md#devbook-plugins", ".devbook/tech/tooling.md#claude-code"]
related: [".devbook/ai/01-decide-specify.md#openspec-change-lane"]
date: 2026-12-01
```

Every change outside `.devbook/` runs `flow-code`: scope, plan, implement, a review loop, build
and test, verify, and the spec check. It ends in a pull request behind Personal Validation.

- **Used for** — CI and schedule configuration so far. The repository has no application code.
- **Adopted by** — the maintainer, for three changes: the `devbook-validate` cadence (#30),
  Dependabot (#31), and the auto-merge fix (#33). A fresh-context reviewer ran on #31 and #33.
- **Evidence** — partial: the three pull requests above. Verify was skipped or static only,
  because nothing runs.
- **Moves up when** — `flow-code` has carried the walking skeleton, the trial plan's sixth phase.

## Delivery Profile C

```meta
rating: trial
type: model
stage: [specify, code, verify]
evidence: partial
depends-on: [".devbook/tech/tooling.md#claude-code"]
related: [".devbook/ai/02-code-verify.md#code-changes-through-flow-code", ".devbook/ai/02-code-verify.md#devbook-changes-through-flow-spec"]
date: 2026-10-21
```

The trial's strong generalist: no phase names an agent, and each sets a model and effort
instead. A dash marks a phase the flow does not have, and an empty cell runs on the engine's
default. The values are the committed ones in `.devbook/config.json`:

| Phase | `flow-code` | `flow-spec` |
| --- | --- | --- |
| Scope | the run's own session | the run's own session |
| Plan | opus, medium | — |
| Drafting | — | opus, medium |
| Implement | sonnet, high | — |
| Review | opus, medium | — |
| Build and test | the run's own session | — |
| Verify | the run's own session | — |
| Spec check | `devbook:verify-change` on opus, medium | — |
| Report back | the run's own session | the run's own session |

Opus at medium is the ceiling, which is the effort its maker advises starting at from Opus 5.6.
Sonnet builds and opus reviews, so the reviewer is not the author's model. Implement gets high
effort here and medium in the other two repositories, because these rules are the hardest.
Tax, pension, and loan rules must be exactly right, so their sources and unit tests carry that,
not a heavier model.

Phases that need no fresh eyes share the run's own session, on the model that session runs, so
start it on opus at medium. Implement, review, and spec check each get a context of their own.

- **Used for** — every flow run since the `finance-profile` entry wrote it on 2026-10-21 (#20).
  On 2026-12-23 opus at medium became the ceiling, implement moved to sonnet, and fable left.
- **Adopted by** — the maintainer's flow runs. No personal overlay overrides it.
- **Evidence** — partial. No run summary records which model ran each phase. #31 reports that
  implement ran inline instead of on its delegate. No change has needed a plan or a spec check
  against code yet.
- **Moves up when** — a run summary records every phase on its configured model.
- **Limits** — profile B in lets-bbq uses the same models with specialist agents, and implements at
  medium effort, so a difference between the two can come from the agents or from that effort.

## Spec Check against Code

```meta
rating: candidate
type: skill
stage: [verify]
layer: [thread]
evidence: none
depends-on: [".devbook/tech/tooling.md#devbook-plugins"]
date: 2026-12-01
```

`flow-code`'s spec check runs `devbook:verify-change` on the chapters a change touched and
reports a drift verdict per chapter.

- **Used for** — keeping a chapter and its code level at every code change.
- **Adopted by** — nobody yet: the phase is bound, and there is no code to check against.
- **Evidence** — none yet.
- **Moves up when** — a spec check has reported a verdict on the walking skeleton.
- **Limits** — it reports drift and writes no chapter.

## Repository Procedures

```meta
rating: candidate
type: skill
stage: [code, verify]
evidence: none
related: [".devbook/ai/02-code-verify.md#code-changes-through-flow-code"]
date: 2026-10-06
```

The procedures `devbook` seeds and this repository owns: `run`, `capture`, `diagnose`,
`estimate`, and `prototype`. Each has a fixed goal in its wrapper, and its procedure in
`.agents/skills/<name>.md`, or in `.claude/skills/run-finance/SKILL.md` for `run`.

- **Used for** — these jobs:
  - starting the application through Aspire for a flow's verify phase
  - taking evidence a reviewer can open
  - finding the cause of an observed issue
  - sizing work in story points
  - settling a design question with a throwaway prototype
- **Adopted by** — nobody yet. All five are adopted in `.devbook/config.json`, ahead of the
  trial plan, which adds `run`, `capture`, and `diagnose` only once an app exists.
- **Evidence** — none yet.
- **Moves up when** — a flow's verify phase has started the application through `run`.
- **Limits** — `estimate` compares against the repository's own reference rows, so it is only
  as good as the examples in `.agents/skills/estimate.md`.

## QA through Aspire with Playwright Evidence

```meta
rating: candidate
type: practice
stage: [verify]
substage: [verify/functional-qa]
evidence: none
depends-on: [".devbook/tech/tooling.md#playwright-cli", ".devbook/ai/02-code-verify.md#repository-procedures"]
related: [".devbook/architecture/adr/0003-aspire-configuration-and-infrastructure.md"]
date: 2026-12-01
```

A verify phase starts the application through Aspire with `run` and watches its logs and
traces through the Aspire CLI for the whole session. It proves each scenario in a browser with
Playwright. Every pass or fail carries an evidence path.

- **Used for** — nothing yet.
- **Adopted by** — nobody: there is no application to start.
- **Evidence** — none yet.
- **Moves up when** — a verify phase has attached Playwright evidence and an Aspire log check
  to a pull request.
- **Limits** — a change with nothing to run records that depth honestly rather than claiming
  validation.

## Scenario Journeys

```meta
rating: candidate
type: skill
stage: [verify]
evidence: none
related: [".devbook/ai/02-code-verify.md#qa-through-aspire-with-playwright-evidence"]
date: 2026-10-15
```

devbook's scenario skills make an end-to-end journey the source of a Playwright spec and of the
screenshots a reviewer opens. A journey is a `##` of `.devbook/domain/<context>/scenarios.md`, in
the context of the requirements it proves.

- **Used for** — `devbook:scenario-write` writes a journey and points each requirement it proves
  at its part with a `Proved by:` line. `devbook:scenario-derive` derives its spec.
  `devbook:scenario-run` runs it and writes `run.json` and one screenshot per shot into the
  journey's run folder beside its scenarios file. The tools are vendored into
  `.devbook/_tools/scenarios/`. No phase binds the skills.
- **Adopted by** — nobody yet. `.devbook/domain/finance/` has no `scenarios.md`.
- **Evidence** — none yet.
- **Moves up when** — a journey and its committed run have landed.
- **Limits** — a journey runs only through a Playwright suite, and this repository has none yet.

## Personal Validation Gate

```meta
rating: adopted
type: guardrail
stage: [verify]
evidence: recorded
date: 2026-12-24
```

No flow marks a pull request ready until the maintainer has approved the change. The run may push
its own branch and open a draft before it asks. `autonomy.ceiling` in `.devbook/config.json` is
`manual`, so no agent answers for the maintainer, for queued work either.

- **Used for** — every flow run here.
- **Adopted by** — the maintainer. Attended runs were approved at the gate (#11, #17, #27, #28).
  Every unattended plan entry parked there with approval pending and opened a draft in its
  place (#12, #18 to #23, #30, #31, #36, #39).
- **Evidence** — the pull requests above. None was self-approved. They ran with a second gate before
  `phase-create-pr`, which was removed on 2026-12-24 because it asked the same question again.
- **Limits** — a gate needs a person, so no schedule runs a flow.
