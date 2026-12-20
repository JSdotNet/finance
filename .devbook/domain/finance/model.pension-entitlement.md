# Pension Entitlement

```meta
type: model
```

> The structure of the [Pension Entitlement](domain.pension-entitlement.md#pension-entitlement)
> aggregate. The aggregates and services around it are on [model.md](model.md).

## Model diagram

```mermaid
classDiagram
    class PensionEntitlement {
        <<aggregate>>
        +PensionEntitlementId id
        +PensionKind kind
        +String fund
        +String employer
        +Boolean currentEmployer
        +Money potBalance
        +Money transferValue
        +Money expectedGrossPerYear
        +Date asOf
        +grossPerMonth() Money
    }
    class PensionKind {
        <<enumeration>>
        WorkplacePension
        StatePension
    }

    PensionEntitlement --> PensionKind
```

## Relationship notes

- The fund and the employer are names on the entitlement, not aggregates of their own. One
  fund with two employers is two entitlements.
- The pot balance and the transfer value are optional. A state pension has neither.
- The gross per month is a method because it follows from the expected gross per year.
- [Pension Forecast](domain.pension-forecast.md#pension-forecast) reads the entitlements. An
  entitlement knows nothing of the forecast.
