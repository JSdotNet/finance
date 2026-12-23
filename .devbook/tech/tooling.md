# Tooling

```meta
rating: trial
```

The development tools this repository is built with: the AI tooling, the GitHub automation that
checks and merges its pull requests, and the build tools the first project brings.
How each AI tool is used is recorded in `.devbook/ai/`.

## Claude Code

```meta
rating: adopted
type: tool
```

The AI coding host every session here runs in, from the desktop app.

- **Used for** — every change since the first pull request, by hand and through the Backlog
  app's unattended plan runs. Each session runs in its own git worktree.
- **Why** — the devbook and delivery plugins load in it, and its local scheduled tasks run the
  routines.
- **Alternatives** — GitHub Copilot reads the same rules and skills, but no change here was
  made through it.

## Claude Desktop Scheduled Tasks

```meta
rating: trial
type: service
depends-on: [".devbook/tech/tooling.md#claude-code"]
```

The desktop app's local scheduler, which fires a routine on a cadence on the maintainer's
machine.

- **Used for** — the machine-level bundles and the per-repository routine that run the
  schedules selected in `.devbook/config.json`.
- **Why** — a cloud session starts without the plugins a schedule skill needs.

## Devbook Plugins

```meta
rating: adopted
type: plugin
version: "1.46.0"
depends-on: [".devbook/tech/tooling.md#claude-code"]
```

The `jsdotnet-devbook` marketplace: `devbook`, `delivery`, `delivery-schedule`,
`devbook-config`, `devbook-skills`, and the Backlog delivery surface. The
version is the one stamped in `.devbook/config.json`.

- **Used for** — the devbook folders and their check, the `flow-spec` and `flow-code` flows,
  and the schedules.
- **Why** — the convention this repository is trialling.

## Backlog Tools Plugin

```meta
rating: adopted
type: plugin
depends-on: [".devbook/tech/tooling.md#claude-code", ".devbook/tech/tooling.md#backlog-app"]
```

The `backlog-tools` plugin, which carries work between the Backlog app and a session.

- **Used for** — running a plan entry, answering review remarks, and closing merged entries.

## Backlog App

```meta
rating: adopted
type: service
```

The maintainer's planning app and its MCP server. It holds plans, entries, devbook review
threads, and the runs a flow reports to.

- **Used for** — the plans whose entries became pull requests here, and reading chapters in its
  devbook viewer.

## OpenSpec CLI

```meta
rating: retired
type: tool
version: ">=1.13.2 <3.0.0"
```

The command line that scaffolds, checks, and archives an OpenSpec change under
`openspec/changes/`.

- **Used for** — nothing. It set up the change lane's schema, and no change ever went through
  it.
- **Retired** — on 2026-12-07, when `devbook-changes` replaced it. That lane was dropped too on
  2026-12-15.

## Playwright CLI

```meta
rating: candidate
type: tool
```

The browser driver a verify phase uses to prove a feature and capture screenshot, video, or
trace evidence.

- **Used for** — nothing yet: there is no application to drive.

## GitHub Actions

```meta
rating: trial
type: platform
```

The CI host that runs the repository's two workflows.

- **Used for** — the devbook check on a change to the devbook folders, in
  `.github/workflows/devbook-meta.yml`. `.github/workflows/auto-merge.yml` merges a pull
  request marked ready once its other checks finish green.
- **Planned** — the build, nightly, and release runs of
  [Build and Release](../arc42/07-deployment-view.md#build-and-release).

## Dependabot

```meta
rating: trial
type: service
depends-on: [".devbook/tech/tooling.md#github-actions"]
```

GitHub's dependency updater, configured in `.github/dependabot.yml`.

- **Used for** — one grouped minor-and-patch pull request a week per ecosystem: the
  workflows' actions and the npm manifest under `.devbook/_tools/scenarios/`. Majors stay
  with the package-update schedule.

## Aspire

```meta
rating: candidate
type: framework
version: "17"
depends-on: [".devbook/tech/shared.md#net"]
related: [.devbook/arc42/adr/0006-orchestration.md]
```

- **Used for** — starting the application, its stand-ins, and the dashboard, in development only.
- **Why** — one command starts everything, per [Orchestration](../arc42/adr/0006-orchestration.md).

## Aspire.Hosting.Maui

```meta
rating: candidate
type: package
depends-on: [".devbook/tech/tooling.md#aspire", ".devbook/tech/desktop.md#net-maui"]
related: [.devbook/arc42/adr/0006-orchestration.md]
```

- **Used for** — starting the Windows application from the AppHost. The package is a preview.
- **Why** — it is Aspire's own way to run a MAUI application.

## NuGet

```meta
rating: candidate
type: tool
depends-on: [".devbook/tech/shared.md#net"]
related: [.devbook/arc42/adr/0007-package-management.md]
```

- **Used for** — packages with central versions, lock files, and a minimum publish age.
- **Why** — each rule is set out in [Package Management](../arc42/adr/0007-package-management.md).

## JSdotNet.Generators.C4

```meta
rating: candidate
type: tool
depends-on: [".devbook/tech/shared.md#net"]
related: [.devbook/arc42/05-building-block-view.md#generated-model]
```

- **Used for** — writing the container, component, and code levels of the C4 model from the code.
- **Why** — a drawn model drifts from the code without a warning.

## CodeQL

```meta
rating: candidate
type: tool
depends-on: [".devbook/tech/tooling.md#github-actions"]
related: [.devbook/arc42/07-deployment-view.md#build-and-release]
```

- **Used for** — a nightly security scan of the code.
- **Why** — GitHub offers it free for a public repository.
