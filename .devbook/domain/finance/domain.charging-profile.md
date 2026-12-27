# Charging Profile

```meta
type: domain
```

## Charging Profile

```meta
type: aggregate
aliases: [ChargingProfile, Example tariffs]
related: [.devbook/domain/finance/domain.charging-profile.invariants.md#charging-profile, .devbook/domain/finance/features.energy.md#charging-comparison, .devbook/domain/finance/domain.charging-comparison.md#charging-comparison, .devbook/domain/finance/domain.md#money, .devbook/domain/finance/domain.md#charging-reimbursement, .devbook/domain/finance/tax-years.md]
```

What the comparison of charging ways reckons with: how much the car uses and how far it
drives per month. It also holds what a kilowatt-hour (kWh) costs per way of charging, and
what the employer pays back. It is a consistency boundary because these figures make one
comparison together.

| Fact | Recorded or derived |
|---|---|
| Consumption | Recorded: the kWh the car uses per 100 km. |
| Distance per month | Recorded: the distance the person picked. |
| [Charging Prices](#charging-prices) | Recorded. |
| [Fuel Comparison](#fuel-comparison) | Recorded. |
| Reimbursement rate | Recorded: what the employer pays back per kWh charged at home. |
| Cost per 100 km, electricity charged, and net result | Derived by [Charging Comparison](domain.charging-comparison.md#charging-comparison). |

The prices are examples. Finance does not read them from the energy contract.

The reimbursement rate is the person's own agreement with their employer. The tax rules name
no standard rate per kWh, as [Home charging 2026](tax-years.md#home-charging-2026) shows.

The rules are on [the invariants page](domain.charging-profile.invariants.md#charging-profile).

### Charging Way

```meta
type: enum
aliases: [ChargingWay]
```

| Value | Meaning |
|---|---|
| Home charger | Charging at home on electricity from the supplier. |
| Home on own solar | Charging at home on electricity the own solar panels would otherwise return. |
| Public charger | Charging at a public charging point at normal speed. The screens call it Public AC. |
| Fast charger | Charging at a fast-charging station. |

### Charging Prices

```meta
type: value-object
aliases: [ChargingPrices, Tariffs]
related: [.devbook/domain/finance/domain.md#return-compensation]
```

A price per kWh for each [Charging Way](#charging-way). For Home on own solar, the price is
the [return compensation](domain.md#return-compensation): what a returned kWh would have
paid. Two are equal when all four prices are equal.

The home price is an all-in price. It holds the supply price, the energy tax, and VAT, as
[Energy tax 2026](tax-years.md#energy-tax-2026) lists them.

### Fuel Comparison

```meta
type: value-object
aliases: [FuelComparison, Comparable petrol car]
```

What a comparable petrol car reckons with: the petrol price per litre, and the litres the
car uses per 100 km. Two are equal when both are equal.
