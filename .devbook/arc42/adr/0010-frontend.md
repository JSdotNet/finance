# Frontend

```meta
date: 2026-12-24
related: [.devbook/arc42/04-solution-strategy.md#local-first-desktop-application, .devbook/arc42/05-building-block-view.md#level-1, .devbook/arc42/08-crosscutting-concepts.md#user-interface, .devbook/arc42/02-constraints.md#technical-constraints, .devbook/design/README.md, .devbook/design/color-scheme.md#per-stack-token-mapping, .devbook/design/typography-and-layout.md]
```

The UI is Blazor: one component library, hosted in one .NET MAUI Blazor Hybrid application for
Windows. Every colour, font, size, and spacing value is a design token, declared once as a CSS custom
property.

## Why

```meta
```

- The application runs as a full native process. It reads and writes the data folder directly and
  works offline.
- The UI is C#, so it shares the commands and their validation with the handlers.
- WebView2 is Chromium and has a debugging port, so Playwright can drive the real application.
- The components sit in a library with no file access. A browser host can render them later without a
  rewrite.
- Hard-coded colours and sizes drift from the design. With tokens a change is one edit.
- CSS custom properties need no build step, and a chart library can read them at runtime.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| Plain WinUI 3 or WPF | Playwright cannot drive it. |
| A native MAUI UI beside the Blazor one | Every page would be written and tested twice. |
| React or another JavaScript framework | A second language and toolchain beside C#. |
| Blazor WebAssembly as an installable web application | Browser storage cannot write files in a OneDrive folder reliably. |
| Electron or another web shell | It adds a Node runtime to ship. |
| A web application with a server | It needs hosting, which the constraints rule out. |
| A Sass variables file | It adds a compiler, and its variables vanish at compile time. |
| A component library's theme object as the token source | The values would live in a vendor's shape. |

## Consequences

```meta
```

- MAUI adds a workload to the developer's PC and CI, and its Aspire integration is in preview.
- Platform services in the MAUI host need tests of their own, because a component test does not reach
  them.
- A component may not assume the Windows host, or the fallback in a browser would not work.
- A component catalog is extra code to keep running.

## Where Finance Differs

```meta
```

Parts of the pattern that Finance changes or leaves out:

| Part of the pattern | In Finance | Why |
| --- | --- | --- |
| Five ways to host the UI: on a server, in WebAssembly, in both, as a static site, or on desktop and phone | Desktop only, on Windows | It is the only platform the user needs. |
| A thin web host beside the desktop host | None, unless [the spike](0014-testing.md#end-to-end-spike) asks for one | Finance has no website. |
| A typed HTTP client per module | Components call the handlers | Everything runs in one process. |
| Dev tunnels, so a phone reaches the local API | None | There is no phone application and no API. |
| `MauiServiceDefaults` beside `ServiceDefaults` | One `Finance.ServiceDefaults` | Only the MAUI application uses it. |
| The end-to-end suite runs through the web host | It drives the Windows application | [Testing](0014-testing.md) holds the reason. |
| Token names that start with `--jsd-` | The names the design folder declares | Finance has a style of its own. |
| The web host routes the component catalog in development | The application shows it, in debug builds only | There is no other host. |
| A form validates on submit | It validates when an edit settles | Finance has no Save button. |

## How to Apply

```meta
```

### Projects

| Project | Holds |
| --- | --- |
| `Finance.App.Components` | Every page, component, and layout, the tokens stylesheet, and the component catalog |
| `Finance.App.Maui` | The window, the `BlazorWebView`, module registration, and platform services |

The host stays thin. It holds the window, the module registration, and platform services behind interfaces
the components declare, such as picking a folder. A page or component in the host project is a defect and
moves into the library.

### Rules

- A component sends a command or query to its handler, as
  [How a Call Runs](0007-application-layer.md#how-a-call-runs) describes.
- A form checks a domain rule with the same `[Rule<T>]` the command carries, per
  [Validation](../building-blocks/validation.md).
- No model is copied into the UI. A component uses the command, query, and response records of the module.
- `JSdotNet.Validation.Blazor` shows a rule's error on its field, so a form never copies a rule.
- The component catalog is a page in `Finance.App.Components`. It shows every shared component on its own,
  in each of its states.
- A component that shows data another caller can change listens to the
  [change notices](0008-messaging.md#change-notices).
- The application runs under the AppHost through `AddMauiProject`, per
  [AppHost](0003-aspire-configuration-and-infrastructure.md#apphost).
- MAUI runs on CoreCLR, the same runtime as the libraries and the tests.

### Styling

- One `:root` block in a stylesheet of `Finance.App.Components` declares every token. Component
  styles read them with `var()`.
- Component styles sit in CSS isolation files and never write a raw colour, font, or size.
- `.devbook/design/` owns the names and values, in
  [the token mapping](../../design/color-scheme.md#per-stack-token-mapping) and in
  [typography and layout](../../design/typography-and-layout.md).
- A theme or dark mode swaps the values of the tokens, not the components.

```css
/* CategoryRow.razor.css: an isolation file reads the tokens */
.name { color: var(--color-text-primary); }
```

### Further Reading

- [Blazor Hybrid with .NET MAUI](https://learn.microsoft.com/aspnet/core/blazor/hybrid/tutorials/maui-blazor-web-app)
- [ASP.NET Core Blazor CSS isolation](https://learn.microsoft.com/aspnet/core/blazor/components/css-isolation)
- [Aspire .NET MAUI integration](https://aspire.dev/integrations/frameworks/maui/)

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | The full text of the decision moves into this record. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | Takes the name and structure of the organization's record 0010. Joins the former 0001, Desktop Stack, and 0010, Styling. | The owner wants Finance's records in line with the app defaults, which decide both together. |
| 2026-12-23 | Proposed: the executable is named `Finance.App.Maui` and its components `Finance.App.Components`. | The names follow [the solution structure record](0004-solution-structure.md)'s layout. |
| 2026-11-24 | Proposed: MAUI on .NET 11, on CoreCLR and without the Compatibility package. | The runtime moved to .NET 11, whose MAUI defaults to CoreCLR and drops the Compatibility package. |
| 2026-10-08 | Proposed: CSS custom properties declared once in the UI library, with values owned by `.devbook/design/`. | Adopted from the organization's former ADR 0011 (centralized styling variables). |
| 2026-10-06 | Proposed: .NET MAUI Blazor Hybrid on Windows, started by Aspire. | Following Backlog's early desktop choice. |
