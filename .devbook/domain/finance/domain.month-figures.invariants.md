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
related: [.devbook/domain/banking/domain.transaction.md#transaction, .devbook/domain/finance/domain.month-figures.md#fixed-cost]
```

The fixed cost of a cost category in a month includes the amount of every transaction of
that month that holds that category.

Enforced at: Derive()

### Invariant: An uncategorised transaction counts in no cost category

```meta
type: invariant
related: [.devbook/domain/banking/domain.md#uncategorised]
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

### Invariant: A subscription and a loan each feed the cost category they name

```meta
type: invariant
related: [.devbook/domain/banking/domain.cost-category.md#cost-category, .devbook/domain/finance/domain.subscription.md#subscription, .devbook/domain/finance/domain.loan.md#loan]
```

A subscription amount and a loan payment each count in the fixed cost of the one cost
category that subscription or loan names.

Enforced at: Derive()

### Invariant: A payment is found by counterparty and cost category within the month

```meta
type: invariant
related: [.devbook/domain/banking/domain.payment-match.md#payment-match, .devbook/domain/banking/domain.payment-match.invariants.md#invariant-a-payment-is-a-transaction-to-the-counterparty-in-the-category-within-the-month]
```

A transaction pays a subscription or a loan in a month when Payment Match gives it for the
counterparty and the cost category that subscription or loan names.

Enforced at: Derive()

### Invariant: A payment counts once in a month

```meta
type: invariant
related: [.devbook/domain/banking/domain.transaction.md#transaction, .devbook/domain/finance/domain.subscription.md#subscription, .devbook/domain/finance/domain.loan.md#loan]
```

A subscription amount or a loan payment that a transaction of the month already pays adds
nothing more to that month's fixed costs.

Enforced at: Derive()

### Invariant: Fixed costs are the sum of the cost categories

```meta
type: invariant
related: [.devbook/domain/finance/domain.month-figures.md#fixed-cost]
```

A month's fixed costs equal the sum of its fixed cost amounts. The sum is derived on every
read and never stored.

Enforced at: Derive()

### Invariant: Financial room follows from the month's figures

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#financial-room]
```

A month's financial room equals its net income plus its extra income, less its fixed costs,
its living budget, and its invest transfer. It is derived on every read and never stored.

Enforced at: Derive()

### Invariant: The invest transfer is what the month booked in its category

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#invest-transfer, .devbook/domain/banking/domain.cost-category.md#category-role]
```

A month's invest transfer equals the sum of its transactions in the cost category that
carries the role Invest transfer.

Enforced at: Derive()

### Invariant: Extra income takes its kind from its cost category

```meta
type: invariant
related: [.devbook/domain/finance/domain.month-figures.md#extra-income, .devbook/domain/banking/domain.cost-category.md#cost-category]
```

The kind of an extra income is the cost category of the transaction that brought it in, and
Finance keeps no list of kinds of its own.

Enforced at: Derive()

### Invariant: A budget difference sets the fixed cost against the budget amount of the month

```meta
type: invariant
related: [.devbook/domain/finance/domain.month-figures.md#budget-difference, .devbook/domain/budgeting/domain.budget.md#budget]
```

The budget difference of a cost category in a month is the amount between that month's
fixed cost of the category and the monthly amount the budget of its year holds for it.

Enforced at: Derive()

### Invariant: Net income, extra income, and living budget follow from the transactions

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#net-income, .devbook/domain/finance/domain.md#living-budget, .devbook/domain/finance/domain.month-figures.md#extra-income]
```

A month's net income, extra income, and living budget are derived from the transactions of
that month.

Enforced at: open

### Invariant: Income and the invest transfer count in no fixed cost

```meta
type: invariant
related: [.devbook/domain/finance/domain.month-figures.md#fixed-cost]
```

A transaction that brings income in, or that sits in the category with the role Invest
transfer, adds to no fixed cost.

Enforced at: open

### Invariant: A month from the workbook shows the figures of the workbook

```meta
type: invariant
related: [.devbook/domain/finance/features.months.md#first-import]
```

A month the Monthly.xlsx workbook holds figures for shows those figures, also when
transactions of that month are imported.

Enforced at: open
