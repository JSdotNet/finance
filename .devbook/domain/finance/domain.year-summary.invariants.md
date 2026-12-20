# Invariants

```meta
type: invariants
```

> What the Year Summary service on [domain.year-summary.md](domain.year-summary.md) enforces.
> Each invariant is one claim and where it is enforced.

## Year Summary

```meta
type: invariants
related: [.devbook/domain/finance/domain.year-summary.md#year-summary]
```

> The invariants of the Year Summary domain service.

### Invariant: A year total is the sum of its months

```meta
type: invariant
```

A year's total of a figure equals the sum of that figure over the months of that year.

Enforced at: Summarise()

### Invariant: A year total counts forecast months

```meta
type: invariant
```

A year's total includes the figures of that year's forecast months.

Enforced at: open

### Invariant: A per-month amount is the mean of the year's months

```meta
type: invariant
```

A year's per-month amount of a figure equals the mean of that figure over the months of that
year, extra income left out.

Enforced at: open

### Invariant: One rise threshold applies to every cost category

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#rise-threshold]
```

The rise threshold is one percentage, the same for every cost category and every year.

Enforced at: open
