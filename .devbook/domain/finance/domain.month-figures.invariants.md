# Invariants

```meta
type: invariants
```

> What the Month Figures service on [domain.month-figures.md](domain.month-figures.md)
> enforces. Each invariant is one claim and where it is enforced.

## Month Figures

```meta
type: invariants
related: [.devbook/domain/finance/domain.month-figures.md#month-figures]
```

> The invariants of the Month Figures domain service.

### Invariant: A categorised transaction counts in the fixed cost of its category

```meta
type: invariant
related: [.devbook/domain/finance/domain.transaction.md#transaction, .devbook/domain/finance/domain.month.md#fixed-cost]
```

The fixed cost of a cost category in a month includes the amount of every transaction of
that month that holds that category.

Enforced at: Derive()

### Invariant: An uncategorised transaction counts in no cost category

```meta
type: invariant
related: [.devbook/domain/finance/domain.transaction.md#transaction]
```

A transaction without a cost category adds to the fixed cost of no cost category.

Enforced at: Derive()

### Invariant: An active subscription feeds the fixed costs of the month

```meta
type: invariant
related: [.devbook/domain/finance/domain.subscription.md#subscription]
```

The fixed costs of a month include the per-month amount of every subscription that is active
in that month.

Enforced at: Derive()

### Invariant: A running loan feeds the fixed costs of the month

```meta
type: invariant
related: [.devbook/domain/finance/domain.loan.md#loan]
```

The fixed costs of a month include the monthly payment of every loan that is running in that
month.

Enforced at: Derive()

### Invariant: A payment counts once in a month

```meta
type: invariant
related: [.devbook/domain/finance/domain.transaction.md#transaction, .devbook/domain/finance/domain.subscription.md#subscription, .devbook/domain/finance/domain.loan.md#loan]
```

A subscription amount or a loan payment that a transaction of the month already books adds
nothing more to that month's fixed costs.

Enforced at: Derive()

### Invariant: A transaction is matched to the payment it books

```meta
type: invariant
```

Finance tells from a transaction which subscription amount or loan payment of the month it
books.

Enforced at: open

### Invariant: A subscription and a loan each feed one cost category

```meta
type: invariant
related: [.devbook/domain/finance/domain.cost-category.md#cost-category]
```

A subscription amount and a loan payment each count in the fixed cost of exactly one cost
category.

Enforced at: open

### Invariant: A transaction counts in the month of its booking date

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#year-month]
```

A transaction counts in the month its booking date falls in, and in no other month.

Enforced at: open

### Invariant: The other month figures follow from the transactions

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#net-income, .devbook/domain/finance/domain.md#living-budget, .devbook/domain/finance/domain.md#invest-transfer]
```

A month's net income, extra income, living budget, and invest transfer are derived from the
transactions of that month.

Enforced at: open

### Invariant: A month from the workbook keeps the figures of the workbook

```meta
type: invariant
related: [.devbook/domain/finance/features.months.md#first-import]
```

A month the first import brought from the workbook keeps the workbook's fixed costs, also
when transactions of that month are imported later.

Enforced at: open
