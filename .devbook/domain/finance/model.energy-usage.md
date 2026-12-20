# Energy Usage

```meta
type: model
```

> The structure of the [Energy Usage](domain.energy-usage.md#energy-usage) aggregate. The
> aggregates and services around it are on [model.md](model.md).

## Model diagram

```mermaid
classDiagram
    class EnergyUsage {
        <<aggregate>>
        +ContractYear contractYear
        +Decimal electricityUsedKwh
        +Decimal electricityReturnedKwh
        +Decimal gasUsedM3
        +netElectricity() Decimal
    }
    class ContractYear {
        <<value object>>
        +YearMonth firstMonth
    }

    EnergyUsage "1" *-- "1" ContractYear : identified by
```

## Relationship notes

- An energy usage is identified by its [Contract Year](domain.energy-usage.md#contract-year),
  so it needs no id of its own.
- Net electricity is a method, because it follows from the electricity used and returned.
- The energy contract is a [Subscription](domain.subscription.md#subscription). An energy
  usage holds no reference to it.
  [Energy Summary](domain.energy-summary.md#energy-summary) brings the two together.
- A quantity of energy is a number with a unit, and not a [Money](domain.md#money).
