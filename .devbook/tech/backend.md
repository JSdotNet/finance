# Backend

```meta
rating: candidate
related: [.devbook/arc42/building-blocks/README.md, .devbook/arc42/adr/0007-application-layer.md]
```

What the model, the handlers, and the adapters of Finance build on. It all runs inside the Windows
application, because Finance has no server. No code exists yet, so every rating is `candidate`.

## Microsoft.Extensions.Validation

```meta
rating: candidate
type: package
version: "11.0.0"
depends-on: [".devbook/tech/shared.md#net"]
related: [.devbook/arc42/adr/0007-application-layer.md, .devbook/arc42/building-blocks/validation.md]
alternatives: ["FluentValidation"]
```

- **Used for** — checking the attributes on a command, a query, or a form.
- **Why** — it comes with the framework, so Finance adds no validation library.

## JSdotNet.Results

```meta
rating: candidate
type: package
version: "1.0.29"
depends-on: [".devbook/tech/shared.md#c"]
related: [.devbook/arc42/building-blocks/results.md, .devbook/arc42/adr/0007-application-layer.md]
alternatives: ["FluentResults", "ErrorOr", "OneOf"]
```

- **Used for** — `Result<T>`, the union every handler and domain rule returns.
- **Why** — the compiler checks that each outcome is handled, per
  [Application Layer](../arc42/adr/0007-application-layer.md).

## JSdotNet.Domain

```meta
rating: candidate
type: package
version: "1.0.29"
depends-on: [".devbook/tech/backend.md#jsdotnetresults"]
related: [.devbook/arc42/building-blocks/domain-rules.md, .devbook/arc42/adr/0006-domain-layer.md]
```

- **Used for** — the aggregate base types, named rules, and the analyzers that guard both.
- **Why** — a refused rule has one id in the chapter, the code, and the test, per
  [Domain Layer](../arc42/adr/0006-domain-layer.md).

## JSdotNet.Validation

```meta
rating: candidate
type: package
version: "1.0.29"
depends-on: [".devbook/tech/backend.md#jsdotnetdomain", ".devbook/tech/backend.md#microsoftextensionsvalidation"]
related: [.devbook/arc42/building-blocks/validation.md, .devbook/arc42/adr/0007-application-layer.md]
alternatives: ["FluentValidation"]
```

- **Used for** — domain rules on a command, on top of `Microsoft.Extensions.Validation`. Its
  companion `JSdotNet.Validation.Blazor` shows them in a form.
- **Why** — a form and a handler then check the same rule.

## JSdotNet.Handlers

```meta
rating: candidate
type: package
version: "1.0.29"
depends-on: [".devbook/tech/backend.md#jsdotnetresults", ".devbook/tech/backend.md#jsdotnetvalidation"]
related: [.devbook/arc42/building-blocks/handler-pipeline.md, .devbook/arc42/adr/0007-application-layer.md]
alternatives: ["MediatR"]
```

- **Used for** — the handler interfaces and the pipeline around each use case, referenced by
  `Finance.Core`.
- **Why** — tracing, validation, and error handling are then written once.

## Microsoft.Extensions.Http.Resilience

```meta
rating: candidate
type: package
version: "11.0.0"
depends-on: [".devbook/tech/shared.md#net"]
related: [.devbook/arc42/adr/0013-resilience.md, .devbook/arc42/08-crosscutting-concepts.md#external-integration]
alternatives: ["Polly pipelines written by hand"]
```

- **Used for** — timeouts and retries on calls to bunq, the crypto price service, and CBS.
- **Why** — each adapter then behaves the same, per [Resilience](../arc42/adr/0013-resilience.md).

## Model Context Protocol C# SDK

```meta
rating: candidate
type: package
version: "2.x"
depends-on: [".devbook/tech/shared.md#net"]
alternatives: ["A stdio program over a named pipe"]
related: [.devbook/arc42/adr/0016-setting-up-mcp.md]
```

- **Used for** — the MCP server in the running application. It serves Streamable
  HTTP on this PC only.
- **Why** — the official SDK carries the protocol, so Finance writes only its tools.

## Windows Data Protection API

```meta
rating: candidate
type: platform
depends-on: [".devbook/tech/desktop.md#windows"]
related: [.devbook/arc42/adr/0011-security.md, .devbook/arc42/adr/0020-bank-connections.md]
```

Finance reaches it through the package `System.Security.Cryptography.ProtectedData`.

- **Used for** — encrypting the bunq key, key pair, and tokens for the current Windows user.
- **Why** — it needs no key of Finance's own, per
  [Security](../arc42/adr/0011-security.md).

## bunq API

```meta
rating: candidate
type: service
version: "v1"
related: [.devbook/arc42/adr/0020-bank-connections.md]
```

- **Used for** — reading the user's bunq accounts and payments.
- **Why** — bunq offers a personal API key, per
  [Bank Connections](../arc42/adr/0020-bank-connections.md).

## CBS Open Data

```meta
rating: candidate
type: service
related: [.devbook/arc42/05-building-block-view.md#integration-seam, .devbook/domain/finance/domain.price-index.md]
```

- **Used for** — the consumer price index.
- **Why** — Statistics Netherlands publishes the index itself.
