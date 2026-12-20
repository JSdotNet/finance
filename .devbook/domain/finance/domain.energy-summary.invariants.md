# Invariants

```meta
type: invariants
```

> What the Energy Summary service on [domain.energy-summary.md](domain.energy-summary.md)
> enforces. Each invariant is one claim and where it is enforced.

## Energy Summary

```meta
type: invariants
related: [.devbook/domain/finance/domain.energy-summary.md#energy-summary]
```

> The invariants of the Energy Summary domain service.

### Invariant: The peak is the year with the highest yearly price

```meta
type: invariant
related: [.devbook/domain/finance/domain.subscription.md#yearly-price]
```

The peak of the monthly payment is the year in which the energy contract's yearly price was
highest, and the change is the current per-month amount against that price, as a percentage.

Enforced at: Summarise()

### Invariant: The latest contract year gives the key figures

```meta
type: invariant
```

The net electricity and the gas use the summary gives are those of the energy usage with the
latest contract year.

Enforced at: Summarise()

### Invariant: Energy and water per year is the year view's per-month amount

```meta
type: invariant
related: [.devbook/domain/finance/domain.year-summary.md#year-summary, .devbook/domain/banking/domain.cost-category.md#cost-category]
```

The energy and water payment of a year equals the per-month amount that Year Summary gives
for the cost category that carries the role Energy & water.

Enforced at: Summarise()

### Invariant: One cost category holds energy and water

```meta
type: invariant
related: [.devbook/domain/banking/domain.cost-category.md#category-role]
```

The cost category that holds energy and water is the one that carries the role Energy &
water, also after the person renames it.

Enforced at: Summarise()

### Invariant: The summary follows one energy contract

```meta
type: invariant
related: [.devbook/domain/finance/domain.subscription.md#contract-kind]
```

The contract status and the monthly payment come from one active subscription with the
contract kind Energy contract.

Enforced at: open

### Invariant: The gas change compares with an earlier contract year

```meta
type: invariant
```

The gas change is the gas used in the latest contract year against the gas used in the first
contract year on record, as a percentage.

Enforced at: open

### Invariant: A reading gap runs from the end of the latest usage

```meta
type: invariant
```

A reading gap exists while the month in which the latest contract year on record ended lies
before the current month, and it starts in that month.

Enforced at: open
