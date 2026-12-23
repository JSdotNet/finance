# Desktop

```meta
rating: candidate
related: [.devbook/arc42/adr/0001-desktop-stack.md, .devbook/arc42/07-deployment-view.md#production]
```

What the Windows application is made of, and the outside services it talks to. No code exists
yet, so every rating is `candidate`.

## Windows

```meta
rating: candidate
type: platform
related: [.devbook/arc42/02-constraints.md#technical-constraints]
```

- **Used for** — the only platform Finance runs on.
- **Why** — it is the only one the user needs.

## .NET MAUI

```meta
rating: candidate
type: framework
version: "11.0"
depends-on: [".devbook/tech/shared.md#net", ".devbook/tech/desktop.md#windows"]
related: [.devbook/arc42/adr/0001-desktop-stack.md]
alternatives: ["WinUI 3", "WPF", "Electron"]
```

- **Used for** — the native window and file access, in `Finance.App.Maui`.
- **Why** — Playwright and Aspire can both work with it, per
  [Desktop Stack](../arc42/adr/0001-desktop-stack.md).

## Blazor Hybrid

```meta
rating: candidate
type: framework
version: "11.0"
depends-on: [".devbook/tech/desktop.md#net-maui", ".devbook/tech/desktop.md#webview2"]
related: [.devbook/arc42/adr/0001-desktop-stack.md, .devbook/design/component-libraries.md]
```

- **Used for** — every page and component, in `Finance.App.Components`.
- **Why** — the UI is C# and shares its rules with the handlers.

## WebView2

```meta
rating: candidate
type: framework
depends-on: [".devbook/tech/desktop.md#windows"]
related: [.devbook/arc42/adr/0011-test-stack.md]
```

- **Used for** — rendering the UI inside the native window.
- **Why** — its debugging port lets Playwright drive the real application.

## QuickGrid

```meta
rating: candidate
type: package
depends-on: [".devbook/tech/desktop.md#blazor-hybrid"]
related: [.devbook/design/component-libraries.md]
```

- **Used for** — data tables.
- **Why** — [Component Libraries](../design/component-libraries.md) picks it and holds the
  reasons.

## Apache ECharts

```meta
rating: candidate
type: library
depends-on: [".devbook/tech/desktop.md#webview2"]
related: [.devbook/design/component-libraries.md]
```

- **Used for** — charts.
- **Why** — [Component Libraries](../design/component-libraries.md) picks it and holds the
  reasons.

## Model Context Protocol C# SDK

```meta
rating: candidate
type: package
version: "2.x"
depends-on: [".devbook/tech/shared.md#net"]
alternatives: ["A stdio program over a named pipe"]
related: [.devbook/arc42/adr/0015-mcp-server.md]
```

- **Used for** — the MCP server in the running application. It serves Streamable
  HTTP on this PC only.
- **Why** — the official SDK carries the protocol, so Finance writes only its tools.

## Microsoft.Extensions.Http.Resilience

```meta
rating: candidate
type: package
depends-on: [".devbook/tech/shared.md#net"]
related: [.devbook/arc42/08-crosscutting-concepts.md#external-integration]
alternatives: ["Polly pipelines written by hand"]
```

- **Used for** — timeouts and retries on calls to bunq, the crypto price service, and CBS.
- **Why** — it is the organization's standard handler for HTTP.

## Windows Data Protection API

```meta
rating: candidate
type: platform
depends-on: [".devbook/tech/desktop.md#windows"]
related: [.devbook/arc42/adr/0012-bank-connections.md]
```

Finance reaches it through the package `System.Security.Cryptography.ProtectedData`.

- **Used for** — encrypting the bunq key, key pair, and tokens for the current Windows user.
- **Why** — it needs no key of Finance's own, per
  [Bank Connections](../arc42/adr/0012-bank-connections.md).

## bunq API

```meta
rating: candidate
type: service
version: "v1"
related: [.devbook/arc42/adr/0012-bank-connections.md]
```

- **Used for** — reading the user's bunq accounts and payments.
- **Why** — bunq offers a personal API key, per
  [Bank Connections](../arc42/adr/0012-bank-connections.md).

## CBS Open Data

```meta
rating: candidate
type: service
related: [.devbook/arc42/05-building-block-view.md#integration-seam, .devbook/domain/finance/domain.price-index.md]
```

- **Used for** — the consumer price index.
- **Why** — Statistics Netherlands publishes the index itself.

## Application Insights

```meta
rating: candidate
type: service
depends-on: [".devbook/tech/shared.md#opentelemetry"]
related: [.devbook/arc42/adr/0005-observability.md]
```

- **Used for** — faults of the installed application, only after the user switches it on.
- **Why** — it takes OpenTelemetry signals, and an allow-list keeps financial data out, per
  [Observability](../arc42/adr/0005-observability.md#what-may-leave-the-pc).

## MSIX

```meta
rating: candidate
type: format
depends-on: [".devbook/tech/desktop.md#windows"]
related: [.devbook/arc42/adr/0016-packaging-and-release.md]
```

- **Used for** — the signed installation package, updated through an App Installer file.
- **Why** — Backlog ships this way already, per
  [Packaging and Release](../arc42/adr/0016-packaging-and-release.md).
