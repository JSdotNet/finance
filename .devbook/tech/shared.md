# Shared

```meta
rating: candidate
related: [.devbook/arc42/adr/0008-runtime.md, .devbook/arc42/adr/0013-application-layer.md]
```

What every module builds on, whichever layer uses it. No code exists yet, so nothing is past
`candidate`.

## .NET

```meta
rating: candidate
type: runtime
version: "11.0"
related: [.devbook/arc42/adr/0008-runtime.md]
```

- **Used for** — the application, its tests, and its scripts.
- **Why** — the newest release has as much support left as the long-term one, per
  [Runtime](../arc42/adr/0008-runtime.md).

## C#

```meta
rating: candidate
type: language
version: "15"
depends-on: [".devbook/tech/shared.md#net"]
related: [.devbook/arc42/adr/0008-runtime.md, .devbook/arc42/adr/0003-error-handling.md]
```

- **Used for** — all code. Its unions carry every expected outcome.
- **Why** — it is the SDK's default language version.

## JSON

```meta
rating: candidate
type: format
related: [.devbook/arc42/adr/0002-storage.md]
```

- **Used for** — every record in the data folder, read and written with `System.Text.Json`.
- **Why** — a person can read it without Finance, per [Storage](../arc42/adr/0002-storage.md).

## JSdotNet.Results

```meta
rating: candidate
type: package
depends-on: [".devbook/tech/shared.md#c"]
related: [.devbook/arc42/adr/0003-error-handling.md]
alternatives: ["FluentResults", "ErrorOr", "OneOf"]
```

- **Used for** — `Result<T>`, the union every handler and domain rule returns.
- **Why** — the compiler checks that each outcome is handled, per
  [Error Handling](../arc42/adr/0003-error-handling.md).

## JSdotNet.Domain

```meta
rating: candidate
type: package
depends-on: [".devbook/tech/shared.md#jsdotnetresults"]
related: [.devbook/arc42/adr/0014-domain-layer.md]
```

- **Used for** — the immutable aggregate base, named rules, and the analyzers that guard both.
- **Why** — it ships the pattern that [Domain Layer](../arc42/adr/0014-domain-layer.md) puts on
  trial.

## JSdotNet.Handlers

```meta
rating: candidate
type: package
depends-on: [".devbook/tech/shared.md#jsdotnetresults", ".devbook/tech/shared.md#jsdotnetvalidation"]
related: [.devbook/arc42/adr/0013-application-layer.md]
alternatives: ["MediatR"]
```

- **Used for** — the handler interfaces and the pipeline around each use case, referenced by
  `Finance.Core`.
- **Why** — tracing, validation, and error handling are then written once.

## JSdotNet.Validation

```meta
rating: candidate
type: package
depends-on: [".devbook/tech/shared.md#jsdotnetresults"]
related: [.devbook/arc42/adr/0013-application-layer.md]
alternatives: ["FluentValidation"]
```

- **Used for** — domain rules on a command, on top of `Microsoft.Extensions.Validation`. Its
  companion `JSdotNet.Validation.Blazor` shows them in a form.
- **Why** — a form and a handler then check the same rule.

## OpenTelemetry

```meta
rating: candidate
type: framework
depends-on: [".devbook/tech/shared.md#net"]
related: [.devbook/arc42/adr/0005-observability.md]
alternatives: ["Serilog"]
```

- **Used for** — logs, traces, and metrics, wired in `Finance.ServiceDefaults`.
- **Why** — one standard for all three signals, per
  [Observability](../arc42/adr/0005-observability.md).
