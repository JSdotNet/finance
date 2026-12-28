# Color Scheme

```meta
related: [.devbook/design/design-principles.md#one-light-theme, .devbook/design/accessibility.md#contrast]
```

> Finance has one light theme, the Finance App Design's, so every token has exactly one value.
> This file is the single source of token values. Every other file in `.devbook/design/` and
> all product code reference token names only.

## Provenance

```meta
```

- **Source.** The Finance App Design, the artifact named in `README.md#provenance`. Its eleven
  boards are the look, and the demo in `README.md#provenance` draws them. The demo leads over
  this folder and over the boards.
- **What changed.** Until then this file held Backlog's dark palette, with the boards'
  colours translated onto it by role. The palette is now the boards' own values. Every
  board colour has a token, listed in `#finance-app-design-mapping`.
- **What stayed.** The token names, the amount tokens, the six badge tones, the chart roles,
  every contrast threshold, and the app icon.
- **How the ratios were measured.** Every ratio in this file is computed with the WCAG 2.2
  relative-luminance formula from the hex values below.

## Brand Ramp

```meta
related: [.devbook/design/color-scheme.md#app-icon]
```

The app icon's money green is one hue, 148°, in eleven steps. The UI primary is the boards'
deep teal-green, `#0E5E50`, not a step of this ramp; the ramp serves the icon only.

| Token | Value | HSL | vs `#FFFFFF` |
|---|---|---|---|
| `color-green-50` | `#F0F9F4` | 147°, 43%, 96% | 1.07:1 |
| `color-green-100` | `#DAF1E5` | 149°, 45%, 90% | 1.19:1 |
| `color-green-200` | `#B5E3CA` | 147°, 45%, 80% | 1.42:1 |
| `color-green-300` | `#88D3AB` | 148°, 46%, 68% | 1.76:1 |
| `color-green-400` | `#59C58B` | 148°, 48%, 56% | 2.15:1 |
| `color-green-500` | `#26975B` | 148°, 60%, 37% | 3.71:1 |
| `color-green-600` | `#197B47` | 148°, 66%, 29% | 5.30:1 |
| `color-green-700` | `#15663B` | 148°, 66%, 24% | 7.01:1 |
| `color-green-800` | `#10502E` | 148°, 67%, 19% | 9.51:1 |
| `color-green-900` | `#0C3B22` | 148°, 66%, 14% | 12.62:1 |
| `color-green-950` | `#082616` | 148°, 65%, 9% | 16.16:1 |

`color-green-600` is the icon tile, deep enough to carry a white glyph. See `#app-icon`. A
component MUST NOT reference a ramp token.

## Palette

```meta
related: [.devbook/design/design-principles.md#one-light-theme]
```

These and the chart values in `#chart-roles` are the only colour values the product uses. The
app icon has its own, in `#brand-ramp`.

### Brand

```meta
```

| Token | Value | Usage |
|---|---|---|
| `color-primary` | `#0E5E50` | Primary button, link, underline of the current tab, progress fill |
| `color-primary-light` | `#0A463C` | A hovered primary button or link. Darker than the primary, because hover darkens on a light page |
| `color-primary-dark` | `#083A32` | A pressed primary button |
| `color-primary-subtle` | `#E3F1EC` | Tinted background: an editing row, a selected row, the final step of a plan |
| `color-secondary` | `#4A544F` | Secondary labels, the ink of a grey pill |

### Navigation

```meta
```

The sidebar is the one dark area. Outside it, only a selected segment or chip uses these
tokens.

| Token | Value | Usage |
|---|---|---|
| `color-nav-background` | `#0F1F1A` | The navigation sidebar; a selected segment or chip |
| `color-nav-hover` | `#1B3029` | A hovered navigation link |
| `color-nav-text` | `#C9D4CE` | Navigation link text |
| `color-nav-text-strong` | `#FFFFFF` | The product name, a hovered link, text on a selected segment or chip |
| `color-nav-active` | `#E3F1EC` | The active navigation link's fill, and the focus ring in the sidebar and on a selected segment |
| `color-nav-text-active` | `#0F1F1A` | The active navigation link's text |

### Semantic

```meta
```

Semantic colours are **surfaces first**. An alert is painted in the surface token, and its
text is `color-text-primary`. The matching `-text` token draws its stripe. The four `-text`
tokens are also the foregrounds for a figure, an icon, or an outline. They are never painted
as a background. A failed save state is a small mark, so it takes `color-pill-red` and its ink.

| Token | Value | Usage |
|---|---|---|
| `color-success` | `#E3F1EC` | Success alert |
| `color-success-text` | `#12784A` | A change for the better, money coming in, good news (see `#amount-tokens`) |
| `color-warning` | `#FDEBDD` | Warning alert |
| `color-warning-text` | `#B4490F` | What needs attention without being a fault (see `#amount-tokens`) |
| `color-error` | `#FBE4E2` | Danger alert, validation summaries |
| `color-error-text` | `#B42318` | A loss, error text and icons, invalid input outlines, a destructive quiet button |
| `color-info` | `#F1F5FC` | Info alert, the highlighted row of a table |
| `color-info-text` | `#2457C5` | The financial room, a figure the page points out, and the stripe of an info alert |

### Neutral and Text

```meta
```

| Token | Value | Usage |
|---|---|---|
| `color-text-primary` | `#15201C` | Body text, headings, values |
| `color-text-secondary` | `#5B6660` | Muted text, labels, table headers |
| `color-text-disabled` | `#8A948E` | Disabled controls only |
| `color-text-inverse` | `#FFFFFF` | Text and icons on a `color-primary` fill |
| `color-text-link` | `#0E5E50` | Links. The same value as `color-primary` |

### Background and Surface

```meta
```

| Token | Value | Usage |
|---|---|---|
| `color-background` | `#F4F5F2` | Page background (ground), a group row in a table |
| `color-background-alt` | `#FFFFFF` | Card, input, button, and segmented-control surface |
| `color-background-raised` | `#FFFFFF` | Dialog, popover, dropdown; lifted by `shadow-xl`, not by colour |
| `color-background-hover` | `#EEF0EC` | A hovered row, button, or chip on a card |
| `color-background-step` | `#FAFBF9` | A step box set into a card |
| `color-background-overlay` | `rgba(21,32,28,0.45)` | Modal backdrop |

### Border

```meta
```

| Token | Value | Usage |
|---|---|---|
| `color-border` | `#CBD2CC` | Dialog edge, a dashed placeholder. It MUST NOT be the edge of a control |
| `color-border-control` | `#7A857F` | Button, input, chip, and segmented-control edge |
| `color-border-strong` | `#8A948E` | Emphasized borders, a neutral chart mark |
| `color-border-focus` | `#0E5E50` | Keyboard focus ring. The same value as `color-primary` |
| `color-divider` | `#E2E5E0` | Card edge, table header rule, chart gridlines |
| `color-divider-subtle` | `#EEF0EC` | Table row rule |

## Why These Values

```meta
related: [.devbook/design/accessibility.md#contrast]
```

**The design leads.** Each value is the boards' own. Where a value and an accessibility
threshold disagree, `#contrast-rules` records the gap instead of changing the look.

**Neutrals lean green.** The ground, the muted text, and the edges carry a faint green, so the
page reads as one family with the primary and the sidebar.

**One dark surface.** The sidebar is the only dark area, and it has its own tokens so no
light-surface rule has to bend for it. A selected segment or chip borrows its fill. The focus
ring there and in the sidebar is `color-nav-active`, because the primary measures 2.22:1 on
`color-nav-background`. A chip keeps `color-border-focus`, because its ring stands on the card.

**Success and primary share a surface.** `color-success` and `color-primary-subtle` are the
same `#E3F1EC`, as on the boards. They stay apart by their foregrounds. `color-success-text`
is a yellower green than the primary, a success message carries the `check-circle` icon and a
word, and the primary never means "succeeded".

**Hover darkens.** On a light page a lighter hover would vanish into the card, so
`color-primary-light`, the hover token, is darker than the primary. The name is kept so
product code does not change.

## Amount Tokens

```meta
related: [.devbook/design/design-principles.md#exact-amounts, .devbook/design/typography-and-layout.md#amounts]
```

An amount's colour says which way the money moves, and a change's colour says which way it
went. Each token is a reference to a palette token, so it adds no new colour.

| Token | Value | Used for |
|---|---|---|
| `color-amount-positive` | `color-success-text` | Money coming in, written with a `+` sign |
| `color-amount-negative` | `color-text-primary` | Money going out, with or without a `−` sign (U+2212) |
| `color-amount-flagged` | `color-error-text` | A loss the product flags, per the rules below |
| `color-change-better` | `color-success-text` | A change for the better: income up, debt down, a real raise |
| `color-change-worse` | `color-error-text` | A change for the worse: a loss, a raise below inflation |

Rules:

- **The sign or the label carries the meaning.** When an amount prints its sign is in
  `typography-and-layout.md#amounts`. A change always prints its own sign:
  `−€ 20.385,00 since Jan 2025` is debt down, so it is `color-change-better` although its sign
  is a minus. Colour is an addition, per `accessibility.md#contrast`.
- **Money going out is not red.** Most rows in a personal ledger are spending, so outgoing
  amounts stay in the body text colour.
- **Red is kept for losses.** These figures are red: a portfolio worth less than the year
  before, and a year whose raise stayed below inflation.
- **Orange asks for attention.** These figures take `color-warning-text`, not red: a rise above
  the [rise threshold](../domain/finance/context.md#rise-threshold), a gap to a target, an
  expired contract, a count of things that need action, and the net cost of the lease car.
- **Good news may be green without a sign**, such as a debt-free year brought forward.
- **A balance below zero is plain text.** A negative net worth prints its `−` and stays in
  `color-text-primary`.
- **No green or red surfaces.** An amount is coloured text on an ordinary surface.
- **Totals and balances** follow the same rule as single amounts.

## Badge and Chip Tones

```meta
related: [.devbook/design/components.md#badge, .devbook/domain/finance/domain.subscription.md#subscription-status]
```

A badge is a short value on a pill: a fill and an ink of its own, no edge, as on the boards.
Each family of badges maps its values onto one shared tone scale, so a reader learns the
scale once.

| Pill | Fill token | Fill | Ink token | Ink | Measured |
|---|---|---|---|---|---|
| green | `color-pill-green` | `#E3F1EC` | `color-pill-green-ink` | `#0E5E50` | 6.60:1 |
| orange | `color-pill-orange` | `#FDEBDD` | `color-pill-orange-ink` | `#8A3A0F` | 6.72:1 |
| red | `color-pill-red` | `#FBE4E2` | `color-pill-red-ink` | `#9A1C12` | 6.79:1 |
| blue | `color-pill-blue` | `#E6EDFA` | `color-pill-blue-ink` | `#1D4AA8` | 6.88:1 |
| grey | `color-pill-grey` | `#EEF0EC` | `color-pill-grey-ink` | `#4A544F` | 6.85:1 |
| purple | `color-pill-purple` | `#F1E8F7` | `color-pill-purple-ink` | `#6B2E8F` | 7.31:1 |

| Tone | Meaning | Values | Pill |
|---|---|---|---|
| `quiet` | Nothing has happened to it yet | Draft, Never, Not linked | grey |
| `live` | In progress, or open for the person to act on | Open, Switch window open, `103%`, `€ 228,20 assigned` | blue |
| `alert` | Wants attention, but is not a fault | Behind, To do, Monthly cancellable, a price jump, Not updated | orange |
| `fault` | Failed, blocked, or run out | Out of contract | red |
| `settled` | Finished, or running as it should | Active, In contract, Renews yearly, Booked, Closed, On track, Funded | green |
| `archived` | Out of force | Cancelled, Paid off | grey |

An **area pill** names a category, not a state, and takes the pill its area owns: Energy
orange, Pension green, Subscription blue, Debt purple. A new area takes a pill no other area
on the same screen uses.

Rules:

- A state badge MUST take its tone from the scale above.
- Every pill clears 4.5:1, because its text is small.
- Colour MUST NOT be the only carrier. Every badge prints its value as text, which also tells
  `quiet` and `archived` apart.

## Chart Roles

```meta
related: [.devbook/design/components.md#charts, .devbook/design/component-libraries.md#recommendation]
```

A chart sits on `color-background-alt`. Every ratio below is measured against it.

| Token | Value | Measured |
|---|---|---|
| `chart-surface` | `color-background-alt` | n/a |
| `chart-series` | `color-primary` | 7.68:1 |
| `chart-ramp-7` | `#0E5E50` | 7.68:1 |
| `chart-ramp-6` | `#3A8573` | 4.39:1 |
| `chart-ramp-5` | `#6BA898` | 2.73:1 |
| `chart-ramp-4` | `#9BC6B8` | 1.88:1 |
| `chart-ramp-3` | `#BDD9CF` | 1.50:1 |
| `chart-ramp-2` | `#D3E6DF` | 1.30:1 |
| `chart-ramp-1` | `#E2EEE9` | 1.19:1 |
| `chart-highlight` | `color-info-text` | 6.47:1 |
| `chart-forecast` | `#A9BFEA` | 1.85:1 |
| `chart-money-in` | `color-info-text` | 6.47:1 |
| `chart-money-out` | `#D9661F` | 3.58:1 |
| `chart-neutral` | `color-border-strong` | 3.13:1 |
| `chart-track` | `color-divider-subtle` | 1.15:1 |
| `chart-grid` | `color-divider` | 1.27:1 |
| `chart-axis` | `color-border` | 1.54:1 |
| `chart-ink` | `color-text-primary` | 16.73:1 |
| `chart-ink-muted` | `color-text-secondary` | 5.98:1 |

Rules:

- **A part-to-whole chart is green.** It uses the ordinal ramp, the largest part on the
  darkest step, `chart-ramp-7`. One part the chart is about, such as the financial room, MAY
  take `chart-highlight` instead, with its forecast months in `chart-forecast`. Segments are
  separated by a 2px gap. A chart with more parts than steps folds the smallest into "Other".
- **Money in is blue, money out is orange.** A chart comparing income with spending draws
  them as `chart-money-in` and `chart-money-out`, each with a legend label. The orange is a
  series colour, not the warning foreground: a rise above the threshold is still marked in
  `color-warning-text` with `▲` and a word.
- **The same pair shows electricity used and returned:** used is `chart-money-in`, returned is
  `chart-money-out`.
- **Orange marks the costly one.** Among neutral or green columns and bars, `chart-money-out`
  marks the peak year or the expensive option. It also draws the fixed-costs line. Green marks
  the person's own or cheaper option.
- **A line chart may carry several series** when each has a legend label and its own hue or
  dash. A reference line is dashed `chart-ink`, a schedule or "paid in" line dashed
  `chart-neutral`.
- **Growth scenarios have fixed colours.** Expected is `chart-series`, high is
  `chart-highlight`, paid in is dashed `chart-neutral`, and low is `chart-ramp-6`. The low
  line's amount is `chart-ink-muted`.
- **Text in a chart MUST reach 4.5:1.** Which colours it takes is in `components.md#charts`.
- **A neutral column**, such as a year that is not the subject or a "not updated" bar, takes
  `chart-neutral`. The one column the chart is about takes a hue.
- **A reference bar is muted ink.** When a list compares two bars, the reference bar, such as
  "Without car" or "Needed to keep pace", takes `chart-ink-muted`. The bar the page is about
  takes its hue.
- **Light steps are legend-backed.** Ramp steps 1 to 5 and `chart-forecast` sit below the 3:1
  a mark owes its surface. A chart using them MUST print every part's value beside its
  swatch, so the figure never depends on telling the steps apart.
- A chart MUST NOT be the only way to read its numbers. The same figures MUST be available as
  text or a table.

## Contrast Rules

```meta
related: [.devbook/design/accessibility.md#contrast]
```

WCAG 2.2 Level AA is the minimum. Primary body text targets AAA.

| Pairing | Minimum | Notes |
|---|---|---|
| `color-text-primary` on `color-background` | **7:1** (AAA target) | Content must be as legible as possible. |
| `color-text-secondary` on any surface | **4.5:1** | Supporting text and chrome. |
| Text on a semantic surface | **4.5:1** | Semantic surfaces are backgrounds. |
| The four `-text` foregrounds and `color-primary` as text | **4.5:1** | On the ground, a card, a step box, a hovered, editing, or highlighted row, and their own surface. |
| `color-text-inverse` on every primary state | **4.5:1** | Covers rest, hover, and pressed. |
| Navigation text on `color-nav-background` | **4.5:1** | The sidebar's own pairs. |
| Large text (24 px and up, or 18.66 px bold and up) | **3:1** | Headings only. |
| Text in a chart | **4.5:1** | It is small text on a card. |
| A chart line or mark vs the card | **3:1** | Light ramp steps are legend-backed, per `#chart-roles`. |
| A focus ring vs its adjacent surface | **3:1** | `color-border-focus` on light surfaces, `color-nav-active` in the sidebar and on a selected segment. |
| `color-border-control` vs adjacent surface | **3:1** | Non-text contrast for control boundaries. |

Rules:

- `color-text-disabled` is exempt. It signals that a control is unavailable.
- `color-divider` and `color-divider-subtle` are exempt, because they never identify a control.
- `chart-track`, `chart-grid`, and `chart-axis` are exempt, because they carry no figure.
- State MUST NOT be shown by colour alone. Pair colour with text, an icon, a sign, or shape.
- On a `color-primary` fill, label text uses `color-text-inverse`.

**The control edge is darker than the boards draw it.** Their `#CBD2CC` measures 1.54:1 on a
card, under the 3:1 WCAG 1.4.11 asks of a boundary that identifies a control. On 2026-12-28 the
user let the contrast rule win. `color-border-strong` is no substitute, because it measures
2.69:1 in an editing row.

## Measured Pairs

```meta
```

Every binding pair is measured below. One fails: `color-border-focus` on a selected segment,
which therefore takes `color-nav-active`.

| Pairing | Required | Measured |
|---|---|---|
| `color-text-primary` on `color-background` | 7:1 | **15.29:1** |
| `color-text-primary` on `color-background-alt` | 4.5:1 | **16.73:1** |
| `color-text-primary` on `color-background-hover` | 4.5:1 | **14.59:1** |
| `color-text-primary` on `color-primary-subtle` | 4.5:1 | **14.39:1** |
| `color-text-primary` on `color-background-step` | 4.5:1 | **16.12:1** |
| `color-text-secondary` on `color-background` | 4.5:1 | **5.46:1** |
| `color-text-secondary` on `color-background-alt` | 4.5:1 | **5.98:1** |
| `color-text-secondary` on `color-background-hover` | 4.5:1 | **5.21:1** |
| `color-text-secondary` on `color-background-step` | 4.5:1 | **5.76:1** |
| `color-text-secondary` on `color-primary-subtle` | 4.5:1 | **5.14:1** |
| `color-text-secondary` on `color-info` | 4.5:1 | **5.47:1** |
| `color-text-secondary` on `color-success` | 4.5:1 | **5.14:1** |
| `color-text-secondary` on `color-warning` | 4.5:1 | **5.15:1** |
| `color-text-secondary` on `color-error` | 4.5:1 | **4.92:1** |
| `color-secondary` on `color-background-alt` | 4.5:1 | **7.86:1** |
| `color-primary` on `color-background` | 4.5:1 | **7.01:1** |
| `color-primary` on `color-background-alt` | 4.5:1 | **7.68:1** |
| `color-primary` on `color-primary-subtle` | 4.5:1 | **6.60:1** |
| `color-primary` on `color-background-hover` | 4.5:1 | **6.69:1** |
| `color-primary` on `color-background-step` | 4.5:1 | **7.40:1** |
| `color-primary` on `color-info` | 4.5:1 | **7.02:1** |
| `color-primary` on `color-pill-red` | 4.5:1 | **6.32:1** |
| `color-primary-light` on `color-background-hover` | 4.5:1 | **9.37:1** |
| `color-text-inverse` on `color-primary` | 4.5:1 | **7.68:1** |
| `color-text-inverse` on `color-primary-light` | 4.5:1 | **10.75:1** |
| `color-text-inverse` on `color-primary-dark` | 4.5:1 | **12.64:1** |
| `color-success-text` on `color-background` | 4.5:1 | **5.04:1** |
| `color-success-text` on `color-background-alt` | 4.5:1 | **5.51:1** |
| `color-success-text` on `color-background-hover` | 4.5:1 | **4.80:1** |
| `color-success-text` on `color-background-step` | 4.5:1 | **5.31:1** |
| `color-success-text` on `color-primary-subtle` | 4.5:1 | **4.74:1** |
| `color-success-text` on `color-success` | 4.5:1 | **4.74:1** |
| `color-success-text` on `color-info` | 4.5:1 | **5.04:1** |
| `color-warning-text` on `color-background` | 4.5:1 | **4.92:1** |
| `color-warning-text` on `color-background-alt` | 4.5:1 | **5.38:1** |
| `color-warning-text` on `color-background-hover` | 4.5:1 | **4.69:1** |
| `color-warning-text` on `color-background-step` | 4.5:1 | **5.19:1** |
| `color-warning-text` on `color-primary-subtle` | 4.5:1 | **4.63:1** |
| `color-warning-text` on `color-info` | 4.5:1 | **4.92:1** |
| `color-warning-text` on `color-warning` | 4.5:1 | **4.64:1** |
| `color-error-text` on `color-background` | 4.5:1 | **6.01:1** |
| `color-error-text` on `color-background-alt` | 4.5:1 | **6.57:1** |
| `color-error-text` on `color-background-hover` | 4.5:1 | **5.73:1** |
| `color-error-text` on `color-background-step` | 4.5:1 | **6.33:1** |
| `color-error-text` on `color-primary-subtle` | 4.5:1 | **5.65:1** |
| `color-error-text` on `color-info` | 4.5:1 | **6.01:1** |
| `color-error-text` on `color-error` | 4.5:1 | **5.42:1** |
| `color-pill-red-ink` on `color-pill-red` | 4.5:1 | **6.79:1** |
| `color-info-text` on `color-background` | 4.5:1 | **5.91:1** |
| `color-info-text` on `color-background-alt` | 4.5:1 | **6.47:1** |
| `color-info-text` on `color-background-hover` | 4.5:1 | **5.64:1** |
| `color-info-text` on `color-background-step` | 4.5:1 | **6.24:1** |
| `color-info-text` on `color-info` | 4.5:1 | **5.92:1** |
| `color-info-text` on `color-primary-subtle` | 4.5:1 | **5.57:1** |
| `color-text-primary` on `color-success` | 4.5:1 | **14.39:1** |
| `color-text-primary` on `color-warning` | 4.5:1 | **14.42:1** |
| `color-text-primary` on `color-error` | 4.5:1 | **13.78:1** |
| `color-text-primary` on `color-info` | 4.5:1 | **15.30:1** |
| `color-nav-text` on `color-nav-background` | 4.5:1 | **11.20:1** |
| `color-nav-text-strong` on `color-nav-background` | 4.5:1 | **17.06:1** |
| `color-nav-text-strong` on `color-nav-hover` | 4.5:1 | **13.99:1** |
| `color-nav-text-active` on `color-nav-active` | 4.5:1 | **14.67:1** |
| `color-border-focus` vs `color-background` | 3:1 | **7.01:1** |
| `color-border-focus` vs `color-background-alt` | 3:1 | **7.68:1** |
| `color-border-focus` vs `color-background-hover` | 3:1 | **6.69:1** |
| `color-border-focus` vs `color-background-step` | 3:1 | **7.40:1** |
| `color-border-focus` vs `color-primary-subtle` | 3:1 | **6.60:1** |
| `color-border-focus` vs `color-info` | 3:1 | **7.02:1** |
| `color-border-focus` vs `color-pill-red` | 3:1 | **6.32:1** |
| `color-border-focus` vs `color-nav-background` | 3:1 | **2.22:1** — fails |
| `color-nav-active` (focus ring) vs `color-nav-background` | 3:1 | **14.67:1** |
| `color-primary` (current tab's underline) vs `color-background` | 3:1 | **7.01:1** |
| `color-nav-background` (selected segment) vs `color-background-alt` | 3:1 | **17.06:1** |
| `chart-ramp-6` (low-return line) vs `color-background-alt` | 3:1 | **4.39:1** |
| `color-border-control` vs `color-background-alt` | 3:1 | **3.83:1** |
| `color-border-control` vs `color-background` | 3:1 | **3.50:1** |
| `color-border-control` vs `color-primary-subtle` | 3:1 | **3.29:1** |
| `color-border-control` vs `color-background-hover` | 3:1 | **3.34:1** |
| `color-border-control` vs `color-warning` | 3:1 | **3.30:1** |
| `color-border-control` vs `color-error` | 3:1 | **3.15:1** |
| `color-border-strong` vs `color-background-alt` | 3:1 | **3.13:1** |

The passing text pair closest to its threshold is `color-warning-text` on
`color-primary-subtle` at 4.63:1, followed by the same text on `color-warning` at 4.64:1. A later change to a
surface or foreground MUST re-measure them first.

## Elevation by Color

```meta
related: [.devbook/design/typography-and-layout.md#shadows-and-elevation]
```

On the light page a card is lifted by its white fill and a `color-divider` edge, with no
shadow. A shadow marks the one thing floating above the page.

| Level | Surface | Edge or shadow | Typical use |
|---|---|---|---|
| Base (0) | `color-background` | none | Page |
| Card (+1) | `color-background-alt` | `color-divider` edge, `shadow-none` | Cards, panels, tables |
| Overlay (+2) | `color-background-raised` | `color-border` edge, `shadow-xl` | Dropdown, popover, dialog |
| Scrim | `color-background-overlay` | none | Behind modals and drawers |

Rules:

- A card MUST NOT carry a shadow. Only a surface that floats over others does.
- Do not stack more than two surface steps in one view. A step box set into a card takes
  `color-background-step`.

## Per-Stack Token Mapping

```meta
related: [.devbook/design/component-libraries.md, .devbook/architecture/04-solution-strategy.md#local-first-desktop-application]
```

Finance renders its UI in WebView2, so the tokens are CSS custom properties. The MAUI shell
around it uses only the icon colour. The table shows four examples. Every other token maps by
the rule **Names keep their stem** below.

| Logical token | CSS custom property |
|---|---|
| `color-primary` | `--color-primary: #0E5E50;` |
| `color-background` | `--color-background: #F4F5F2;` |
| `color-text-primary` | `--color-text-primary: #15201C;` |
| `color-border-focus` | `--color-border-focus: #0E5E50;` |

Rules:

- **One declaration.** The tokens are declared once, in one `:root` block in the UI
  library's stylesheet, which every host links. Components never declare a colour.
- **Light only.** The stylesheet MUST define only the light values. There is no
  `prefers-color-scheme` block and no dark theme. `:root` also sets `color-scheme: light`,
  so the browser's own controls and scrollbars render light too.
- **Names keep their stem.** Write the CSS property as `--` plus the token name. A C# or XAML
  reference adapts the casing (`ColorPrimary`) and keeps the stem.
- **No raw literals.** A component references `var(--color-...)`, never a hex value.
- The ramp tokens (`color-green-*`) are declared too, for the icon. Components still MUST NOT
  use them directly.
- `[TODO: clarify]` Whether Finance shares Backlog's component library, and with it Backlog's
  stylesheet with these values swapped in, or keeps its own. See
  `component-libraries.md#risks-and-gaps`.

## Full Token Reference

```meta
```

Every palette token and its single value. Anything else in product code is a literal and
MUST be replaced by a token.

| Token | Value |
|---|---|
| `color-primary` | `#0E5E50` |
| `color-primary-light` | `#0A463C` |
| `color-primary-dark` | `#083A32` |
| `color-primary-subtle` | `#E3F1EC` |
| `color-secondary` | `#4A544F` |
| `color-nav-background` | `#0F1F1A` |
| `color-nav-hover` | `#1B3029` |
| `color-nav-text` | `#C9D4CE` |
| `color-nav-text-strong` | `#FFFFFF` |
| `color-nav-active` | `#E3F1EC` |
| `color-nav-text-active` | `#0F1F1A` |
| `color-success` | `#E3F1EC` |
| `color-success-text` | `#12784A` |
| `color-warning` | `#FDEBDD` |
| `color-warning-text` | `#B4490F` |
| `color-error` | `#FBE4E2` |
| `color-error-text` | `#B42318` |
| `color-info` | `#F1F5FC` |
| `color-info-text` | `#2457C5` |
| `color-text-primary` | `#15201C` |
| `color-text-secondary` | `#5B6660` |
| `color-text-disabled` | `#8A948E` |
| `color-text-inverse` | `#FFFFFF` |
| `color-text-link` | `#0E5E50` |
| `color-background` | `#F4F5F2` |
| `color-background-alt` | `#FFFFFF` |
| `color-background-raised` | `#FFFFFF` |
| `color-background-hover` | `#EEF0EC` |
| `color-background-step` | `#FAFBF9` |
| `color-background-overlay` | `rgba(21,32,28,0.45)` |
| `color-border` | `#CBD2CC` |
| `color-border-control` | `#7A857F` |
| `color-border-strong` | `#8A948E` |
| `color-border-focus` | `#0E5E50` |
| `color-divider` | `#E2E5E0` |
| `color-divider-subtle` | `#EEF0EC` |
| `color-pill-green` | `#E3F1EC` |
| `color-pill-green-ink` | `#0E5E50` |
| `color-pill-orange` | `#FDEBDD` |
| `color-pill-orange-ink` | `#8A3A0F` |
| `color-pill-red` | `#FBE4E2` |
| `color-pill-red-ink` | `#9A1C12` |
| `color-pill-blue` | `#E6EDFA` |
| `color-pill-blue-ink` | `#1D4AA8` |
| `color-pill-grey` | `#EEF0EC` |
| `color-pill-grey-ink` | `#4A544F` |
| `color-pill-purple` | `#F1E8F7` |
| `color-pill-purple-ink` | `#6B2E8F` |

These forty-eight palette tokens, the eleven ramp tokens in `#brand-ramp`, and the tokens in
`#amount-tokens` and `#chart-roles` are the whole colour palette. The chart ramp steps, `chart-forecast`, and `chart-money-out` are values of
their own because the boards draw them and no palette token holds them.

## Finance App Design Mapping

```meta
related: [.devbook/design/README.md#provenance, .devbook/design/design-principles.md#one-light-theme]
```

Since the design leads, each token's value is the board value itself. A value with two jobs
has a row per job. Where a board and the demo use a value differently, the demo's use is listed.

| Board value | Its job on the boards | Token |
|---|---|---|
| `#F4F5F2` | Page background, a group row in a table | `color-background` |
| `#FAFBF9` | A step box set into a card | `color-background-step` |
| `#FFFFFF` | Card, input, button, and segmented-control surface | `color-background-alt` |
| `#FFFFFF` | Navigation brand text, hovered link text, text on a selected chip | `color-nav-text-strong` |
| `#FFFFFF` | Text on a primary button | `color-text-inverse` |
| `#0F1F1A` | Navigation sidebar, a selected segment or chip | `color-nav-background` |
| `#1B3029` | Hovered navigation link | `color-nav-hover` |
| `#E3F1EC` | Active navigation link | `color-nav-active` |
| `#E3F1EC` | An editing row, the final step of a plan | `color-primary-subtle` |
| `#E3F1EC` | The surface of a success alert | `color-success` |
| `#E8EEEA`, `#C9D4CE` | Navigation text | `color-nav-text` |
| `#15201C` | Body text, headings, values | `color-text-primary` |
| `#15201C` | The current-month outline, a dashed reference line | `chart-ink` |
| `#5B6660` | Muted text, labels, table headers | `color-text-secondary` |
| `#4A544F` | Ink of a grey pill | `color-secondary` |
| `#CBD2CC` | Button, input, chip, and segmented-control edge | `color-border-control`, darker per `#contrast-rules` |
| `#CBD2CC` | A dashed placeholder | `color-border` |
| `#CBD2CC` | Chart baseline, a legend swatch's edge | `chart-axis` |
| `#8A948E` | Dashed schedule line, a "not updated" bar, a neutral column | `chart-neutral` |
| `#E2E5E0` | Card edge, table header rule | `color-divider` |
| `#EEF0EC` | Table row rule | `color-divider-subtle` |
| `#EEF0EC` | Progress-bar track | `chart-track` |
| `#0E5E50` | Primary button, link, underline of the current tab, progress fill | `color-primary` |
| `#0E5E50` | A single chart series, the largest part of a part-to-whole bar | `chart-series`, `chart-ramp-7` |
| `#0A463C` | Hovered link | `color-primary-light` |
| `#3A8573`, `#4A7F70` | Second part, a secondary series' label | `chart-ramp-6` |
| `#6BA898`, `#4F9C88` | Third part, a progress fill, a pension pot | `chart-ramp-5` |
| `#9BC6B8` | Fourth part | `chart-ramp-4` |
| `#D3E6DF`, `#CFE3DB` | Sixth part, the smallest pension pot | `chart-ramp-2` |
| `#E2EEE9`, `#ECF3F0` | Seventh and eighth part | `chart-ramp-1` |
| `#BFDDD1`, `#BDD9CF` | Edge of a highlighted step, fifth part | `chart-ramp-3` |
| `#12784A` | A change for the better: income up, debt down | `color-change-better` |
| `#2457C5` | The financial room as a figure or a bar, net income beside expenses | `color-info-text`, `chart-highlight`, `chart-money-in` |
| `#A9BFEA` | A forecast month of the financial room | `chart-forecast` |
| `#1D4AA8` | A figure pointed out, such as a multiplier | `color-info-text` |
| `#F1F5FC` | The highlighted row of a table, an info alert | `color-info` |
| `#D9661F` | Expenses beside net income | `chart-money-out` |
| `#B4490F`, `#F2C4A6` | A rise above the threshold, a gap, an expired contract, the stripe of a warning alert | `color-warning-text` |
| `#B42318` | A loss, a figure the product flags | `color-change-worse`, `color-amount-flagged` |

Where two board values sit in one row they differ by less than one shade, and the token takes
the first.

The boards' pills are the six pills in `#badge-and-chip-tones`, with their fills and inks
unchanged.

## App Icon

```meta
related: [.devbook/design/typography-and-layout.md#iconography]
```

The app icon is the euro sign, white on a money-green tile. It follows the shape of
Backlog's icon: a background layer and a foreground layer that MAUI composes at build time.

| File | Layer | Content | Copy into the app as |
|---|---|---|---|
| [`assets/app-icon-background.svg`](assets/app-icon-background.svg) | Background | A flat 456 × 456 tile in `color-green-600` (`#197B47`) | `Resources/AppIcon/appicon.svg` |
| [`assets/app-icon-foreground.svg`](assets/app-icon-foreground.svg) | Foreground | The euro sign in `#FFFFFF` on a transparent canvas | `Resources/AppIcon/appiconfg.svg` |
| [`assets/app-icon.svg`](assets/app-icon.svg) | Both | The two layers composed, as a reference picture only | not copied |

The project file declares the icon the way Backlog's does:

```xml
<MauiIcon Include="Resources\AppIcon\appicon.svg" ForegroundFile="Resources\AppIcon\appiconfg.svg" Color="#197B47" />
```

The names inside the app are lowercase with no hyphens, because MAUI's resource naming rules
require it. The names here are the design source.

**The glyph.** The euro sign is drawn as geometry: an open ring with radial terminals, and
two horizontal bars that cross its left side and stop at its centre. It is paths and
rectangles, not text, so no build machine's font substitution can change it. The ring and
the bars are separate elements, so the overlapping fills never depend on path winding.

**The colours.** The icon uses brand values, not UI tokens. Backlog's icon takes its tile
from the app's base surface. Finance's takes the brand green instead, because a dark tile
would hide a euro sign in the UI primary at small sizes.

| Part | Token | Value | Contrast |
|---|---|---|---|
| Tile | `color-green-600`, the brand tile | `#197B47` | n/a |
| Euro sign | white, used only in the icon | `#FFFFFF` | 5.30:1 on the tile |

**Safe area.** All ink sits within a radius of 135.3 of the canvas centre (228, 228). That is
inside the 139.5 safe radius Backlog's mark keeps, so a mask that rounds the tile never crops
the glyph. The glyph is optically centred on its bounding box, not on the ring.

**Sizes.** MAUI's Resizetizer generates every Windows icon size from the two SVG layers. The output is the
`.ico` the window and taskbar use, and the package logos at their scale factors. The mark
MUST stay recognisable as a euro sign at these sizes. It was rendered and checked at 16, 32,
48, and 256 px, on a dark and a light background.

| Size | Where Windows shows it |
|---|---|
| 16 px | Title bar, small taskbar icons, File Explorer details view |
| 24 px and 32 px | Taskbar, Start menu list, Alt+Tab at standard scale |
| 48 px | Start menu tiles, File Explorer medium icons |
| 256 px | File Explorer large icons, the largest image in the `.ico` |

At 16 px each bar is just under one pixel thick. The two bars still read as two, because the
gap between them is as wide as a bar. `[TODO: clarify]` Whether a hand-tuned 16 px variant
is worth adding if the generated one looks soft on a real taskbar.

**Windows light and dark mode.** Finance itself is light only, but the Windows taskbar and
Start menu follow the user's Windows mode, which can be dark. The icon is one image for
both. The tile brings its own background, so the mark never depends on what is behind it.
The tile measures 3.08:1 against the Windows dark taskbar (`#202020`) and 4.77:1 against the
light one (`#F3F3F3`).

Rules:

- The icon is one image. It MUST NOT get a variant per Windows mode.
- Do not add a gradient, a shadow, or a second colour. Resizetizer rasterises the layers at
  every size, and a flat mark survives that best.
- If Finance adds a splash screen, it MUST reuse the foreground layer at the same geometry on
  a `color-green-600` background. Backlog's splash reuses its mark the same way.
- A change to `color-green-600` MUST be made in all three SVG files and in the `Color`
  attribute in the same change.
