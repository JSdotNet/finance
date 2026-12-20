# Invariants

```meta
type: invariants
```

> What the Month aggregate on [domain.month.md](domain.month.md) enforces. Each invariant is
> one claim and where it is enforced.

## Month

```meta
type: invariants
related: [.devbook/domain/finance/domain.month.md#month]
```

> The invariants of the Month aggregate and of the value objects it owns.

### Invariant: A closed month does not change

```meta
type: invariant
```

No figure of a closed month changes until the month is reopened (`month-closed`).

Enforced at: all mutations

### Invariant: Only an open month closes

```meta
type: invariant
```

A month closes only from the state Open (`month-not-open`).

Enforced at: Close()

### Invariant: Only a closed month reopens

```meta
type: invariant
```

A month reopens only from the state Closed (`month-not-closed`).

Enforced at: Reopen()

### Invariant: A month holds one fixed cost per cost category

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#cost-category]
```

A month holds at most one fixed cost for each cost category, so setting a category's amount
replaces the amount it had.

Enforced at: SetFixedCost()

### Invariant: Fixed costs are the sum of the cost categories

```meta
type: invariant
```

A month's fixed costs equal the sum of its fixed cost amounts. The sum is derived on every
read and never stored.

Enforced at: all mutations

### Invariant: Financial room follows from the month's figures

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#financial-room]
```

A month's financial room equals its net income plus its extra income, less its fixed costs,
its living budget, and its invest transfer. It is derived on every read and never stored.

Enforced at: all mutations

### Invariant: Only one month is open at a time

```meta
type: invariant
```

At most one month is in the state Open, so reopening a month and opening a forecast month
both depend on the state of the others.

Enforced at: open

### Invariant: A forecast month takes its regular figures from the open month

```meta
type: invariant
```

A forecast month's net income, fixed costs, living budget, and invest transfer equal those of
the open month until the forecast month opens.

Enforced at: open
