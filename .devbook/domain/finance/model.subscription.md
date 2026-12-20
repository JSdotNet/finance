# Subscription

```meta
type: model
```

> The structure of the [Subscription](domain.subscription.md#subscription) aggregate. The aggregates and services
> around it are on [model.md](model.md).

## Model diagram

```mermaid
classDiagram
    class Subscription {
        <<aggregate>>
        +SubscriptionId id
        +String name
        +SubscriptionType type
        +ContractKind kind
        +AccountId paidFrom
        +SubscriptionState state
        +change() Percentage
        +status(day) SubscriptionStatus
        +needsAction(day) Boolean
    }
    class ContractTerm {
        <<value object>>
        +Date endDate
        +Renewal renewal
    }
    class YearlyPrice {
        <<value object>>
        +Year year
        +Money perMonth
    }
    class SubscriptionState {
        <<enumeration>>
        Draft
        Active
        Cancelled
    }
    class SubscriptionStatus {
        <<enumeration>>
    }
    class SubscriptionType {
        <<enumeration>>
    }
    class ContractKind {
        <<enumeration>>
    }

    Subscription "1" *-- "0..1" ContractTerm : owns
    Subscription "1" *-- "0..*" YearlyPrice : owns
    Subscription --> SubscriptionState
    Subscription --> SubscriptionType
    Subscription --> ContractKind
    Subscription ..> SubscriptionStatus : derives
```

## Relationship notes

- A subscription owns its [Contract Term](domain.subscription.md#contract-term) and its
  [Yearly Prices](domain.subscription.md#yearly-price). It holds one yearly price per year
  it has a price for.
- A subscription names the [Account](model.account.md) it is paid from by id.
- Its change, its status, and its need for action are methods, because they are derived and
  not stored. [Subscription Status](domain.subscription.md#subscription-status) is a result,
  and not a field.
- The values of Subscription Status, [Subscription Type](domain.subscription.md#subscription-type),
  and [Contract Kind](domain.subscription.md#contract-kind) are on their own chapters.
