# Shared

```meta
rating: candidate
related: [.devbook/arc42/adr/0001-platform-and-build.md, .devbook/arc42/adr/0007-application-layer.md]
```

What every module builds on, whichever layer uses it. No code exists yet, so nothing is past
`candidate`.

## .NET

```meta
rating: candidate
type: runtime
version: "11.0"
related: [.devbook/arc42/adr/0001-platform-and-build.md]
```

- **Used for** — the application, its tests, and its scripts.
- **Why** — the newest release has as much support left as the long-term one, per
  [Platform and Build](../arc42/adr/0001-platform-and-build.md).

## C#

```meta
rating: candidate
type: language
version: "15"
depends-on: [".devbook/tech/shared.md#net"]
related: [.devbook/arc42/adr/0001-platform-and-build.md, .devbook/arc42/adr/0007-application-layer.md]
```

- **Used for** — all code. Its unions carry every expected outcome.
- **Why** — it is the SDK's default language version.

## JSON

```meta
rating: candidate
type: format
related: [.devbook/arc42/adr/0005-persistence.md]
```

- **Used for** — every record in the data folder, read and written with `System.Text.Json`.
- **Why** — a person can read it without Finance, per [Persistence](../arc42/adr/0005-persistence.md).

## OpenTelemetry

```meta
rating: candidate
type: framework
version: "1.21.0"
depends-on: [".devbook/tech/shared.md#net"]
related: [.devbook/arc42/adr/0012-observability.md]
alternatives: ["Serilog"]
```

- **Used for** — logs, traces, and metrics, wired in `Finance.ServiceDefaults`.
- **Why** — one standard for all three signals, per
  [Observability](../arc42/adr/0012-observability.md).

## Structurizr DSL

```meta
rating: candidate
type: format
related: [.devbook/arc42/adr/0019-generated-c4-model.md, .devbook/arc42/05-building-block-view.md#generated-model]
```

- **Used for** — the C4 model, one workspace in `.devbook/arc42/workspace.dsl`.
- **Why** — the generated levels are included in the same file, per
  [Generated C4 Model](../arc42/adr/0019-generated-c4-model.md).
