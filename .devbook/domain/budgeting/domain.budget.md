# Budget

```meta
type: domain
```

## Budget

```meta
type: aggregate
aliases: [Yearly budget]
related: [.devbook/domain/budgeting/domain.budget.invariants.md#budget, .devbook/domain/budgeting/features.budget.md#budget, .devbook/domain/finance/domain.month-figures.md#month-figures, .devbook/domain/banking/domain.cost-category.md#cost-category, .devbook/domain/finance/domain.md#money]
```

```mermaid
flowchart LR
    S[Set a monthly amount per cost category] --> B[Budget of a year]
    B --> M[A month's budget amount per category]
    M --> D[Set against what the month spent]
    D -->|adjust| B
```

What the person plans to spend in one year, as a monthly amount per cost category. It is
identified by its year. It is a consistency boundary because the lines of a year are planned
and adjusted together.

The budget is the plan, and the [transactions](../banking/domain.transaction.md#transaction)
are what happened. Finance's
[Month Figures](../finance/domain.month-figures.md#month-figures) sets the two side by side
for each month. The person adjusts the budget during the year, so the plan
follows what the months show.

| Fact | Recorded or derived |
|---|---|
| Year | Recorded. It identifies the budget. |
| [Budget Lines](#budget-line) | Recorded, one per cost category at most. |

Adjusting the budget means giving a cost category a new monthly amount. The budget answers,
for a month and a cost category, the monthly amount that holds in that month.

The rules are on [the invariants page](domain.budget.invariants.md#budget).

### Budget Line

```meta
type: value-object
aliases: [BudgetLine, Monthly amount]
related: [.devbook/domain/banking/domain.cost-category.md#cost-category]
```

The monthly amount the person plans for one cost category. It names the
[Cost Category](../banking/domain.cost-category.md#cost-category) of Banking by id and holds
the amount as [Money](../finance/domain.md#money). Two are equal when category and amount are equal.
