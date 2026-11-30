# 3. Upkeep and Harness

```meta
rating: trial
type: stage
```

What runs beneath the path: the routines that keep the repository healthy on a cadence, and
what every session stands on.

## Scheduled Routines

```meta
rating: trial
type: workflow
layer: [upkeep]
evidence: partial
depends-on: [".devbook/tech/tooling.md#claude-desktop-scheduled-tasks", ".devbook/tech/tooling.md#devbook-plugins"]
date: 2026-12-01
```

Unattended routines from `delivery-schedule`, run on a cadence as local scheduled tasks on the
maintainer's machine, each landing a change as a pull request and its report as the run's last
message. Most run inside two machine-level bundles that cover every repository on the machine.

- **Used for** — six schedules selected under `components.schedule` in `.devbook/config.json`.
  Four run in the bundle `All repos · Sunday devbook review`, Sundays at 04:00:
  `devbook-validate`, `tech-update`, `prose-check`, and `weekly-update`. `package-update` runs in
  `All repos · Saturday code health`, on Saturdays. `merge-review` is still a per-repository
  routine. The cron overrides in config no longer decide when a bundled job fires.

  Beside them, Dependabot takes the minor and patch updates for npm at
  `/.devbook/_tools/scenarios` and github-actions at `/`. It runs weekly on Saturday at 04:00
  Europe/Amsterdam and opens one grouped pull request per ecosystem. It ignores majors, which
  are left to `package-update`.
- **Adopted by** — the maintainer's machine. The 1.25 update on 2026-10-13 created all six as
  local routines. In November 2026 the two bundles replaced five of them.
- **Evidence** — partial. The Sunday bundle's `prose-check` job landed #35 and #41, both
  merged. No other job has landed a pull request here.
- **Moves up when** — every selected job has fired and landed its output here.
- **Limits** — a local routine runs only while the desktop app is open on the machine that
  created it. A routine's tools are approved on its first run, so that run is fired by hand. No
  schedule fires a flow.

## Session per Worktree

```meta
rating: adopted
type: practice
layer: [harness]
evidence: recorded
depends-on: [".devbook/tech/tooling.md#claude-code"]
date: 2026-12-01
```

Every session works in its own git worktree on its own branch, and lands its work as one pull
request. A plan entry's worktree branches off its `plan/<slug>` branch; any other branches off
`main`.

- **Used for** — every change, by hand or from a plan.
- **Adopted by** — the maintainer. The `claude/*` and `<plan>/<entry-id>` branches behind the
  merged pull requests are those worktrees.
- **Evidence** — the merged pull requests, #1 to #41.
- **Limits** — a worktree carries none of another session's uncommitted work, so a step that
  needs two sessions' results waits for both to merge.
