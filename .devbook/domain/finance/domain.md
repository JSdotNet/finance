# Domain

```meta
type: domain
```

> What more than one part of the model shares: value objects, enums, and the terms that have
> no chapter of their own. Each aggregate and domain service has its own page, with its rules
> on the invariants page beside it.

| Page | Kind | Holds |
|---|---|---|
| [Month](domain.month.md#month) | Aggregate | One calendar month of income and expenses, and its state. |
| [Year Summary](domain.year-summary.md#year-summary) | Domain service | The figures of a year, derived from its months. |
| [Monthly Checklist](domain.monthly-checklist.md#monthly-checklist) | Domain service | The steps of the open month, in order. |

## Shared Value Objects

```meta
type: shared-value-objects
related: [.devbook/domain/finance/domain.invariants.md#shared-value-objects]
```

> Value objects used by more than one aggregate in this bounded context.

### Money

```meta
type: value-object
aliases: [Amount]
related: [.devbook/design/interaction-guidelines.md#entering-amounts]
```

An amount in euros, exact to the cent. Two amounts are equal when they hold the same number
of cents. Finance keeps one currency, so Money carries none.

An amount can be below zero, because a derived figure such as a
[financial room](#financial-room) can be. A recorded amount takes its direction from what it
is: an income comes in and a cost goes out.

Every aggregate that holds an amount uses Money. How a person types an amount and how it is
shown is [Entering Amounts](../../design/interaction-guidelines.md#entering-amounts).

### Year Month

```meta
type: value-object
aliases: [YearMonth]
```

One calendar month of one year. Two are equal when their year and their month are equal, and
they sort by time.

A [Month](domain.month.md#month) is identified by its Year Month. Other aggregates use it to
say in which month something falls.

## Shared Enums

```meta
type: shared-enums
related: [.devbook/domain/finance/domain.invariants.md#shared-enums]
```

> Enums used by more than one aggregate in this bounded context.

### Cost Category

```meta
type: enum
aliases: [CostCategory, Category]
```

The group a [fixed cost](domain.month.md#fixed-cost) belongs to. The year view lists the categories in
this order.

| Value | Meaning |
|---|---|
| Mortgage | The monthly payment on the home loan. |
| Insurance | Insurance premiums. |
| Energy and water | The energy and water bills. |
| Local taxes | Taxes charged by local government. |
| Subscriptions, loans and other | Subscriptions, other loan payments, and every fixed cost no other category holds. |

## Ubiquitous Language

```meta
type: ubiquitous-language
```

> The terms this context owns that are not chapters of their own. A term that is a chapter
> carries its aliases on that chapter instead.

### Net Income

```meta
type: term
related: [.devbook/domain/finance/domain.month.md#month]
```

The pay the person receives in a month, after tax and deductions. A month records it as one
amount.

### Living Budget

```meta
type: term
aliases: [Living]
related: [.devbook/domain/finance/domain.month.md#month]
```

The amount the person sets aside each month for daily spending.

### Invest Transfer

```meta
type: term
aliases: [Invest]
related: [.devbook/domain/finance/domain.month.md#month]
```

The amount the person moves to their investments each month.

### Financial Room

```meta
type: term
aliases: [Room, Free room]
related: [.devbook/domain/finance/domain.month.md#month, .devbook/domain/finance/domain.month.invariants.md#invariant-financial-room-follows-from-the-months-figures]
```

What a month's income leaves after its fixed costs, living budget, and invest transfer.
Finance derives it and never records it. The exact sum is the invariant
[Financial room follows from the month's figures](domain.month.invariants.md#invariant-financial-room-follows-from-the-months-figures).

### Rise Threshold

```meta
type: term
related: [.devbook/domain/finance/domain.year-summary.md#year-summary]
```

The percentage a cost category's per-month amount has to rise on the year before, for the
year view to mark it.

### Booked

```meta
type: term
related: [.devbook/domain/finance/domain.monthly-checklist.md#monthly-checklist]
```

Said of a checklist step whose money movement has taken place this month. A step that is not
booked is to do.

### First Run

```meta
type: term
related: [.devbook/domain/finance/features.months.md#first-import]
```

The state of Finance before anything is imported. No month exists yet.
