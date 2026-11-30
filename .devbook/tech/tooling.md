# Tooling

```meta
rating: trial
```

The development tools this repository is built with. Only the AI tooling is registered so far.
How each one is used is recorded in `.devbook/ai/`.

## Claude Code

```meta
rating: adopted
type: tool
```

The AI coding host every session here runs in, from the desktop app.

- **Used for** — every change since the first pull request, by hand and through the Backlog
  app's unattended plan runs, each session in its own git worktree.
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
version: "1.37.0"
depends-on: [".devbook/tech/tooling.md#claude-code"]
```

The `jsdotnet-devbook` marketplace: `devbook`, `delivery`, `delivery-schedule`,
`devbook-openspec`, `devbook-config`, `devbook-skills`, and the Backlog delivery surface. The
version is the one stamped in `.devbook/config.json`.

- **Used for** — the devbook folders and their check, the `flow-spec` and `flow-code` flows,
  the schedules, and the OpenSpec change lane.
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
rating: trial
type: tool
version: ">=1.13.2 <2.0.0"
```

The command line that scaffolds, checks, and archives an OpenSpec change under
`openspec/changes/`.

- **Used for** — setting up the change lane's schema and commands. No change has gone through
  it yet.
- **Why** — finance is the trial's OpenSpec and domain variant.

## Playwright CLI

```meta
rating: candidate
type: tool
```

The browser driver a verify phase uses to prove a feature and capture screenshot, video, or
trace evidence.

- **Used for** — nothing yet: there is no application to drive.
