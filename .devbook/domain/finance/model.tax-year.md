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
        +isProvisional() Boolean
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
        +Boolean pastFirstTerm
        +Percentage rate
        +Money cap
    }
    class AnnuityRule {
        <<value object>>
        +Percentage roomShare
        +Decimal factorAMultiplier
        +Money incomeCeiling
        +Money franchise
        +Money highestRoom
        +Integer reserveYears
        +Money highestReserve
        +Date depositDeadline
    }
    class StatePensionFigures {
        <<value object>>
        +Money singleGrossPerMonth
        +Money partnerGrossPerMonth
        +Money holidayAllowance
        +Age statePensionAge
    }
    class EnergyRule {
        <<value object>>
        +Boolean netMetering
        +Percentage lowestReturnShare
    }
    class FigureStatus {
        <<enumeration>>
        Final
        Provisional
    }

    TaxYear "1" *-- "1..*" Box1Bracket : owns
    TaxYear "1" *-- "2" TaxCredit : general and labour
    TaxYear "1" *-- "1..*" BijtellingRule : owns
    TaxYear "1" *-- "1" AnnuityRule : owns
    TaxYear "1" *-- "1" StatePensionFigures : owns
    TaxYear "1" *-- "1" EnergyRule : owns
    TaxYear ..> FigureStatus : per figure
```

## Relationship notes

- A tax year owns its brackets, its two tax credits, its bijtelling rules, its annuity rule,
  its state pension figures, and its energy rule. They are values: a new figure replaces the old one, and
  nothing refers to a single bracket.
- The tax on an income and a tax credit for an income are methods, because they follow from
  the brackets and the credit steps.
- Every figure has a [Figure Status](domain.tax-year.md#figure-status). The diagram draws it
  once and not on every class. Whether the year is provisional is a method, because it
  follows from the figures.
- [Pay Estimate](domain.pay-estimate.md#pay-estimate) names a tax year by its year and reads
  it. A tax year knows nothing of the estimates made with it.
- [Annuity Room](domain.annuity-room.md#annuity-room) and
  [Annuity Deduction](domain.annuity-deduction.md#annuity-deduction) read the annuity rule of
  the deduction year in the same way.
- [Charging Comparison](domain.charging-comparison.md#charging-comparison) reads the energy
  rule of a tax year to know whether net metering applies.
