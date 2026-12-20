# Tax Year

```meta
type: model
```

> The structure of the [Tax Year](domain.tax-year.md#tax-year) aggregate. The aggregates and
> services around it are on [model.md](model.md), and its values are on
> [Tax Years](tax-years.md).

## Model diagram

```mermaid
classDiagram
    class TaxYear {
        <<aggregate>>
        +Year year
        +Percentage holidayPayMinimum
        +taxOn(income) Money
        +creditFor(income) Money
    }
    class Box1Bracket {
        <<value object>>
        +Money from
        +Money upTo
        +Percentage rate
    }
    class TaxCredit {
        <<value object>>
        +CreditStep[] steps
    }
    class BijtellingRule {
        <<value object>>
        +DriveType driveType
        +Year firstAdmission
        +Boolean pastSixtyMonths
        +Percentage rate
        +Money cap
    }
    class FigureStatus {
        <<enumeration>>
        Final
        Provisional
    }

    TaxYear "1" *-- "1..*" Box1Bracket : owns
    TaxYear "1" *-- "2" TaxCredit : general and labour
    TaxYear "1" *-- "1..*" BijtellingRule : owns
    TaxYear ..> FigureStatus : per figure
```

## Relationship notes

- A tax year owns its brackets, its two tax credits, and its bijtelling rules. They are
  values: a new figure replaces the old one, and nothing refers to a single bracket.
- The tax on an income and a tax credit for an income are methods, because they follow from
  the brackets and the credit steps.
- Every figure has a [Figure Status](domain.tax-year.md#figure-status). The diagram draws it
  once and not on every class.
- [Pay Estimate](domain.pay-estimate.md#pay-estimate) names a tax year by its year and reads
  it. A tax year knows nothing of the estimates made with it.
- The pension subject adds the rules on the annuity deduction and the state pension to the
  same aggregate.
