# Month

```meta
type: domain
```

## Month

```meta
type: aggregate
related: [.devbook/domain/finance/domain.month.invariants.md#month, .devbook/domain/finance/features.months.md#months, .devbook/domain/finance/domain.month-figures.md#month-figures, .devbook/domain/finance/domain.md#money, .devbook/domain/finance/domain.md#year-month]
```

```mermaid
stateDiagram-v2
    [*] --> Open
    Open --> Closed: close
    Closed --> Open: reopen
```

One calendar month of the person's income and expenses, identified by its
[Year Month](domain.md#year-month). It is a consistency boundary because its figures close
together: closing freezes all of them, and reopening frees all of them.

An open and a closed month hold the same figures. The state is persisted. A month after the
open month is not a month on record: a chart draws it as a
[forecast month](domain.md#forecast-month), and Finance stores none.

| Figure | Recorded or derived |
|---|---|
| [Net income](domain.md#net-income) | Recorded, one amount. |
| [Extra income](#extra-income) | Recorded, none or more. |
| [Fixed cost](#fixed-cost) | One amount per cost category, which [Month Figures](domain.month-figures.md#month-figures) works out for the open month. |
| [Living budget](domain.md#living-budget) | Recorded, one amount. |
| [Invest transfer](domain.md#invest-transfer) | Recorded, one amount. |
| Fixed costs | Derived: the sum of the fixed cost amounts. |
| [Financial room](domain.md#financial-room) | Derived from the five figures above. |

The first import brings the months the person kept in the workbook, with their figures.
After that, a month's fixed costs follow from its bank transactions, the active
subscriptions, and the running loans. Closing keeps every figure as it stands.

Other aggregates refer to a month by its Year Month only. The rules are on
[the invariants page](domain.month.invariants.md#month).

### Extra Income

```meta
type: value-object
aliases: [ExtraIncome, Extra]
```

Income that does not come every month, such as holiday pay. It holds an
[Extra Income Kind](#extra-income-kind) and an amount, and it belongs to the month the person
sets for it. Two are equal when kind and amount are equal.

The amount is what the person received or expects to receive. Finance does not work it out.

### Extra Income Kind

```meta
type: enum
aliases: [ExtraIncomeKind]
```

| Value | Meaning |
|---|---|
| Holiday pay | The holiday allowance an employer pays out. |
| Tax refund | Money the tax authority pays back to the person. |

### Fixed Cost

```meta
type: value-object
aliases: [FixedCost, Fixed costs]
related: [.devbook/domain/finance/domain.cost-category.md#cost-category]
```

A cost that returns every month, as the amount a month spends in one
[Cost Category](domain.cost-category.md#cost-category). It names the category by id. Two are
equal when category and amount are equal.

A month's fixed costs are the sum of its fixed cost amounts.

### Month State

```meta
type: enum
aliases: [MonthState, State]
```

| Value | Meaning |
|---|---|
| Open | The month the person is working on, whose figures can still change. |
| Closed | The person closed the month, and its figures are frozen. |
