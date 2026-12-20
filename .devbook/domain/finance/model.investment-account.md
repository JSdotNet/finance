# Investment Account

```meta
type: model
```

> The structure of the [Investment Account](domain.investment-account.md#investment-account)
> aggregate. The aggregates around it are on [model.md](model.md).

## Model diagram

```mermaid
classDiagram
    class InvestmentAccount {
        <<aggregate>>
        +InvestmentAccountId id
        +String platform
        +String product
        +InvestmentKind kind
        +Money depositPerMonth
        +import(value, day)
    }
    class ImportedValue {
        <<value object>>
        +Money amount
        +Date day
    }
    class InvestmentKind {
        <<enumeration>>
        Investing
        PensionAnnuity
    }

    InvestmentAccount "1" *-- "0..1" ImportedValue : owns
    InvestmentAccount --> InvestmentKind
```

## Relationship notes

- An account owns at most one [Imported Value](domain.investment-account.md#imported-value).
  An import replaces it.
- Two products at one platform are two investment accounts. The platform is a name on each,
  not an aggregate of its own.
- An account of the kind Pension annuity is the same aggregate. Pension reads it by its id.
