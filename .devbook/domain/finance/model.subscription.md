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
        +AccountId paidFrom
        +String counterparty
        +CostCategoryId costCategory
        +SubscriptionState state
        +contractKind() ContractKind
        +yearlyPrice(year) YearlyPrice
        +noticePeriod() Period
        +change() Percentage
        +status(day) SubscriptionStatus
        +needsAction(day) Boolean
    }
    class ContractTerm {
        <<value object>>
        +Date endDate
        +Renewal renewal
        +Period noticePeriod
    }
    class DatedPrice {
        <<value object>>
        +Date from
        +Money perMonth
    }
    class YearlyPrice {
        <<value object>>
        +Year year
        +Money perMonth
    }
    class CostCategory {
        <<aggregate, Banking>>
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
    Subscription "1" *-- "0..*" DatedPrice : owns
    Subscription ..> YearlyPrice : derives
    Subscription --> SubscriptionState
    Subscription --> SubscriptionType
    Subscription ..> ContractKind : derives
    Subscription ..> CostCategory : counts in, by id
    Subscription ..> SubscriptionStatus : derives
```

## Relationship notes

- A subscription owns its [Contract Term](domain.subscription.md#contract-term) and its
  [Dated Prices](domain.subscription.md#dated-price). A
  [Yearly Price](domain.subscription.md#yearly-price) is derived from them.
- A subscription names the [Account](model.account.md) it is paid from by id. It names the
  [Cost Category](../banking/domain.cost-category.md#cost-category) of Banking it counts in
  by id, and holds the counterparty as the bank names it.
- The contract kind and the notice period are methods, because they follow from the type,
  the contract term, and the published rules.
- Its change, its status, and its need for action are methods, because they are derived and
  not stored. [Subscription Status](domain.subscription.md#subscription-status) is a result,
  and not a field.
- The values of Subscription Status, [Subscription Type](domain.subscription.md#subscription-type),
  and [Contract Kind](domain.subscription.md#contract-kind) are on their own chapters.
