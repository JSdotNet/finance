# Month

```meta
type: domain
```

## Month

```meta
type: aggregate
related: [.devbook/domain/finance/domain.month.invariants.md#month, .devbook/domain/finance/features.months.md#months, .devbook/domain/finance/domain.md#money, .devbook/domain/finance/domain.md#year-month]
```

```mermaid
stateDiagram-v2
    [*] --> Forecast
    Forecast --> Open: opens
    Open --> Closed: close
    Closed --> Open: reopen
```

One calendar month of the person's income and expenses, identified by its
[Year Month](domain.md#year-month). It is a consistency boundary because its figures close
together: closing freezes all of them, and reopening frees all of them.

A month in any state holds the same figures. In a forecast month they are what the person
expects, and in a closed month they are what happened. The state is persisted.

| Figure | Recorded or derived |
|---|---|
| [Net income](domain.md#net-income) | Recorded, one amount. |
| [Extra income](#extra-income) | Recorded, none or more. |
| [Fixed cost](#fixed-cost) | Recorded, one amount per cost category. |
| [Living budget](domain.md#living-budget) | Recorded, one amount. |
| [Invest transfer](domain.md#invest-transfer) | Recorded, one amount. |
| Fixed costs | Derived: the sum of the fixed cost amounts. |
| [Financial room](domain.md#financial-room) | Derived from the five recorded figures. |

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
related: [.devbook/domain/finance/domain.md#cost-category]
```

A cost that returns every month, as the amount a month spends in one
[Cost Category](domain.md#cost-category). Two are equal when category and amount are equal.

A month's fixed costs are the sum of its fixed cost amounts.

### Month State

```meta
type: enum
aliases: [MonthState, State]
```

| Value | Meaning |
|---|---|
| Forecast | The month lies after the open month, and its figures are expectations. |
| Open | The month the person is working on, whose figures can still change. |
| Closed | The person closed the month, and its figures are frozen. |
