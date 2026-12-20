# Invariants

```meta
type: invariants
```

> What the Crypto Holding aggregate on [domain.crypto-holding.md](domain.crypto-holding.md)
> enforces. Each invariant is one claim and where it is enforced.

## Crypto Holding

```meta
type: invariants
related: [.devbook/domain/finance/domain.crypto-holding.md#crypto-holding]
```

> The invariants of the Crypto Holding aggregate and of the value objects it owns.

### Invariant: A holding's value is its latest valuation

```meta
type: invariant
related: [.devbook/domain/finance/domain.crypto-holding.md#holding-valuation]
```

The value of a holding equals the amount of its valuation with the latest day.

Enforced at: Value()

### Invariant: A holding holds one valuation per day

```meta
type: invariant
```

A holding holds at most one valuation for each day, so a new valuation on a day replaces the
one that day had.

Enforced at: open

### Invariant: A target price needs an amount

```meta
type: invariant
related: [.devbook/domain/finance/domain.crypto-holding.md#target-price]
```

Only a holding with an amount holds a target price.

Enforced at: open
