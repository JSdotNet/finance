# Invariants

```meta
type: invariants
```

> What the Purchasing Power service on
> [domain.purchasing-power.md](domain.purchasing-power.md) enforces. Each invariant is one
> claim and where it is enforced.

## Purchasing Power

```meta
type: invariants
related: [.devbook/domain/finance/domain.purchasing-power.md#purchasing-power]
```

> The invariants of the Purchasing Power domain service.

### Invariant: The comparison starts in the first year on record

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#first-year-on-record]
```

Every change since the start, and every index, compares with the first year on record.

Enforced at: Assess()

### Invariant: An index is 100 in the first year on record

```meta
type: invariant
```

The index of a figure in a year equals 100 times that figure in the year, divided by the
same figure in the first year on record.

Enforced at: Assess()

### Invariant: Fixed costs are compared with prices in points

```meta
type: invariant
```

The fixed costs against prices equal the price change less the fixed costs change, both
since the first year on record, in percentage points.

Enforced at: Assess()

### Invariant: Keeping pace grows the first income with the price change

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#price-change]
```

The amount that keeps pace equals the net income per month of the first year on record
times one plus the price change since that year.

Enforced at: Assess()

### Invariant: A real change divides the income change by the price change

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#real-income-gain]
```

A real change equals one plus the income change, divided by one plus the price change of the
same period, less one.

Enforced at: open

### Invariant: The real income gain per month is the income less what keeps pace

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#real-income-gain]
```

The real income gain per month equals the net income per month of this year less the amount
that keeps pace.

Enforced at: open

### Invariant: The raise that holds purchasing power is the latest yearly rate

```meta
type: invariant
related: [.devbook/domain/finance/domain.price-index.md#yearly-rate]
```

The raise that holds purchasing power equals the yearly rate of the running year, official
or estimated.

Enforced at: open

### Invariant: The average real raise is the mean of the yearly real raises

```meta
type: invariant
```

The average real raise equals the mean of the real raises of every year after the first year
on record.

Enforced at: open

### Invariant: The gross pay change compares with the first year on record

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#gross-pay, .devbook/domain/finance/domain.md#first-year-on-record]
```

The gross pay change equals the gross pay of this year against the gross pay of the first
year on record, as a percentage.

Enforced at: Assess()
