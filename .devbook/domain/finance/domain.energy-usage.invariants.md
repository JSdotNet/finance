# Invariants

```meta
type: invariants
```

> What the Energy Usage aggregate on [domain.energy-usage.md](domain.energy-usage.md)
> enforces. Each invariant is one claim and where it is enforced.

## Energy Usage

```meta
type: invariants
related: [.devbook/domain/finance/domain.energy-usage.md#energy-usage]
```

> The invariants of the Energy Usage aggregate and of the value object it owns.

### Invariant: A quantity is zero or more

```meta
type: invariant
```

The electricity used, the electricity returned, and the gas used of an energy usage are each
zero or more (`energy-usage-negative`).

Enforced at: constructor

### Invariant: Net electricity is used less returned

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#net-electricity]
```

The net electricity of an energy usage equals its electricity used less its electricity
returned, and can be below zero.

Enforced at: NetElectricity()

### Invariant: Finance holds one energy usage per contract year

```meta
type: invariant
```

There is at most one energy usage for each contract year, so an import that covers a year on
record replaces that year's figures.

Enforced at: open

### Invariant: A contract year starts in the month the energy contract started

```meta
type: invariant
related: [.devbook/domain/finance/domain.energy-usage.md#contract-year, .devbook/domain/finance/domain.subscription.md#subscription]
```

Every contract year starts in the calendar month in which the energy contract started, and
two contract years do not overlap.

Enforced at: open

### Invariant: Returned electricity is netted only while net metering applies

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#net-metering, .devbook/domain/finance/domain.tax-year.md#energy-rule, .devbook/domain/finance/tax-years.md]
```

A contract year that runs across the last day of
[net metering](tax-years.md#net-metering-2026) is split on that day. Returned electricity is
set against used electricity only for the part of the year up to that day.

Enforced at: NetElectricity()
