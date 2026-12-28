# Design Principles

```meta
related: [.devbook/architecture/04-solution-strategy.md#local-first-desktop-application, .devbook/design/interaction-guidelines.md, .devbook/design/accessibility.md]
```

> These are the high-level rules every screen honors. The other files in `.devbook/design/`
> turn them into tokens and interaction specifications. They are adapted from Backlog's
> design principles, which in turn drew on the JSdotNet design style guide.

How to read MUST, MUST NOT, and SHOULD is in `README.md#how-to-use-this-folder`.

## One Light Theme

```meta
related: [.devbook/design/color-scheme.md#palette, .devbook/design/color-scheme.md#per-stack-token-mapping, .devbook/design/README.md#provenance]
```

| Rule | Requirement |
|---|---|
| Single theme | Finance MUST render only the light palette defined in `color-scheme.md`, the Finance App Design's. |
| No toggle | There MUST NOT be a light or dark switch anywhere in settings or chrome. Finance does not follow the Windows app mode. |
| Dark sidebar | The navigation sidebar is the one dark area. It MUST use the `color-nav-*` tokens and no others. |
| Navigation tokens | Outside the sidebar, only a selected segment or chip uses `color-nav-*` tokens. |
| No literals | Components MUST NOT hard-code a colour. They MUST reference palette token names. |
| Media | Images and charts MUST be authored for the light ground and white cards. A chart takes its colours from `color-scheme.md#chart-roles`. |
| Flat cards | A card is a white surface with a `color-divider` edge and no shadow. Only a surface floating above the page carries one. See `color-scheme.md#elevation-by-color`. |

Rationale: the Finance App Design is drawn light, and on 2026-10-22 the user made the design
leading over this folder. That replaced the dark theme carried over from Backlog. A single theme
still removes a whole class of theming bugs. Windows contrast themes still apply, because they
are an accessibility setting rather than a theme choice. See
`accessibility.md#windows-contrast-themes`.

## Local-First UX

```meta
related: [.devbook/architecture/04-solution-strategy.md#local-first-desktop-application, .devbook/architecture/08-crosscutting-concepts.md#persistence]
```

What local-first means is in the [glossary](../architecture/12-glossary.md#terms).

| Rule | Requirement |
|---|---|
| Never gate on network | Every workflow MUST work with no network connection. |
| No sync state | Finance MUST NOT show a sync or online status of its own. |
| Optimistic UI | An edit MUST show in the UI at once and be written to the local file straight after. |
| No silent loss | A write that fails MUST be shown to the user and MUST NOT be dropped quietly. See `interaction-guidelines.md#optimistic-ui`. |

- **No sync state:** Finance does not replicate data, and OneDrive's own client does. A sync status would describe work Finance does not do.

## No Save Buttons

```meta
related: [.devbook/design/interaction-guidelines.md#auto-save]
```

| Rule | Requirement |
|---|---|
| No save affordance | There MUST NOT be a Save button, menu item, or save-only keyboard gesture anywhere in the product. |
| Continuous persistence | Every edit MUST save automatically. Timing, the indicator, and failure handling are in `interaction-guidelines.md#auto-save`. |
| Visible save state | Wherever something can be edited, its save state MUST be visible without the user doing anything. |
| Calculation input | A control that only feeds a calculation, and whose value Finance does not keep, needs no save state. |

- **Calculation input:** An example is the lease car on Net pay. Finance does keep the gross
  salary on that page, as the person's [gross pay](../domain/finance/domain.md#gross-pay), so
  its card shows a save state.

## Keyboard-First

```meta
related: [.devbook/design/accessibility.md#keyboard-navigation, .devbook/design/interaction-guidelines.md#keyboard-accessible-reordering]
```

The pointer is an accelerator, not a requirement.

| Rule | Requirement |
|---|---|
| Everything reachable | Every interactive element and every command MUST be operable from the keyboard alone. |
| Drag has a keyboard path | Every drag-and-drop action MUST have a documented keyboard equivalent. See `interaction-guidelines.md#keyboard-accessible-reordering`. |
| Visible focus | Keyboard focus MUST always be visible, using `color-border-focus` at `border-width-2`. See `accessibility.md#focus-visibility`. |
| Logical order | Tab order MUST follow reading order. Only modals and drawers trap focus. |

## Low-Chrome, Content-First

```meta
```

| Rule | Requirement |
|---|---|
| Minimal persistent chrome | Toolbars and rails MUST be minimal. |
| Text, not icons | Buttons and navigation are text without icons. See `typography-and-layout.md#iconography`. |
| Few buttons | A page header holds at most one primary button. See `components.md#page-header`. |
| Row actions stay visible | An action on a table row MUST be visible without hover. |
| No redundant controls | Because there are no save buttons, toolbars MUST NOT bring back a save or commit affordance. |
| Content contrast first | The highest-contrast text token, `color-text-primary`, is for content. Chrome uses `color-text-secondary`. |
| Progressive disclosure | Advanced actions SHOULD stand on the screen they belong to, not take a permanent place in the chrome. |
| Density | Default to a comfortable but compact density. See `typography-and-layout.md#density`. |

## Exact Amounts

```meta
related: [.devbook/design/typography-and-layout.md#amounts, .devbook/design/color-scheme.md#amount-tokens, .devbook/design/interaction-guidelines.md#entering-amounts]
```

Finance shows money. A reader must be able to trust a figure at a glance and compare it with
the figures around it.

| Rule | Requirement |
|---|---|
| Exact by default | An amount MUST be shown to the cent wherever it is the subject. |
| Rounded figure | A rounded figure, such as `€ 26,4k`, MAY appear on a chart axis, in a chart label, and in a forecast range. |
| Never rounded | A table or a key figure MUST NOT round an amount. |
| Direction without colour | Whether an amount is money in or money out MUST be readable from its sign or its label. |
| Colour | Colour adds to the sign or the label and never replaces it. |
| Comparable | Amounts in a column MUST line up digit under digit. See `typography-and-layout.md#amounts`. |
| One format | Every amount in the product MUST use the one format in `typography-and-layout.md#amounts`. |
| Own formatting | A component MUST NOT format money its own way. |
