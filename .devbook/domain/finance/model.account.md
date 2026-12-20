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
        +Money balance
        +Buffer buffer
        +filled() Percentage
    }
    class Buffer {
        <<value object>>
    }

    Account "1" *-- "0..1" Buffer : owns
```

## Relationship notes

- An account owns at most one [Buffer](domain.account.md#buffer). An account without one
  appears in no buffer table.
- How far the buffer is filled is a method, because it follows from the balance and the
  buffer.
- An account knows nothing of the subscriptions paid from it, of the savings goals linked to
  it, or of the transactions booked on it. Those name the account by id.
