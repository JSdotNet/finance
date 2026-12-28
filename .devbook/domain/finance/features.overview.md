# Overview

```meta
type: features
```

## Overview

```meta
type: feature
related: [.devbook/domain/finance/requirements.overview.md#overview, .devbook/domain/finance/domain.deadlines.md#deadlines, .devbook/domain/finance/features.months.md#months, .devbook/domain/finance/features.wealth.md#wealth, .devbook/domain/finance/features.planning.md#planning, .devbook/domain/finance/scenarios.md#use-the-jaarruimte-before-year-end]
demo: [.devbook/design/finance-app.demo.html#overview, .devbook/design/finance-app.demo.html#flow, .devbook/design/finance-app.demo.html#plan]
```

```mermaid
flowchart LR
    K[Read the key figures of the month] --> W[See wealth at a glance]
    W --> C[Read what is coming up]
    C --> S[Go to the screen that handles it]
```

The overview is the first page the person sees. At the top stand the key figures of the
month, which [Months](features.months.md#months) describes. Below them the overview gathers
what the other subjects hold: the person's wealth at a glance, and a list of what is coming
up.

Finance works out none of these figures here. Each comes from its own subject, and the
overview points the person to the screen that handles it.

### Wealth at a glance

```meta
type: sub-feature
related: [.devbook/domain/finance/features.investments.md#paid-in-and-value, .devbook/domain/finance/features.crypto.md#portfolio-value, .devbook/domain/finance/features.pension.md#expected-net-and-target, .devbook/domain/finance/features.savings-goals.md#goals]
demo: [.devbook/design/finance-app.demo.html#overview/wealth]
```

Two tiles show the value of the investments with the monthly deposit, and the value of the
crypto holdings with its change on the year before. Two more show the expected net pension
per month with the pension pots, and how many savings goals are on track.

### Coming up

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.deadlines.md#deadlines, .devbook/domain/finance/features.planning.md#deadlines]
demo: [.devbook/design/finance-app.demo.html#overview/coming-up, .devbook/design/finance-app.demo.html#walkthrough/use-jaarruimte-before-year-end]
```

A list shows what needs the person's attention: a contract that ran out, a contract end
ahead, and the next loan payoff. It also shows the last day for a pension deposit and the
last day to switch health insurance. Each entry names its area and an amount.

### Summary tiles

```meta
type: sub-feature
related: [.devbook/domain/finance/features.months.md#monthly-checklist, .devbook/design/typography-and-layout.md#layout-grid-and-breakpoints]
demo: [.devbook/design/finance-app.demo.html#flow, .devbook/design/finance-app.demo.html#plan]
```

Finance groups its screens under Overview, Monthly, Wealth, and Planning. Monthly and
Planning each open on a page that gathers the screens of the group. That page shows a tile
per screen with a key figure of that screen, so the person sees the group at one glance. How
the navigation is laid out is in
[Layout Grid and Breakpoints](../../design/typography-and-layout.md#layout-grid-and-breakpoints).
