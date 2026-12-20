# Transaction

```meta
type: domain
```

## Transaction

```meta
type: aggregate
aliases: [BankTransaction]
related: [.devbook/domain/banking/domain.transaction.invariants.md#transaction, .devbook/domain/banking/features.transactions.md#transactions, .devbook/domain/banking/domain.bank-account.md#bank-account, .devbook/domain/banking/domain.cost-category.md#cost-category, .devbook/domain/banking/domain.transaction-import.md#transaction-import, .devbook/domain/finance/domain.md#money]
```

```mermaid
stateDiagram-v2
    [*] --> Categorised: imported, a rule matches
    [*] --> Uncategorised: imported, no rule matches
    Uncategorised --> Categorised: the person picks a category
    Categorised --> Categorised: the person picks another category
```

One line of a bank account, as the bank booked it. It has an identity of its own. It is a
consistency boundary because its bank facts arrive together in one import, and its cost
category is picked for this one line.

A transaction is uncategorised while it holds no cost category. The state follows from that
and is not stored on its own.

| Fact | Recorded or derived |
|---|---|
| Bank account | Recorded: the id of the [Bank Account](domain.bank-account.md#bank-account) the line was booked on. |
| Booking date | Recorded: the day the bank booked the line. |
| Amount | Recorded as [Money](../finance/domain.md#money), with whether the money came in or went out. |
| [Counterparty](domain.md#counterparty) | Recorded: who paid or was paid, as the bank names it. |
| Description | Recorded: the text the bank gives with the line. |
| Reference | Recorded: the reference the bank gives with the line. |
| Cost category | Recorded: the id of a [Cost Category](domain.cost-category.md#cost-category), or none. |

[Transaction Import](domain.transaction-import.md#transaction-import) creates transactions
from the lines a bank connection brings, and nothing else does. Finance reads the
transactions with their category, and works out its own figures from them.

Other aggregates refer to a transaction by its id only. The rules are on
[the invariants page](domain.transaction.invariants.md#transaction).
