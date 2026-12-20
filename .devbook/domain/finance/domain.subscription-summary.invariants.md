# Invariants

```meta
type: invariants
```

> What the Subscription Summary service on
> [domain.subscription-summary.md](domain.subscription-summary.md) enforces. Each invariant
> is one claim and where it is enforced.

## Subscription Summary

```meta
type: invariants
related: [.devbook/domain/finance/domain.subscription-summary.md#subscription-summary]
```

> The invariants of the Subscription Summary domain service.

### Invariant: The per-month total is the sum of the active subscriptions

```meta
type: invariant
```

The per-month total equals the sum of the per-month amounts of the subscriptions in the
state Active.

Enforced at: Summarise()

### Invariant: The per-year total is twelve times the per-month total

```meta
type: invariant
```

The per-year total equals twelve times the per-month total.

Enforced at: open

### Invariant: A draft subscription counts in no figure

```meta
type: invariant
```

A subscription in the state Draft counts in no count and no total.

Enforced at: open
