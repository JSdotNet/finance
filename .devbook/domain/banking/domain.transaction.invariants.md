# Invariants

```meta
type: invariants
```

> What the Transaction aggregate on [domain.transaction.md](domain.transaction.md) enforces.
> Each invariant is one claim and where it is enforced.

## Transaction

```meta
type: invariants
related: [.devbook/domain/banking/domain.transaction.md#transaction]
```

> The invariants of the Transaction aggregate.

### Invariant: A transaction holds its bank account, booking date, and amount

```meta
type: invariant
related: [.devbook/domain/banking/domain.bank-account.md#bank-account, .devbook/domain/finance/domain.md#money]
```

A transaction names one bank account of the person, and holds one booking date and one
amount.

Enforced at: constructor

### Invariant: A transaction holds one cost category or none

```meta
type: invariant
related: [.devbook/domain/banking/domain.cost-category.md#cost-category]
```

A transaction holds at most one cost category, and a transaction that holds none is
uncategorised.

Enforced at: Categorise()

### Invariant: The cost category of a transaction can be changed

```meta
type: invariant
```

The person can give a categorised transaction another cost category, whether a rule or an
earlier pick gave the first one.

Enforced at: Categorise()

### Invariant: A transaction takes no retired cost category

```meta
type: invariant
related: [.devbook/domain/banking/domain.cost-category.md#category-state]
```

No transaction is newly filed under a retired cost category, by a rule or by a pick.

Enforced at: Categorise()

### Invariant: A transaction counts in the month of its booking date

```meta
type: invariant
```

A transaction counts in the calendar month its booking date falls in, and in no other month.

Enforced at: open
