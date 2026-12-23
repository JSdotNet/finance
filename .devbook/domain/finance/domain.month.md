# Month

```meta
type: domain
```

## Month

```meta
type: aggregate
related: [.devbook/domain/finance/domain.month.invariants.md#month, .devbook/domain/finance/features.months.md#months, .devbook/domain/finance/domain.month-figures.md#month-figures, .devbook/domain/budgeting/domain.budget.md#budget, .devbook/domain/finance/domain.md#year-month]
```

```mermaid
stateDiagram-v2
    [*] --> Open
    Open --> Closed: close
    Closed --> Open: reopen
```

One calendar month of the person's income and expenses, identified by its
[Year Month](domain.md#year-month). It is a view: what the month really spent, set against
the [budget](../budgeting/domain.budget.md#budget) of its year. It is a consistency
boundary because its figures close together. Closing freezes all of them, and reopening
frees all of them.

The month itself records its state and nothing else. The state is persisted.
[Month Figures](domain.month-figures.md#month-figures) works out every figure below.

| Figure | Where it comes from |
|---|---|
| [Net income](domain.md#net-income) | The transactions of the month. |
| [Extra income](domain.month-figures.md#extra-income) | The transactions of the month. |
| [Fixed cost](domain.month-figures.md#fixed-cost) | Per cost category: the transactions, the subscriptions, and the loans of the month. |
| [Living budget](domain.md#living-budget) | The transactions of the month. |
| [Invest transfer](domain.md#invest-transfer) | The transactions of the month. |
| Fixed costs | The sum of the fixed cost amounts. |
| [Financial room](domain.md#financial-room) | The five figures above. |
| [Budget difference](domain.month-figures.md#budget-difference) | Per cost category: the fixed cost against the budget amount of the month. |

A month after the latest month on record is not a month on record. A chart draws it as a
[forecast month](domain.md#forecast-month), and Finance stores none.

Other aggregates refer to a month by its Year Month only. The rules are on
[the invariants page](domain.month.invariants.md#month).

### Month State

```meta
type: enum
aliases: [MonthState, State]
```

| Value | Meaning |
|---|---|
| Open | The figures of the month follow what is on record. |
| Closed | The person closed the month, and its figures are frozen. |
