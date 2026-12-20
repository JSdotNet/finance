# Invariants

```meta
type: invariants
```

> What the Payment Match service on [domain.payment-match.md](domain.payment-match.md)
> enforces. Each invariant is one claim and where it is enforced.

## Payment Match

```meta
type: invariants
related: [.devbook/domain/banking/domain.payment-match.md#payment-match]
```

> The invariants of the Payment Match domain service.

### Invariant: A payment is a transaction to the counterparty in the category within the month

```meta
type: invariant
related: [.devbook/domain/banking/domain.transaction.md#transaction, .devbook/domain/banking/domain.transaction.invariants.md#invariant-a-transaction-counts-in-the-month-of-its-booking-date]
```

A transaction is a payment in a month when it counts in that month, holds the cost category
asked for, and goes to the counterparty asked for.

Enforced at: Match()

### Invariant: A counterparty is matched by the name the bank gives

```meta
type: invariant
related: [.devbook/domain/banking/domain.md#counterparty]
```

A transaction goes to the counterparty asked for when the counterparty the bank names on it
equals the name asked for.

Enforced at: open

### Invariant: Every matching transaction of the month is a payment

```meta
type: invariant
```

When more than one transaction of the month matches, each of them is a payment of the cost
asked for.

Enforced at: open
