# Components

```meta
related: [.devbook/design/color-scheme.md, .devbook/design/typography-and-layout.md, .devbook/design/interaction-guidelines.md, .devbook/design/accessibility.md]
demo: [.devbook/design/finance-app.demo.html]
```

> The components every Finance screen is built from: what each one is for, its size, its
> tokens, its states, and its accessible form. Token values are declared in `color-scheme.md`
> and `typography-and-layout.md`. Behaviour that several components share, such as auto-save,
> focus, and empty states, is in `interaction-guidelines.md`.

A size in pixels in this file belongs to that one component. It is declared here and nowhere
else, and no other component borrows it. Every control is 44 px high and has a focus ring, per
`accessibility.md`, unless its chapter says otherwise.

## Navigation Sidebar

```meta
related: [.devbook/domain/finance/features.overview.md#summary-tiles, .devbook/design/typography-and-layout.md#layout-grid-and-breakpoints, .devbook/design/color-scheme.md#navigation]
demo: [.devbook/design/finance-app.demo.html#overview, .devbook/design/finance-app.demo.html#flow, .devbook/design/finance-app.demo.html#wealth, .devbook/design/finance-app.demo.html#plan]
```

The sidebar holds four links: Overview, Monthly, Wealth, and Planning. They are the groups of
[Summary tiles](../domain/finance/features.overview.md#summary-tiles). The demo also shows a
flat variant with a link per screen; the grouped one is the rule.

| Rule | Requirement |
|---|---|
| Size | 248 px wide and as high as the window. It stays in place while the page scrolls, at `z-index-raised`. |
| Surface | `color-nav-background`, with `spacing-lg` above and below and `spacing-ms` at the sides. |
| Product name | `font-size-xl`, `font-weight-bold`, `color-nav-text-strong`. |
| Link | Text only, without an icon: `font-size-sm`, `font-weight-medium`, `color-nav-text`, `border-radius-md`. |
| Hover | `color-nav-hover` with `color-nav-text-strong`. |
| Current page | `color-nav-active` fill, `color-nav-text-active`, `font-weight-semibold`, and `aria-current="page"`. |
| Screen inside a group | The group's link MUST stay marked as current. |
| Narrow window | At 760 px and below, the sidebar is a bar above the page. Its links wrap in a row. |

## Tabs

```meta
related: [.devbook/domain/finance/features.overview.md#summary-tiles]
demo: [.devbook/design/finance-app.demo.html#flow, .devbook/design/finance-app.demo.html#wealth, .devbook/design/finance-app.demo.html#plan]
```

Tabs switch between the screens of one group. They sit above the page header, Summary first.
The Overview has none.

| Group | Tabs, in order |
|---|---|
| Monthly | Summary, Income & expenses, Subscriptions, Energy & EV |
| Wealth | Summary, Debts & loans, Investments, Crypto |
| Planning | Summary, Savings goals, Pension, Bruto → netto, Inflation |

| Rule | Requirement |
|---|---|
| Text | `font-size-sm`, `font-weight-medium`, `color-text-secondary`. |
| Shared line | One `color-divider` line runs under all tabs. |
| Current tab | `color-text-primary`, `font-weight-semibold`, and a `color-primary` underline at `border-width-2` on the shared line. |
| Hover | `color-text-primary`, without a fill. |
| Accessible form | A `nav` named after the group, holding links. The current one has `aria-current="page"`. |
| Narrow window | Tabs wrap onto a second line. |

## Page Header

```meta
demo: [.devbook/design/finance-app.demo.html#overview, .devbook/design/finance-app.demo.html#savings, .devbook/design/finance-app.demo.html#cashflow]
```

| Rule | Requirement |
|---|---|
| Label line | One line above the title names the period, the scope, or the source, in the **Label** style. |
| Title | The page's one H1. |
| Actions | They stand at the right, aligned to the bottom of the title, and wrap under it when space runs out. |
| Primary action | A page header MUST NOT hold more than one primary button. |
| View switch | A segmented control that changes the whole page MAY stand in place of the actions. |

## Card

```meta
related: [.devbook/design/color-scheme.md#elevation-by-color]
demo: [.devbook/design/finance-app.demo.html#overview/split, .devbook/design/finance-app.demo.html#overview/coming-up]
```

| Rule | Requirement |
|---|---|
| Surface | `color-background-alt` with a `color-divider` edge, `border-radius-lg`, and no shadow. |
| Spacing | `spacing-lg` padding and `spacing-ms` between its parts. |
| Head | An H2 at the left. A legend, a note, a link, or a segmented control MAY stand at the right. |
| Flush card | A card that holds a table has no padding and clips its corners. Its head keeps `spacing-lg`. |

## Key Figure Card

```meta
related: [.devbook/design/typography-and-layout.md#amounts, .devbook/design/color-scheme.md#amount-tokens]
demo: [.devbook/design/finance-app.demo.html#overview/kpis, .devbook/design/finance-app.demo.html#energy/contract, .devbook/design/finance-app.demo.html#debts/debt-free]
```

A key figure card holds a label, one figure, and one line under it.

| Rule | Requirement |
|---|---|
| Label | In the **Label** style, above the figure. |
| Figure | In the **Key figure** style. |
| What it holds | An amount, a count, a year, a percentage, a quantity with its unit, or one word such as "Expired". |
| Unit | `/mo` or `/yr` follows the figure at `font-size-sm` in `color-text-secondary`. |
| Line under it | `font-size-sm`, `color-text-secondary`: a comparison, or what the figure is made of. |
| Colour | `color-text-primary` unless the table below names another. |
| Row of cards | Equal columns of at least 210 px, which wrap. |

| The figure is | Colour |
|---|---|
| The financial room | `color-info-text` |
| A figure the page points out, such as net income since 2020, what the person earns now, or a multiplier | `color-info-text` |
| Good news, such as a debt-free year brought forward | `color-success-text` |
| Something that needs the person's attention | `color-warning-text` |

## Summary Tile

```meta
related: [.devbook/domain/finance/features.overview.md#summary-tiles]
demo: [.devbook/design/finance-app.demo.html#overview/wealth, .devbook/design/finance-app.demo.html#flow, .devbook/design/finance-app.demo.html#plan]
```

A summary tile is a key figure card that opens the screen its figure comes from. The
Overview, Monthly, and Planning pages show them. The Wealth page shows key figures and a
balance sheet instead.

| Rule | Requirement |
|---|---|
| Link | The whole card is one link, without an underline. |
| Figure | `font-size-2xl`. |
| Hover | `color-background-hover`. |

## Button

```meta
related: [.devbook/design/design-principles.md#low-chrome-content-first, .devbook/design/design-principles.md#no-save-buttons, .devbook/domain/finance/requirements.savings-goals.md#requirement-a-new-goal-starts-in-a-form]
demo: [.devbook/design/finance-app.demo.html#overview/close-month, .devbook/design/finance-app.demo.html#overview/import, .devbook/design/finance-app.demo.html#savings-new/new-goal]
```

| Kind | Use | Look |
|---|---|---|
| Primary | The one main action of a page header, a dialog, or an empty state | `color-primary` fill, `color-text-inverse` |
| Secondary | Every other action | `color-background-alt` fill, `color-border-control` edge |
| Quiet | A small action beside a message, such as Retry | No edge or fill, `color-text-link` |
| Quiet, destructive | Throwing something away, such as Discard goal | No edge or fill, `color-error-text` |

| Rule | Requirement |
|---|---|
| Size | `font-size-sm`, `font-weight-semibold`, `border-radius-md`, `spacing-md` at the sides. |
| Hover | Primary takes `color-primary-light`; every other kind takes `color-background-hover`. |
| Pressed | Primary takes `color-primary-dark`. |
| Text only | A button MUST NOT carry an icon. |
| Wording | The text starts with a verb and SHOULD name its object: "Close October", "Import bank CSV". |
| Wording for a blank form | A button that opens a blank form MAY instead say New and the object: "New goal". |
| Element | An action is a `button`. A move to another screen MAY be a link with a button's look. |

## Link

```meta
related: [.devbook/design/accessibility.md#target-sizes-and-text]
demo: [.devbook/design/finance-app.demo.html#overview/coming-up, .devbook/design/finance-app.demo.html#pension/jaarruimte]
```

| Rule | Requirement |
|---|---|
| Look | `color-text-link`, always underlined. Hover takes `color-primary-light`. |
| Leaves the app | `↗` follows the text. The glyph is `aria-hidden`, and hidden text says that the link opens outside Finance. |
| Without an underline | Only navigation links, tabs, summary tiles, and links with a control's look. |

## Segmented Control

```meta
related: [.devbook/design/interaction-guidelines.md#segmented-controls-and-chips]
demo: [.devbook/design/finance-app.demo.html#cashflow, .devbook/design/finance-app.demo.html#debts/repay, .devbook/design/finance-app.demo.html#salary/car-choice, .devbook/design/finance-app.demo.html#energy/ev-compare]
```

A segmented control picks one of two or three options for a view or for an input of a
calculation. Examples are Years or Months, and Regular schedule or Snowball.

| Rule | Requirement |
|---|---|
| Shape | One `color-border-control` edge at `border-radius-md` holds all options, with hairlines of the same colour between them. |
| Text | `font-size-sm`, `font-weight-semibold`, `color-text-primary`. |
| Selected | Exactly one option: `color-nav-background` fill with `color-nav-text-strong`. |
| Hover | `color-background-hover` on an option that is not selected. |
| Focus ring | The ring is drawn inside the option's edge, because the control clips its corners. |
| Focus on the selected option | The ring takes `color-nav-active`, at 14.67:1. `color-border-focus` measures only 2.22:1 there. |
| Accessible form | `role="group"` with a label. Each option exposes whether it is selected. |

## Filter Chips

```meta
related: [.devbook/design/interaction-guidelines.md#segmented-controls-and-chips]
demo: [.devbook/design/finance-app.demo.html#subscriptions/list, .devbook/design/finance-app.demo.html#subscriptions-insurance/list]
```

Filter chips narrow the list below them to one group.

| Rule | Requirement |
|---|---|
| Shape | Separate pills with a `color-border-control` edge, `border-radius-full`, and a `spacing-sm` gap. They wrap. |
| Text | `font-size-sm`, `font-weight-semibold`, `color-text-primary`. |
| Options | "All" comes first. Exactly one chip is selected. |
| Selected | `color-nav-background` fill and edge, with `color-nav-text-strong`. |
| Focus ring | It stands 2 px outside the chip, on the card, so `color-border-focus` keeps its contrast. |
| Accessible form | One group with a label, such as "Filter subscriptions". Each chip exposes whether it is selected. |

## Data Table

```meta
related: [.devbook/design/typography-and-layout.md#amounts, .devbook/design/accessibility.md#amount-announcements, .devbook/design/accessibility.md#keyboard-navigation, .devbook/domain/finance/context.md#rise-threshold]
demo: [.devbook/design/finance-app.demo.html#cashflow/categories, .devbook/design/finance-app.demo.html#cashflow-months/months, .devbook/design/finance-app.demo.html#debts/loans, .devbook/design/finance-app.demo.html#crypto/holdings]
```

| Part | Requirement |
|---|---|
| Text | `font-size-sm`, on one line per cell. |
| Header | The **Label** style, sticky while the table scrolls. |
| Cell | `spacing-sm` above and below, `spacing-ms` at the sides, with a `color-divider-subtle` rule under each row. |
| Hover | The row takes `color-background-hover`. |
| Amount column | Right-aligned under a right-aligned header. |
| Date, month, or year | `font-family-mono`, left-aligned under a left-aligned header. |
| Group row | `color-background` with `color-text-primary`. It spans the table and heads the rows below it. |
| Highlighted row | The row the page is about: `color-info` with `font-weight-bold`. |
| Muted row | `color-text-secondary`, for a row that no longer counts. |
| Total | In the table's footer, `font-weight-semibold`. |
| Empty value | An em dash, `—`, with hidden text that says there is no value. |
| Rise above the threshold | `color-warning-text` and `▲` after the amount, with hidden text. The card head explains the mark. |
| Row action | Always visible, never only on hover. |
| Action column | Its header is hidden text, such as "Action". |

A table wider than its card scrolls sideways inside the card, and the page itself never does.
That scroll area MUST be reachable and scrollable with the keyboard, and MUST have a name.

## Editing Row

```meta
related: [.devbook/design/interaction-guidelines.md#auto-save, .devbook/design/color-scheme.md#contrast-rules]
demo: [.devbook/design/finance-app.demo.html#subscriptions-new/new-row]
```

A new record starts as a row at the top of its list, and Finance saves it as the person types.

| Rule | Requirement |
|---|---|
| Surface | `color-primary-subtle`. |
| Fields | 36 px high, one per cell. |
| Labels | The column header is the visible label. Each field also has a hidden label. |
| State | A "Draft" badge stands in the status column. |

## Badge

```meta
related: [.devbook/design/color-scheme.md#badge-and-chip-tones]
demo: [.devbook/design/finance-app.demo.html#flow/checklist, .devbook/design/finance-app.demo.html#subscriptions/list, .devbook/design/finance-app.demo.html#savings/goals]
```

A badge shows a state or an area in one to three words. Its fill and ink come from
`color-scheme.md#badge-and-chip-tones`.

| Rule | Requirement |
|---|---|
| Size | 3 px above and below, 10 px at the sides, `font-size-xs`, `font-weight-semibold`, `border-radius-full`. |
| Place | In a table's state or area column, or at the top right of a goal card. |
| Behaviour | A badge is text. It is never a control. |

## Alert

```meta
related: [.devbook/design/color-scheme.md#semantic, .devbook/design/interaction-guidelines.md#error-states]
demo: [.devbook/design/finance-app.demo.html#crypto/refresh-error?flags=refresh-failed, .devbook/design/finance-app.demo.html#debts-regular/snowball, .devbook/design/finance-app.demo.html#pension/jaarruimte]
```

An alert is a message inside the page. It stays until its cause is gone.

| Kind | Says | Surface and stripe |
|---|---|---|
| Info | What holds now or changes soon: "The snowball is off" | `color-info`, `color-info-text` |
| Warning | A deadline, an open step, or a plan that takes much of the room | `color-warning`, `color-warning-text` |
| Danger | What failed, and what did not change | `color-error`, `color-error-text` |
| Success | What finished, when the page does not show it already | `color-success`, `color-success-text` |

| Rule | Requirement |
|---|---|
| Shape | A stripe at `border-width-4` on the left, `border-radius-md`, `spacing-ms` by `spacing-md` padding. |
| Text | A `font-weight-bold` title and a sentence at `font-size-sm`. A single sentence MAY stand alone. |
| Action | A secondary button MAY follow the text. A danger alert offers Try again. |
| Danger | It has `role="alert"` and the `x-circle` icon before its title. |

## Form Fields

```meta
related: [.devbook/design/interaction-guidelines.md#entering-amounts, .devbook/design/color-scheme.md#contrast-rules]
demo: [.devbook/design/finance-app.demo.html#savings-new/new-goal, .devbook/design/finance-app.demo.html#investments/plan, .devbook/design/finance-app.demo.html#salary/inputs]
```

| Rule | Requirement |
|---|---|
| Label | Above the field, always visible, in the **Field label** style. |
| Field | `color-border-control` edge, `border-radius-md`, `spacing-ms` at the sides, `font-size-base`, `font-weight-medium`. |
| Amount or percentage | `font-family-mono`, right-aligned, without `€` or `%` in the field. |
| Unit | It stands in the label: "Yearly increase (%)". |
| Hint | Below the field at `font-size-sm` in `color-text-secondary`, linked through `aria-describedby`. |
| Fields that belong together | A `fieldset` with a `legend` in the **Field label** style. |
| Layout | Columns of at least 200 px, with a `spacing-md` gap. |
| Short number fields | In a side card, up to three in one fieldset MAY share a row below that width, such as the low, expected, and high return. |
| Invalid | The edge takes `color-error-text`, with the message `interaction-guidelines.md#entering-amounts` describes. |

## Save State

```meta
related: [.devbook/design/interaction-guidelines.md#save-state-indicator-vocabulary, .devbook/design/accessibility.md#save-state-announcements]
demo: [.devbook/design/finance-app.demo.html#investments/plan, .devbook/design/finance-app.demo.html#investments/plan?flags=save-failed]
```

The save state says whether the edit beside it has been written. Its labels, icons, and
meanings are in `interaction-guidelines.md#save-state-indicator-vocabulary`.

| Rule | Requirement |
|---|---|
| Place | At the right in the head of the card being edited, above the table being edited, or beside a segmented control whose choice Finance keeps. |
| Look | An `icon-sm` icon and `font-size-sm` text in `color-text-secondary`. |
| Failed | `color-pill-red` with `color-pill-red-ink`, `border-radius-md`, and a quiet Retry button. |

## Dialog

```meta
related: [.devbook/design/interaction-guidelines.md#focus-and-selection, .devbook/design/color-scheme.md#elevation-by-color]
demo: [.devbook/design/finance-app.demo.html#overview/close-month, .devbook/design/finance-app.demo.html#walkthrough/close-the-month]
```

A dialog asks the person to confirm an action with consequences, such as closing a month.

| Rule | Requirement |
|---|---|
| Title | An H2 that asks a question and names the object: "Close October 2026?" |
| Order | The facts, a warning for what is still open, one sentence on the consequence, then the buttons. |
| Consequence | The sentence says what changes and how to undo it. |
| Buttons | The primary button repeats the action, "Close October". "Not yet" follows it. |
| Size | At most 480 px wide, with `spacing-lg` padding. |
| Surface | `color-background-raised`, `color-border` edge, `border-radius-lg`, `shadow-xl`, over `color-background-overlay`. |
| Accessible form | A modal dialog named by its title. Focus follows `interaction-guidelines.md#focus-and-selection`. |

## Fact List

```meta
demo: [.devbook/design/finance-app.demo.html#salary/breakdown, .devbook/design/finance-app.demo.html#energy/ev-compare, .devbook/design/finance-app.demo.html#overview/close-month]
```

A fact list shows a short calculation or a few named figures.

| Rule | Requirement |
|---|---|
| Term | At the left in `color-text-secondary`. |
| Figure | At the right, right-aligned, per `typography-and-layout.md#amounts`. |
| Result | In a calculation that ends in a result, the last row, `font-weight-semibold`. |
| Separate figures | A list of separate figures has no result row. |
| Accessible form | A description list, `dl`. |

## Goal Card

```meta
related: [.devbook/domain/finance/features.savings-goals.md#goals]
demo: [.devbook/design/finance-app.demo.html#savings/goals]
```

| Part, in order | Requirement |
|---|---|
| Head | The goal's name as an H2, with its status badge at the right. |
| Saved | The amount saved at `font-size-2xl`, then "of" and the target at `font-size-sm` in `color-text-secondary`. |
| Progress | A progress bar, when the goal has a target and an account. |
| Note | One line at `font-size-sm` in `color-text-secondary`. |
| Pace | One sentence: the amount per month and the month the goal is reached. |

A goal without an account shows `—` for the amount saved, and a button to link one. Cards
stand in equal columns of at least 280 px and wrap.

## Progress Bar and Bar List

```meta
related: [.devbook/design/color-scheme.md#chart-roles]
demo: [.devbook/design/finance-app.demo.html#savings/goals, .devbook/design/finance-app.demo.html#savings/buffers, .devbook/design/finance-app.demo.html#crypto/platforms, .devbook/design/finance-app.demo.html#energy/usage]
```

A progress bar shows one share of a target. A bar list compares a few values by length.

| Rule | Requirement |
|---|---|
| Size | 12 px high, or 8 px inside a table. |
| Track and fill | `chart-track` at `border-radius-full`, filled with `color-primary` or a chart role. |
| Label and value | In a bar list they stand above the bar, the value at the right. |
| Scale | In a bar list the largest value fills the track. |
| No value | The entry shows a badge, such as "Not updated", in place of the value. Its track stays empty. |
| Accessible form | A progress bar has `role="img"` and a name with its percentage. |

## Charts

```meta
related: [.devbook/design/color-scheme.md#chart-roles, .devbook/design/accessibility.md#amount-announcements, .devbook/design/component-libraries.md#recommendation]
demo: [.devbook/design/finance-app.demo.html#overview/split, .devbook/design/finance-app.demo.html#overview/room-chart, .devbook/design/finance-app.demo.html#cashflow/in-vs-out, .devbook/design/finance-app.demo.html#inflation/index-chart, .devbook/design/finance-app.demo.html#debts/forecast, .devbook/design/finance-app.demo.html#investments/growth]
```

| Chart | Shows | Form |
|---|---|---|
| Part-to-whole bar | What an amount is made of | One bar, 28 px high, `border-radius-md`, with 2 px gaps |
| Columns | One value per month or year | 180 px high, `border-radius-sm` tops, on a `chart-axis` baseline |
| Paired columns | Two values per year side by side | 240 px high, with the year and the difference below each pair |
| Line chart | A course over years, or scenarios | At most 300 px high, `chart-grid` lines, on a `chart-axis` baseline |

**Every chart**

| Rule | Requirement |
|---|---|
| Heading and legend | The card has an H2. The legend stands in the card's head, or below a part-to-whole bar. |
| Swatch | 10 px square with a 3 px radius. A dashed line has a dashed swatch. |
| Accessible form | `role="img"` with one sentence that states the finding. |
| Figures | The same figures MUST stand in text or a table, per `color-scheme.md#chart-roles`. |
| Narrow card | The chart scrolls inside its card, as a data table does. |

**Columns and lines**

| Rule | Requirement |
|---|---|
| Current month | A `chart-ink` outline at `border-width-2`, and its label in `font-weight-semibold`. |
| Forecast column | The lighter `chart-forecast`. |
| Unknown column | No fill, and a dashed `color-border` outline at `border-width-2`. |
| Main line | 3.5 px wide. Other lines are 2.5 to 3 px. |
| Reference line | Dashed. |
| Line end | The last value stands beside the end of the line. |
| Marked point | A dot with a label, such as "Debt-free". |
| Range | A fill between the low and the high line, at 18% of the line's colour. |
| Estimated years | A tinted band with the word "estimated". |

**Text in a chart**

| Rule | Requirement |
|---|---|
| Size | At least `font-size-xs` at every size the chart is drawn. |
| Month and year labels | Under an axis they take `font-family-base`. |
| Amounts | `font-family-mono`. |
| Colour | `chart-ink`, `chart-ink-muted`, or the series colour when that reaches 4.5:1. |
| Label of an orange series | `color-warning-text`. |
| Label of a light ramp step | `chart-ink-muted`. |

**The chart-text gap.** The demo sets the text of its line charts at 11 px and scales it with
the drawing. It renders between about 9 and 12 px, so it falls short of the size rule.

## Timeline of Dates

```meta
related: [.devbook/domain/finance/features.subscriptions.md#subscriptions]
demo: [.devbook/design/finance-app.demo.html#subscriptions/timeline]
```

A timeline shows the end dates of contracts in one row, in date order.

| Rule | Requirement |
|---|---|
| Entry | The date in `font-family-mono`, with the name below it, both at `font-size-sm`. |
| Width | An entry is at least 120 px wide. The row scrolls inside its card. |
| Past | `color-text-secondary`. |
| Today | A `chart-ink` mark at `border-width-2` and `font-weight-semibold`. |
| Accessible form | An ordered list. |

## Steps

```meta
demo: [.devbook/design/finance-app.demo.html#debts/snowball]
```

Steps show the stages of a plan in order, such as how the snowball rolls from loan to loan.

| Rule | Requirement |
|---|---|
| Box | `color-background-step`, `color-divider` edge, `border-radius-md`, `spacing-md` padding. |
| Text | The period as a **Label**, what happens in `font-weight-bold`, and a detail at `font-size-sm`. |
| Final step | `color-primary-subtle` with a `chart-ramp-3` edge. |
| Layout | Columns of at least 200 px, which wrap. |
| Accessible form | An ordered list. |

## Empty State

```meta
related: [.devbook/design/interaction-guidelines.md#empty-states]
demo: [.devbook/design/finance-app.demo.html#overview/empty?flags=first-run, .devbook/design/finance-app.demo.html#energy/usage-empty]
```

| Form | Where | Look |
|---|---|---|
| Full | A page without any data, such as on first use | A card, an `icon-xl` icon, an H2, a sentence, a primary and a secondary button |
| Inline | A part of a card whose data is still to come | A dashed `color-border` edge, an `icon-lg` icon, a bold title, a sentence, a button |

Both are centred. The icon and the sentence take `color-text-secondary`. When to show one,
and its wording, is in `interaction-guidelines.md#empty-states`.
