# Component Libraries

```meta
related: [.devbook/architecture/04-solution-strategy.md#local-first-desktop-application, .devbook/design/components.md, .devbook/design/color-scheme.md#per-stack-token-mapping, .devbook/design/accessibility.md#keyboard-navigation]
```

> Finance builds its own Razor class library on the design tokens, with QuickGrid for tables
> and Apache ECharts for charts. This file compares the candidates and gives the reasons. The
> stack under them is fixed by
> [the frontend record](../architecture/adr/0010-frontend.md). This file adds no dependency: a package is adopted through the
> package-update workflow and then recorded in `.devbook/tech/`. No packages were installed.
> Where a claim is a judgement rather than a fact, the text says so.

## Evaluation Criteria

```meta
```

| # | Criterion | Why it matters |
|---|---|---|
| C1 | One light theme | A library must take the light tokens without a dark default to undo. See `design-principles.md#one-light-theme`. |
| C2 | Theming through CSS custom properties | The tokens are CSS custom properties. A library that keeps its own palette has to be overridden everywhere. See `color-scheme.md#per-stack-token-mapping`. |
| C3 | Data tables and amounts | Money is shown in columns that must right-align tabular figures. See `typography-and-layout.md#amounts`. |
| C4 | Accessible reorder | Reordering needs a keyboard path. See `interaction-guidelines.md#keyboard-accessible-reordering`. |
| C5 | Accessibility (WCAG 2.2 AA) | Semantics, focus, and announcements must be right. See `accessibility.md`. |
| C6 | Maintenance, license, offline | Prefer maintained, permissively licensed packages whose assets ship inside the app, because Finance works offline. |
| C7 | Charts | The product draws the charts in `components.md#charts`, in the roles of `color-scheme.md#chart-roles`. They must be SVG, so they can follow a Windows contrast theme. |

## Key Finding

```meta
```

The design tokens are the shared layer, not a component suite. Backlog reached the same
conclusion and built its own Razor class library on top of its tokens. A third-party suite
brings its own visual language, Fluent or Material, and making it look like Backlog's system
means overriding that language on every component. A first-party library starts from the
tokens and has nothing to override.

The cost is that accessibility semantics, keyboard support, and reorder are Finance's own
work rather than inherited. Backlog's experience is that this cost is real but bounded.
That is a judgement, drawn from Backlog's record, not a measurement for Finance.

## Recommendation

```meta
related: [.devbook/design/color-scheme.md#chart-roles, .devbook/design/interaction-guidelines.md#drag-and-drop-reordering]
```

| Layer | Recommendation | Rationale |
|---|---|---|
| Base controls | **A first-party Razor class library**, the UI project `Finance.App.Components`, styled only by the tokens | It holds the components of `components.md`. Same choice as Backlog: nothing to override, every component reviewable in one place. |
| Data tables | **QuickGrid** (`Microsoft.AspNetCore.Components.QuickGrid`), styled by the tokens | First-party from the ASP.NET Core team, MIT, unstyled, with sorting and virtualization. |
| Charts | **Apache ECharts** with its SVG renderer, vendored into `Finance.App.Components`'s `wwwroot` | Backlog's recommendation. Covers the charts of `components.md#charts`, is Apache-2.0, and has a theme object for the chart-role tokens. |
| Reorder | **Hand-rolled on pointer events** in the UI library, with the keyboard path built in | WebView2 in the MAUI desktop head aborts a native HTML5 drag, per Backlog's measurement. |
| Icons | **Lucide** SVGs, vendored into the UI library | See `typography-and-layout.md#iconography`. |
| Fonts | Hanken Grotesk and IBM Plex Mono as `woff2` files in the UI library | See `typography-and-layout.md#font-families`. |

- **Data tables:** QuickGrid renders a real `<table>`. Finance has to add cell-level arrow-key navigation, which QuickGrid does not include.
- **Charts:** ECharts draws to a canvas unless told otherwise, so Finance MUST select the SVG renderer. Under forced colours the chart is drawn again with system colour keywords, as `accessibility.md#windows-contrast-themes` requires.
- **Chart description:** The `aria` option of ECharts can generate a text description.
- **Reorder:** The abort comes a few milliseconds after the drag starts, so no `dragover` or `drop` event arrives. A library built on drag events has nothing to hook. Finance runs on the same stack.

Every asset MUST ship inside the app. A CDN is acceptable only during development, and only
with a visible fallback when it fails.

## Candidate Comparison

```meta
```

Rating: ✔ strong · ◑ partial or with work · ✘ weak or absent · — not applicable.

| Candidate | Role | C1 Light theme | C2 CSS tokens | C3 Tables | C4 Reorder | C5 A11y | C6 Maintenance and license | C7 Charts |
|---|---|---|---|---|---|---|---|---|
| **First-party Razor class library** | Base controls | ✔ | ✔ | ◑ (with QuickGrid) | ◑ (built by hand) | ◑ (built by hand) | ✔ (ours) | — |
| **QuickGrid** | Tables | ✔ (unstyled) | ✔ | ✔ | — | ◑ (semantic table, no cell navigation) | ✔ MIT, first-party | — |
| **FluentUI-Blazor** | Base controls | ✔ | ◑ (Fluent tokens to map) | ✔ (data grid) | ◑ | ✔ | ✔ MIT | — |
| **MudBlazor** | Base controls | ✔ (`MudTheme`) | ◑ (Material palette to map) | ✔ (data grid) | ◑ (drop container, drag events) | ◑ | ✔ MIT | — |
| **Radzen Blazor** | Base controls, charts | ✔ | ◑ | ✔ (data grid) | ◑ | ◑ | ✔ MIT | ◑ (SVG, colours set per series) |
| **Apache ECharts** | Charts | ✔ (theme objects) | ◑ (values passed from tokens) | — | — | ◑ (`aria` option, needs a text alternative) | ✔ Apache-2.0 | ✔ (SVG renderer, theme object) |
| **Chart.js** | Charts | ✔ | ◑ | — | — | ✘ (canvas, no built-in description) | ✔ MIT | ✘ (canvas only, no system colours from CSS) |

The ratings for the third-party suites are a judgement from their documentation and from
Backlog's evaluation. None was tried in Finance.

## Risks and Gaps

```meta
```

| Risk or gap | Impact | Mitigation |
|---|---|---|
| A first-party library inherits no accessibility work | Keyboard support, focus order, and announcements are all Finance's own work | Test them: Playwright with axe, per `accessibility.md#verification`. |
| QuickGrid has no cell navigation | A keyboard user can tab to a row's controls but cannot move cell by cell | Add arrow-key navigation in the table component, or accept row-level navigation and record it. |
| A drawn chart gives a screen reader no figures | Neither a canvas nor ECharts' SVG says what its marks are worth | Every chart has the same figures as a table or text, per `accessibility.md#amount-announcements`. |
| Assets fetched from a CDN | Breaks offline use, and tells a third party when Finance is used | Vendor every asset into `wwwroot`. Backlog shipped Mermaid from a CDN and recorded it as a gap; Finance MUST NOT. |
| Two apps, two copies of one library | Backlog and Finance would each keep a near-identical set of components | `[TODO: clarify]` Whether Finance reuses Backlog's `Backlog.UI.Components`, for example as a shared package with Finance's token values, or keeps its own `Finance.App.Components`. Sharing saves work, but Backlog is dark and Finance light, so only the components would be shared, not the stylesheet. It also couples Finance's releases to Backlog's. |
| Number formatting spread across components | Two components format the same amount differently | One amount formatter in the UI library, per `typography-and-layout.md#amounts`. |

