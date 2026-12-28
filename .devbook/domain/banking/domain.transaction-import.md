# Transaction Import

```meta
type: domain
```

## Transaction Import

```meta
type: domain-service
aliases: [TransactionImport, Bank import, Import bank CSV]
related: [.devbook/domain/banking/domain.transaction-import.invariants.md#transaction-import, .devbook/domain/banking/domain.transaction.md#transaction, .devbook/domain/banking/domain.cost-category.md#categorisation-rule, .devbook/domain/banking/domain.bank-connection.md#bank-connection, .devbook/domain/banking/domain.bank-account.md#bank-account, .devbook/domain/banking/features.transactions.md#bank-import, .devbook/architecture/05-building-block-view.md#integration-seam]
```

```mermaid
flowchart LR
    F[Lines of a bank connection] --> D{On record already?}
    D -->|yes| S[Skip and count the line]
    D -->|no| T[Record a transaction]
    T --> R{A rule matches?}
    R -->|yes| C[Categorised]
    R -->|no| U[Uncategorised]
    S --> I[Import result]
```

Transaction Import turns the [bank lines](domain.md#bank-line) of a
[bank connection](domain.bank-connection.md#bank-connection) into
[transactions](domain.transaction.md#transaction). Whether a line is new is a question
about every transaction on record, and its category comes from the rules of the
[cost categories](domain.cost-category.md#cost-category). No single aggregate can answer
both, so it is a service.

The lines reach it through the adapter of the
[Integration Seam](../../architecture/05-building-block-view.md#integration-seam), fetched from the
API of the bank or read from the CSV file the person picked. The service itself knows no
bank format.

It also applies a rule the person saves to the transactions that still wait for a category.

Invocation semantics: command-invoked. An import runs for one bank connection, and it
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

What one import reports back to the person. It counts the lines the import skipped as
duplicates. Two are equal when their counts are equal.
