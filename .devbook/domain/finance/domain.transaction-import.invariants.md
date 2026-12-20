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
related: [.devbook/domain/finance/domain.transaction-import.md#transaction-import]
```

> The invariants of the Transaction Import domain service.

### Invariant: A duplicate line records no transaction

```meta
type: invariant
related: [.devbook/domain/finance/domain.transaction.md#transaction]
```

A line whose account, booking date, amount, and description or reference equal those of a
transaction on record adds no transaction.

Enforced at: Import()

### Invariant: The import result counts the skipped lines

```meta
type: invariant
related: [.devbook/domain/finance/domain.transaction-import.md#import-result]
```

The import result of an import holds the number of lines that import skipped as duplicates.

Enforced at: Import()

### Invariant: A matching rule gives the transaction its category

```meta
type: invariant
related: [.devbook/domain/finance/domain.cost-category.md#categorisation-rule]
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

### Invariant: The duplicate key is fixed per bank format

```meta
type: invariant
```

Which of the description and the reference makes two lines the same line is fixed for each
bank format.

Enforced at: open

### Invariant: An import reads a supported bank format only

```meta
type: invariant
related: [.devbook/arc42/05-building-block-view.md#integration-seam]
```

A bank import records transactions only from a file in a bank format Finance supports.

Enforced at: open

### Invariant: A file that cannot be read records nothing

```meta
type: invariant
```

An import of a file that cannot be read in full records no transaction.

Enforced at: open

### Invariant: A rule matches by its text

```meta
type: invariant
related: [.devbook/domain/finance/domain.cost-category.md#categorisation-rule]
```

A categorisation rule matches a transaction when the field the rule reads holds the rule's
text.

Enforced at: open

### Invariant: One rule wins when several match

```meta
type: invariant
related: [.devbook/domain/finance/domain.cost-category.md#categorisation-rule]
```

When rules of more than one cost category match a transaction, exactly one of them gives the
transaction its category.

Enforced at: open

### Invariant: A saved rule categorises the transactions that wait

```meta
type: invariant
related: [.devbook/domain/finance/domain.cost-category.md#categorisation-rule]
```

A rule the person saves also gives its category to the uncategorised transactions on record
that it matches.

Enforced at: open
