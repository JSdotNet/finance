# Desktop

```meta
rating: candidate
related: [.devbook/architecture/adr/0010-frontend.md, .devbook/architecture/07-deployment-view.md#production]
```

What the window, the screens, and the installation package are made of. No code exists yet, so every
rating is `candidate`.

## Windows

```meta
rating: candidate
type: platform
related: [.devbook/architecture/02-constraints.md#technical-constraints]
```

- **Used for** — the only platform Finance runs on.
- **Why** — it is the only one the user needs.

## .NET MAUI

```meta
rating: candidate
type: framework
version: "11.0"
depends-on: [".devbook/tech/shared.md#net", ".devbook/tech/desktop.md#windows"]
related: [.devbook/architecture/adr/0010-frontend.md]
alternatives: ["WinUI 3", "WPF", "Electron"]
```

- **Used for** — the native window and file access, in `Finance.App.Maui`.
- **Why** — Playwright and Aspire can both work with it, per
  [Frontend](../architecture/adr/0010-frontend.md).

## Blazor Hybrid

```meta
rating: candidate
type: framework
version: "11.0"
depends-on: [".devbook/tech/desktop.md#net-maui", ".devbook/tech/desktop.md#webview2"]
related: [.devbook/architecture/adr/0010-frontend.md, .devbook/design/component-libraries.md]
```

- **Used for** — every page and component, in `Finance.App.Components`.
- **Why** — the UI is C# and shares its rules with the handlers.

## WebView2

```meta
rating: candidate
type: framework
depends-on: [".devbook/tech/desktop.md#windows"]
related: [.devbook/architecture/adr/0014-testing.md]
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

## MSIX

```meta
rating: candidate
type: format
depends-on: [".devbook/tech/desktop.md#windows"]
related: [.devbook/architecture/adr/0021-packaging-and-release.md]
```

- **Used for** — the signed installation package, updated through an App Installer file.
- **Why** — Backlog ships this way already, per
  [Packaging and Release](../architecture/adr/0021-packaging-and-release.md).
