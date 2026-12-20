# Crypto Holding

```meta
type: model
```

> The structure of the [Crypto Holding](domain.crypto-holding.md#crypto-holding) aggregate.
> The aggregates around it are on [model.md](model.md).

## Model diagram

```mermaid
classDiagram
    class CryptoHolding {
        <<aggregate>>
        +CryptoHoldingId id
        +String platform
        +String asset
        +Decimal amount
        +Percentage interestRate
        +value() Money
    }
    class HoldingValuation {
        <<value object>>
        +Date day
        +Money amount
        +ValuationSource source
    }
    class TargetPrice {
        <<value object>>
        +Decimal price
        +Currency currency
    }
    class ValuationSource {
        <<enumeration>>
        Entered
        Refreshed
    }

    CryptoHolding "1" *-- "0..*" HoldingValuation : owns
    CryptoHolding "1" *-- "0..1" TargetPrice : owns
    HoldingValuation --> ValuationSource
```

## Relationship notes

- A holding owns its valuations and its target price. They never outlive the holding.
- The value is a method because it follows from the latest valuation.
- The amount and the interest rate are optional. An asset that is not counted in units has
  no amount, and most holdings earn no interest.
- The platform is a name on the holding, not an aggregate of its own.
  [Crypto Portfolio](domain.crypto-portfolio.md#crypto-portfolio) groups the holdings by it.
- A target price carries its own currency and is no [Money](domain.md#money).
