# Charging Comparison

```meta
type: domain
```

## Charging Comparison

```meta
type: domain-service
aliases: [ChargingComparison, EV charging vs. home energy]
related: [.devbook/domain/finance/domain.charging-comparison.invariants.md#charging-comparison, .devbook/domain/finance/domain.charging-profile.md#charging-profile, .devbook/domain/finance/domain.tax-year.md#tax-year, .devbook/domain/finance/features.energy.md#charging-comparison, .devbook/domain/finance/features.energy.md#home-charging-and-reimbursement, .devbook/domain/finance/tax-years.md]
```

```mermaid
flowchart LR
    P[Charging profile] --> K[Cost per 100 km per way]
    Y[Tax year] --> S[Value of own solar power]
    S --> K
    P --> E[Electricity charged per month]
    E --> B[Cost on the energy bill]
    E --> R[Reimbursement]
    B --> N[Net result]
    R --> N
```

Charging Comparison works out what driving an electric vehicle costs per way of charging,
and what charging a lease car at home leaves after the employer's reimbursement. The figures
sit on the [Charging Profile](domain.charging-profile.md#charging-profile), and the rule on
returned electricity on the [Tax Year](domain.tax-year.md#tax-year). The sum spans both, so
it is a service.

It records nothing. Its result is an estimate from example prices, and not a bill.

| It derives | From |
|---|---|
| Cost per 100 km | The consumption and the price of each [Charging Way](domain.charging-profile.md#charging-way). |
| Cost per 100 km of the petrol car | The [Fuel Comparison](domain.charging-profile.md#fuel-comparison). |
| Electricity charged per month | The distance per month and the consumption. |
| Cost on the energy bill | The electricity charged and the home price. |
| [Charging reimbursement](domain.md#charging-reimbursement) | The electricity charged and the reimbursement rate. |
| Net result | The reimbursement and the cost on the energy bill. |
| End of net metering | The [Energy Rule](domain.tax-year.md#energy-rule) of the tax years. |

**Outside the estimate**

| Left out | What happens instead |
|---|---|
| Energy tax and VAT as figures of their own | The home price of the profile is an all-in price. |
| Return costs of a supplier | The profile holds one return compensation per kWh. |
| Whether the reimbursement is taxed | The comparison counts the reimbursement in full. |

The rules behind each row are in [Energy tax 2026](tax-years.md#energy-tax-2026),
[Net metering 2027](tax-years.md#net-metering-2027), and
[Home charging 2026](tax-years.md#home-charging-2026).

Invocation semantics: query/composition-oriented. Energy & EV asks it again on each change
of the distance per month.

Its rules are on
[the invariants page](domain.charging-comparison.invariants.md#charging-comparison). What the
screens promise with these figures is in the [requirements](requirements.energy.md#energy).
