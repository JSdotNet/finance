# Charging Profile

```meta
type: model
```

> The structure of the [Charging Profile](domain.charging-profile.md#charging-profile)
> aggregate. The aggregates and services around it are on [model.md](model.md).

## Model diagram

```mermaid
classDiagram
    class ChargingProfile {
        <<aggregate>>
        +Decimal consumptionKwhPer100Km
        +Integer distanceKmPerMonth
        +ChargingPrices prices
        +FuelComparison fuel
        +Money reimbursementPerKwh
    }
    class ChargingPrices {
        <<value object>>
        +Money homePerKwh
        +Money ownSolarPerKwh
        +Money publicPerKwh
        +Money fastPerKwh
    }
    class FuelComparison {
        <<value object>>
        +Money petrolPerLitre
        +Decimal litresPer100Km
    }
    class ChargingWay {
        <<enumeration>>
        HomeCharger
        HomeOnOwnSolar
        PublicCharger
        FastCharger
    }

    ChargingProfile "1" *-- "1" ChargingPrices : owns
    ChargingProfile "1" *-- "1" FuelComparison : owns
    ChargingPrices ..> ChargingWay : one price per
```

## Relationship notes

- The profile owns its [Charging Prices](domain.charging-profile.md#charging-prices) and its
  [Fuel Comparison](domain.charging-profile.md#fuel-comparison). They have no identity of
  their own.
- The profile holds no cost and no result.
  [Charging Comparison](domain.charging-comparison.md#charging-comparison) derives them.
- The profile names no lease car. The car of a net pay estimate is a
  [Pay Scenario](domain.pay-estimate.md#pay-scenario) value, and the two share nothing.
