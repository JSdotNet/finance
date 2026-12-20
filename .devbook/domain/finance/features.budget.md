# Budget

```meta
type: features
```

## Budget

```meta
type: feature
related: [.devbook/domain/finance/requirements.budget.md#budget, .devbook/domain/finance/domain.budget.md#budget, .devbook/domain/finance/domain.month-figures.md#month-figures, .devbook/domain/finance/features.months.md#months, .devbook/domain/banking/features.transactions.md#transactions, .devbook/domain/finance/scenarios.md#close-the-month]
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

Banking brings every transaction in, so each month shows what it really spent beside what
the budget planned. Where the two drift apart, the person updates the monthly amount, and
the plan follows the facts again.

### Yearly budget

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.budget.md#budget]
```

A year has one budget. It holds a monthly amount for each cost category the person plans
for. The cost categories are the person's own list, which Banking keeps.

### Budget against actual

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.month-figures.md#budget-difference]
```

A month shows, per cost category, the budget amount beside what the month really spent, and
the difference between the two. What the month spent follows from its transactions, its
subscriptions, and its loans.

### Adjust the budget

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.budget.invariants.md#invariant-adjusting-changes-one-monthly-amount]
```

Adjusting the budget means updating the monthly amount of a cost category. The person
changes one category at a time, and the other categories keep their amount.

### Adjust on closing

```meta
type: sub-feature
related: [.devbook/domain/finance/features.months.md#close-and-reopen-a-month]
```

When the person closes a month, Finance shows per cost category how far the month lay from
its budget. It offers to update the monthly amounts on those differences. The person takes
the offer for the categories they choose, or leaves the budget as it is.
