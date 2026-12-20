# Transaction Import

```meta
type: domain
```

## Transaction Import

```meta
type: domain-service
aliases: [TransactionImport, Bank import, Import bank CSV]
related: [.devbook/domain/finance/domain.transaction-import.invariants.md#transaction-import, .devbook/domain/finance/domain.transaction.md#transaction, .devbook/domain/finance/domain.cost-category.md#categorisation-rule, .devbook/domain/finance/domain.account.md#account, .devbook/domain/finance/features.transactions.md#bank-import, .devbook/arc42/05-building-block-view.md#integration-seam]
```

```mermaid
flowchart LR
    F[Lines of a bank file] --> D{On record already?}
    D -->|yes| S[Skip and count the line]
    D -->|no| T[Record a transaction]
    T --> R{A rule matches?}
    R -->|yes| C[Categorised]
    R -->|no| U[Uncategorised]
    S --> I[Import result]
```

Transaction Import turns the lines of a bank file into
[transactions](domain.transaction.md#transaction). Whether a line is new is a question
about every transaction on record, and its category comes from the rules of the
[cost categories](domain.cost-category.md#cost-category). No single aggregate can answer
both, so it is a service.

The lines reach it from the CSV file the person picks, through the adapter of the
[Integration Seam](../../arc42/05-building-block-view.md#integration-seam). The service
itself knows no bank format.

Invocation semantics: command-invoked. The person starts it with a bank file, and it
answers with an [Import Result](#import-result).

Its rules are on
[the invariants page](domain.transaction-import.invariants.md#transaction-import). What the
screens promise with an import is in the
[requirements](requirements.transactions.md#transactions).

### Import Result

```meta
type: value-object
aliases: [ImportResult]
```

What one bank import reports back to the person. It counts the lines the import skipped as
duplicates. Two are equal when their counts are equal.
