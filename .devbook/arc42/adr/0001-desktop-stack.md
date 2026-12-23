# Desktop Stack

```meta
date: 2026-12-23
related: [.devbook/arc42/04-solution-strategy.md#local-first-desktop-application, .devbook/arc42/05-building-block-view.md#level-1, .devbook/arc42/02-constraints.md#technical-constraints]
```

Finance is one .NET MAUI Blazor Hybrid application that targets Windows only. MAUI's WinUI 3
head provides the native window and file access, and the UI is Razor components rendered in
WebView2. In development an Aspire AppHost launches it. It builds on .NET 11, as
[the runtime record](0008-runtime.md) sets out.

## Why

```meta
```

- It runs as a full native process, so it reads and writes the data folder directly and works
  offline, as the local-first goal requires.
- WebView2 is Chromium and exposes a debugging port for the Chrome DevTools Protocol (CDP), so
  Playwright can drive the real application end to end. A spike proves this first, per
  [the test stack record](0011-test-stack.md).
- Aspire can launch it as a project resource, so one command starts the application, its
  dashboard, and any harness beside it.
- The UI lives in the Razor class library `Finance.App.Components`, with no file access. A plain
  browser host can render the same components if the spike fails.
- Windows is the only platform the user needs, which removes MAUI's cross-platform testing cost.
- MAUI runs on CoreCLR by default in .NET 11, the same runtime as the libraries and tests, so
  `Finance.App.Maui` sets no runtime property of its own.
- .NET 11 removed the `Microsoft.Maui.Controls.Compatibility` package. Finance carries no
  Xamarin.Forms code, so no project references it and no renderer is ported.
- The sibling Backlog repository made the same choice for the same reasons, so its experience
  carries over.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| Plain WinUI 3 | Native and fully local-first, but Playwright cannot drive it. UI tests would need WinAppDriver or UI Automation, and Aspire can only add it as a bare executable. |
| WPF | The same test-tooling gap as WinUI 3, on an older UI stack. |
| Blazor WebAssembly as an installable web app | Browser storage cannot write plain files in a OneDrive folder reliably, so it breaks the storage choice. |
| Electron or another web shell | Leaves the .NET stack the rest of Finance uses, and adds a Node runtime to ship. |
| A web application with a server | Needs hosting, which the no-server constraint rules out. |

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-23 | Proposed: the executable is named `Finance.App.Maui` and its components `Finance.App.Components`. | The names follow [the modularity record](0004-modularity.md)'s layout. |
| 2026-11-24 | Proposed: MAUI on .NET 11, on CoreCLR and without the Compatibility package. | The runtime moved to .NET 11, whose MAUI defaults to CoreCLR and drops the Compatibility package. |
| 2026-10-06 | Proposed: .NET MAUI Blazor Hybrid on Windows, started by Aspire. | Following Backlog's early desktop choice. |
