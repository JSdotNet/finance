# Invariants

```meta
type: invariants
```

> What the Month aggregate on [domain.month.md](domain.month.md) enforces. Each invariant is
> one claim and where it is enforced.

## Month

```meta
type: invariants
related: [.devbook/domain/finance/domain.month.md#month]
```

> The invariants of the Month aggregate.

### Invariant: Only an open month closes

```meta
type: invariant
```

A month closes only from the state Open (`month-not-open`).

Enforced at: Close()

### Invariant: Only a closed month reopens

```meta
type: invariant
```

A month reopens only from the state Closed (`month-not-closed`).

Enforced at: Reopen()

### Invariant: A closed month keeps the figures it had at closing

```meta
type: invariant
related: [.devbook/domain/finance/domain.month-figures.md#month-figures]
```

The figures of a closed month are the ones it had at closing, whatever is imported or
changed afterwards, until the month is reopened.

Enforced at: open

### Invariant: A month is on record once a transaction counts in it

```meta
type: invariant
related: [.devbook/domain/banking/domain.transaction.invariants.md#invariant-a-transaction-counts-in-the-month-of-its-booking-date]
```

A month comes to exist, in the state Open, when the first transaction that counts in it is
imported.

Enforced at: open
