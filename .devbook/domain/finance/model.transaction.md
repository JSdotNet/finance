# Transaction

```meta
type: model
```

> The structure of the [Transaction](domain.transaction.md#transaction) aggregate. The
> aggregates and services around it are on [model.md](model.md).

## Model diagram

```mermaid
classDiagram
    class Transaction {
        <<aggregate>>
        +TransactionId id
        +AccountId account
        +Date bookingDate
        +Money amount
        +String counterparty
        +String description
        +String reference
        +CostCategoryId category
        +isCategorised() Boolean
    }
    class Account {
        <<aggregate>>
    }
    class CostCategory {
        <<aggregate>>
    }

    Transaction ..> Account : booked on, by id
    Transaction ..> CostCategory : filed under, by id
```

## Relationship notes

- A transaction names the [Account](model.account.md) it was booked on and the
  [Cost Category](model.cost-category.md) it is filed under by id. Neither knows the
  transaction.
- The cost category is optional. Whether a transaction is categorised is a method, because
  it follows from holding a category.
- A transaction owns no entity and no value object of its own. Its amount is a
  [Money](domain.md#money).
- A transaction holds no month. The month it counts in is worked out by
  [Month Figures](domain.month-figures.md#month-figures).
