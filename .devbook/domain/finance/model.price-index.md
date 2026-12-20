# Price Index

```meta
type: model
```

> The structure of the [Price Index](domain.price-index.md#price-index) aggregate. The
> aggregates and services around it are on [model.md](model.md).

## Model diagram

```mermaid
classDiagram
    class PriceIndex {
        <<aggregate>>
        +YearlyRate[] rates
        +changeBetween(fromYear, toYear) Percentage
    }
    class YearlyRate {
        <<value object>>
        +Year year
        +Percentage rate
        +RateStatus status
    }
    class RateStatus {
        <<enumeration>>
        Official
        Estimated
    }

    PriceIndex "1" *-- "0..*" YearlyRate : owns
    YearlyRate --> RateStatus
```

## Relationship notes

- There is one price index. It owns its [Yearly Rates](domain.price-index.md#yearly-rate),
  one per year, and nothing refers to a single rate.
- The price change between two years is a method, because it follows from the yearly rates.
- The price index knows nothing of the person's income.
  [Purchasing Power](domain.purchasing-power.md#purchasing-power) reads it and sets the
  months against it.
- A rate is a percentage and not a [Money](domain.md#money).
