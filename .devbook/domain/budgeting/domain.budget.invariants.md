# Invariants

```meta
type: invariants
```

> What the Budget aggregate on [domain.budget.md](domain.budget.md) enforces. Each invariant
> is one claim and where it is enforced.

## Budget

```meta
type: invariants
related: [.devbook/domain/budgeting/domain.budget.md#budget]
```

> The invariants of the Budget aggregate and of the value object it owns.

### Invariant: A year has one budget

```meta
type: invariant
```

No two budgets hold the same year.

Enforced at: constructor

### Invariant: A budget holds one line per cost category

```meta
type: invariant
related: [.devbook/domain/budgeting/domain.budget.md#budget-line]
```

A budget holds at most one budget line for each cost category.

Enforced at: Adjust()

### Invariant: Adjusting changes one monthly amount

```meta
type: invariant
related: [.devbook/domain/budgeting/domain.budget.md#budget-line]
```

Adjusting gives one cost category a new monthly amount, and leaves every other budget line
as it was.

Enforced at: Adjust()

### Invariant: An adjustment holds for the rest of the year

```meta
type: invariant
```

A new monthly amount holds from the month it is set for to the end of the year, and the
months before it keep the amount they had.

Enforced at: open
