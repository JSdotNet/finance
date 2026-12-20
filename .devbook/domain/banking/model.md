# Model

```meta
type: model
```

> Structural view of the domain model for this bounded context. [domain.md](domain.md) and
> the pages it lists describe each aggregate and domain service in prose.

## Model diagram

```mermaid
classDiagram
    class BankConnection {
        <<aggregate>>
        +BankConnectionId id
        +Bank bank
        +channel() Channel
    }
    class BankAccount {
        <<aggregate>>
        +BankAccountId id
        +BankConnectionId connection
        +String accountNumber
        +Money balance
    }
    class Transaction {
        <<aggregate>>
    }
    class CostCategory {
        <<aggregate>>
    }
    class TransactionImport {
        <<domain service>>
    }
    class PaymentMatch {
        <<domain service>>
    }

    BankAccount ..> BankConnection : brought by, by id
    Transaction ..> BankAccount : booked on, by id
    Transaction ..> CostCategory : filed under, by id
    TransactionImport ..> BankConnection : reads the lines of
    TransactionImport ..> BankAccount : records the balance
    TransactionImport ..> Transaction : records the new lines
    TransactionImport ..> CostCategory : reads the rules
    PaymentMatch ..> Transaction : reads the transactions of a month
```

## Relationship notes

- [Transaction](model.transaction.md) and [Cost Category](model.cost-category.md) each have
  a model page with their structure. [Bank Connection](domain.bank-connection.md#bank-connection)
  and [Bank Account](domain.bank-account.md#bank-account) are small enough to show here.
- Aggregates refer to each other by id only. A bank account names its bank connection, and a
  transaction names its bank account and its cost category.
- A cost category knows nothing of the transactions filed under it, so renaming one changes
  no reference.
- [Transaction Import](domain.transaction-import.md#transaction-import) is the one service
  that creates transactions. It reads the rules of the cost categories and changes none.
- [Payment Match](domain.payment-match.md#payment-match) reads and records nothing.
- A transaction holds no month, no subscription, and no loan. Those belong to
  [Finance](../finance/model.md), which reads Banking and is not read by it.
