# Invariants

```meta
type: invariants
```

> What the Charging Comparison service on
> [domain.charging-comparison.md](domain.charging-comparison.md) enforces. Each invariant is
> one claim and where it is enforced.

## Charging Comparison

```meta
type: invariants
related: [.devbook/domain/finance/domain.charging-comparison.md#charging-comparison]
```

> The invariants of the Charging Comparison domain service.

### Invariant: The electricity charged follows the distance and the consumption

```meta
type: invariant
```

The electricity charged per month equals the distance per month times the consumption per
100 km, divided by 100.

Enforced at: Compare()

### Invariant: Net metering applies as the tax year says

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#net-metering, .devbook/domain/finance/domain.tax-year.md#energy-rule, .devbook/domain/finance/tax-years.md]
```

Net metering applies on a day when the energy rule of that day's tax year says so, and the
day it ends is the first day of the first tax year whose energy rule says it does not.

Enforced at: Compare()

### Invariant: A comparison of a provisional tax year is provisional

```meta
type: invariant
related: [.devbook/domain/finance/domain.tax-year.invariants.md#invariant-a-tax-year-is-provisional-while-one-of-its-figures-is, .devbook/domain/finance/tax-years.md]
```

A comparison that uses the energy rule of a provisional tax year is itself provisional.

Enforced at: Compare()

### Invariant: The cost per 100 km is the consumption at the price of the way

```meta
type: invariant
related: [.devbook/domain/finance/domain.charging-profile.md#charging-prices]
```

The cost per 100 km of a charging way equals the consumption per 100 km times that way's
price per kWh.

Enforced at: open

### Invariant: The petrol car costs its fuel use at the petrol price

```meta
type: invariant
related: [.devbook/domain/finance/domain.charging-profile.md#fuel-comparison]
```

The cost per 100 km of the comparable petrol car equals the litres it uses per 100 km times
the petrol price per litre.

Enforced at: open

### Invariant: Own solar power costs what returning it would have paid

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#return-compensation, .devbook/domain/finance/domain.md#net-metering, .devbook/domain/finance/tax-years.md]
```

A kWh charged from the own solar panels costs what that kWh would have brought when
returned: the price of a delivered kWh while it is netted, and the return compensation
once net metering has ended.

Enforced at: Compare()

### Invariant: Home charging costs the electricity charged at the home price

```meta
type: invariant
```

The cost of home charging on the energy bill per month equals the electricity charged per
month times the home price per kWh.

Enforced at: open

### Invariant: The reimbursement is the electricity charged at the agreed rate

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#charging-reimbursement, .devbook/domain/finance/tax-years.md]
```

The charging reimbursement per month equals the electricity charged at home per month times
the reimbursement rate of the charging profile, and no rate of a tax year replaces that rate.

Enforced at: open

### Invariant: The net result is the reimbursement less the cost on the bill

```meta
type: invariant
```

The net result of home charging per month equals the charging reimbursement less the cost of
home charging on the energy bill.

Enforced at: open
