# Invariants

```meta
type: invariants
```

> What the Annuity Deduction service on
> [domain.annuity-deduction.md](domain.annuity-deduction.md) enforces. Each invariant is one
> claim and where it is enforced. Every rate, year, and maximum comes from the tax year, and
> its value and source are on [Tax Years](tax-years.md#annuity-deduction-2026).

## Annuity Deduction

```meta
type: invariants
related: [.devbook/domain/finance/domain.annuity-deduction.md#annuity-deduction]
```

> The invariants of the Annuity Deduction domain service.

### Invariant: The reserve room is the unused room of the years the tax year names

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#reserve-room, .devbook/domain/finance/tax-years.md]
```

The reserve room of a deduction year equals the sum of the room left of the earlier years
the tax year names, up to the highest reserve of that tax year.

Enforced at: Reserve()

### Invariant: The reserve is used oldest year first

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#reserve-room, .devbook/domain/finance/tax-years.md]
```

A deposit that uses reserve room uses the unused room of the oldest year first.

Enforced at: Reserve()

### Invariant: A deposit uses the reserve before the room of the year

```meta
type: invariant
related: [.devbook/domain/finance/tax-years.md]
```

A deposit uses the reserve room first, and the room of the deduction year after it.

Enforced at: open

### Invariant: A deposit is deductible up to the room

```meta
type: invariant
```

The deductible part of a deposit is at most the room left of the deduction year plus the
reserve room.

Enforced at: Refund()

### Invariant: The refund is the difference between two tax sums

```meta
type: invariant
related: [.devbook/domain/finance/domain.tax-year.invariants.md#invariant-box-1-tax-runs-through-every-bracket, .devbook/domain/finance/tax-years.md]
```

The refund of a deposit equals the box 1 tax of the tax year on the taxable income of the
deduction year, less the box 1 tax on that income lowered by the deductible part of the
deposit.

Enforced at: Refund()

### Invariant: The refund counts what the general tax credit gains

```meta
type: invariant
related: [.devbook/domain/finance/domain.tax-year.md#tax-credit]
```

The refund includes the rise of the general tax credit that the lower income brings, and no
change of the labour tax credit.

Enforced at: open

### Invariant: The taxable income of the refund is the taxable wage of the year

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#taxable-wage, .devbook/domain/finance/domain.pay-estimate.md#pay-estimate]
```

The taxable income the refund is worked out over is the taxable wage of the deduction year,
as [Pay Estimate](domain.pay-estimate.md#pay-estimate) gives it.

Enforced at: open

### Invariant: The deposits of a year are its bank transactions into a pension annuity

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#pension-annuity, .devbook/domain/banking/domain.transaction.md#transaction, .devbook/domain/finance/domain.annuity-room.md#annuity-room]
```

The amount deposited in a deduction year equals the sum of Banking's transactions of that
year in the cost category with the role Pension deposit.

Enforced at: Deposited()

### Invariant: A deposit counts in the year it is paid

```meta
type: invariant
related: [.devbook/domain/finance/tax-years.md]
```

A deposit counts toward the annuity room of the calendar year its booking date falls in, and
toward no earlier year.

Enforced at: Deposited()

### Invariant: A category marks a transaction as a deposit into a pension annuity

```meta
type: invariant
related: [.devbook/domain/banking/domain.cost-category.md#category-role, .devbook/domain/banking/domain.transaction.md#transaction]
```

A transaction is a deposit into a pension annuity when its cost category carries the role
Pension deposit.

Enforced at: Deposited()

### Invariant: A refund of a provisional tax year is provisional

```meta
type: invariant
related: [.devbook/domain/finance/domain.tax-year.invariants.md#invariant-a-tax-year-is-provisional-while-one-of-its-figures-is, .devbook/domain/finance/tax-years.md]
```

A refund worked out with the rules of a provisional tax year is itself provisional.

Enforced at: Refund()

### Invariant: The deadline is the last day of the deduction year

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#deduction-year, .devbook/domain/finance/tax-years.md]
```

The deposit deadline of a deduction year is the last day of that calendar year, and an
employee has no later day.

Enforced at: Deadline()
