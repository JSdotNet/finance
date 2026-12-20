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

A year's total of a figure equals the sum of that figure over the months on record of that
year.

Enforced at: Summarise()

### Invariant: A year total counts no forecast month

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#forecast-month]
```

A year's total counts the months on record only, and no forecast month.

Enforced at: Summarise()

### Invariant: A per-month amount is the mean of the year's months

```meta
type: invariant
```

A year's per-month amount of a figure equals the mean of that figure over the months on
record of that year, extra income left out.

Enforced at: Summarise()

### Invariant: One rise threshold applies to every cost category

```meta
type: invariant
related: [.devbook/domain/finance/context.md#rise-threshold]
```

The rise threshold is the one percentage the person set, the same for every cost category
and every year.

Enforced at: Summarise()

### Invariant: A default rise threshold holds until the person sets one

```meta
type: invariant
related: [.devbook/domain/finance/context.md#rise-threshold]
```

While the person has set no rise threshold, the default of Finance applies.

Enforced at: open

### Invariant: A forecast month is never a month on record

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#forecast-month, .devbook/domain/finance/domain.month.md#month-state]
```

A forecast month is worked out for a chart, and Finance stores, opens, and closes none.

Enforced at: Forecast()

### Invariant: A forecast month follows from the months on record

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#forecast-month]
```

The figures of a forecast month are derived from the months on record of its year.

Enforced at: open
