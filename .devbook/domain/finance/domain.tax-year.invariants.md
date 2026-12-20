# Invariants

```meta
type: invariants
```

> What the Tax Year aggregate on [domain.tax-year.md](domain.tax-year.md) enforces. Each
> invariant is one claim and where it is enforced.

## Tax Year

```meta
type: invariants
related: [.devbook/domain/finance/domain.tax-year.md#tax-year]
```

> The invariants of the Tax Year aggregate and of the value objects it owns.

### Invariant: The brackets cover every income once

```meta
type: invariant
related: [.devbook/domain/finance/domain.tax-year.md#box-1-bracket]
```

The box 1 brackets of a tax year join without a gap or an overlap, and the highest has no
end (`tax-year-brackets-invalid`).

Enforced at: constructor

### Invariant: Box 1 tax runs through every bracket

```meta
type: invariant
related: [.devbook/domain/finance/domain.tax-year.md#box-1-bracket, .devbook/domain/finance/tax-years.md]
```

The box 1 tax on an income equals the sum, over the brackets, of the part of the income
inside each bracket times that bracket's rate.

Enforced at: TaxOn()

### Invariant: A tax credit follows its steps

```meta
type: invariant
related: [.devbook/domain/finance/domain.tax-year.md#tax-credit, .devbook/domain/finance/tax-years.md]
```

A tax credit for an income equals the base amount of the step the income falls in, plus or
less that step's percentage of the income above the step's start, and is not below zero.

Enforced at: CreditFor()

### Invariant: A final figure does not change

```meta
type: invariant
related: [.devbook/domain/finance/domain.tax-year.md#figure-status]
```

A figure with the status Final keeps its value, and only a figure with the status
Provisional is replaced.

Enforced at: open

### Invariant: A tax year is provisional while one of its figures is

```meta
type: invariant
related: [.devbook/domain/finance/domain.tax-year.md#figure-status, .devbook/domain/finance/tax-years.md]
```

A tax year is provisional exactly when at least one of its figures has the status
Provisional.

Enforced at: IsProvisional()

### Invariant: The person changes no figure of a tax year

```meta
type: invariant
```

Every figure of a tax year comes from the published rules, and no action of the person
changes one.

Enforced at: open
