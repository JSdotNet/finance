# Invariants

```meta
type: invariants
```

> What the Transaction Import service on
> [domain.transaction-import.md](domain.transaction-import.md) enforces. Each invariant is
> one claim and where it is enforced.

## Transaction Import

```meta
type: invariants
related: [.devbook/domain/banking/domain.transaction-import.md#transaction-import]
```

> The invariants of the Transaction Import domain service.

### Invariant: An import reads through a bank connection

```meta
type: invariant
related: [.devbook/domain/banking/domain.bank-connection.md#bank-connection, .devbook/architecture/05-building-block-view.md#integration-seam]
```

An import records transactions only from the lines of a bank connection, so only from a
bank Banking reads.

Enforced at: Import()

### Invariant: A duplicate line records no transaction

```meta
type: invariant
related: [.devbook/domain/banking/domain.transaction.md#transaction]
```

A line whose bank account, booking date, amount, and description or reference equal those
of a transaction on record adds no transaction.

Enforced at: Import()

### Invariant: The import result counts the skipped lines

```meta
type: invariant
related: [.devbook/domain/banking/domain.transaction-import.md#import-result]
```

The import result of an import holds the number of lines that import skipped as duplicates.

Enforced at: Import()

### Invariant: A matching rule gives the transaction its category

```meta
type: invariant
related: [.devbook/domain/banking/domain.cost-category.md#categorisation-rule]
```

A transaction that a categorisation rule matches on import is recorded with the cost
category of that rule.

Enforced at: Import()

### Invariant: A transaction no rule matches is recorded uncategorised

```meta
type: invariant
```

A transaction that no categorisation rule matches on import is recorded without a cost
category, and no import picks one for it.

Enforced at: Import()

### Invariant: The most specific rule wins

```meta
type: invariant
related: [.devbook/domain/banking/domain.cost-category.md#categorisation-rule]
```

When rules of more than one cost category match a transaction, the rule with the longest
text gives the transaction its category.

Enforced at: Import()

### Invariant: A saved rule categorises the transactions that wait

```meta
type: invariant
related: [.devbook/domain/banking/domain.cost-category.md#categorisation-rule]
```

A rule the person saves also gives its category to the uncategorised transactions on record
that it matches.

Enforced at: ApplyRule()

### Invariant: The duplicate key is fixed per bank

```meta
type: invariant
related: [.devbook/domain/banking/domain.bank-connection.md#bank]
```

Which of the description and the reference makes two lines the same line is fixed for each
bank.

Enforced at: open

### Invariant: Lines that cannot be read record nothing

```meta
type: invariant
```

An import whose lines cannot be read in full records no transaction.

Enforced at: open
