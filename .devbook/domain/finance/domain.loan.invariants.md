# Invariants

```meta
type: invariants
```

> What the Loan aggregate on [domain.loan.md](domain.loan.md) enforces. Each invariant is one
> claim and where it is enforced.

## Loan

```meta
type: invariants
related: [.devbook/domain/finance/domain.loan.md#loan]
```

> The invariants of the Loan aggregate and of the value objects it owns.

### Invariant: A loan is paid off when nothing is owed

```meta
type: invariant
```

A loan is in the state Paid off exactly when its outstanding balance is zero.

Enforced at: all mutations

### Invariant: A loan holds one balance per month

```meta
type: invariant
```

A loan holds at most one loan balance for each month, so setting a month's balance replaces
the balance it had.

Enforced at: open

### Invariant: A month's balance follows from the month before

```meta
type: invariant
```

The balance of a month equals the balance of the month before, less the repayment part of
the monthly payment.

Enforced at: open

### Invariant: The end date is where the regular schedule reaches zero

```meta
type: invariant
```

A running loan's end date is derived: it is the month in which its balance reaches zero at
its own interest rate and monthly payment.

Enforced at: EndDate()
