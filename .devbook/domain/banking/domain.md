# Domain

```meta
type: domain
```

> The terms of Banking that have no chapter of their own. Each aggregate and domain service
> has its own page, with its rules on the invariants page beside it. Banking has no value
> object of its own that more than one aggregate uses: an amount is the
> [Money](../finance/domain.md#money) it shares with Finance.

| Page | Kind | Holds |
|---|---|---|
| [Bank Connection](domain.bank-connection.md#bank-connection) | Aggregate | One bank that Banking reads, and how its lines arrive. |
| [Bank Account](domain.bank-account.md#bank-account) | Aggregate | One account of the person at a bank, with the balance the bank reports. |
| [Transaction](domain.transaction.md#transaction) | Aggregate | One line of a bank account, with its cost category or none. |
| [Transaction Import](domain.transaction-import.md#transaction-import) | Domain service | Records the lines a bank connection brings, skips duplicates, and applies the rules. |
| [Cost Category](domain.cost-category.md#cost-category) | Aggregate | One group the person files bank lines under, with its rules and its role. |
| [Payment Match](domain.payment-match.md#payment-match) | Domain service | The transactions of a month that pay one counterparty under one cost category. |

## Ubiquitous Language

```meta
type: ubiquitous-language
```

> The terms this context owns that are not chapters of their own. A term that is a chapter
> carries its aliases on that chapter instead.

### Bank Line

```meta
type: term
aliases: [Line]
related: [.devbook/domain/banking/domain.transaction-import.md#transaction-import, .devbook/domain/banking/domain.transaction.md#transaction]
```

One booking as a bank gives it, before Banking has it on record. An import turns a new line
into a transaction.

### Counterparty

```meta
type: term
related: [.devbook/domain/banking/domain.transaction.md#transaction, .devbook/domain/banking/domain.payment-match.md#payment-match]
```

Who paid the person or was paid by the person, as the bank names it on a line.

### Uncategorised

```meta
type: term
related: [.devbook/domain/banking/domain.transaction.md#transaction, .devbook/domain/banking/features.transactions.md#manual-pick]
```

Said of a transaction that holds no cost category yet. It waits for the person to pick one.

### Duplicate

```meta
type: term
related: [.devbook/domain/banking/domain.transaction-import.md#transaction-import, .devbook/domain/banking/domain.transaction-import.invariants.md#invariant-a-duplicate-line-records-no-transaction]
```

A bank line that is on record already as a transaction. An import skips it and counts it.
