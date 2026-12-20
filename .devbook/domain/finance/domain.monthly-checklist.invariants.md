# Invariants

```meta
type: invariants
```

> What the Monthly Checklist service on
> [domain.monthly-checklist.md](domain.monthly-checklist.md) enforces. Each invariant is one
> claim and where it is enforced.

## Monthly Checklist

```meta
type: invariants
related: [.devbook/domain/finance/domain.monthly-checklist.md#monthly-checklist]
```

> The invariants of the Monthly Checklist domain service.

### Invariant: A money step is booked once the person confirms its amount

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#booked]
```

A step for a money movement is booked once the person has confirmed that month's amount for
it, and is to do until then.

Enforced at: open
