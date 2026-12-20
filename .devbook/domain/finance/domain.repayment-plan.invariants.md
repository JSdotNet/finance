# Invariants

```meta
type: invariants
```

> What the Repayment Plan service on [domain.repayment-plan.md](domain.repayment-plan.md)
> enforces. Each invariant is one claim and where it is enforced.

## Repayment Plan

```meta
type: invariants
related: [.devbook/domain/finance/domain.repayment-plan.md#repayment-plan]
```

> The invariants of the Repayment Plan domain service.

### Invariant: Outstanding debt is the sum of the running loans

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#outstanding-debt]
```

The outstanding debt equals the sum of the outstanding balances of the running loans.

Enforced at: Summarise()

### Invariant: Paid each month is the sum of the monthly payments

```meta
type: invariant
```

The amount paid each month equals the sum of the monthly payments of the running loans.

Enforced at: Summarise()

### Invariant: The regular schedule keeps each loan's own payment

```meta
type: invariant
```

Under the regular schedule every running loan keeps its own monthly payment until it is paid
off.

Enforced at: Forecast()

### Invariant: The snowball rolls a freed payment to the smallest balance

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#snowball]
```

Under the snowball the monthly payment of a paid-off loan is added to the payment of the
running loan with the smallest balance.

Enforced at: Forecast()

### Invariant: Interest left is the interest of the months to come

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#interest-left]
```

The interest left under a strategy equals the sum of the interest of every month from now
until the loan is paid off under that strategy.

Enforced at: Forecast()

### Invariant: Debt-free is the payoff of the last loan

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#debt-free]
```

The debt-free month under a strategy is the month in which the last running loan is paid off
under that strategy.

Enforced at: Forecast()

### Invariant: A month's interest is one twelfth of the yearly rate

```meta
type: invariant
```

The interest of a month equals the balance at the start of that month times one twelfth of
the loan's yearly interest rate.

Enforced at: Forecast()

### Invariant: The snowball starts with the payments of loans already paid off

```meta
type: invariant
related: [.devbook/domain/finance/context.md#snowball-extra]
```

The first extra payment of the snowball equals the monthly payments of the loans that were
paid off before today, plus the snowball extra the person set.

Enforced at: Forecast()

### Invariant: The change in debt compares with the start of the year

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#outstanding-debt]
```

The change in debt equals the outstanding debt of today against the outstanding debt on
1 January of this year.

Enforced at: Summarise()

### Invariant: A forecast counts no early-repayment fee

```meta
type: invariant
related: [.devbook/domain/finance/tax-years.md]
```

A forecast adds no fee for repaying a loan early.

Enforced at: open

### Invariant: An extra repayment stays within the loan's own terms

```meta
type: invariant
related: [.devbook/domain/finance/tax-years.md]
```

The snowball makes no extra repayment that the loan's contract does not allow, in size or in
number per year.

Enforced at: open
