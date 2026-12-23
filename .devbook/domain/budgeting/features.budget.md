# Budget

```meta
type: features
```

## Budget

```meta
type: feature
related: [.devbook/domain/budgeting/requirements.budget.md#budget, .devbook/domain/budgeting/domain.budget.md#budget, .devbook/domain/finance/domain.month-figures.md#month-figures, .devbook/domain/finance/features.months.md#months, .devbook/domain/banking/features.transactions.md#transactions, .devbook/domain/finance/scenarios.md#close-the-month]
```

```mermaid
flowchart LR
    P[Plan a monthly amount per cost category] --> A[Read each month against the budget]
    A --> C[Close the month]
    C --> D[Read the differences]
    D -->|update the monthly amounts| P
```

The person plans a year as a monthly amount per cost category. That is the budget. It is a
budget for the year, which the person adjusts as the year goes.

Banking brings every transaction in, so Finance shows for each month what it really spent
[beside what the budget planned](../finance/features.months.md#budget-against-actual). Where
the two drift apart, the person updates the monthly amount, and the plan follows the facts
again. Finance offers that update
[when a month closes](../finance/features.months.md#adjust-on-closing).

### Yearly budget

```meta
type: sub-feature
related: [.devbook/domain/budgeting/domain.budget.md#budget]
```

A year has one budget. It holds a monthly amount for each cost category the person plans
for. The cost categories are the person's own list, which Banking keeps.

### Adjust the budget

```meta
type: sub-feature
related: [.devbook/domain/budgeting/domain.budget.invariants.md#invariant-adjusting-changes-one-monthly-amount]
```

Adjusting the budget means updating the monthly amount of a cost category. The person
changes one category at a time, and the other categories keep their amount.
