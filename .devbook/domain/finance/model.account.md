# Account

```meta
type: model
```

> The structure of the [Account](domain.account.md#account) aggregate. The aggregates and services
> around it are on [model.md](model.md).

## Model diagram

```mermaid
classDiagram
    class Account {
        <<aggregate>>
        +AccountId id
        +String name
        +BankAccountId bankAccount
        +Buffer buffer
        +balance() Money
        +filled() Percentage
    }
    class Buffer {
        <<value object>>
    }
    class BankAccount {
        <<aggregate, Banking>>
    }

    Account "1" *-- "0..1" Buffer : owns
    Account ..> BankAccount : by id
```

## Relationship notes

- An account owns at most one [Buffer](domain.account.md#buffer). An account without one
  appears in no buffer table.
- How far the buffer is filled is a method, because it follows from the balance and the
  buffer.
- An account knows nothing of the subscriptions paid from it or of the savings goals linked
  to it. Those name the account by id.
- An account names the [Bank Account](../banking/domain.bank-account.md#bank-account) of
  Banking by id, where Banking brings one. The balance is a method, because it is the one
  the latest import reported.
