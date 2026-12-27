# Invariants

```meta
type: invariants
```

> What the Price Refresh service on [domain.price-refresh.md](domain.price-refresh.md)
> enforces. Each invariant is one claim and where it is enforced.

## Price Refresh

```meta
type: invariants
related: [.devbook/domain/finance/domain.price-refresh.md#price-refresh]
```

> The invariants of the Price Refresh domain service.

### Invariant: A refresh that fails adds no valuation

```meta
type: invariant
related: [.devbook/architecture/08-crosscutting-concepts.md#external-integration]
```

When the price service gives no answer, a refresh adds no valuation to any holding
(`price-refresh-failed`).

Enforced at: Refresh()

### Invariant: A refreshed value is the amount at the price

```meta
type: invariant
```

A refresh values a holding at its amount times the price of its asset, in euros.

Enforced at: Refresh()

### Invariant: A refresh prices every holding or none

```meta
type: invariant
```

A refresh adds a valuation to every holding the price service knows a price for, or to none
of them.

Enforced at: open

### Invariant: A holding without an amount keeps its entered value

```meta
type: invariant
```

A refresh adds no valuation to a holding that has no amount.

Enforced at: open
