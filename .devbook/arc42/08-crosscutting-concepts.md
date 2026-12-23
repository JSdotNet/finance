# 08. Cross-cutting Concepts

```meta
```

Every building block handles these concepts the same way.

## Persistence

```meta
related: [.devbook/arc42/adr/0002-storage.md, .devbook/arc42/06-runtime-view.md#save-a-change]
```

[The storage record](adr/0002-storage.md) holds the choice and its reasons. This section holds
the conventions every file in the data folder follows.

- Every file is UTF-8 JSON, indented so a person can read and diff it.
- Every file carries a `schemaVersion` number. Finance migrates an older file in memory on load
  and writes the current version on the next save. It refuses to load a newer one.
- A module reads and writes only its own files, through its `Storage/` folders.
- Every write goes through the unit of work in `Finance.Core`, which saves the files of one command
  as one, per [Saving Several Files as One](adr/0002-storage.md#saving-several-files-as-one).
- The data folder holds records only. Settings, secrets, caches, and logs stay on the local
  machine.
- Only one copy of Finance runs at a time.

## Configuration

```meta
related: [.devbook/arc42/06-runtime-view.md#start-and-load]
```

The path of the data folder is a per-machine setting in the user's local application data,
because Finance needs it to find that folder. On
first start Finance asks for the folder and suggests one under the user's OneDrive. The AppHost
overrides the path for development and test runs. Finance reads the path through a typed options
object that it validates at start, as the organization's
[ADR 0003](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0003-aspire-configuration-and-infrastructure.md)
sets out. A missing path opens the first-start prompt rather than failing the start; an invalid
one fails it.

## User Interface

```meta
related: [.devbook/arc42/adr/0001-desktop-stack.md, .devbook/arc42/adr/0010-styling.md, .devbook/arc42/adr/0013-application-layer.md, .devbook/arc42/05-building-block-view.md#level-1, .devbook/design/README.md]
```

Finance's UI is Razor components in `Finance.App.Components`, rendered by Blazor Hybrid inside
WebView2, as [the desktop stack record](adr/0001-desktop-stack.md) sets out. The conventions
follow the organization's
[ADR 0010](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0010-frontend.md),
without its web hosts, typed HTTP clients, and sign-in.

- **Structure by feature.** The library groups its files per feature, not per technical type.
  A part every feature uses sits in a shared folder.
- **Rules stay out of markup.** A component renders and passes on what the user did. The model
  makes every business decision. A form shows the rules a command carries, so the user sees the
  same message before and after sending.
- **Handlers in process.** A component sends a command or query to its handler, as
  [the application layer record](adr/0013-application-layer.md#how-a-call-runs) describes. That
  record also covers when an edit is sent.
- **The least state that works.** Navigation identifiers go in the URL, and a feature's shared
  screen state goes in one state container service. Finance keeps nothing in browser storage.
- **Catalog.** Every shared component has an entry in a component catalog that shows its states.
- **Styling.** Components use the design tokens only, as [the styling record](adr/0010-styling.md)
  sets out.
- **What still applies from web security.** Finance never renders untrusted HTML without
  sanitizing it first, such as text an import brings in. No secret goes into the UI library or its
  static assets.

## Testability

```meta
related: [.devbook/arc42/adr/0011-test-stack.md, .devbook/arc42/adr/0004-modularity.md, .devbook/arc42/adr/0014-domain-layer.md, .devbook/arc42/06-runtime-view.md#development-run-with-playwright, .devbook/domain/finance/scenarios.md]
```

Each claim the devbook writes down is proved at the lowest level that shows it. The tools are set
in [the test stack record](adr/0011-test-stack.md).

| Level | What it proves | How |
| --- | --- | --- |
| Architecture | The boundaries of [the modularity record](adr/0004-modularity.md) | NetArchTest over the compiled assemblies |
| Unit | Invariants: refusals and calculations, per [the domain layer record](adr/0014-domain-layer.md) | A type's public methods, in memory |
| Component | What one component shows per state | bUnit, without a window |
| Handler | Requirements and their scenarios | The use case's handler, with its storage and sources faked |
| Integration | Files, adapters, the pipeline, and recovery after a crash | A real temporary folder per test, and recorded answers of each source |
| End to end | The [journeys](../domain/finance/scenarios.md) | Playwright on the Windows application, started by Aspire |

- **Red first.** A new test is seen to fail before the change that makes it pass.
- **Names.** A handler test is named after the scenario it proves.
- **Test data.** Builders create every model object, so a test states only what matters to it.
- **Selectors.** Every interactive element carries a stable `data-testid` attribute, so a test
  never depends on layout or wording.
- **Isolation.** A test never reads or writes the real data folder and never calls a real source.
- **Errors count.** An end-to-end run fails on an error in the application's log or the browser
  console, even when the screen looks right.
- **Coverage is reported, never a gate.**

## Observability

```meta
related: [.devbook/arc42/07-deployment-view.md, .devbook/arc42/adr/0005-observability.md]
```

[The observability record](adr/0005-observability.md) holds the choice and its reasons: where the
signals go, and which fields may leave the PC. These conventions apply to every module:

- The handler pipeline records each use case, its duration, and the rule that refused.
- Feature code logs only a step the pipeline cannot see, such as a page of bunq payments. It uses
  a `[LoggerMessage]` method.
- No span, metric, or log line carries an amount, a name from a bank line, or an account number.
- A custom attribute starts with `finance.`, and a measurement sits in a metrics class of its
  module.

## Privacy and Security

```meta
related: [.devbook/arc42/11-risks-and-technical-debt.md#risks, .devbook/arc42/adr/0005-observability.md, .devbook/arc42/adr/0012-bank-connections.md, .devbook/arc42/adr/0015-mcp-server.md]
```

Finance has no login, because the Windows account and the OneDrive account already guard the
data. The files are not encrypted by Finance, and OneDrive's own encryption at rest and in
transit is the protection.

This is everything that can leave the PC, apart from OneDrive's backup:

| Goes to | What | When |
| --- | --- | --- |
| bunq | The user's API key and signed requests | The user starts an import |
| Crypto price service | The names of the assets to price, never an amount held | The user refreshes prices |
| CBS | A request for index figures | The user refreshes the index |
| The model provider of the user's agent | Import counts, category names, and planned amounts | The user asks their agent |
| Application Insights | The fields on the allow-list | Only after the user switches it on |
| GitHub | A check for a new version, made by Windows | At launch and in the background |

A credential, such as the bunq key, never goes into the data folder. Windows' data protection for
the current user (DPAPI) encrypts it on the PC. The MCP server listens on this PC only and checks every call, per
[its record](adr/0015-mcp-server.md#guarding-the-local-port).

## External Integration

```meta
related: [.devbook/arc42/05-building-block-view.md#integration-seam, .devbook/arc42/06-runtime-view.md#fetch-from-an-online-source, .devbook/arc42/adr/0012-bank-connections.md]
```

Any outside source reaches a model only through an adapter that translates its data into that
model's terms. An outage or a slow response must never block a local workflow, and it leaves
every record as it was.

- **On request only.** Finance calls a source when the user asks, never on a schedule.
- **Call first, then save.** No save is open while a call runs.
- **Resilience in the adapter.** HTTP calls use the standard resilience handler: a timeout, a few
  retries, and a pause after repeated failures. The organization's draft
  [ADR 0013](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0013-resilience.md)
  describes it. No handler or model has a retry loop.
- **No blind repeats.** A call that is not safe to repeat, such as bunq's setup calls, is never
  retried automatically.
- **A stand-in per source.** `src/Harness/` holds a small program per online source for local
  runs.
