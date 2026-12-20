# Invariants

```meta
type: invariants
```

> What the shared value objects on [domain.md](domain.md) enforce. Each invariant is one
> claim and where it is enforced.

## Shared Value Objects

```meta
type: invariants
related: [.devbook/domain/finance/domain.md#shared-value-objects]
```

> The invariants of the value objects more than one aggregate uses.

### Invariant: An amount is a whole number of cents

```meta
type: invariant
```

An amount is a whole number of euro cents and is never held as a binary floating-point
number (`money-not-whole-cents`). A float cannot hold every cent exactly, so sums would drift.

Enforced at: constructor (Money)

### Invariant: A derived amount rounds to the nearest cent

```meta
type: invariant
```

A calculation that lands between two cents rounds to the nearest cent, and half a cent rounds
away from zero.

Enforced at: open

### Invariant: A year month names a real month

```meta
type: invariant
```

A year month holds a month number from 1 to 12 (`year-month-invalid`).

Enforced at: constructor (Year Month)
