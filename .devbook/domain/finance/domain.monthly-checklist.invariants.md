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

### Invariant: A money step is booked once a matching transaction is imported

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#booked, .devbook/domain/banking/domain.transaction.md#transaction]
```

A step for a money movement is booked once a transaction of the month that matches the
movement is on record, and is to do until then.

Enforced at: Steps()
