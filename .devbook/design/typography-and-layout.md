# Typography and Layout

```meta
related: [.devbook/design/color-scheme.md, .devbook/design/design-principles.md#low-chrome-content-first, .devbook/design/accessibility.md]
```

> This file declares every token value that is not a colour, and says how amounts of money are
> set. It is adapted from Backlog's `typography-and-layout.md`, which drew on the JSdotNet design
> style guide, and brought in line with the Finance App Design named in `README.md#provenance`.
> Colour values live in `color-scheme.md`, and every other file references token names.

## Font Families

```meta
```

| Token | Value | Usage |
|---|---|---|
| `font-family-base` | `'Hanken Grotesk', 'Segoe UI Variable', 'Segoe UI', sans-serif` | Body text, labels, inputs, buttons |
| `font-family-heading` | `'Hanken Grotesk', 'Segoe UI Variable', 'Segoe UI', sans-serif` | Headings and display text |
| `font-family-mono` | `'IBM Plex Mono', 'Cascadia Mono', Consolas, monospace` | Amounts, dates, and every other figure, except month and year labels under a chart axis; raw data views |

Rules:

- Every family MUST end in a Windows system fallback, so text stays legible if a bundled
  font fails to load. Finance runs on Windows only, so the fallbacks name Windows fonts
  rather than Backlog's cross-platform chain.
- The fonts MUST ship as `woff2` files in the UI library's own `wwwroot`, loaded with
  `@font-face`. Finance is local-first, so a web font service is not an option. Backlog
  declared its fonts and never loaded them; Finance MUST NOT repeat that.
- Hanken Grotesk and IBM Plex Mono are both bundled at weights 400, 500, 600, and 700. Totals
  and highlighted rows set amounts at 600 and 700, and a weight that is not bundled would be
  drawn as a false bold.
- Headings keep their own token, with the base value, so a later display face changes one
  token and no component.
- IBM Plex Mono is the amount font: every digit has one width, so columns of figures line
  up. See `#amounts`.
- The Finance App Design replaced Backlog's Inter, Poppins, and Fira Code.

## Type Scale

```meta
related: [.devbook/design/accessibility.md#target-sizes-and-text]
```

The type scale is modular, on a 16 px (1 rem) base. The WebView2 UI sets sizes in `rem`.
Product code MUST NOT use a size outside this scale. The Finance App Design's fourteen sizes all fall on it or within
one step of it; `#finance-app-design-mapping` lists where each one lands. A calculator's result is
a normal key figure, with no size of its own.

| Token | rem | px | Usage |
|---|---|---|---|
| `font-size-xs` | `0.75rem` | 12 | Labels, table headers, badges, text in a chart |
| `font-size-sm` | `0.875rem` | 14 | Secondary body, table cells, buttons, field labels, metadata lines, a unit after a key figure |
| `font-size-base` | `1rem` | 16 | Body text, inputs |
| `font-size-lg` | `1.125rem` | 18 | Card and section headings |
| `font-size-xl` | `1.25rem` | 20 | The product name in the navigation |
| `font-size-2xl` | `1.5rem` | 24 | A figure on a summary tile or a goal card |
| `font-size-3xl` | `1.875rem` | 30 | A key figure: an amount, a count, a year, or a percentage |
| `font-size-4xl` | `2.25rem` | 36 | The page title |

Backlog's `font-size-2xs` (10 px) is not carried over. It existed only for Backlog's DEV and
BETA flags.

### Weights, Line Heights, Letter Spacing

```meta
```

| Weight token | Value | Line-height token | Value | Letter-spacing token | Value |
|---|---|---|---|---|---|
| `font-weight-normal` | 400 | `line-height-tight` | 1.25 | `letter-spacing-tight` | -0.025em |
| `font-weight-medium` | 500 | `line-height-normal` | 1.5 | `letter-spacing-normal` | 0 |
| `font-weight-semibold` | 600 | | | `letter-spacing-wide` | 0.05em |
| `font-weight-bold` | 700 | | | | |

Rules:

- Running text MUST NOT go below `font-size-sm` (14 px).
- `font-size-xs` (12 px) is only for labels, table headers, badges, and text in a chart.
- Use `font-weight-semibold` (600) for emphasis in body text. `font-weight-bold` is for
  headings, a highlighted row, and the title of an alert or a step.
- Body text uses `line-height-normal`. Headings and figures use `line-height-tight`.

### Heading Defaults

```meta
```

| Element | Size | Weight | Line height | Letter spacing | Family |
|---|---|---|---|---|---|
| H1, the page title | `font-size-4xl` | `font-weight-bold` | `line-height-tight` | `letter-spacing-tight` | `font-family-heading` |
| H2, a card or section heading | `font-size-lg` | `font-weight-bold` | `line-height-tight` | `letter-spacing-normal` | `font-family-heading` |
| H3 | `font-size-base` | `font-weight-semibold` | `line-height-tight` | `letter-spacing-normal` | `font-family-heading` |
| Label | `font-size-xs`, upper case | `font-weight-semibold` | `line-height-normal` | `letter-spacing-wide` | `font-family-base` |
| Field label | `font-size-sm`, sentence case | `font-weight-semibold` | `line-height-normal` | `letter-spacing-normal` | `font-family-base` |
| Key figure | `font-size-3xl` | `font-weight-medium` | `line-height-tight` | `letter-spacing-normal` | `font-family-mono` |
| Body | `font-size-base` | `font-weight-normal` | `line-height-normal` | `letter-spacing-normal` | `font-family-base` |
| Small | `font-size-sm` | `font-weight-normal` | `line-height-normal` | `letter-spacing-normal` | `font-family-base` |
| Mono | `font-size-sm` | `font-weight-normal` | `line-height-normal` | `letter-spacing-normal` | `font-family-mono` |

The ramp is compact, as the Finance App Design draws it. A page has one title, and below it
every card and section heading is `font-size-lg`, a goal card's included. A **Label** sits above
a figure or a page title, in `color-text-secondary`, and table headers take the same style. A
**Field label** sits above a form field, in `color-text-primary`. A screen MUST NOT go deeper
than H3.

## Amounts

```meta
related: [.devbook/design/design-principles.md#exact-amounts, .devbook/design/color-scheme.md#amount-tokens, .devbook/design/accessibility.md#amount-announcements]
```

Every amount of money in Finance is set the same way, by one formatter in the UI library.

| Token | Value | Usage |
|---|---|---|
| `font-variant-amount` | `tabular-nums lining-nums` | Every amount, everywhere |

| Rule | Requirement |
|---|---|
| Tabular figures | An amount MUST use `font-family-mono` with `font-variant-amount`, so every digit has the same width and columns line up. |
| Two decimals | An amount MUST show two decimals, including `,00`, except in the forms this table names. |
| Rounded | A rounded amount has one decimal, a comma, and `k`: `€ 26,4k`. Where it may stand is in `design-principles.md#exact-amounts`. |
| Right-aligned | Amounts in a column or a list MUST be right-aligned, so the decimal separators line up. |
| Signed | An amount MUST print its sign where money in and money out stand together. |
| Change | A change, such as a gain or a fall since last year, MUST print its sign. |
| Unsigned | An amount MAY leave out its sign where its label names the direction, such as Fixed costs or Per month. |
| Sign first | The sign stands before the currency symbol. |
| Sign characters | The sign is `+` for money in and `−` (U+2212 MINUS SIGN) for money out. |
| Forbidden forms | An amount MUST NOT use the hyphen-minus `-` or accounting brackets. |
| Zero | Zero has no sign. |
| Currency symbol | The amount MUST show `€` in text, in a figure, and in a table cell. |
| Form field | A form field shows no `€`. Its label names the amount. |
| Whole euros | A published limit or a round amount in a sentence MAY leave out the decimals: `€ 45.000`. |
| Other currency | An amount in another currency shows its own symbol: a crypto target price is `$ 150.000`. |
| Currency column | In a column where every value is in euros, the symbol MAY move to the header. |
| Never truncated | An amount MUST NOT be truncated or wrapped. The label beside it gives up room first. |
| Colour | Colour follows `color-scheme.md#amount-tokens`, and it never replaces the sign or the label. |
| Headline figure | A key figure is set as **Key figure** in `#heading-defaults`, `font-size-3xl` and `font-weight-medium`. |
| Secondary figure | A summary tile and a goal card set their figure at `font-size-2xl`. |
| Headline rules | A key figure keeps every rule above. |

Money in and money out stand together in a month table, a balance sheet, a ledger, and a
calculation, so amounts print their sign there. The year view of cost categories does not need
it, because each row's label names its direction.

The formatter writes the sign, then the amount as the culture formats a positive currency
value. Under the Dutch culture (`nl-NL`) that gives these forms:

| Value | Shown |
|---|---|
| Money in, 1234.56 | `+€ 1.234,56` |
| Money out, 1234.56 | `−€ 1.234,56` |
| Zero | `€ 0,00` |
| A balance, or a direction the label names | `€ 1.234,56` |

`[TODO: clarify]` Whether amounts follow the Windows display culture, or Finance fixes `nl-NL`.
Following Windows is the default until the user decides. All amounts are in euros except a
crypto [target price](../domain/finance/domain.crypto-holding.md), which carries its own
currency.

### Other Figures

```meta
```

These forms hold wherever the figure stands. In a table column and a key figure it uses
`font-family-mono`.

| Figure | Form |
|---|---|
| Percentage | `49,5%`, without a space |
| Change in percent | `+4,8%` or `−32%`, always signed, with `−` as U+2212 |
| Multiple | `3,0×` |
| Quantity | The number, a space, and the unit: `310 m³` |
| Amount per period | The amount and `/mo` or `/yr`: `€ 599,62/mo` |
| Estimate | `≈` before the amount |
| Date | `31 Dec 2026`, or `Mar 2029` when only the month matters |
| No value | An em dash, `—` |

## Spacing Scale

```meta
```

The scale has a 4 px (0.25 rem) base and a geometric progression. Always use a scale token.
Product code MUST NOT use one-off values such as `13px`. The only exceptions are the sizes
`components.md` declares for one component.

| Token | rem | px | Common usage |
|---|---|---|---|
| `spacing-0` | 0 | 0 | Explicit zero |
| `spacing-xs` | 0.25rem | 4 | Icon-to-label gap, label-to-value gap, the gap between tabs |
| `spacing-sm` | 0.5rem | 8 | Padding above and below a table cell, inline gaps, legend gaps, toast gap |
| `spacing-ms` | 0.75rem | 12 | Padding beside a table cell or navigation link, gaps inside a card |
| `spacing-md` | 1rem | 16 | Button and tab padding, the gutter between cards, form field spacing, page padding in a narrow window |
| `spacing-lg` | 1.5rem | 24 | Card padding, the gap between page sections |
| `spacing-xl` | 2rem | 32 | Page padding |
| `spacing-2xl` | 3rem | 48 | Page padding at the bottom |

## Density

```meta
related: [.devbook/design/design-principles.md#low-chrome-content-first]
```

Default to a **comfortable but compact** density.

| Rule | Requirement |
|---|---|
| Component padding | `spacing-lg` in a card or a dialog, `spacing-ms` or `spacing-md` in a smaller component. |
| List and table rows | Rows use `spacing-sm` above and below, and are at least 38 px high. |
| Control height | Buttons, inputs, navigation links, tabs, segmented controls, and chips are at least 44 px high. |
| Editing row | A field in an editing row is 36 px high. |
| Text link | A link inside a row or a sentence keeps the height of its text line. |
| Line length | Running text SHOULD stay within about 72 to 90 characters per line. |
| No cramped controls | Controls MUST keep their minimum target size at compact density. |

- **Text link:** Rows of 38 px keep links 24 px apart, as `accessibility.md#target-sizes-and-text` asks.
- **Control height:** The boards draw navigation links at 40 px, chips at 36 px, and one segmented control at 40 px. Finance raises each to 44 px.

## Layout Grid and Breakpoints

```meta
related: [.devbook/design/components.md#navigation-sidebar, .devbook/design/components.md#tabs, .devbook/domain/finance/features.overview.md#summary-tiles]
demo: [.devbook/design/finance-app.demo.html#overview, .devbook/design/finance-app.demo.html#flow, .devbook/design/finance-app.demo.html#investments]
```

A sidebar stands beside one page. The sidebar links to Overview, Monthly, Wealth, and
Planning, and tabs on the page lead to the screens of a group. Both are in
`components.md#navigation-sidebar` and `components.md#tabs`.

| Part | Value |
|---|---|
| Sidebar | 248 px wide |
| Page | At most 1280 px wide, centred in the space beside the sidebar |
| Page padding | `spacing-xl`, with `spacing-2xl` at the bottom |
| Gap between page sections | `spacing-lg` |
| Gap between cards | `spacing-md` |

Columns share the width equally and wrap when one would fall below its minimum.

| Columns of | Minimum width |
|---|---|
| Key figures and summary tiles | 210 px |
| Two cards side by side | 380 px |
| Goal cards | 280 px |
| Legend entries | 220 px |
| Form fields, steps | 200 px |

Up to three short number fields of one fieldset MAY share a row in a side card below that
width, per `components.md#form-fields`.

A main card with a side card takes two thirds and one third, and the side is at least 280 px.

**One breakpoint, at 760 px:**

| Measured on | At 760 px and below |
|---|---|
| The page area | Page padding drops to `spacing-md`, and a main and side card stack. |
| The window | The sidebar becomes a bar above the page. |

| Rule | Requirement |
|---|---|
| Reflow | Every feature MUST stay usable at any width and at 200% zoom, per `accessibility.md#target-sizes-and-text`. |
| Wide content | A wide table or chart scrolls inside its own card. The page itself MUST NOT scroll sideways. |
| Widths to check | A screen is reviewed at full width, at 834 px, and at 390 px. |

**The sideways-scroll gap.** The demo itself still scrolls sideways on a few screens, such as
Income & expenses at 834 px. That is a limit of the prototype, not the design.

`[TODO: clarify]` The minimum window size Finance enforces.

## Border Radius and Width

```meta
```

| Radius token | Value | Usage | Width token | Value |
|---|---|---|---|---|
| `border-radius-none` | 0 | Tables | `border-width` | 1px (default) |
| `border-radius-sm` | 0.25rem (4px) | Column tops in a chart | `border-width-2` | 2px (focus ring, current tab, current or unknown column) |
| `border-radius-md` | 0.5rem (8px) | Inputs, buttons, navigation links, segmented controls, step boxes, alerts | `border-width-4` | 4px (stripe of an alert or a selected row) |
| `border-radius-lg` | 1rem (16px) | Cards, dialogs | | |
| `border-radius-full` | 9999px | Badges, chips, progress bars | | |

Interactive controls use `border-radius-md`, except filter chips.

## Shadows and Elevation

```meta
related: [.devbook/design/color-scheme.md#elevation-by-color]
```

Cards are flat, per `color-scheme.md#elevation-by-color`. A shadow marks only a surface that
floats above the page, and takes these values as written.

| Token | Value | Usage |
|---|---|---|
| `shadow-none` | none | Flat surfaces |
| `shadow-md` | 0 4px 6px rgba(0,0,0,0.10) | A dragged row or card while it moves |
| `shadow-xl` | 0 20px 25px rgba(0,0,0,0.20) | Dialogs, popovers, dropdowns, drawers, toasts |

Inputs and chips are flat. A pressed control changes colour and takes no inset shadow.

### Z-Index Scale

```meta
```

| Token | Value | Layer |
|---|---|---|
| `z-index-base` | 0 | Document flow |
| `z-index-raised` | 10 | Navigation sidebar, sticky table headers |
| `z-index-dropdown` | 100 | Dropdown menus, popovers |
| `z-index-overlay` | 200 | Side drawers, slide-over panels |
| `z-index-modal` | 300 | Modal dialogs |
| `z-index-toast` | 400 | Toasts |
| `z-index-tooltip` | 500 | Tooltips (always on top) |

Product code MUST NOT use arbitrary z-index values such as `9999`. Use only the scale.

## Motion Tokens

```meta
related: [.devbook/design/interaction-guidelines.md#motion-and-reduced-motion]
```

Which interaction takes which token is in
`interaction-guidelines.md#motion-and-reduced-motion`.

| Duration token | Value | Easing token | Value |
|---|---|---|---|
| `transition-instant` | 0ms | `ease-linear` | linear |
| `transition-fast` | 150ms | `ease-in` | cubic-bezier(0.4,0,1,1) |
| `transition-base` | 250ms | `ease-out` | cubic-bezier(0,0,0.2,1) |
| `transition-slow` | 350ms | `ease-in-out` | cubic-bezier(0.4,0,0.2,1) |
| `transition-page` | 500ms | `ease-bounce` | cubic-bezier(0.34,1.56,0.64,1) |

## Iconography

```meta
related: [.devbook/design/accessibility.md#iconography-accessibility, .devbook/design/color-scheme.md#app-icon]
```

The icon library is **Lucide**: outline icons with a 2 px stroke on a 24 × 24 grid. A
substitute is allowed only if it is a stroke-based SVG at about 2 px weight, added to a
project-local registry. The app icon is not part of this set. It is specified in
`color-scheme.md#app-icon`.

| Token | Size | Usage |
|---|---|---|
| `icon-sm` | 16px | Save state, title of a danger alert, field error, refresh spinner |
| `icon-md` | 20px | Drag handle, dismiss control of a toast |
| `icon-lg` | 32px | Inline empty state |
| `icon-xl` | 48px | Full empty state |

Rules:

- **An icon marks a state, not a command.** Buttons, navigation links, tabs, and badges have no
  icon. The drag handle and a toast's dismiss control are the exceptions.
- `↗` and `▲` are text glyphs, not icons. Each is `aria-hidden`, and hidden text beside it says
  what it means.

- Icons inherit colour through `currentColor`. Product code MUST NOT hard-code `fill` or
  `stroke`. The default icon colour is `color-text-primary`, and supporting icons use
  `color-text-secondary`.
- Size icons with explicit width and height, never with `font-size`.
- An icon MUST meet 3:1 contrast against its background and MUST NOT be the only carrier of
  meaning. See `accessibility.md#iconography-accessibility`.
- An icon-only control needs an accessible name and a target of at least 44 × 44 px.
- Standard icons: `check-circle` (success), `alert-triangle` (warning), `x-circle` (error),
  `info` (info), `loader-2` (loading), `grip-vertical` (drag handle).
- The icons MUST be bundled with the UI library, not fetched at run time.

## Metadata Lines

```meta
related: [.devbook/design/color-scheme.md#badge-and-chip-tones, .devbook/design/accessibility.md#iconography-accessibility]
```

A metadata line is the run of small facts set beside or under a title, such as a date, a
count, or a tag. It is one pattern wherever it appears.

| Rule | Requirement |
|---|---|
| Size | A metadata line is set at `font-size-sm` in `color-text-secondary`. It MUST NOT compete with its title. |
| Separator | A middle dot with a space on each side, ` · `, stands between two facts. |
| Order | Facts follow what a reader asks first. |
| Emphasis | A fact that makes the item urgent MAY take `color-text-primary`. |
| Emphasis limit | A line MAY bring at most two facts forward. |
| Glyphs | A glyph decorates the words and never replaces them. |
| Glyph accessibility | The glyph is `aria-hidden`, and its meaning is in text or a visually hidden span. |
| Absent facts | An absent fact is left out, never shown as a placeholder or a dash. A table cell does show a dash. |
| Tags | A tag is a badge, set smaller than the title. |
| Truncation | The metadata line gives up room before the title. |
| Truncated text | Truncated text MUST stay in the DOM, so a screen reader still reads it. |
| Amounts | An amount on a metadata line keeps every rule in `#amounts`. |
| Amount truncation | An amount is never the part that gets truncated. |

- **Order:** Put what the item belongs to first, then how far along it is, then when it happens.

## Finance App Design Mapping

```meta
related: [.devbook/design/README.md#provenance, .devbook/design/color-scheme.md#finance-app-design-mapping]
```

This section maps every value the eleven boards of the Finance App Design use to the
token it lands on. Where a board and the demo differ, the demo wins and its token is listed.
The section covers:

- Font family.
- Font size.
- Weight.
- Letter spacing.
- Line height.
- Spacing step.
- Radius.

Colours are mapped in `color-scheme.md#finance-app-design-mapping`.

A board value within one step of a token maps to the nearest token. A step is the gap
between the two tokens either side of it. A value halfway between two tokens takes the
larger for a font size, so no text drops below a minimum. It takes the smaller for spacing
and radius, to keep the density compact. Spacing never rounds to zero. Twelve pixels of spacing,
used on almost every board, is the one value that got a token of its own: `spacing-ms`.

**Font families**

| Board value | Token |
|---|---|
| `'Hanken Grotesk', system-ui, sans-serif` | `font-family-base` and `font-family-heading` |
| `'IBM Plex Mono', monospace` | `font-family-mono` |

The boards' `system-ui` fallback becomes the Windows chain in `#font-families`.

**Font sizes**

| Board px | Where | Token | px |
|---|---|---|---|
| 12 | Labels, table headers, pills, chart axis letters | `font-size-xs` | 12 |
| 13 | The line under a key figure, a legend, a field label | `font-size-sm` | 14 |
| 14 | Navigation links, buttons, table cells | `font-size-sm` | 14 |
| 15 | Inputs | `font-size-base` | 16 |
| 15 | List rows | `font-size-sm` | 14 |
| 16 | A unit after a key figure | `font-size-sm` | 14 |
| 17 | A goal's amount | `font-size-2xl` | 24 |
| 18 | Card and section headings | `font-size-lg` | 18 |
| 19 | The product name in the navigation | `font-size-xl` | 20 |
| 24 | A secondary key figure | `font-size-2xl` | 24 |
| 26 | A goal's progress figure | `font-size-2xl` | 24 |
| 28 | A key figure | `font-size-3xl` | 30 |
| 30 | A key figure on the overview | `font-size-3xl` | 30 |
| 34 | The page title | `font-size-4xl` | 36 |
| 44 | The net salary on the calculator | `font-size-3xl` | 30 |

**Weights, letter spacing, line height**

| Board value | Token | Value |
|---|---|---|
| `font-weight: 500` | `font-weight-medium` | 500 |
| `font-weight: 600` | `font-weight-semibold` | 600 |
| `font-weight: 700` | `font-weight-bold` | 700 |
| `letter-spacing: -0.02em`, the page title | `letter-spacing-tight` | -0.025em |
| `letter-spacing: -0.01em`, the product name | `letter-spacing-normal` | 0 |
| `letter-spacing: .05em`, table headers | `letter-spacing-wide` | 0.05em |
| `letter-spacing: .06em`, labels | `letter-spacing-wide` | 0.05em |
| `line-height: 1.5` | `line-height-normal` | 1.5 |

**Spacing**

The boards' padding, margin, and gap values.

| Board px | Token | px |
|---|---|---|
| 2, 3, 4, 6 | `spacing-xs` | 4 |
| 8, 10 | `spacing-sm` | 8 |
| 11, 12, 14 | `spacing-ms` | 12 |
| 16, 18, 20 | `spacing-md` | 16 |
| 22, 24, 28 | `spacing-lg` | 24 |
| 32, 40 | `spacing-xl` | 32 |
| 48 | `spacing-2xl` | 48 |

**Radius**

| Board px | Where | Token | px |
|---|---|---|---|
| 3 | Legend swatches | none; a size of `components.md#charts` | 3 |
| 4 | Bar tops | `border-radius-sm` | 4 |
| 6 | Bar tops | `border-radius-sm` | 4 |
| 6, 7 | Progress bars | `border-radius-full` | 9999 |
| 8 | Navigation links, the split bar | `border-radius-md` | 8 |
| 10 | Buttons, inputs, segmented controls, panels | `border-radius-md` | 8 |
| 12 | Step boxes | `border-radius-md` | 8 |
| 14 | Cards | `border-radius-lg` | 16 |
| 999 | Pills, chips | `border-radius-full` | 9999 |
