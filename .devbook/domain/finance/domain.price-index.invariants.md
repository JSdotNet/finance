# Invariants

```meta
type: invariants
```

> What the Price Index aggregate on [domain.price-index.md](domain.price-index.md) enforces.
> Each invariant is one claim and where it is enforced.

## Price Index

```meta
type: invariants
related: [.devbook/domain/finance/domain.price-index.md#price-index]
```

> The invariants of the Price Index aggregate and of the value object it owns.

### Invariant: The price index holds one yearly rate per year

```meta
type: invariant
related: [.devbook/domain/finance/domain.price-index.md#yearly-rate]
```

The price index holds at most one yearly rate for each year
(`price-index-year-duplicate`).

Enforced at: SetRate()

### Invariant: An official rate does not change

```meta
type: invariant
related: [.devbook/domain/finance/domain.price-index.md#rate-status, .devbook/domain/finance/tax-years.md]
```

A yearly rate with the status Official keeps its value, and only a rate with the status
Estimated is replaced. CBS does not revise a rate it has published, per
[Consumer price index 2026](tax-years.md#consumer-price-index-2026).

Enforced at: open

### Invariant: A year without an official rate holds an estimate

```meta
type: invariant
related: [.devbook/domain/finance/domain.price-index.md#rate-status]
```

A year that has started, and whose yearly rate CBS has not published, holds a yearly rate
with the status Estimated.

Enforced at: open

### Invariant: A price change over several years chains the yearly rates

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#price-change, .devbook/domain/finance/tax-years.md]
```

The price change from one year to a later year equals the product of one plus the yearly
rate of every year after the first, up to and including the last, less one. The yearly rates
are the ones CBS published.

Enforced at: Change()

### Invariant: The person changes no rate of the price index

```meta
type: invariant
```

Every yearly rate comes from CBS or from Finance's own estimate, and no action of the person
changes one.

Enforced at: open
